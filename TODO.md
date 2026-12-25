Prefix: LDB
Next: 2

### LDB-1 · P3 · cargo check --workspace fails because both async runtimes are enabled

- **Area:** Build / Features
- **Where:** src/lib.rs lines 47-54 and 95-98; examples/asyncdb-tokio/Cargo.toml; examples/asyncdb-async-std/Cargo.toml; Makefile target test
- **Problem:** `cargo check --workspace` stops with four E0252 errors. Cargo builds the library once with the features of every workspace member, so the two async examples turn on `asyncdb-tokio` and `asyncdb-async-std` together, and `src/lib.rs` then imports `send_response`, `send_response_result` and `Message` and exports `AsyncDB` from both runtimes. `make test` never builds the workspace, so CI does not see it.
- **Recommendation:** Choose one: give each runtime its own public module and keep `AsyncDB` as an alias only when one runtime is enabled, or move the two async examples out of the workspace. The first changes the public API for a crate that enables both features.
- **Acceptance:** `cargo check --workspace` passes and `make test` runs it.
- **Fix with:** none
- **Effort:** S


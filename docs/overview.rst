AIR architecture
================

A compiler constructs a Module with function signatures, typed local
slots, single-definition values and basic blocks. Each block has a
terminator. Imported functions are declared by name and signature.
Aggregate shapes and enum variant counts are indexed within the module.

Values and locals are indexed separately. Function parameters occupy
the first local slots. Instructions define values or store into locals.
The verifier checks types and uses across control-flow edges, including
whether a local has been initialized on every incoming path.

Integration
----------

Construct the public Rust types, then call ``verify`` before lowering.
The example in ``examples/external.rs`` constructs a complete function.
``fold_constants`` is an optional transformation. Verify the module
again after transformations.

Build with ``cargo build --locked`` or ``nox setup build`` followed by
``nox build``. Run tests with ``cargo test --locked`` or ``nox test``.
The Nix flake provides a package and development shell.

See ``compatibility.rst`` for the versioning contract.

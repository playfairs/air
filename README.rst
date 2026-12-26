AIR
===

AIR is the Atom Intermediate Representation. The independent
``atom-air`` Rust crate provides a typed representation that compilers
can construct, verify and transform. Bram is one consumer. AIR has no
dependency on Bram or ATR.

Representation
--------------

A Module contains functions, imported signatures, aggregate shapes and
enum variant counts. Functions contain typed locals, single-definition
values and basic blocks. Each block ends in a return, jump or branch.
Instructions cover constants, local access, arithmetic, calls, aggregate
construction and field or index access.

Call ``verify`` before executing or lowering a module. Verification checks
types, signatures, control flow and definite definitions. The optional
``fold_constants`` pass folds supported constant operations.

Integration
-----------

For a local checkout beside your compiler, add this dependency to
Cargo.toml::

   [dependencies]
   atom-air = { path = "../AIR", version = "=2.1.0" }

The example in ``examples/external.rs`` constructs and verifies a
module using the public crate interface::

   cargo run --locked --example external

The Rust API is the supported interchange interface. AIR does not
provide a stable serialized wire format. Debug output is for inspection
and should not be parsed as a protocol.

Compatibility
-------------

``AIR_VERSION`` is 2 for this release. Pin the crate version and rebuild
consumers when upgrading. Changes to instruction meaning or verification
rules require a new AIR version. Rust type changes may also require
consumer updates. See ``docs/compatibility.rst``.

Build and development
---------------------

Install stable Rust with Cargo and the custom Nox Build System. From
this repository::

   cargo build --locked
   cargo test --locked
   nox setup build
   nox build
   nox test
   nix build
   nix develop

The flake packages the crate and provides a development shell. See
``docs/overview.rst`` for architecture notes. The license is Apache-2.0.

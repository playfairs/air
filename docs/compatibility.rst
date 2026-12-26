AIR compatibility
=================

AIR_VERSION identifies the representation contract. Version 2 includes
typed scalar values, nominal enum tags, fixed array and struct shapes,
and typed instructions for packing and reading values.

A module must pass verify before an integration executes or lowers it.
The verifier checks types, shape references, recursive value types,
function signatures, control flow and definite definitions.

AIR is a Rust API. Its in-memory layout is not a serialization format.
Consumers should pin the crate version and rebuild when updating it.
A change to instruction meaning or verification rules requires a new
AIR_VERSION. Consumers must review changes to public Rust types when
upgrading the crate.

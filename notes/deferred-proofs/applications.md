# Applications of the deferred prerequisites

This continues the [first inventory](research.md). The second group covers
thirteen questions as stated, and one consistency result. The independent
answer to 3336 in the 27 December integration carries the award. The
folded-arm proof here also supplies the quotient construction for the
Prajs curve.

* [Seven constructions](seven-applications.md) cover 1997, 2885, 2903,
  3336, 3678, 4035 and 4081. The counterexample for 1997 concerns the
  transitivity condition in the catalogue. The countable-group case for
  0187 leaves the general Polish group question open.
* [Cells and plane copies](cells-and-copies.md) cover 2047 and 3367.
  [Reconstructing dendrites](dendrites-c2.md) covers 4210.
* [Shift ideals](shift-ideals.md) give the negative answers to 2114 and
  2594. [Hereditary NSS](hereditary-nss.md) gives the answer to 2436.
* [Watson's question](watson.md) has the positive consistency result
  for 0273. The [cover arguments](diamond-covers.md) record exactly which
  applications use diamond. The unconditional question remains open.

The [index of connectedness proofs](../connectedness-separation-study/working-notes/formal-proof-index.md)
tracks the connected quotient, component certificates, closed cores
and cut obstructions. These reductions do not resolve Conjecture 5.

The [βℕ constructions](beta-cubes.md) give conditional realizations and
obstructions. Neither target is claimed in ZFC. The [size restriction](coherent-alexandrov.md)
also clarifies why finite orbits and torsion impose separate demands. See
the [doubled-star counts](../full-cubes/growth.md#replaying-the-closed-extensions)
for the effect of the exact cardinality of an open extension.

Other partial results concern the [bounded traces](../dowker-bounded-traces.md)
for 0003 and the [tree example](../cardinal-functions/examples/tree.md)
for 11195. The latter isolates the required small ultrafilter bases and
incomparability assumptions. No consistency of that joint hypothesis is
claimed here.

## Verification

At `c499efdb0` the input trees are `9a225d9dc0c0` for Lean,
`e0c5a8250850` for content, `81794cd9f9bc` for data, `ae43e80498a6`
for the Python package, `2c7b0d30c12e` for tools and `b92623c193ee`
for tests. The comparison starts at `bbf75c7c6`.

* The incremental warning-fatal Lean build completed 44,691 jobs. Core
  lint and the environment linters on all 481 changed library modules
  passed. The affected research imports were also built separately.
* The existing catalogue checker verified all 51,754 claims and compared
  5,824 decisions across six studies. The solution checker verified 9,284
  awards. The original inputs were checked in batches to fit the local
  memory mapping limit. SHA-256 prefixes for the two payloads are
  `af4245fdee2c500b` and `3d0e8d2cb3709ebd`.
* The uncached Python suite passed 2,880 tests, including content validation,
  study replay and both site builds. The optional pycmsgen and pyganak
  tests skipped. Journal, monograph, version, scoring and solution point
  checks passed.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.

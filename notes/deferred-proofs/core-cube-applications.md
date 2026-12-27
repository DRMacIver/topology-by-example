# The common properties and nine applications in continuum theory

The [first inventory](research.md) and [second group](applications.md)
record the earlier formalisation work.

## Realisation and universality

[The core cube](core-cube.md) realises all $2^{21}$ patterns in path-connected
$T_0$ spaces in ZFC. The proof permits any integer Euler characteristic in
combination with the other twenty signs. Fourteen of the signs can also be
chosen in a prescribed countable path-connected $T_0$ Alexandrov homotopy type.

[The two full Babel cubes](universal-embedding.md) include the finite
non-$T_0$ factors. The subspace characterisation extends to arbitrary
indiscrete enlargements. [The nonnormal box subproduct](box-normality.md)
realises the obstruction described in Appendix note 109 and gives a
Hurewicz restriction on possible partners.

## Continuum theory

* [Span zero](hi-span-zero.md) implies chainability in the hereditarily
  indecomposable case, answering 0350 and 0516.
* [Countable separators](hlc-dimension.md) give the dimension bound
  for 1195. [The hyperspace argument](hyperspace-dimension.md) gives
  infinite covering dimension in 1236.
* [Deformations of tree-like continua](tree-deformations.md) give the
  affirmative answer to 2074. [Uniform path connectedness](uniform-paths.md)
  need not imply g-contractibility in 2464. The award is attached to
  the independent spoked-circle proof in the December integration.
* [The stretched inverse limit](snake-dg.md) refutes the proposed
  bound on Brouwer dimension for snake-like compacta in 2913.
* [Labelled orders](better-quasi-order.md), [pruning arms](dendrite-arms.md),
  [ordered spines](dendrite-combs.md) and [the ray construction](dendrite-rays.md)
  give both directions of 3617. Finitely many branch points characterise
  the isolated dendrites for mutual monotone surjections.
* [Fibre interpolation](fibre-interpolation.md) gives density of
  composant-preserving homeomorphisms in 4044.

## Further reductions

The [connectedness proofs](../connectedness-separation-study/working-notes/formal-proof-index.md)
include the Polish realizations of countable connected carriers, the
permutation obstructions and the section argument. The separable question
remains open. [The seed construction](seed-diagonal.md) supplies a
conditional route to uniquely homogeneous groups. The hypotheses needed
for the ZFC existence question have yet to be established.

## Verification

The comparison starts at `e3f370f9d`. At `f2d5729c5` the input trees are
`9e3dd6e1f7a1` for Lean, `a87beb2a1211` for content, `ccbc58de9159` for
data, `d2fb9792d27a` for the Python package, `e5dfebeb61a4` for tools and
`e533a92e9251` for tests. The catalogue blob is `a057a3269e78`.

* At `e46936248` the warning-fatal Lean build passed 45,355 jobs.
  Core lint and the environment linters on all 337 changed Lean modules
  passed. The local mapping limit requires the environment checks in
  batches.
* The original checkers verified all 51,760 catalogue claims and all
  9,293 solution awards, with 5,824 decisions compared across six studies.
  The SHA-256 prefixes of the original payloads are `949882e9fcb51dda`
  and `fa9fe76167b86b28`. Journal, monograph, version, scoring and
  solution point checks passed.
* The larger library exhausted the cold planner's previous budget grid.
  At `f2d5729c5` two more candidate budgets restore the tuned plans
  within nine waves. All 33 planner tests passed. The full uncached
  Python run passed 2,881 tests, including content validation, study replay
  and both site builds. The optional pycmsgen and pyganak tests skipped.
  The 32 Python warnings concern using fork in a multithreaded process.
  Incorporating the same planner fix from the preceding branch at
  `c49bcf970` preserved the tested tree `85aa972e3bd3`.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.

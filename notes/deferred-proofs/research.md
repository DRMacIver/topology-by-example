# Proofs with missing prerequisites

## How to read the audit

Start with the claims, their hypotheses, and the declarations that are in
the library now. Some old plans still describe an earlier state. Check
the solution ledger separately, including partial awards and equivalences.
This pass began at `bc1c08a36` and incorporated main through `150eec6c6`.
The development of forcing and Banach space theory is separate. Conditional
proofs below use the hypotheses and consistency certificates already
available to the project.

The [literature inventory](../literature-integration/scope.json) records
the evidence for each item. At `150eec6c6`, 11 of its 34 spaces or families
and 8 of its 27 theorem packages still had status `pending`. All 19 now
have status `integrated`. Some needed a bridge to an existing example.
Where a proof gives the requested existence result by a different
construction, the record says so. In particular the group power thresholds
do not depend on identifying our groups with the authors' models.

| Items | Proofs and applications |
| --- | --- |
| S07, S08, S30, S31, S34 | [Oscillations, products and the tower compactum](todorcevic-pairs.md) and [finite powers of groups](peng-wu-powers.md) |
| S12, S13, S15, S16 | [Regular spaces with constant real maps](bardyla-osipov.md), the original Ostaszewski space, the Filippov compactum and the existing Fedorchuk construction |
| S18, S29 | [Souslin tree constructions](souslin-dowker.md) and the [Kojman–Shelah scale](kojman-shelah.md) |
| T13, T23 | [Ellentuck's theorem](ellentuck.md), [cofinality spectra](cofinality-spectrum.md) and [the tower equality](pseudointersection.md) |
| T17–T20, T24 | [Countable character](countable-character.md), [compactness under PFA](pfa-compactness.md), [Nyikos extensions](nyikos-extensions.md) and [the one-point case](nyikos-one-point.md) |
| T26 | [Selection principles, their critical cardinalities and Hurewicz hulls](selection.md) |

The earlier [sampling ledger](../sat-sampling/ledger.jsonl) has 206
entries. For each of the 113 witness entries, evaluating the expression in
the [triage file](../sat-sampling/batch-1/triage.yaml) recovers all its
signs, 1,039 in total. Use the named compactification of the product of
L₂ and the cocountable hedgehog in place of its older expression. For
each of the 93 theorem entries, forward propagation of the Lean-backed
implications and induced implications gives a contradiction. The separate
check of the 63 witness expressions printed in the parcel notes recovered
all 576 requested signs.

## Further applications

The [group of size ℵ₁](markov.md) removes the CH restriction in Problem
2395. The [finite metric extension and fixed point arguments](sphere.md)
apply to arbitrary presentations of the Urysohn sphere in 1977. The
[generic isometry argument](generic-isometry.md) covers 2837 and 3271.
Other uses of the prerequisites include [Noetherian bases](noetherian-bases.md),
[weak P-points](weak-points.md), [the path group](path-amenability.md),
[the unit equation](unit-equation.md), [the ten-point sphere](ten-points.md),
[the eleven-point circle](eleven-points.md) and the [Euler sum](abelian-euler.md).

The continuum arguments include [atriodic star examples](ods.md),
[Mohler's question](hoehn.md), [accessibility](accessible.md), the
[universal hereditarily indecomposable continuum](universal-hi.md) [means on chainable continua](chainable-means.md) and
[an exactly two-to-one map](krzempek.md). Three of Michael's questions on
compact-covering maps are treated in [covering maps](michael-maps.md) and
[inductively perfect maps](inductive-perfect.md).

This first batch touches 39 solution records. The ZFC refutation of 0395
completes the existing CH result. The prior award for 3327 remains with
its existing proof. The [larger examples](widely-connected.md) give
additional cardinal information. Four records give one side only, 0999
under constructibility, 3708 under Martin's axiom at ℵ₁ with continuum ℵ₂, and 11259 and
11260 under CH. The [countable compactness arguments](countably-compact.md)
give necessary conditions for 11261. That existence question remains open.

## Verification

The input trees at `f6e9c499f` are `3809a67a31e6` for Lean, `d37b8834e6c6`
for content, `4a89b12ebbce` for data, `ae43e80498a6` for the Python package,
`2c7b0d30c12e` for tools and `413370551121` for tests.

* The incremental `lake build --wfail` completed 43,735 jobs. Core lint and
  the environment linters on all 837 changed modules passed.
* The original catalogue checker verified 51,691 claims and compared 5,824
  decisions across six studies. The award checker verified 9,270 claims.
  Both checkers ran on batches of the original inputs because a single
  import exceeded the local limit on memory mappings. The payload SHA-256
  prefixes are `64e6fe98a2e0a6e8` and `c784e6dc40f8d48c` respectively.
* The uncached Python suite passed 2,880 tests including study replay and
  the strict and draft site builds. The optional pycmsgen and pyganak
  tests skipped. The Rust unit run passed 204 tests with a fresh knowledge
  base and compilation of its emitted queries disabled, as in the Python
  CI job. Journal, monograph and version checks passed.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.

# Which combinations of properties imply Baire?

A combination of positive properties is *open* if no Lean-verified theorem derives the Baire property
from it and no space of the library has all its properties without being a Baire space. We collected 85
short candidate theorems (two or three hypotheses each) that would have settled the largest number of open
combinations. Some have secondary properties as hypotheses, which the main properties of a combination can imply. All 85 are resolved:

| Outcome | Number |
| --- | --- |
| false in ZFC, by a space on the site | 79 |
| true in ZFC | 4 |
| dependent on the axioms of set theory | 2 |

[`candidates.yaml`](candidates.yaml) lists them with their outcomes, and
`tests/test_baire_candidates.py` checks each outcome against `content/`. A one-off
computation, whose script is not in the repository, listed 5,219 minimal open combinations of main properties on
22 December 2026 before this work. The new spaces and theorems leave 4,993 of them open.

* The four true candidates combine core-compact or locally compact with unique sequential limits or
  sequentially discrete. They follow from the theorem that
  [a core-compact space that is not a Baire space contains an injective sequence converging to all of its
  terms](../../content/theorems/core-compact-not-baire-self-converging-sequence.md).
* *Countable dense homogeneous spaces with fewer than 𝔠 points are Baire* is equivalent to CH. Under CH
  such a space is countable, and
  [countable countable dense homogeneous spaces are discrete](../../content/theorems/countable-countable-dense-homogeneous-implies-discrete.md).
  If CH fails, the
  [countable dense homogeneous λ-set](../../content/spaces/fitzpatrick-zhou-cdh-non-polish-metric/index.md)
  is a counterexample.
* *Locally path connected T₁ spaces with fewer than 𝔠 points are Baire* holds under Martin's axiom for
  σ-centred posets, because
  [such spaces have only constant paths](../../content/theorems/ma-sigma-centred-t1-cardinality-less-than-c-implies-totally-path-disconnected.md)
  and are therefore discrete. It fails if ℵ₁ < 𝔠 and
  [the unit interval is a union of ℵ₁ disjoint nonempty closed sets](../../content/axioms/interval-aleph-one-closed-partition.md),
  by the space of [cofinite rows](../../content/spaces/cofinite-rows-omega-one/index.md).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.

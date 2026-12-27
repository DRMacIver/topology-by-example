---
name: 'Two cofinal sides'
order: 19
when: [stabilising]
status: lean
lean: TopologyByExample.FiniteTests.Data.Stabilises.no_cut
---
## Statement

Along a [stabilising sequence](stabilisation.md), a cut meeting
both sides cofinally cannot be separated by finite test sets.

## Proof

Suppose the sides had [disjoint open neighbourhoods](cut-test.md).
The [stabilisation lemma](stabilisation.md) applied on the first
side puts every sufficiently late tip in the closure of the first
neighbourhood. This includes a tip on the other side. $\blacksquare$

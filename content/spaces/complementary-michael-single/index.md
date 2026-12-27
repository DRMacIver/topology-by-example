---
name: 'One member of a complementary Michael pair'
family: complementary-michael-scales
requires: [dominating-number-aleph-one]
hypothesis: [single, pure]
order: 1
witness:
  p: '(TopologyByExample.MichaelScale.Pair.chosen required_pos_dominating_2d_number_2d_aleph_2d_one)'
  I: Unit
  c: '(fun _ : Unit ↦ false)'
witness_proofs:
  pure: '⟨false, rfl⟩'
example: 'one of the two Michael spaces obtained by the alternating-block construction'
construction: base
lean:
  module: TopologyByExample.Spaces.UltrafilterScaleStudy
forms:
  subject: 'one member of a complementary Michael pair'
---
## Definition

Assume [the dominating number is $\aleph_1$](../../axioms/dominating-number-aleph-one.md).
Take either member of a
[complementary Michael pair](../../families/complementary-michael-scales/index.md).
For example, use [one of the two Michael spaces obtained by the alternating-block construction](../../families/complementary-michael-scales/results/existence.md).

## Description

This [monotonically normal](../../families/complementary-michael-scales/values/monotonically-normal.md)
space is [$\omega$-Menger](../../families/complementary-michael-scales/values/omega-menger.md) but
[not Hurewicz](../../families/complementary-michael-scales/results/hurewicz.md).

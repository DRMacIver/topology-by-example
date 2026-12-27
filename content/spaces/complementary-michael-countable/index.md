---
name: 'A countably infinite power of a complementary Michael space'
family: complementary-michael-scales
requires: [dominating-number-aleph-one]
hypothesis: [infinite, countable, pure]
order: 4
witness:
  p: '(TopologyByExample.MichaelScale.Pair.chosen required_pos_dominating_2d_number_2d_aleph_2d_one)'
  I: ℕ
  c: '(fun _ : ℕ ↦ false)'
witness_proofs:
  pure: '⟨false, rfl⟩'
example: 'the countably infinite power of the first Michael space in the alternating-block construction'
construction: base
lean:
  module: TopologyByExample.Spaces.UltrafilterScaleStudy
forms:
  subject: 'a countably infinite power of a complementary Michael space'
---
## Definition

Assume [the dominating number is $\aleph_1$](../../axioms/dominating-number-aleph-one.md).
Take the countably infinite power of either member of a
[complementary Michael pair](../../families/complementary-michael-scales/index.md).
For example, use [the countably infinite power of the first Michael space in the alternating-block construction](../../families/complementary-michael-scales/results/existence.md).

## Description

This [first countable](../../families/complementary-michael-scales/values/first-countable.md) power
[is not normal](../../families/complementary-michael-scales/results/normality.md).

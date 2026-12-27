---
name: 'Finite powers of a complementary Michael space'
family: complementary-michael-scales
requires: [dominating-number-aleph-one]
hypothesis: [finite, pure]
order: 2
witness:
  p: '(TopologyByExample.MichaelScale.Pair.chosen required_pos_dominating_2d_number_2d_aleph_2d_one)'
  I: Bool
  c: '(fun _ : Bool ↦ false)'
witness_proofs:
  pure: '⟨false, rfl⟩'
example: 'the square of the first Michael space in the alternating-block construction'
construction: base
lean:
  module: TopologyByExample.Spaces.UltrafilterScaleStudy
forms:
  subject: 'a finite power of a complementary Michael space'
---
## Definition

Assume [the dominating number is $\aleph_1$](../../axioms/dominating-number-aleph-one.md).
Take a nonempty finite power of either member of a
[complementary Michael pair](../../families/complementary-michael-scales/index.md).
For example, use [the square of the first Michael space in the alternating-block construction](../../families/complementary-michael-scales/results/existence.md).

## Description

Each such power is [Lindelöf](../../families/complementary-michael-scales/results/criterion.md) and even
[$\omega$-Menger](../../families/complementary-michael-scales/values/omega-menger.md).

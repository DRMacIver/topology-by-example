---
name: 'Finite mixed products of complementary Michael spaces'
family: complementary-michael-scales
requires: [dominating-number-aleph-one]
hypothesis: [finite, mixed]
order: 3
witness:
  p: '(TopologyByExample.MichaelScale.Pair.chosen required_pos_dominating_2d_number_2d_aleph_2d_one)'
  I: Bool
  c: '(id : Bool → Bool)'
witness_proofs:
  mixed: '⟨false, true, rfl, rfl⟩'
example: 'the product of the two Michael spaces in the alternating-block construction'
construction: base
lean:
  module: TopologyByExample.Spaces.UltrafilterScaleStudy
forms:
  subject: 'a finite mixed product of complementary Michael spaces'
---
## Definition

Assume [the dominating number is $\aleph_1$](../../axioms/dominating-number-aleph-one.md).
Take a finite product using each member of a
[complementary Michael pair](../../families/complementary-michael-scales/index.md)
at least once.
For example, use [the product of the two Michael spaces in the alternating-block construction](../../families/complementary-michael-scales/results/existence.md).

## Description

All factors are [Scheepers in all finite powers](../../families/complementary-michael-scales/results/obstruction.md).
Projection onto one factor of each kind shows that the product
[fails to be Lindelöf](../../families/complementary-michael-scales/values/mixed.md).

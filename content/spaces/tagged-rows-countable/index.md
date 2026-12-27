---
name: 'Boolean group of countably many tagged rows'
family: tagged-rows
hypothesis: [countable]
order: 1
witness:
  D: Unit
  A: TopologyByExample.TaggedRows.single
witness_proofs:
  countable: 'by infer_instance'
example: 'the single row of all ordinals below $\omega_2$'
construction: base
lean:
  module: TopologyByExample.Spaces.TaggedRowsFamily
forms:
  subject: a Boolean group of countably many tagged rows
---
## Definition

Take a [group of tagged rows](../../families/tagged-rows/index.md)
with countably many labels. The
[representative condition](../../families/tagged-rows/results/countable.md)
then holds for any choice of the rows. For example, one can take
just the row $\omega_2$ itself.

## Description

[Countable tests](../../families/tagged-rows/results/tests.md)
determine all continuous maps into first countable $T_1$ spaces.
In particular the group is
[$\mathbb R$-factorizable](../../families/tagged-rows/results/factor.md).

---
name: 'A strategy under the continuum hypothesis'
order: 18
status: lean
lean: TopologyByExample.LeftDeletion.Line.two_markov
when: [countable]
axioms: [ch]
---
## Statement

Under the [continuum hypothesis](../../../axioms/ch.md) the line
with countable deletions on the left is
[2-Markov Menger](../../../properties/2-markov-menger.md).

## Proof

The ordinary real line is $\sigma$-compact and now has cardinality
$\aleph_1$. Use the [two-cover strategy](../../../theorems/countable-deletion-sigma-compact-two-markov.md)
on its countable-deletion refinement. The [identity map](../values/omega-menger.md)
from that refinement to the present line is continuous and onto,
so the [strategy transfers](../../../theorems/menger-countable-images.md). $\blacksquare$

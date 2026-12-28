---
name: Para-Lindelöf anti-Urysohn spaces are Lindelöf
kind: implication
hypotheses: [anti-urysohn, para-lindelof]
conclusion: lindelof
status: lean
lean: TopologyByExample.AntiUrysohnSpace.lindelof
---
## Statement

Every [para-Lindelöf](../properties/para-lindelof.md)
[anti-Urysohn](../properties/anti-urysohn.md) space is
[Lindelöf](../properties/lindelof.md).

## Proof

Suppose the space is nonempty. Take a locally countable open
refinement of an open cover. Choose a nonempty open set $W$ meeting
only countably many refinement members. Their union is dense. For
any nonempty open set $U$, a refinement member containing a point of
$\overline U\cap\overline W$ meets both $W$ and $U$.

Replacing the countably many members by original sets containing them
gives a countable family with dense union. Hence the space is weakly
Lindelöf and therefore
[star-Lindelöf](weakly-lindelof-implies-star-lindelof.md). Together with
the para-Lindelöf property this gives
[Lindelöfness](para-lindelof-star-lindelof-implies-lindelof.md).
$\blacksquare$

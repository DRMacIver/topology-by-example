---
name: Generic points in quasi-regular nodec spaces
kind: general
concerns:
  properties: [nodec, quasi-regular, quasi-sober]
status: lean
lean: TopologyByExample.NodecSpace.generic_of_quasiRegular
---
## Statement

Let $F$ be an irreducible closed subset of a
[quasi-regular](../properties/quasi-regular.md)
[nodec](../properties/nodec.md) space $X$.
For every $x\in F$ we have $\overline{\{x\}}=F$.

## Proof

If $F$ has empty interior, it is nowhere dense and therefore
[discrete](nodec-iff-nowhere-dense-discrete.md). An irreducible
discrete set has just one point.

Otherwise let $U$ be any open set meeting $F$. By irreducibility
$U$ meets the interior of $F$. Choose a nonempty open set $V$
whose closure lies in $U\cap\operatorname{int} F$.
Again by irreducibility, every open set meeting $F$ meets $V$.
Thus $F\subseteq\overline V\subseteq U$.

In particular every open set meeting $F$ contains $x$, so
$F\subseteq\overline{\{x\}}$. The reverse inclusion follows
from closedness. $\blacksquare$

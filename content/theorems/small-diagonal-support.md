---
name: Points in nontrivial specialisations
kind: general
concerns: {properties: [small-diagonal, countable]}
status: lean
lean: TopologyByExample.SmallDiagonal.countable_support
---
## Statement

In a space $X$ with a [small diagonal](../properties/small-diagonal.md), there is a countable set $A$ containing
both points of every pair of distinct points comparable in the
[specialisation preorder](../glossary/specialisation-preorder.md).

## Proof

If $y\in\overline{\{x\}}$, then $(y,y)$ is in the closure of
$\{(x,y)\}$ by continuity of $z\mapsto(z,y)$. Thus the ordered pairs
$(x,y)$ with $x\ne y$ and $y\in\overline{\{x\}}$ are
[countable in number](small-diagonal-specialisation.md).
Take both projections and form their union. $\blacksquare$

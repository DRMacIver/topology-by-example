---
name: 'Compact sets with a countable neighbourhood base'
order: 14
status: lean
lean: TopologyByExample.PointwisePerm.Data.type_iff
---
## Statement

The group $G$ is of pointwise countable type if and only if $I$
is countable. This means that each point belongs to a compact
set with a countable neighbourhood base.

## Proof

*Countability implies pointwise countable type.* Use singletons.
The cylinders form a countable base.

*Pointwise countable type implies countability.* Take a compact
set $K$ containing the identity, with countable neighbourhood
base $(U_n)$. Choose finite $D_n$ with $[1|_{D_n}]\subseteq U_n$.
The intersection of these cylinders lies in $K$, since every
point outside $K$ can be excluded by a neighbourhood of $K$.

If $I$ is uncountable take $x$ outside $\bigcup_n D_n$.
The image of $K$ under evaluation at $x$ is a compact subset of a
discrete space and hence finite. Choose $y$ outside that image
and $\bigcup_n D_n$. The transposition $(x\,y)$ belongs to every
chosen cylinder but cannot belong to $K$. $\blacksquare$

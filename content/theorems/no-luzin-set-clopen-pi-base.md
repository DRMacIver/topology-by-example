---
name: 'Without Luzin sets, uncountable subsets of a space with a countable clopen π-base and nowhere dense singletons have uncountable nowhere dense subsets'
kind: general
concerns:
  properties: [countable-pi-weight, has-isolated-point, polish]
axioms: [~exists-luzin-set]
status: lean
lean: TopologyByExample.NodecObstruction.Code.thin
---
## Statement

Assume [there is no Luzin set](../axioms/exists-luzin-set.md).
Suppose $X$ has a countable [π-base](../properties/countable-pi-weight.md) of clopen sets and every singleton
is nowhere dense. Every uncountable subset of $X$ contains an
uncountable nowhere dense subset.

## Proof

Let $(B_i)_{i\in I}$ be such a π-base. Map $X$ into the cube
$\{0,1\}^I$ by recording membership in each $B_i$. This map $f$
is continuous, and the closure $P$ of its image is Polish. Every
nonempty open $U\subseteq X$ contains a nonempty $B_i$, which is
the preimage of a relatively open cylinder in $P$.

The space $P$ has no isolated point. Otherwise its singleton would
have a nonempty open preimage $U$ by density. Take $x\in U$.
There is a nonempty basic $B_i$ contained in $U\setminus\overline{\{x\}}$.
This distinguishes members of the same fibre by a bit, which is
impossible.

For a closed nowhere dense $F\subseteq P$, the closed set $f^{-1}(F)$
has empty interior. If it contained a nonempty $B_i$, then $F$ would
contain the corresponding nonempty relatively open cylinder by
density of $f(X)$ in $P$.

Apply [thinning in a crowded Polish space](no-luzin-set-uncountable-families.md)
to the family $(f(x))_{x\in A}$ for any uncountable $A\subseteq X$.
We obtain a closed nowhere dense $F$ with $A\cap f^{-1}(F)$
uncountable, as required. $\blacksquare$

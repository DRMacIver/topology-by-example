---
value: true
status: lean
lean: TopologyByExample.LiphamUltrafilter.UltrafilterCopies.homogeneousSpace
---
## Proof

Let $\sigma$ be a permutation of $J$ and $f \colon J \to \mathbb{Z}$, and let
$h(i, x) = (\sigma i, x + f(i))$. Suppose that $\sigma i = i$ and $f(i) = 0$
for all $i$ in a set belonging to $q$. Then $h$ and its inverse preserve
translation-openness, since $h$ translates copies onto copies, and preserve
membership in $F$, since $h$ is the identity on the copies with indices in that
set. So $h$ is a homeomorphism.

Given points $(i, x)$ and $(j, y)$, let $\sigma$ be the transposition of $i$ and
$j$, and let $f(i) = y - x$ and $f(k) = 0$ for $k \ne i$. The condition holds
because $q$ is free, and $h(i, x) = (j, y)$. $\blacksquare$

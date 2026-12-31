---
name: 'In a pseudocompact space, countably many cozero sets that meet every nonempty cozero set have an intersection that does so too'
kind: general
concerns: {properties: [pseudocompact, cozero-complemented, baire]}
status: lean
lean: TopologyByExample.CozeroOrbits.meets_iInter
---
## Statement

Let $X$ be [pseudocompact](../properties/pseudocompact.md) and let
$(U_i)_{i\in I}$ be a countable family of
[cozero sets](../properties/cozero-complemented.md) in $X$.
If each $U_i$ meets every nonempty cozero set, then so does
$\bigcap_{i\in I} U_i$.

## Proof

Map $X$ into the product of real lines indexed by all continuous real
functions on $X$, sending $x$ to $(f(x))_f$. The image $Y$ is completely
regular. It is also pseudocompact, since a continuous real function on
$Y$ pulls back to one on $X$ with the same range. Thus $Y$ is
[Baire](completely-regular-pseudocompact-implies-baire.md).

Write $U_i=\{x:f_i(x)\ne 0\}$. The corresponding open subset
$W_i=\{y\in Y:y_{f_i}\ne 0\}$ is dense in $Y$. Otherwise complete
regularity supplies a nonempty cozero set outside $\overline{W_i}$.
Its preimage in $X$ is a nonempty cozero set missing $U_i$.

Given any nonempty cozero set $V=\{x:g(x)\ne 0\}$, the dense set
$\bigcap_i W_i$ meets the nonempty open set where the $g$-coordinate
is nonzero. Any preimage of a point in this intersection belongs to
$V\cap\bigcap_i U_i$. $\blacksquare$

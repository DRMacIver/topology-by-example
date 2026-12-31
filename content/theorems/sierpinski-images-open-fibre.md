---
name: 'A continuous map with Sierpiński image is constant on a nonempty open set'
kind: general
concerns:
  properties: [baire, separable, t1]
status: lean
lean: TopologyByExample.DensityPowers.somewhere_constant
---
## Statement

Let $X$ be a nonempty [separable](../properties/separable.md)
[Baire](../properties/baire.md) space. Let $Y$ be
[$T_1$](../properties/t1.md) and carry an outer regular measure $\mu$
vanishing on singletons. If $f:X\to Y$ is continuous and
$f(X)$ meets every $\mu$-null set in at most countably many points,
then $f$ is constant on some nonempty open set.

Here $\mu$ is *outer regular* if the measure of each measurable set is
the infimum of the measures of the open sets containing it.

## Proof

Let $D$ be countable and dense in $X$. Then $f(D)$ is null, so choose
open sets $U_n\supseteq f(D)$ with $\mu(U_n)<1/n$ for $n\ge 1$.
Their intersection $N$ is null. Each $f^{-1}(U_n)$ is open and
contains $D$, so $f^{-1}(N)$ is a dense $G_\delta$. By the Baire
property it is nonmeagre.

But $f^{-1}(N)$ is the union of the countably many closed fibres over
$f(X)\cap N$. At least one of these fibres has nonempty interior. $\blacksquare$

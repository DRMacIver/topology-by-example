---
name: Recovering the colour space of a tree with marker coordinates
kind: general
concerns: {properties: [connected, second-countable, t0]}
status: lean
lean: TopologyByExample.ProjectiveTree.Data.homeomorphism_factors
---
## Statement

Let $X$ and $X'$ be spaces from the
[marker construction](souslin-colours-realization.md)
with connected second-countable $T_0$ colour spaces $Y,Y'$
and colour maps $q,q'$. If $h:X\to X'$ is a homeomorphism,
on each sufficiently high cone there is a homeomorphism
$F:Y\to Y'$ with
$$
q'(h(x))=F(q(x))
$$
throughout the cone. In particular the topology of $X$
determines the homeomorphism type of $Y$.

## Proof

First apply [factorization](souslin-colours-factor.md) to
$q'h$ and $qh^{-1}$. On high enough cones of the respective
trees this yields continuous maps $F:Y\to Y'$ and $G:Y'\to Y$.
By the [injection theorem](souslin-marker-injections-on-cones.md)
we can arrange that the entire source cone for $F$ maps into
a single sufficiently high target cone for $G$. Then
$G(F(q(x)))=q(x)$ throughout the source cone. As every colour
occurs there, $GF$ is the identity and $F$ is injective.

Apply this injectivity conclusion to $h^{-1}$ and repeat the
argument, this time choosing the target level high enough that
$G$ is injective as well. Since $GF$ is the identity, $F$ and
$G$ are mutual continuous inverses. $\blacksquare$

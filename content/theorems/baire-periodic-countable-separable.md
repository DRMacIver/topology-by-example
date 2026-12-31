---
name: Separability from returns to a local π-base on countably many orbits
kind: general
concerns: {properties: [baire, countable-pi-character, countable-chain-condition, abelian-homeomorphism-group, torsion-homeomorphism-group, separable]}
status: lean
lean: TopologyByExample.OrbitRestrictions.periodic_baire
---
## Statement

Let $X$ be a [Baire space](../properties/baire.md) of
[countable π-character](../properties/countable-pi-character.md)
satisfying the [countable chain condition](../properties/countable-chain-condition.md).
Suppose the homeomorphisms of $X$ [commute](../properties/abelian-homeomorphism-group.md),
all have [finite order](../properties/torsion-homeomorphism-group.md)
and have at most countably many orbits. Then $X$ is
[separable](../properties/separable.md).

## Proof

Let $G$ be the homeomorphism group. For each orbit choose a representative
$p$ and a local π-base $(B_n)$ at $p$. We construct a countable set $D_p$
whose closure contains all points of this orbit satisfying countably
many dense open conditions in $X$.

If $p$ is outside the interior of $\overline{Gp}$, the orbit is nowhere
dense. Indeed a nonempty open set inside the closure would meet the
orbit, so some translate of that set would contain $p$ and still lie
inside the closure. Take $D_p=\varnothing$ and require the point to
lie outside $\overline{Gp}$.

Otherwise put $A_n=\bigcup_{h\in G}h^{-1}[B_n]$. The open subspace
$A_n$ inherits the countable chain condition, so is
[weakly Lindelöf](countable-chain-condition-implies-weakly-lindelof.md).
Retain countably many of these inverse images with dense union in $A_n$.
Require the point to belong to this union or to $X\setminus\overline{A_n}$,
a dense open condition for each $n$. Let $H$ be the countable set of all
the retained homeomorphisms over all $n$. Let $D_p$ consist of the images
of $p$ under finite products of members of $H$, including the empty product.

Take $gp$ satisfying the conditions. For any open neighbourhood $U$ of $p$
there is an $n$ with $B_n\subseteq U\cap\operatorname{int}\overline{Gp}$.
Thus $B_n$ meets the orbit and $gp\in A_n$. By the condition at $n$
there is an $h\in H$ with $hgp\in U$.

Let $V$ be an open neighbourhood of $gp$. For each positive integer $k$
there is a product $t$ of members of $H$ with $tg^kp\in V$. Start with
the empty product at $k=1$. Given $t$ at stage $k$, apply the preceding
paragraph to $U=(tg^k)^{-1}[V]$. We get
$$
(th)g^{k+1}p=tg^khgp\in V.
$$
Take $k$ to be the order of $g$. Thus $V$ meets $D_p$, as required.

All the conditions together still form a countable family. Their
intersection is dense by the Baire property and is contained in
the closure of the countable union of the sets $D_p$. $\blacksquare$

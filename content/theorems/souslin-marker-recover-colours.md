---
name: Homeomorphic trees with marker coordinates have homeomorphic colour spaces
kind: general
concerns: {properties: [connected, second-countable, t0]}
status: lean
lean: TopologyByExample.ProjectiveTree.Data.homeomorphism_colours
---
## Statement

Let $T$ be a [normal binary Souslin tree](../axioms/binary-souslin-tree.md),
let $h(x)<\omega_1$ be the length of the sequence $x\in T$, and let $Y$ be
a topological space. Take maps $m:\omega_1\to T$ and $c:\omega_1\to Y$ all
of whose fibres are unbounded. Extend each $x\in T$ to
$b_x\in 2^{\omega_1}$ by setting, for $\xi\ge h(x)$, $b_x(\xi)=1$ exactly
when $m(\xi)=x$. Let $X$ be the set $T$ with the topology induced by
$x\mapsto(b_x,c(h(x)))\in 2^{\omega_1}\times Y$, as in the [realization
theorem](souslin-colours-realization.md), and call $q(x)=c(h(x))$ the
*colour* of $x$.

Let $X'$ be a space obtained in the same way from a possibly different
tree $T'$, colour space $Y'$ and maps $m',c'$, with colour map $q'$.
The *cone* at a node $s$ consists of $s$ and all nodes extending it,
and its *level* is the length of $s$.

Suppose $Y$ and $Y'$ are [connected](../properties/connected.md),
[second-countable](../properties/second-countable.md)
[$T_0$](../properties/t0.md) spaces, and let $e:X\to X'$ be a
homeomorphism. Then there is $\beta<\omega_1$ such that for each cone
in $X$ of level at least $\beta$ there is a homeomorphism $F:Y\to Y'$ with
$$
q'(e(x))=F(q(x))
$$
for all $x$ in the cone. In particular $Y$ and $Y'$ are homeomorphic.

## Proof

Apply [factorization](souslin-colours-factor.md) to $q'e$ and
$qe^{-1}$. On cones of high enough level in $X$ and $X'$ respectively
this gives continuous maps $F:Y\to Y'$ and $G:Y'\to Y$ with $q'e=Fq$ and
$qe^{-1}=Gq'$. By the [theorem on
injections](souslin-marker-injections-on-cones.md), $e$ maps each
cone of sufficiently high level in $X$ into a single cone in $X'$ on
which such a $G$ exists. Then $G(F(q(x)))=q(x)$ throughout the cone in
$X$. Every colour occurs there, so $GF$ is the identity and $F$ is
injective.

The same conclusion for $e^{-1}$ shows that $G$ is injective on all
cones of sufficiently high level in $X'$. Repeat the argument with the
cone in $X'$ of at least this level. Now $GF$ is the identity and $G$ is
injective, so $GFG=G$ shows that $FG$ is the identity too. Thus $F$ is a
homeomorphism. There are cones of every level, so $Y$ and $Y'$ are
homeomorphic. $\blacksquare$

---
name: Continuous injections between trees with marker coordinates send high cones into cones
kind: general
concerns: {properties: [second-countable, connected]}
status: lean
lean: TopologyByExample.ProjectiveTree.Data.map_cones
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

Suppose $Y$ is [connected](../properties/connected.md) and
[second countable](../properties/second-countable.md), and let
$f:X\to X'$ be a continuous injection. For every $\alpha<\omega_1$ there
is $\beta<\omega_1$ such that $f$ maps each cone in $X$ of level at
least $\beta$ into some cone in $X'$ of level $\alpha$.

## Proof

Only countably many nodes of $T'$ have length at most $\alpha$. As $f$ is
injective, their preimages have bounded length. Hence for all nodes
$x$ above some level, $f(x)$ has length at least $\alpha$, and the
first $\alpha$ bits of its code are the letters of $f(x)$.

The map $X\to 2^\alpha$ given by these bits is continuous, and
$2^\alpha$ is second countable since $\alpha$ is countable. The space
$X$ satisfies the hypotheses of the [covering
theorem](souslin-colours-hereditarily-lindelof.md), as shown in the
[realization theorem](souslin-colours-realization.md). By
[factorization](souslin-colours-factor.md), on every cone of
sufficiently high level the map is induced by a continuous map
$Y\to 2^\alpha$. That map is constant, since $Y$ is connected and
$2^\alpha$ is totally disconnected. Above both bounds, all images of
points of one cone therefore extend the same node of length
$\alpha$. $\blacksquare$

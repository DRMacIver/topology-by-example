---
value: false
status: lean
lean: TopologyByExample.LadderTree.not_kLindelof
---
For each $\alpha<\omega_1$ choose an injection $e_\alpha\colon\alpha\to\mathbb N$. For $i\in\{0,1\}$, $\xi<\omega_1$ and
$m\in\mathbb N$ let $t^i_\xi(m)$ be the node that starts with $i$ and $\xi$ and continues with $m$ zeros. For
$\xi<\alpha<\omega_1$ and $m=e_\alpha(\xi)$ put
$$
Q(\alpha,\xi)=[t^1_\alpha(m)]\cup[t^0_\xi(m)].
$$
We show that the open sets $X\setminus Q(\alpha,\xi)$ form a $k$-cover without a countable $k$-subcover.

*A $k$-cover.* No $Q(\alpha,\xi)$ is empty. Let $K$ be compact. The infinite sequence that starts with $i$ and $\xi$ and
continues with zeros is not strictly increasing, so it is missing. Hence $K$ is
[disjoint from $[t^i_\xi(m)]$](index.md) for some $m$, and then for all larger $m$. For $i=0$ let $g(\xi)$ be the least
such $m$, and for $i=1$ let $h(\xi)$ be the least such $m$.

There is $k\in\mathbb N$ for which $\{\xi:g(\xi)=k\}$ is uncountable. Choose a countably infinite subset $A$ of it and
$\alpha<\omega_1$ above all its elements. As $e_\alpha$ is injective on $A$, there is $\xi\in A$ with
$e_\alpha(\xi)\ge\max\{k,h(\alpha)\}$. Then $K$ is disjoint from $Q(\alpha,\xi)$.

*No countable $k$-subcover.* Let $P$ be a countable set of pairs $(\alpha,\xi)$ with $\xi<\alpha<\omega_1$. We construct
a compact set that meets $Q(\alpha,\xi)$ for all $(\alpha,\xi)\in P$. Let $Z$ be the countable set of all ordinals
occurring in these pairs, and let $\nu\colon Z\to\mathbb N$ be injective. For each pair $(\alpha,\xi)\in P$ with
$m=e_\alpha(\xi)$ choose the node $t^0_\xi(m)$ if $\nu(\alpha)\le\nu(\xi)$, and the node $t^1_\alpha(m)$ otherwise. Let
$K$ consist of the chosen nodes and the two nodes $(0)$ and $(1)$ of length one.

For each $\xi\in Z$ there are only finitely many $\alpha\in Z$ with $\nu(\alpha)\le\nu(\xi)$. So for each $\xi$ only
finitely many nodes $t^0_\xi(m)$ are chosen. In the same way, for each $\alpha$ only finitely many nodes
$t^1_\alpha(m)$ are chosen. An open set containing $(0)$ and $(1)$ contains $[(i,\xi)]$ for $i\in\{0,1\}$ and all but
finitely many $\xi$. So it contains all but finitely many points of $K$, and $K$ is compact. It contains a point of
$Q(\alpha,\xi)$ for each $(\alpha,\xi)\in P$. $\blacksquare$

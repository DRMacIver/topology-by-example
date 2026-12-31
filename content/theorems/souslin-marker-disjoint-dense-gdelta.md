---
name: Disjoint dense Gδ sets on a tree with marker coordinates
kind: general
concerns: {properties: [weakly-volterra, omega-resolvable]}
status: lean
lean: TopologyByExample.ProjectiveTree.Data.dense_gdelta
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

Then $X$ contains a sequence of pairwise disjoint dense $G_\delta$ sets.

## Proof

Choose a countably infinite ordinal $\alpha$ and let
$r:X\to 2^\alpha$ restrict each code to the coordinates below
$\alpha$. Its range is countable. Indeed, only countably many nodes
have height at most $\alpha$, and a higher node has the same
restriction as its predecessor of height $\alpha$. For
$A\subseteq 2^\alpha$, the set $r^{-1}(A)$ is the inverse image of
the complement of the countable set $r(X)\setminus A$, so it is
$G_\delta$.

The restricted codes of the nodes of height $\alpha$ are dense in
$2^\alpha$. Indeed, given finitely many prescribed bits below
$\alpha$, some node has these bits as letters, and so do all its
extensions. Take an extension of height at least $\alpha$ and then
its initial segment of length $\alpha$. The space $2^\alpha$ is
second countable and $T_1$ without isolated points, so this dense set
contains [pairwise disjoint dense
sets](dense-subsets-crowded-second-countable-split.md) $L_n$ for
$n\in\mathbb N$.

The sets $r^{-1}(L_n)$ are pairwise disjoint. To see that each is
dense, take a nonempty open set given by finitely many bits and
an open set of colours. Some node $s$ of height $\alpha$ has
$r(s)\in L_n$ and has the prescribed bits below $\alpha$. Extend $s$
through the remaining prescribed coordinates in increasing order,
adding the required letters, and then to a node $z$ of an allowed
colour. The prescribed bits hold at $z$, and
$r(z)=r(s)\in L_n$. $\blacksquare$

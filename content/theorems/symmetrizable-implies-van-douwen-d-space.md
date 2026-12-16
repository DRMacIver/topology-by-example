---
name: 'Symmetrizable spaces are D-spaces'
kind: implication
hypotheses: [symmetrizable]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.VanDouwenDSpace.of_symmetrizable
---
## Statement

Every [symmetrizable](../properties/symmetrizable.md) space is a
[D-space](../properties/van-douwen-d-space.md) in the sense of van Douwen.

## Proof

Use decreasing symmetric balls $B_n(x)$ testing openness. Given a
neighbourhood assignment $N$, choose $m(x)$ with $B_{m(x)}(x)\subseteq N(x)$.
Well order the points by increasing $m$, breaking ties by a fixed well
order. Select a point exactly when the sets assigned to earlier
selections miss it. The sets assigned to the resulting set $D$ cover
the space.

We show every $A\subseteq D$ is closed. For $x\notin A$, let $y$ be the
first selection with $x\in N(y)$. Since singletons are closed, there is
some $k\ge m(y)$ with
$$B_k(x)\subseteq N(y)\setminus(A\cap\{y\}).$$
An earlier selection $z$ in this ball would give
$x\in B_k(z)\subseteq B_{m(z)}(z)\subseteq N(z)$ by symmetry and
$m(z)\le m(y)$, contradicting the choice of $y$. Every later selection
lies outside $N(y)$. Thus $B_k(x)$ misses $A$, which proves the
complement open by the ball test. In particular $D$ is closed discrete. $\blacksquare$

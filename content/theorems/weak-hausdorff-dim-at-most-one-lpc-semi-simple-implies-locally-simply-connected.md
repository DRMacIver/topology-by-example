---
name: Local simple connectivity in weak Hausdorff spaces of dimension at most one
kind: implication
hypotheses: [weak-hausdorff, dim-at-most-one, locally-path-connected, semilocally-simply-connected]
conclusion: locally-simply-connected
status: lean
lean: TopologyByExample.LocalSimpleNonNormal.of_weakHausdorff_dimOne
---
## Statement

Every [weak Hausdorff](../properties/weak-hausdorff.md),
[locally path connected](../properties/locally-path-connected.md),
[semilocally simply connected](../properties/semilocally-simply-connected.md)
space of [covering dimension at most one](../properties/dim-at-most-one.md) is
[locally simply connected](../properties/locally-simply-connected.md).

## Proof

Fix a point $x \in X$. By local path connectedness and semilocal simple
connectivity, there is an open neighbourhood $U$ of $x$ in which any two paths
sharing endpoints are homotopic in $X$.

We claim that $U$ contains no injective continuous image of $S^1$. Suppose
$e \colon S^1 \to X$ is continuous and injective with image in $U$. For every
loop $p$ in $S^1$ based at $z$, the composed loop $e \circ p$ is nullhomotopic
in $X$ via some path homotopy $H \colon [0,1]^2 \to X$. The map
$e \sqcup H \colon S^1 \sqcup [0,1]^2 \to X$ has a closed, compact Hausdorff
image $K \subseteq X$ of covering dimension at most one, because $X$ is weak
Hausdorff of dimension at most one. Since $K$ is compact Hausdorff, it is
normal, so the embedded circle $e(S^1) \subseteq K$ is a retract of $K$.
Composing the homotopy $H$ in $K$ with this retraction contracts $p$ in $S^1$,
contradicting the non-simple connectivity of $S^1$.

Given any neighbourhood $W$ of $x$, pick an open set $S \subseteq W \cap U$
containing $x$, and let $V$ be the path component of $x$ in $S$. Then $V$ is
an open path-connected neighbourhood of $x$ inside $W$. Every loop $\gamma$ in
$V$ has compact Hausdorff image of dimension at most one inside $V \subseteq U$,
which contains no simple closed curve, so $\gamma$ contracts within its own
image and hence inside $V$. Thus $V$ is simply connected. $\blacksquare$

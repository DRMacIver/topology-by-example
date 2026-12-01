---
name: Connected open intervals in refinements of the Euclidean topology
kind: general
concerns: {properties: [connected, biconnected]}
status: lean
lean: TopologyByExample.RealExtension.DenseTrace.isPreconnected_preimage_of_isOpen
---
## Statement

Let $e:X\to\mathbb R$ be a continuous bijection and $D$ a dense subset of
$\mathbb R$. Suppose every neighbourhood of each $x\in X$ contains
$e^{-1}(D\cap W)$ for some Euclidean neighbourhood $W$ of $e(x)$. Then
$e^{-1}(V)$ is connected whenever $V$ is a connected Euclidean open set.

## Proof

Use $e$ to identify the underlying sets. Every nonempty open set of $X$ meets
$D$, by the neighbourhood hypothesis and Euclidean density. If $O$ is open in
$X$, its closure in $X$ equals its Euclidean closure. Indeed, take a point $x$
in its Euclidean closure and a neighbourhood $N$ in $X$ of that point.
Choose a Euclidean open neighbourhood $W$ of $x$ such that $D\cap W\subseteq N$.
Then $O\cap W$ is nonempty and open in $X$, so it meets $D$. Thus $O$ meets $N$.
The reverse closure inclusion follows from continuity of $e$.

Since $V$ is open in both topologies, every relatively open set of $V$ in
the finer topology is open in $X$. Its two relative closures in $V$ therefore
coincide, by intersecting its two closures with $V$. A separation in the finer
topology on $V$ would be a partition into two nonempty relatively open sets.
Each is relatively closed as well, so the equality of closures makes both
relatively closed in the Euclidean topology. This contradicts connectedness
of $V$. $\blacksquare$

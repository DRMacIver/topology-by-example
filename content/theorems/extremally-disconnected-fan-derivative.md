---
name: Sets of nonisolated points are closed in extremally disconnected Hausdorff spaces of countable fan tightness
kind: general
concerns: {properties: [extremally-disconnected, t2, countable-fan-tightness, scattered]}
status: lean
lean: TopologyByExample.ExtremalFan.closed
---
## Statement

In an [extremally disconnected](../properties/extremally-disconnected.md)
space with the [Hausdorff property](../properties/t2.md)
and [countable fan tightness](../properties/countable-fan-tightness.md),
every set of nonisolated points is closed. In particular the nonisolated
points form a closed discrete subspace.

## Proof

Let $x\in\overline A\setminus A$. Fan tightness gives countable
tightness by repeating the same set in each row. Choose countable
$B\subseteq A$ with $x\in\overline B$. For each $b\in B$ take an open
neighbourhood of $b$ whose closure misses $x$, using Hausdorffness.
These closures are clopen. Enumerate them and subtract earlier ones
to get disjoint clopen sets $V_i$ covering $B$ and missing $x$.

Apply fan tightness to $B\setminus\bigcup_{i<n}V_i$. These sets still
have $x$ in their closures. The union $F$ of the finite selections
has $x$ in its closure and meets each $V_i$ finitely, since only the
first $i+1$ selections can contribute to that piece.

Suppose every point of $A$ is nonisolated. Every open neighbourhood
of $x$ meets $F$ at some $y\in V_i$. Its intersection with $V_i$
cannot be finite since $y$ is nonisolated in a Hausdorff space.
It therefore meets $C=(\bigcup_i V_i)\setminus F$. Apply the same
selection to $C$ to obtain $G\subseteq C$ meeting each $V_i$ finitely
and having $x$ in its closure.

Separate the two finite traces of $F$ and $G$ in each $V_i$ by
disjoint open subsets of $V_i$. Taking unions gives disjoint open neighbourhoods
of $F$ and $G$. Their closures both contain $x$, contrary to
extremal disconnectedness. $\blacksquare$

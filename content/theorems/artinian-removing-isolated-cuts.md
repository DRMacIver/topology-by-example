---
name: Removing isolated cut points by extending the minimal points
kind: general
concerns:
  properties: [artinian, t0, connected, finite, has-cut-point, has-closed-point,
    has-isolated-point, normal, completely-normal, pseudonormal,
    collectionwise-hausdorff, ultraconnected, extremally-disconnected, dim-at-most-one,
    homeomorphism-fixed-point-property, nontrivial-point-stabilizers]
status: lean
lean: TopologyByExample.MinChains.suppression
---
## Statement

Let $X$ be an infinite connected [Artinian](../properties/artinian.md)
[T₀](../properties/t0.md) space. Give each minimal point a chain of
$k+1$ new predecessors, as in the
[initial chain construction](artinian-minimal-chains.md), for any $k\ge0$.
The extension $E$ has a [cut point](../properties/has-cut-point.md)
if and only if $X$ has a **closed** cut point.

The space $E$ is Artinian and T₀, has cardinality $|X|$, and has
initial chains of length $k+2$ as in that construction. It agrees
with $X$ on the [chain attachment invariants](artinian-chain-attachment-invariants.md),
covering dimension, ultraconnectedness, complete normality, normality,
pseudonormality, collectionwise Hausdorffness, extremal disconnectedness,
the existence of closed points and the existence of nonempty countable
closed sets.

If $X$ has no closed points, then $E$ has no cut points and every point
of $E$ is [controlled](commuting-marked-indiscrete-fibres.md).
In particular, this gives versions of the
[unbounded branch construction](artinian-branches.md)
without cut points.

## Proof

Write $x\le y$ for $y\in\overline{\{x\}}$. As in the
[initial chain construction](artinian-minimal-chains.md), the
isolated points of $X$ are precisely its finitely many minimal
points. All homeomorphisms of $E$ preserve $X$ by counting
predecessors, and a point of an added chain moves with its mark.
These facts give the shared invariants and the control assertion
since, in the absence of closed points, every point projects to
one that is neither isolated nor closed in $E$.

Let $p:E\to X$ collapse each chain to its mark. Each point $x$
satisfies $x\le p(x)$. The argument for
[chains below closed points](artinian-chains-below-all-closed-points.md)
therefore applies to dimension, normality, pseudonormality and
collectionwise Hausdorffness. [Complete normality](artinian-predecessor-chains-complete-normality.md)
is preserved too. The old space is closed and met by every nonempty
closed subset. An upper bound for $p(x),p(y)$ is also one for $x,y$.
This proves the closed set and ultraconnectedness tests.

The projection is continuous and open, since the image of an open
set is its open trace on $X$ together with some isolated points.
Each fibre has a least point. Thus for every open $U\subseteq E$,
$p^{-1}(p(U))\subseteq\overline U$, as a fibre meeting $U$ has
its least point in $U$. Consequently
$$
 \overline U = p^{-1}(\overline{p(U)}).
$$
This gives extremal disconnectedness in $E$ if it holds in $X$.
For the converse apply the formula to $U=p^{-1}(V)$ for an open
$V\subseteq X$ and take the trace on $X$.

Removing any new point leaves $X$ connected and every remaining
point linked to $X$ by specialisation. No old point is isolated
in $E$. Since [a cut point is open or closed](cut-point-space-open-or-closed.md),
the only candidates are old closed points. Such a point $x$ was
not isolated in $X$ by connectedness, so its fibre is a singleton.
The projection thus maps the complement of $x$ in $E$ onto its
complement in $X$. Conversely, if the latter is connected then
so is the former, since all remaining points are linked to their
projections. $\blacksquare$

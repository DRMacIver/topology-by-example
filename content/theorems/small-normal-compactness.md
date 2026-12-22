---
name: Compactness in small separable normal spaces and the tower number
kind: general
status: lean
lean: TopologyByExample.smallNormalCompactness_iff
concerns:
  properties: [separable, first-countable, locally-compact, normal, t2, countably-compact, compact]
---
## Statement

Every [separable](../properties/separable.md) [first countable](../properties/first-countable.md) [locally compact](../properties/locally-compact.md) [normal](../properties/normal.md) [Hausdorff](../properties/t2.md) space of size at most $\aleph_1$ that is [countably compact](../properties/countably-compact.md) is [compact](../properties/compact.md) if and only if the [tower number](../axioms/tower-number-aleph-one.md) exceeds $\aleph_1$.

## Proof

*When $\mathfrak t>\aleph_1$.* By [Rothberger’s theorem](pseudo-intersection-and-tower-at-aleph-one.md), the [pseudo-intersection number](../axioms/pseudo-intersection-number-continuum.md) $\mathfrak p$ also exceeds $\aleph_1$. We prove the more general assertion that every separable [regular](../properties/regular.md) countably compact space $X$ of size less than $\mathfrak p$ is compact. Normal Hausdorff spaces are regular by separating a point from a disjoint closed set.

Suppose an open cover has no finite subcover. For each $x\in X$ choose a closed neighbourhood $V_x$ contained in a member of the cover. Enumerate a countable dense set as $(d_n)$, repeating every point infinitely often. For any finite $J\subseteq X$ the complement of $\bigcup_{x\in J}V_x$ is nonempty and open. Thus the sets
$$
A_x=\{n:d_n\notin V_x\}\qquad(x\in X)
$$
have the strong finite intersection property. Take an infinite pseudo-intersection. The corresponding subsequence is eventually outside each $V_x$, leaving it no cluster point. This contradicts countable compactness.

*When $\mathfrak t=\aleph_1$.* The [initial part of the Franklin–Rajagopalan space](../spaces/franklin-rajagopalan-initial/index.md) consists of a countable dense set and $\omega_1$ further points. It is first countable, normal and Hausdorff. Its [compact neighbourhoods](../spaces/franklin-rajagopalan-initial/weakly-locally-compact.md) give [local compactness by regularity](regular-weakly-locally-compact-implies-locally-compact.md). Under this hypothesis it is [countably compact](../spaces/franklin-rajagopalan-initial/countably-compact.md), and it is [not Lindelöf](../spaces/franklin-rajagopalan-initial/lindelof.md), hence noncompact. This exhausts the possibilities since [the tower number is uncountable](tower-number-uncountable.md). $\blacksquare$

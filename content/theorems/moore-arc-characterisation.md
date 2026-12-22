---
name: Moore's cut-point characterisation of the unit interval
kind: general
status: lean
lean: TopologyByExample.Characterisations.nonempty_homeomorph_unitInterval_of_compact_connected_separable_t2_atMostTwoNonCutPoints
concerns:
  properties: [compact, connected, separable, t2, linearly-orderable, has-cut-point]
  spaces: [unit-interval]
---
## Statement

Every nontrivial [compact](../properties/compact.md), [connected](../properties/connected.md), [separable](../properties/separable.md), [Hausdorff](../properties/t2.md) space having at most two non-cut points is homeomorphic to the [unit interval](../spaces/unit-interval/index.md).

## Proof

By Whyburn's non-cut point theorem (proved via Zorn's lemma on nested complementary open sides of cut points in a compact connected Hausdorff space), any nontrivial compact connected Hausdorff space $X$ has at least two distinct non-cut points $a \neq b$; since $X$ has at most two, every point $x \notin \{a, b\}$ is a cut point of $X$. For each $x \notin \{a, b\}$, writing $X \setminus \{x\} = L(x) \sqcup R(x)$ with $L(x), R(x)$ disjoint nonempty open sets, each side contains a non-cut point of $X$, so one side contains $a$ and the other contains $b$; setting $L(a) = \emptyset$, $R(a) = X \setminus \{a\}$, $L(b) = X \setminus \{b\}$, and $R(b) = \emptyset$, connectedness forces the rays $L(x)$ and $R(x)$ to nest and satisfy $x \in L(y) \iff y \in R(x)$. Defining $x < y$ by $x \in L(y)$ gives a linear order on $X$ whose open rays $L(y)$ and $R(x)$ are open in $X$. Because the identity map from the compact space $X$ to the Hausdorff order topology is a continuous bijection, the two topologies coincide, so $X$ is linearly orderable. Applying the [characterisation of nontrivial compact connected separable linearly orderable spaces](compact-connected-separable-lots-nontrivial-characterisation.md) yields $X \cong [0, 1]$. $\blacksquare$

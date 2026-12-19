---
name: "Sharp amalgam bouquet over the deleted rational Bernstein–Niemytzki corkscrew"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.LiphamAmalgam.AmalgamRatCorkscrew.nontrivial
    lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.LiphamAmalgam.AmalgamRatCorkscrew.nontrivial"
  - {condition: nontrivial, status: lean, lean: TopologyByExample.LiphamAmalgam.AmalgamRatCorkscrew.nontrivial}
lean:
  type: TopologyByExample.LiphamAmalgam.AmalgamRatCorkscrew
  module: TopologyByExample.Spaces.LiphamSeparationWitnesses
forms:
  subject: "the sharp amalgam bouquet over the deleted rational Bernstein–Niemytzki corkscrew"
---
## Definition

Let $Y$ be the [Cantor tree metric amalgam](../cantor-tree-metric-amalgam/index.md), a
[completely metrizable](../cantor-tree-metric-amalgam/completely-metrizable.md) space, and let $K$ be its countable core, a
closed discrete subset of $Y$. Fix a point $y_0 \in Y \setminus K$ and call the points of
$P = K \cup \{y_0\}$ the *ports*. Every set of ports is closed in $Y$.

Let $B$ be the [deleted rational Bernstein–Niemytzki corkscrew](../deleted-rational-bernstein-niemytzki-corkscrew/index.md). Take one copy of $Y$ for each $b \in B$. In the copy indexed by $b$, identify
$y_0$ with the point $b$ of $B$; identify the points of all the copies that correspond to the same
$k \in K$ with a single point, again called $k$. The resulting set is
$$X = B \sqcup K \sqcup \bigl(B \times (Y \setminus P)\bigr),$$
and $\iota_b \colon Y \to X$ denotes the map of the copy indexed by $b$, so $\iota_b(y_0) = b$,
$\iota_b(k) = k$ for $k \in K$, and $\iota_b(y) = (b, y)$ otherwise. A set $W \subseteq X$ is open if

- $\iota_b^{-1}(W)$ is open in $Y$ for every $b \in B$;
- for every $b \in B \cap W$ there are an open $U \ni y_0$ in $Y$ and an open $V \ni b$ in $B$ with
  $\iota_d(U) \subseteq W$ for all $d \in V$;
- for every $k \in K \cap W$ there is an open $U \ni k$ in $Y$ with $\iota_d(U) \subseteq W$ for all
  $d \in B$.

There is a continuous *projection* $\pi \colon X \to Y$ with $\pi(\iota_b(y)) = y$; it sends all of
$B$ to $y_0$. If $U$ is open in $Y$ with $U \cap P = \{y_0\}$ and $V$ is open in $B$, the *collar*
$C(U, V) = \bigcup_{d \in V} \iota_d(U)$ is open in $X$, and the collars are a neighbourhood base at
the points of $B$. If $U \cap P = \{k\}$ with $k \in K$, then
$\pi^{-1}(U) = \bigcup_{d \in B} \iota_d(U)$, and these sets are a neighbourhood base at $k$. Finally
$B$ is a closed subspace of $X$, and each $\iota_b(Y \setminus P)$ is open in $X$ and homeomorphic to
$Y \setminus P$.

## Description

The space is [biconnected](biconnected.md), with [no dispersion point](has-dispersion-point.md) but a
[countable dispersion set](has-countable-dispersion-set.md), the set $K$ of shared ports. It is
[Hausdorff](t2.md), [first countable](first-countable.md) and [a Baire space](baire.md), but
[not separable](separable.md), [not Lindelöf](lindelof.md) and
[not locally connected](locally-connected.md); it is
[countable dense homogeneous](countable-dense-homogeneous.md) only because it has no countable dense
subset. It is [regular](regular.md) but [not completely regular](completely-regular.md), as the corkscrew is not, and it is [not homogeneous](homogeneous.md).

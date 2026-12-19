---
name: "Amalgam port bouquet over the discrete natural numbers"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.LiphamPort.PortNaturals.nontrivial
    lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.LiphamPort.PortNaturals.nontrivial"
  - {condition: nontrivial, status: lean, lean: TopologyByExample.LiphamPort.PortNaturals.nontrivial}
lean:
  type: TopologyByExample.LiphamPort.PortNaturals
  module: TopologyByExample.Spaces.LiphamPortWitnesses
forms:
  subject: "the amalgam port bouquet over the discrete natural numbers"
---
## Definition

Let $Y$ be the [Cantor tree metric amalgam](../cantor-tree-metric-amalgam/index.md), and let $K$ be
its countable core, a closed discrete subset of $Y$. Fix a point $y_0 \in Y \setminus K$ and call the
points of $P = K \cup \{y_0\}$ the *ports*. Every set of ports is closed in $Y$.

Let $B$ be the [discrete space of natural numbers](../discrete-naturals/index.md) $\mathbb{N}$. Take one copy of $Y$ for each $b \in B$. In the copy indexed by $b$,
identify $y_0$ with the point $b$ of $B$; identify the points of all the copies that correspond to the
same $k \in K$ with a single point, again called $k$. The resulting set is
$$X = B \sqcup K \sqcup \bigl(B \times (Y \setminus P)\bigr),$$
and $\iota_b \colon Y \to X$ denotes the map of the copy indexed by $b$, so $\iota_b(y_0) = b$,
$\iota_b(k) = k$ for $k \in K$, and $\iota_b(y) = (b, y)$ otherwise. A set $U \subseteq X$ is open if
$U \cap B$ is open in $B$ and $\iota_b^{-1}(U)$ is open in $Y$ for every $b$.

Thus $B$ is a closed subspace of $X$, the set $K$ of *shared ports* is discrete, and each
$\iota_b(Y \setminus P)$ is open in $X$ and homeomorphic to $Y \setminus P$. There is a continuous
*projection* $\pi \colon X \to Y$ with $\pi(\iota_b(y)) = y$; it sends all of $B$ to $y_0$.

## Description

The space is [biconnected](biconnected.md), with
[no dispersion point](has-dispersion-point.md) but a [countable dispersion set](has-countable-dispersion-set.md),
namely the shared ports. It is [a Baire space](baire.md) that is [not separable](separable.md),
[not Lindelöf](lindelof.md), [not first countable](first-countable.md),
[not locally connected](locally-connected.md) and [not homogeneous](homogeneous.md); it is
[countable dense homogeneous](countable-dense-homogeneous.md) only because it has no countable dense
subset. It is [perfectly normal](perfectly-normal.md), [normal](normal.md) and [paracompact](paracompact.md).

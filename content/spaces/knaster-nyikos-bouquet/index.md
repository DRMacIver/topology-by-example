---
name: Knaster–Kuratowski bouquet over Nyikos’s diamond Dowker space
aliases: []
construction: base
requires: [diamond]
conditions:
- condition: nonempty
  status: lean
  lean: instance
- condition: nontrivial
  status: lean
  lean: instance
lean:
  type: TopologyByExample.KnasterNyikosBouquet required_pos_diamond
  module: TopologyByExample.Spaces.KnasterNyikosBouquet
forms:
  subject: the Knaster–Kuratowski bouquet over Nyikos’s diamond Dowker space
references:
- source: nyikos-1999-dowker
  locator: Section 1, pp. 264–271
  note: source for the index space; the Knaster–Kuratowski bouquet is an additional construction
---
## Definition

Assume [the diamond principle](../../axioms/diamond.md). Let $K$ be the [Knaster–Kuratowski fan](../knaster-kuratowski-fan/index.md) with its Euclidean metric $d$, apex $p = (\tfrac12, \tfrac12)$, and a fixed foot point $b_0 = (c_0, 0) \in K \setminus \{p\}$ over an endpoint $c_0$ of a deleted interval of the Cantor set, at distance $d_0 = d(b_0, p) > 0$ from $p$. Set $K^{\circ} = K \setminus \{p, b_0\}$, and let $D$ be [Nyikos’s diamond Dowker space](../nyikos-diamond-dowker/index.md).

The underlying set of the **Knaster–Kuratowski bouquet over Nyikos’s diamond Dowker space** is
$$
B(D) = \{a\} \sqcup D \sqcup (D \times K^{\circ}).
$$
Write $a$ for the *apex*, $\beta(x)$ for the point $x \in D$, and $\pi(x, z)$ for the *petal point* $(x, z) \in D \times K^{\circ}$.

A subset $U \subseteq B(D)$ is open if and only if it satisfies three conditions:

1. if $a \in U$, then there exists $r > 0$ such that $\pi(x, z) \in U$ for every $x \in D$ and every $z \in K^{\circ}$ with $d(z, p) < r$;
2. for every $x \in D$ with $\beta(x) \in U$, there exist an open neighbourhood $V \subseteq D$ of $x$ and $\varepsilon > 0$ such that $\beta(y) \in U$ for all $y \in V$, and $\pi(y, z) \in U$ for all $y \in V$ and all $z \in K^{\circ}$ with $d(z, b_0) < \varepsilon$;
3. for every $x \in D$, the fibre trace $\{z \in K^{\circ} : \pi(x, z) \in U\}$ is open in $K^{\circ}$.

These conditions define a topology on $B(D)$: the empty set and $B(D)$ satisfy them immediately, arbitrary unions inherit each condition from a member containing the given point, and finite intersections satisfy conditions (1)–(3) by taking minima of radii, intersecting neighbourhoods in $D$, and intersecting fibre traces in $K^{\circ}$.

For $r > 0$, the *apex ball* $A(r) = \{a\} \cup \{\pi(x, z) : x \in D,\; d(z, p) < r\}$ is open in $B(D)$. For an open set $V \subseteq D$ and $\varepsilon > 0$, the *collar* $N(V, \varepsilon) = \{\beta(x) : x \in V\} \cup \{\pi(x, z) : x \in V,\; d(z, b_0) < \varepsilon\}$ and the *strip* $S(V) = \{\beta(x) : x \in V\} \cup \{\pi(x, z) : x \in V,\; z \in K^{\circ}\}$ are open in $B(D)$. Because $\beta^{-1}(N(V, \varepsilon)) = V$, $\beta^{-1}(U)$ is open for every open $U \subseteq B(D)$, and $B(D) \setminus \beta(D)$ is open, the map $\beta : D \to B(D)$ is a closed embedding. Likewise, for each $x \in D$, the map $z \mapsto \pi(x, z)$ is an open embedding of $K^{\circ}$ into $B(D)$.

## Description

Under [the diamond principle](../../axioms/diamond.md), the Knaster–Kuratowski bouquet over Nyikos’s diamond Dowker space is [Hausdorff](t2.md), [completely normal](completely-normal.md), and [has a dispersion point](has-dispersion-point.md) at the apex $a$. It is therefore connected, biconnected (since [a dispersion point implies biconnectedness](../../theorems/dispersion-point-implies-biconnected.md)), totally path disconnected (since [T₁ spaces with a dispersion point are totally path disconnected](../../theorems/t1-dispersion-point-implies-totally-path-disconnected.md)), not locally connected (since [locally connected Hausdorff biconnected spaces have at most one point](../../theorems/biconnected-t2-locally-connected-implies-subsingleton.md)), and not strongly connected (since [strongly connected functionally Hausdorff spaces have at most one point](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md)). Because Nyikos’s diamond Dowker space embeds as the closed subspace $\beta(D)$, the bouquet is [not countably metacompact](countably-metacompact.md), hence not perfectly normal (since [perfectly normal spaces are countably paracompact](../../theorems/perfectly-normal-implies-countably-paracompact.md) and [countably paracompact spaces are countably metacompact](../../theorems/countably-paracompact-implies-countably-metacompact.md)).

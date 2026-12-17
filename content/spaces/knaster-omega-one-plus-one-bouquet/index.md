---
name: 'Knaster–Kuratowski bouquet over $[0, \omega_1]$'
aliases: []
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.KnasterOmegaOnePlusOneBouquet.nonempty
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.KnasterOmegaOnePlusOneBouquet.nontrivial
lean:
  type: TopologyByExample.KnasterOmegaOnePlusOneBouquet
  module: TopologyByExample.Spaces.HausdorffNormalCompactParacompactSpaces
forms:
  subject: 'the Knaster–Kuratowski bouquet over $[0, \omega_1]$'
references:
  - source: steen-seebach-2e
    locator: Example 43
    note: source for the index space; the Knaster–Kuratowski bouquet is an additional construction
---
## Definition

Let $K$ be the [Knaster–Kuratowski fan](../knaster-kuratowski-fan/index.md) with its Euclidean metric $d$, apex $p = (\tfrac12, \tfrac12)$, and a fixed foot point $b_0 = (c_0, 0) \in K \setminus \{p\}$ over an endpoint $c_0$ of a deleted interval of the Cantor set, at distance $d_0 = d(b_0, p) > 0$ from $p$. Set $K^{\circ} = K \setminus \{p, b_0\}$, and let $D = [0, \omega_1]$ be [the closed ordinal space $[0, \omega_1]$](../omega-one-plus-one/index.md).

The **Knaster–Kuratowski bouquet over $[0, \omega_1]$** is the disjoint union
$$
B(D) = \{a\} \sqcup \{\beta(x) : x \in D\} \sqcup \{\pi(x, z) : x \in D,\; z \in K^{\circ}\},
$$
in which a subset $U \subseteq B(D)$ is open if and only if:
1. if $a \in U$, there exists $r > 0$ such that $\pi(x, z) \in U$ whenever $x \in D$ and $d(z, p) < r$;
2. if $\beta(x) \in U$, there exist an open neighbourhood $V \subseteq D$ of $x$ and $\varepsilon > 0$ such that $\beta(y) \in U$ for all $y \in V$ and $\pi(y, z) \in U$ whenever $y \in V$ and $d(z, b_0) < \varepsilon$;
3. for every $x \in D$, the set $\{z \in K^{\circ} : \pi(x, z) \in U\}$ is open in $K^{\circ}$.

This defines a topology: the empty set and $B(D)$ satisfy (1)–(3); arbitrary unions preserve (1)–(3); and finite intersections preserve (1)–(3) by taking minima of radii and intersections of open sets in $D$ and $K^{\circ}$.

For $r > 0$, the *apex ball* $A(r) = \{a\} \cup \{\pi(x, z) : x \in D,\; d(z, p) < r\}$ is open in $B(D)$. For an open set $V \subseteq D$ and $\varepsilon > 0$, the *collar* $N(V, \varepsilon) = \{\beta(x) : x \in V\} \cup \{\pi(x, z) : x \in V,\; d(z, b_0) < \varepsilon\}$ is open in $B(D)$. The map $\beta : D \to B(D)$ is a closed embedding, and for each $x \in D$ the map $z \mapsto \pi(x, z)$ is an open embedding of $K^{\circ}$ into $B(D)$.

## Description

The Knaster–Kuratowski bouquet over $[0, \omega_1]$ is [Hausdorff](t2.md), [completely normal](completely-normal.md), [paracompact](paracompact.md), and [has a dispersion point](has-dispersion-point.md) at $a$, while it is [not perfectly normal](perfectly-normal.md). Because it is paracompact, it is countably metacompact; because it has a dispersion point, it is connected, [biconnected](../../theorems/dispersion-point-implies-biconnected.md), and [totally path disconnected](../../theorems/t1-dispersion-point-implies-totally-path-disconnected.md). Being Hausdorff, biconnected, and nontrivial, it is not compact (since [compact Hausdorff biconnected spaces have at most one point](../../theorems/compact-t2-biconnected-implies-subsingleton.md)), not locally connected (since [locally connected Hausdorff biconnected spaces have at most one point](../../theorems/biconnected-t2-locally-connected-implies-subsingleton.md)), and not strongly connected (since [strongly connected functionally Hausdorff spaces have at most one point](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md)). Because it is not perfectly normal, it is not metrizable (since [metrizable spaces are perfectly normal](../../theorems/metrizable-implies-perfectly-normal.md)).

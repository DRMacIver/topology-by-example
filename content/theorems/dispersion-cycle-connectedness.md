---
name: Connectedness and dispersion in a dispersion cycle
kind: transfer
operator: dispersion-cycle
clauses:
  - [~arg1.completely-metrizable, ~arg1.has-dispersion-point, arg1.subsingleton, result.has-cut-point]
  - [~arg1.completely-metrizable, ~arg1.has-dispersion-point, ~result.biconnected, arg1.subsingleton]
  - [~arg1.completely-metrizable, ~arg1.has-dispersion-point, arg1.subsingleton, result.has-countable-dispersion-set]
  - [~arg1.completely-metrizable, ~arg1.has-dispersion-point, arg1.subsingleton, result.punctiform]
status: lean
lean: TopologyByExample.DispersionCycle.cut
lean_proof: >-
  ⟨fun hc hd ↦ by
    let := hc
    let := hd
    exact or_iff_not_imp_left.mpr (fun hn ↦ TopologyByExample.DispersionCycle.cut hn),
  fun hc hd h0 ↦ by
    let := hc
    let := hd
    let := h0
    exact Classical.byContradiction (fun hn ↦ TopologyByExample.DispersionCycle.not_biconnected hn h0),
  fun hc hd ↦ by
    let := hc
    let := hd
    exact or_iff_not_imp_left.mpr (fun hn ↦ TopologyByExample.DispersionCycle.countableDispersion hn),
  fun hc hd ↦ by
    let := hc
    let := hd
    exact or_iff_not_imp_left.mpr (fun hn ↦ TopologyByExample.DispersionCycle.punctiform hn)⟩
---
## Statement

Let $X$ be a nondegenerate completely metrizable space with a
[dispersion point](../properties/has-dispersion-point.md) $p$.
The [dispersion cycle](../operators/dispersion-cycle.md) has a
[cut point](../properties/has-cut-point.md) and a
[countable dispersion set](../properties/has-countable-dispersion-set.md).
It is [punctiform](../properties/punctiform.md) and fails to be
[biconnected](../properties/biconnected.md).

## Proof

The three connected copies meet at the triple junction. Removing
that junction separates the third copy from the rest. The sets
$T$ and $(L\cup R)\setminus\{L(a)\}$ are disjoint and connected. Indeed, deleting a point other than $p$ leaves
$X$ [connected](dispersion-double-connectedness.md), and $L$ and
$R$ still meet at the other junction. This partition into two
nondegenerate connected sets rules out biconnectedness.

Remove the three copies of $p$ and both junctions. The remainder is
a disjoint topological sum of three totally disconnected spaces.

In a Hausdorff space with a finite dispersion set $D$, let $K$ be
compact and connected. If $K$ meets the complement of $D$, then
$K\setminus D$ is a nonempty locally compact totally disconnected
Hausdorff space. It contains a nonempty compact open subset. This is
clopen in $K$ and must be all of $K$, so $K$ is a singleton.
If $K\subseteq D$, finiteness already gives at most one point.

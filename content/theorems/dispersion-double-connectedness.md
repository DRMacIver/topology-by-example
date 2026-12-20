---
name: Cut points and dispersion in a double
kind: transfer
operator: dispersion-double
clauses:
  - [~arg1.t1, ~arg1.has-dispersion-point, arg1.subsingleton, result.has-cut-point]
  - [~arg1.t1, ~arg1.has-dispersion-point, ~result.biconnected, arg1.subsingleton]
  - [~arg1.t1, ~arg1.has-dispersion-point, ~arg1.has-countable-dispersion-set, arg1.subsingleton, result.has-countable-dispersion-set]
  - [~arg1.t1, ~arg1.has-dispersion-point, ~arg1.punctiform, arg1.subsingleton, result.punctiform]
status: lean
lean: TopologyByExample.DispersionDouble.cut
lean_proof: >-
  ⟨fun hT hD ↦ by
    let := hT
    let := hD
    exact or_iff_not_imp_left.mpr (fun hn ↦ TopologyByExample.DispersionDouble.cut hn),
  fun hT hD h0 ↦ by
    let := hT
    let := hD
    let := h0
    exact Classical.byContradiction (fun hn ↦ TopologyByExample.DispersionDouble.not_biconnected hn h0),
  fun hT hD h0 ↦ by
    let := hT
    let := hD
    let := h0
    exact or_iff_not_imp_left.mpr (fun hn ↦ TopologyByExample.DispersionDouble.countableDispersion hn),
  fun hT hD h0 ↦ by
    let := hT
    let := hD
    let := h0
    exact or_iff_not_imp_left.mpr (fun hn ↦ TopologyByExample.DispersionDouble.punctiform hn)⟩
---
## Statement

Let $X$ be a nondegenerate [$T_1$ space](../properties/t1.md) with a
[dispersion point](../properties/has-dispersion-point.md) $p$.
The [double](../operators/dispersion-double.md) has a cut point and a
countable dispersion set, but is not biconnected. It is
[punctiform](../properties/punctiform.md) if $X$ is.

## Proof

Removing $x\ne p$ from $X$ leaves it connected. Indeed, in a separation
of $X\setminus\{x\}$ either part together with $x$ is connected. A
separation of this enlarged part would give a nonempty clopen subset
of $X$ missing $x$. Both enlarged parts would thus be nondegenerate
connected sets and would have to contain $p$, an impossibility.

The two copies of $X$ meet at the gluing point $g$, and deleting it
separates them. The first copy without $g$ and the whole second copy
partition the double into nondegenerate connected sets. Deleting $g$
and both copies of $p$ leaves a disjoint topological sum of two
totally disconnected subspaces.

There is a retraction onto either copy collapsing the other to $g$.
If $X$ is punctiform, each retraction maps any compact connected
subset to at most one point. Together the retractions distinguish
points, proving punctiformity of the double.

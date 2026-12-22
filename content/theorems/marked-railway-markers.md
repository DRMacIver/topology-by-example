---
name: Quasi-components and rigidity of the marked railway tree
kind: transfer
operator: marked-railway
clauses:
  - [~arg1.completely-metrizable, ~arg1.separable, ~arg1.totally-separated, arg1.finite, result.totally-disconnected]
  - [~arg1.completely-metrizable, ~arg1.separable, ~arg1.totally-separated, arg1.finite, result.rigid]
  - [~arg1.completely-metrizable, ~arg1.separable, ~arg1.totally-separated, arg1.finite, result.nowhere-locally-compact]
  - [~arg1.completely-metrizable, ~arg1.separable, ~arg1.totally-separated, ~result.totally-separated, arg1.finite]
status: lean
lean: TopologyByExample.MarkedRailway.totallyDisconnected
lean_proof: >-
  ⟨fun hc hs h0 ↦ by
    let := hc
    let := hs
    let := h0
    exact or_iff_not_imp_left.mpr (fun hn ↦ TopologyByExample.MarkedRailway.totallyDisconnected hn),
  fun hc hs h0 ↦ by
    let := hc
    let := hs
    let := h0
    exact or_iff_not_imp_left.mpr (fun hn ↦ TopologyByExample.MarkedRailway.rigid hn),
  fun hc hs h0 ↦ by
    let := hc
    let := hs
    let := h0
    exact or_iff_not_imp_left.mpr (fun hn ↦ TopologyByExample.MarkedRailway.nowhereLocallyCompact hn),
  fun hc hs h0 h1 ↦ by
    let := hc
    let := hs
    let := h0
    let := h1
    exact Classical.byContradiction (fun hn ↦ TopologyByExample.MarkedRailway.not_totallySeparated hn h1)⟩
---
## Statement

Let $Z$ be an infinite [totally separated](../properties/totally-separated.md)
Polish space. Its [marked railway tree](../operators/marked-railway.md)
is [rigid](../properties/rigid.md),
[totally disconnected](../properties/totally-disconnected.md)
and [nowhere locally compact](../properties/nowhere-locally-compact.md).
It is not totally separated.

## Proof

The [calculation of the quasi-components](../spaces/marker-tree-nat-rigid/has-dispersion-point.md)
uses total separation at the root. The nonsingleton quasi-components
are precisely the markers, one at each nonroot node. They are finite
and have distinct sizes. A connected subset lies in a single
quasi-component, hence contains at most one point. On the other hand
the marker at a child of the root contains at least two points
inseparable by clopen sets.

Every homeomorphism preserves each marker setwise. At a nonroot
piece the attachment sites of its children are dense even after
omitting any finite number. They belong to the children's markers,
whose diameters tend to zero. Thus every point of the piece is a
limit of points that the homeomorphism moves by distances tending
to zero. These pieces have dense union, giving
[rigidity](../spaces/marker-tree-nat-rigid/rigid.md).

Finally, every nonempty clopen subset is
[unbounded](../spaces/marker-tree-nat-rigid/has-dispersion-point.md)
in the ambient norm. If a compact set had nonempty interior, total
disconnectedness would give a nonempty relatively clopen subset
inside its interior. That subset would be compact and open in the
tree, contradicting unboundedness.

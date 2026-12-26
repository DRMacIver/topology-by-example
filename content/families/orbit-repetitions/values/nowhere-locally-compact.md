---
property: nowhere-locally-compact
value: true
when: [hausdorff, nonhomogeneous]
status: lean
lean: TopologyByExample.OrbitRepetition.nowhereLocallyCompact
lean_proof: 'TopologyByExample.OrbitRepetition.nowhereLocallyCompact (fun h ↦ h_nonhomogeneous h.2)'
---
Suppose a compact set $K$ contains a neighbourhood of a repetition $x$.
Choose a basic neighbourhood of $x$ inside $K$ and form a tuple $y$
in the full product agreeing with $x$ on the finitely many restricted
coordinates and constant elsewhere. Every [truncation](../results/density.md)
$T_n(y)$ based at $x$ belongs to $K$. Since the product is Hausdorff,
$K$ is closed there and contains the limit $y$. Yet $y$ meets each
orbit other than that of its constant tail only finitely often, a
contradiction. $\blacksquare$

---
value: true
status: lean
lean: TopologyByExample.VaughanSpace.isCompact_closure_of_countable
lean_proof: "fun _ hs ↦ TopologyByExample.VaughanSpace.isCompact_closure_of_countable hs"
---
Let $S \subseteq V$ be countable. The ranks of its points form a countable set of countable
ordinals, which has an upper bound $\alpha$, since
[every countable subset of $\omega_1$ is bounded above](../omega-one/results/countable-sets-bounded.md).
So $S$ lies in the set $P_\alpha$ of points of rank at most $\alpha$, which is compact, by
the result that [the points of rank at most $\alpha$ form a compact set](results/initial-parts-compact.md),
and closed, since the space is Hausdorff (see the page on
[zero-dimensionality](zero-dimensional.md)). So $\overline{S} \subseteq P_\alpha$, and
$\overline{S}$ is compact, being a closed subset of a compact set. $\blacksquare$

Consequently the space is countably compact, since
[ω-bounded spaces are countably compact](../../theorems/omega-bounded-implies-countably-compact.md).

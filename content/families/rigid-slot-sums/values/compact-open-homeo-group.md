---
property: compact-open-homeo-group
value: true
status: lean
lean: TopologyByExample.RigidSlots.compactOpenHomeoGroup
---
Under the [slot permutation description](../index.md), the compact-open topology is the product topology on the discrete symmetric groups. Indeed, prescribing the target slot of a given slot is an open condition, tested by evaluating at its root. Finitely many such tests specify a whole factor. Conversely, a compact set $K$ meets only finitely many slots since the slots form an open cover. Prescribing their images determines the map on $K$, so the condition $h(K) \subseteq U$ for open $U$ is open in the product topology. Composition and inversion are therefore continuous, since they act coordinatewise. $\blacksquare$

---
name: "A point-finite base in the one-point Lindelöf extension"
kind: transfer
operator: one-point-lindelof-extension
clauses:
  - [~arg1.t0, ~result.point-finite-base, arg1.countable]
  - [~arg1.countable, ~arg1.point-finite-base, result.point-finite-base]
status: lean
lean: TopologyByExample.LindelofExtension.countable_of_pointFinite
lean_proof: "⟨fun _ h ↦ TopologyByExample.LindelofExtension.countable_of_pointFinite h, fun _ h ↦ TopologyByExample.LindelofExtension.pointFinite h⟩"
---
## Statement

If the [one-point Lindelöf extension](../operators/one-point-lindelof-extension.md)
of a [$T_0$ space](../properties/t0.md) $X$ has a
[point-finite base](../properties/point-finite-base.md), then $X$ is
[countable](../properties/countable.md).
Conversely, if $X$ is countable and has a point-finite base, so does
the extension, without any separation assumption.

## Proof

In the first direction the [restricted base](one-point-lindelof-extension-base-conditions.md)
is point-finite. Each point of $X$ has [finite closure](point-finite-base-finite-closures.md)
in $X$. Its complement in the extension is an open neighbourhood of the added
point. The [least open neighbourhood](point-finite-base-implies-alexandrov.md)
of that point is therefore its singleton, which has countable complement.

In the other direction countability makes the added point isolated.
Append its singleton to the given base. $\blacksquare$

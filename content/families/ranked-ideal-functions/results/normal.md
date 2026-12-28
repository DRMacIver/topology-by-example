---
name: 'A normal non-D function space'
order: 19
status: lean
lean: TopologyByExample.IdealPoint.Ranked.real_properties
---
## Statement

There is a Tychonoff space $X$ for which $C_p(X,\mathbb R)$ is
normal and has Lindelöf countable powers but fails the D property.

## Proof

Use the [one-point space of the ranked ideal](../../../spaces/ranked-ideal-point/index.md).
The [power theorem](powers.md) applies to this Lindelöf ideal.
The real-valued function space is regular as a subspace of a
product of lines, hence normal by Lindelöfness.
The [closed binary subspace](binary.md) precludes the D property. $\blacksquare$

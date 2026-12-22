---
name: Lifting a torsion homeomorphism group to a connector extension
kind: transfer
operator: connector-extension
conditions: [arg1.nontrivial]
clauses:
  - [~arg1.t1, ~arg1.torsion-homeomorphism-group, result.torsion-homeomorphism-group]
status: lean
lean: TopologyByExample.ConnectorExtension.torsion
lean_proof: "fun _ _ ↦ TopologyByExample.ConnectorExtension.torsion"
---
## Statement

Let $X$ be a [$T_1$ space](../properties/t1.md) with at least two points.
If its [homeomorphism group is torsion](../properties/torsion-homeomorphism-group.md),
then so is that of its [connector extension](../operators/connector-extension.md).

## Proof

We show that every homeomorphism of the extension is the lift of a
homeomorphism $f$ of $X$.

The original points are precisely the points that are neither isolated
nor closed. The connectors are closed and nonisolated. Both sets are
therefore preserved. The restriction to $X$ gives $f$, and the unique
isolated point in every neighbourhood of an original point is $g$.

For an original point $x$, the only connector whose every neighbourhood
contains $x$ is $c_x$. Indeed, for $y\ne x$ the complement of
$\{x,c_x\}$ is open by the $T_1$ condition and contains $c_y$.
Thus $c_x$ maps to $c_{f(x)}$.

The isolated points belonging to every neighbourhood of $c_x$ are
exactly $g,w,d_x$. Since there are at least two connectors and $g$ is
fixed, the other isolated point common to all connectors, $w$, is also
fixed. Consequently $d_x$ maps to $d_{f(x)}$.

Every positive period of $f$ is now a period of the original
homeomorphism of the extension. $\blacksquare$

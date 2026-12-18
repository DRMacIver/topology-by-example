---
name: 'An open extension is $\alpha_{1}$ iff the space is'
kind: transfer
operator: open-extension
rule: iff-all
property: alpha-1
axioms: []
status: lean
lean: TopologyByExample.Alpha.one_openExtension_iff
---
## Statement

The [open extension](../operators/open-extension.md) $X^{\triangledown}$
is [$\alpha_{1}$](../properties/alpha-1.md) if and only if $X$ is.

## Proof

Suppose $X$ has the property. At any point of $X$, discard the new point
from each input set and apply $\alpha_1$ in $X$. Each set remains countably
infinite, and convergence to the given point is unaffected because $X$ is open.
The resulting set misses only finitely many points of each original set.
At the new point the only neighbourhood is the whole space, so we may
take the entire union of the input sets.

Conversely, a family in $X$ converging to a point of $X$ can be amalgamated
in the extension. The resulting set is contained in the union of the family
and so lies in $X$, where it still converges. $\blacksquare$

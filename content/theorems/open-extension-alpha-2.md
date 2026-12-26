---
name: 'Property $\alpha_2$ in an open extension'
kind: transfer
operator: open-extension
rule: iff-all
property: alpha-2
status: lean
lean: TopologyByExample.Alpha.openExtension_iff
---
## Statement

The [open extension](../operators/open-extension.md) $X^{\triangledown}$
has [property $\alpha_2$](../properties/alpha-2.md) if and only if $X$ does.

## Proof

*From $X$ to its extension.* Suppose countably infinite sets $S_n$
converge to $x$ in the extension. If $x$ is the added point, take
$\bigcup_n S_n$. This countably infinite set converges to $x$ since
the whole space is the only neighbourhood of $x$.

If $x\in X$, the traces $S_n\cap X$ lose at most one point each.
They converge to $x$ in $X$, which is
[open in the extension](open-extension-open-subspace.md).
By $\alpha_2$ in $X$ there is a countably infinite set in their union
converging to $x$ and meeting each trace in infinitely many points.
It still converges to $x$ in the extension and meets each $S_n$ in
infinitely many points.

*From the extension to $X$.* Property $\alpha_2$
[passes to subspaces](alpha-properties-hereditary.md). $\blacksquare$

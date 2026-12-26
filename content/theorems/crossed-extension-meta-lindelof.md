---
name: The meta-Lindelöf property of crossed extensions
kind: transfer
operator: crossed-extension
rule: iff-all
property: meta-lindelof
status: lean
lean: TopologyByExample.CrossedExtension.metaLindelof_iff
---
## Statement

The [crossed extension](../operators/crossed-extension.md) of $X$ is
[meta-Lindelöf](../properties/meta-lindelof.md) if and only if $X$ is.

## Proof

*Suppose $X$ is meta-Lindelöf.* Lift a point-countable open refinement on $X$ by the
[construction for metacompactness](crossed-extension-metacompact.md).
In each column the lifted sets come from finitely many roots, each
contributing at most countably many sets. The extra family on the
columns has finite order everywhere, so the resulting refinement
is point-countable.

*Conversely,* to pass to the closed subspace $X$, extend each member of an open
cover of $X$ to an open set in the extension, and add the complement
of $X$. Take a point-countable open refinement in the
extension. Its nonempty traces on $X$ form a point-countable open refinement of the given cover. $\blacksquare$

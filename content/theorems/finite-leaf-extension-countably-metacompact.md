---
name: Countable metacompactness of private sequence extensions
kind: transfer
operator: finite-leaf-extension
rule: iff-all
property: countably-metacompact
status: lean
lean: TopologyByExample.FiniteLeafExtension.countablyMetacompact_iff
---
## Statement

The [private sequence extension](../operators/finite-leaf-extension.md)
is countably metacompact if and only if $X$ is countably metacompact.

## Proof

Both restriction and expansion of a countable open cover give countable
open covers. The [point-finite refinements](finite-leaf-extension-metacompact.md)
therefore work in both directions. The refinements themselves need
not be countable. $\blacksquare$

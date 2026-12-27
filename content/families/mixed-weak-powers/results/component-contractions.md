---
name: 'Contractible components'
order: 4
status: lean
lean: TopologyByExample.WeakProduct.Switch.component_contractible
---
## Statement

If $G$ is contractible then every connected component of
$M(G,I,L)$ is contractible.

## Proof

For $x$ in the component, take the [deformation](deformation.md)
defined using $x$. It keeps the active coordinates unchanged,
so it [preserves the component](components.md) and contracts
it to its representative $x$. $\blacksquare$

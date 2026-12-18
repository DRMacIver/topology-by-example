---
name: Private extension
arity: 1
lean: TopologyByExample.PrivateExtension {arg1}
notation: 'P({arg1})'
phrase: the private extension of {arg1}
---
## Definition

The **private extension** $P(X)$ adjoins to each $x\in X$ two distinct
isolated points $x_0,x_1$, called its leaves. Let $\pi:P(X)\to X$ send
both leaves to $x$ and fix $X$, and write $E(A)=\pi^{-1}(A)$.

A set $V$ is open if $V\cap X$ is open in $X$ and $E(V\cap X)\subseteq V$.
These conditions are preserved by arbitrary unions and finite intersections.
The original space is a closed subspace, and the sets $E(U)$ for open
neighbourhoods $U$ of $x$ in $X$ form a neighbourhood basis at $x$.
In particular $\pi$ is continuous.

## Notes

The two leaves give a [regular open basis](../theorems/private-extension-basis.md).
Each leaf can be joined to the corresponding original point by a path,
and projection sends paths back to $X$. In particular the extension preserves
and reflects [local path connectedness](../theorems/private-extension-locally-path-connected.md).

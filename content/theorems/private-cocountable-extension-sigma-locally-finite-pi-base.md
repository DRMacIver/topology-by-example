---
name: 'Failure of the σ-locally finite $\pi$-base condition in the private co-countable extension'
kind: transfer
operator: private-cocountable-extension
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~result.sigma-locally-finite-pi-base]
status: lean
lean: TopologyByExample.PrivateCocountableExtension.no_piBase
---
## Statement

Let $X,N$ be nonempty. The [private co-countable extension](../operators/private-cocountable-extension.md)
$P(X,N)$ has no [σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md).

## Proof

Fix $x\in X$. Every $G_\delta$ containing $x$ contains all but
countably many of the copies belonging to $x$, so has nonempty
interior. By the [pointwise saturation result](sigma-locally-finite-pi-base-saturation.md)
a σ-locally finite $\pi$-base would force $\uparrow x$ to have
nonempty interior. But $\uparrow x$ avoids each clopen copy, since
its complement is a neighbourhood of $x$. This is impossible as the
copies have dense union. $\blacksquare$

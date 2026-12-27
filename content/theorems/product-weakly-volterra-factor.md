---
name: 'Weakly Volterra products have weakly Volterra factors'
kind: transfer
operator: product
clauses:
  - [~result.weakly-volterra, arg1.weakly-volterra]
exchange: true
status: lean
lean: TopologyByExample.WeaklyVolterraSpace.of_prod
---
## Statement

If $X\times Y$ is [weakly Volterra](../properties/weakly-volterra.md),
so are both factors.

## Proof

Both projections are [continuous open maps](open-image-weakly-volterra.md),
so the two factors inherit the weak Volterra property. $\blacksquare$

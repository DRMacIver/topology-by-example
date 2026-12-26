---
name: 'Volterra products have Volterra factors when nonempty'
kind: transfer
operator: product
clauses:
  - [~result.volterra, arg1.volterra]
conditions: [arg2.nonempty]
exchange: true
status: lean
lean: TopologyByExample.VolterraSpace.of_prod
---
## Statement

If $X\times Y$ is [Volterra](../properties/volterra.md) and $Y$ is
nonempty then $X$ is Volterra. The same holds with the factors interchanged.

## Proof

The projection onto $X$ is continuous and open. Since $Y$ is nonempty
its range is all of $X$. Now use the
[open map theorem](open-image-volterra.md). $\blacksquare$

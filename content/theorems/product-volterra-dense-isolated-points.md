---
name: 'A Volterra factor and a dense set of isolated points'
kind: transfer
operator: product
clauses:
  - [~arg1.volterra, ~arg2.dense-isolated-points, result.volterra]
exchange: true
status: lean
lean: TopologyByExample.VolterraSpace.prod
---
## Statement

If $X$ is [Volterra](../properties/volterra.md) and $Y$ has
[dense isolated points](../properties/dense-isolated-points.md), then
$X\times Y$ is Volterra. The same holds with the factors interchanged.

## Proof

Take two dense $G_\delta$ sets and a nonempty open rectangle $U\times V$.
Choose an isolated point $y$ of $Y$ in $V$. The traces of the two sets
on the open copy $X\times\{y\}$ of $X$ are dense $G_\delta$ sets there,
so their intersection meets $U\times\{y\}$. Every nonempty open set in
the product contains such a rectangle. $\blacksquare$

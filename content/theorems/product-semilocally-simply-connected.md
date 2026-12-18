---
name: Semilocal simple connectedness of a product of two nonempty spaces
kind: transfer
operator: product
rule: iff-all
property: semilocally-simply-connected
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.LocalHomotopy.SemiSimple.prod
status: lean
lean: TopologyByExample.LocalHomotopy.prod_semiSimple_iff
---
## Statement

The [product](../operators/product.md) $X\times Y$ of two
[semilocally simply connected](../properties/semilocally-simply-connected.md)
spaces is semilocally simply connected. Conversely, if the product
is nonempty and semilocally simply connected, then so are both factors.

## Proof

*Suppose both factors are semilocally simply connected.* At $(x,y)$
choose neighbourhoods $U$ of $x$ and $V$ of $y$ as in the definition.
Every loop in $U\times V$ based at $(x,y)$ projects to loops in $U$ and
$V$ based at $x$ and $y$. Contract them in $X$ and $Y$ respectively,
keeping the basepoints fixed. Pairing the contractions gives a contraction
in the product.

*Suppose the product is nonempty and semilocally simply connected.*
Fix $(x_0,y_0)$ in it. Each factor is a
[retract](retract-semilocally-simply-connected.md) by projection,
with sections $x\mapsto(x,y_0)$ and $y\mapsto(x_0,y)$. $\blacksquare$

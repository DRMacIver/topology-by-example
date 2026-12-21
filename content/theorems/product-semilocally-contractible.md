---
name: Semilocal contractibility in products
kind: transfer
operator: product
rule: iff-all
property: semilocally-contractible
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.LocalHomotopy.SemiContractible.prod
status: lean
lean: TopologyByExample.LocalHomotopy.semiContractible_prod_iff
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ is
[semilocally contractible](../properties/semilocally-contractible.md)
if and only if both factors are. The implication from the factors to
the product also holds when either factor is empty.

## Proof

Given a point $(x,y)$, choose neighbourhoods $U$ of $x$ and $V$ of $y$
whose inclusions in the respective spaces are homotopic to constants.
Perform both homotopies at the same time on $U\times V$. This contracts
the inclusion of a neighbourhood of $(x,y)$ in the product.

Conversely, fix $y\in Y$. A neighbourhood of $(x,y)$ that contracts in
the product cuts out a neighbourhood of $x$ along the section
$u\mapsto (u,y)$. Restrict the homotopy to this section and project
to $X$ to contract the inclusion of that neighbourhood in $X$. Interchange
the factors to obtain the other implication. $\blacksquare$

---
value: false
status: lean
lean: TopologyByExample.SpherePowerProducts.cylinder_not_cdh
---
Regroup the factors as the continuum power of the circle times
$\mathbb R\times S^2$. In the circle power the
[continuum power construction](../../theorems/continuum-power-not-cdh.md)
gives countable dense sets $A,B$ and a point $p$ to which no sequence
in $A$ converges. Every point of $B$ is the limit of a sequence of other
points in $B$. Choose a countable dense subset $D$ of $\mathbb R\times S^2$
and $q\in D$.

The sets $(A\times D)\cup\{(p,q)\}$ and $B\times D$ are countable
and dense in the product. In the second set every point is the limit
of a sequence of other points of the set, by varying just the first
coordinate. In the first set this is impossible at $(p,q)$, as
projection would give a sequence in $A$ converging to $p$.
No homeomorphism can take one set onto the other. $\blacksquare$

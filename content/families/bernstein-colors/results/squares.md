---
name: 'Eligible squares'
order: 20
status: lean
lean: TopologyByExample.BernsteinGroup.splittable_square
---
## Statement

If $F\subseteq V$ has size $\mathfrak c$, then $F\times F$ is
[eligible](../index.md).

## Proof

Given $A\subseteq V$ of size less than $\mathfrak c$, choose $x\in F\setminus A$.
The union $\bigcup_{q\in\mathbb Q}(qx+A)$ has cardinality at most
$\max(\aleph_0,|A|)<\mathfrak c$. Any $y$ in $F$ outside this union
gives the required pair. $\blacksquare$

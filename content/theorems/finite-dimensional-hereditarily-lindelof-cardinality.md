---
name: 'Finite-dimensional hereditarily Lindelöf $T_1$ spaces have cardinality at most $\mathfrak c$'
kind: implication
hypotheses: [t1, finite-dimensional, hereditarily-lindelof]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.DeltaHeight.cardinal_lindelof
---
## Statement

Every [finite-dimensional](../properties/finite-dimensional.md)
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
[$T_1$](../properties/t1.md) space has
[cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

Let $A_0=X$. For each $n$ obtain $A_{n+1}$ by deleting all the
relative $G_\delta$ points of $A_n$. Equivalently, a point $x\in A_n$
survives if every $G_\delta$ set in $X$ containing $x$ meets
$A_n\setminus\{x\}$. Every subspace is hereditarily Lindelöf, so the
[height bound](finite-dimensional-gdelta-height.md) gives $A_{d+1}=\varnothing$
for any finite bound $d$ on the covering dimension.

Every point of $A_n\setminus A_{n+1}$ is a relative
[$G_\delta$ point](../properties/gdelta-points.md) of that subspace.
The subspace has [countable spread](../properties/countable-spread.md),
since every discrete subspace is Lindelöf. Hence
[each difference has cardinality at most $\mathfrak c$](gdelta-points-countable-spread-implies-cardinality-at-most-c.md).
The same bound holds for their finite union $X$. $\blacksquare$

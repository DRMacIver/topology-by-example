---
name: 'A copy of the factor in each neighbourhood'
status: lean
lean: TopologyByExample.OrbitRepetition.exists_line
order: 3
---
## Statement

For any neighbourhood $V$ of $x\in R(X)$ there is an index $i$ such
that every replacement of $x_i$ by a point of $X$ leaves the tuple in $V$.

## Proof

Take a basic neighbourhood of $x$ contained in $V$. It restricts only
finitely many coordinates. Choose $i$ outside them. Replacing $x_i$
preserves the infinitely many visits to every orbit and meets all the
restrictions. These replacements form a copy of $X$, since the
[replacement map](projections.md) is continuous with continuous left
inverse $p_i$. $\blacksquare$

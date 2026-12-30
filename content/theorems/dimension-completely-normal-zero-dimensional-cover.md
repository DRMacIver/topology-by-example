---
name: 'A covering dimension bound from Lindelöf zero-dimensional pieces'
kind: general
concerns:
  properties: [completely-normal, zero-dimensional, lindelof, finite-dimensional]
status: lean
lean: TopologyByExample.LuzinResolution.ZeroLayers.dimension
references:
- {source: engelking-dimension-1978, locator: "Corollary 3.1.18, p. 215", note: "for hereditarily normal spaces covered by n+1 subspaces of covering dimension at most zero"}
---
## Statement

Let a [completely normal](../properties/completely-normal.md)
space $X$ be covered by $d+1$ subspaces, each
[Lindelöf](../properties/lindelof.md) and
[zero-dimensional](../properties/zero-dimensional.md).
Then the [covering dimension](../properties/finite-dimensional.md)
of $X$ is at most $d$. The pieces need not be closed.

## Proof

Take a finite open cover $(U_i)$ of $X$. On each piece $A$ the
traces have a disjoint open refinement indexed by the same indices.
Indeed, cover $A$ by clopen sets subordinate to the traces, take a
countable subcover, and subtract all earlier terms from each term.
Group the resulting disjoint clopen sets by a containing $U_i$.
Write $B_i$ for the groups on this piece.

The sets $B_i$ are closed in $A$, so
$\overline{B_i}\cap B_j=\varnothing$ whenever $i\ne j$,
even with closure taken in $X$. By complete normality each pair
has disjoint open neighbourhoods in $X$. For each $i$ intersect
the finitely many neighbourhoods chosen on its side with $U_i$.
This gives pairwise disjoint open sets $V_{A,i}\subseteq U_i$
covering $A$.

Finally put $V_i=\bigcup_A V_{A,i}$. These open sets refine the
original cover. At each point each piece contributes at most one
index, so at most $d+1$ members of this refinement contain the point.
$\blacksquare$

---
name: Convergent subsequences in hereditarily Lindelöf spaces
kind: general
concerns:
  properties: [hereditarily-lindelof, sequentially-compact]
status: lean
lean: TopologyByExample.SequenceLimits.subsequence_of_hereditarilyLindelof
---
## Statement

Let $X$ be [hereditarily Lindelöf](../properties/hereditarily-lindelof.md).
If each open cover of $X$ has a finite subfamily covering $B\subseteq X$,
then every sequence in $B$ has a subsequence converging in $X$.

## Proof

Take a sequence $(x_i)$ in $B$. For each infinite $S\subseteq\mathbb N$,
let $U(S)$ be the set of points with a neighbourhood containing $x_i$
for only finitely many $i\in S$. This is a proper open subset of $X$.
Otherwise these neighbourhoods would cover $X$, so finitely many would
cover $B$ and account for all the indices in $S$.

The [maximality argument for compact spaces](compact-hereditarily-lindelof-implies-sequentially-compact.md)
uses only hereditary Lindelöfness to find an infinite $S$ for which
no further thinning enlarges $U(S)$. Choose $x\notin U(S)$. If a
neighbourhood of $x$ missed infinitely many terms indexed by $S$, the
set $T$ of their indices would satisfy $U(T)\supseteq U(S)$ and
$x\in U(T)$. Thus the subsequence indexed by $S$ converges to $x$.
$\blacksquare$

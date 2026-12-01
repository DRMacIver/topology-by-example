---
name: Continuous functions at the two ends
status: lean
lean: TopologyByExample.ThomasCorkscrew.ideal_values_eq
order: 20
references:
  - {source: steen-seebach-2e, locator: 'Example 94, items 3–4'}
---
## Statement

Every continuous map to a metric space has the same value at $a^-$ and $a^+$.

## Proof

Let $f$ be such a map, and let $f_n$ be its restriction to $P_n$.
In each finite-height row $j$, the neighbourhoods of the Fort point
$(\infty,j)$ have finite complement in that row. For each positive integer
$k$, all but finitely many real coordinates $r$ therefore satisfy
$d(f_n(r,j),f_n(\infty,j))<1/k$. There are countably many triples
$(n,j,k)$. Choose a real $r$ outside the union of all these finite
exceptional sets. Then $f_n(r,j)=f_n(\infty,j)$ for every $n,j$.

Set $c_n=f_n(r,\omega)$. By continuity on the column over $r$, the
sequence $f_n(\infty,j)$ tends to $c_n$ as $j$ tends to infinity.
Across a shared top edge the two values at $(r,\omega)$ coincide.
Across a shared right edge the sequences of values at $(\infty,j)$
coincide, so their limits also coincide. Thus $c_n$ has a common
value for all integer levels. The points $(r,\omega)$ in the successive
levels tend to $a^+$ in one direction and $a^-$ in the other.
Continuity gives this common value at both ends. $\blacksquare$

---
name: 'A free ultrafilter closed extension is homogeneous iff the original space is discrete'
kind: general
concerns:
  operators: [ultrafilter-attachment]
  properties: [homogeneous, strongly-locally-homogeneous, discrete]
status: lean
lean: TopologyByExample.CantorUltrafilter.homogeneity
---
## Statement

Let $E=R\sqcup\mathbb N$ be the
[ultrafilter attachment](../operators/ultrafilter-attachment.md)
with all of $R$ marked and with a free ultrafilter on $\mathbb N$.
The following are equivalent.

1. $E$ is [homogeneous](../properties/homogeneous.md).
2. $E$ is [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).
3. $R$ is [discrete](../properties/discrete.md).

## Proof

*Either form of homogeneity implies discreteness of $R$.*
Suppose $r\in R$ and some homeomorphism $h$ of $E$ takes $r$ to a
natural number $n$. Then $V=E\setminus h(R)$ is nonempty open.
Adjoining $n$ leaves the trace on $R$ unchanged and keeps the trace
on $\mathbb N$ large, so $V\cup\{n\}$ is open. Its inverse image
under $h$ isolates $r$ in $R$.

Under either form of homogeneity every $r$ admits such a map.
For the local form, every open neighbourhood on which supported
homeomorphisms act transitively meets $\mathbb N$.

*If $R$ is discrete.* The nonempty open sets are precisely
the sets with large trace on $\mathbb N$. Each transposition preserves
this condition since the ultrafilter is free. Thus any two points
can be interchanged while fixing all other points. $\blacksquare$

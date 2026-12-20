---
name: Finite interpolation of homomorphisms labelled by subsets
kind: general
concerns:
  properties: [admits-topological-group-structure]
status: lean
lean: TopologyByExample.FrechetJoin.interpolate
---
## Statement

Let $G$ be an abelian group, $I$ a set and $D$ the set of pairs
$(P,N)$ of finite subsets of $I$. Put $L=G\times\bigoplus_D G$.
For $A\subseteq I$ define
$$
h_A(g,v)=g+\sum_{P\subseteq A,\ N\cap A=\varnothing}v_{P,N}.
$$
For a finite family $F$ of distinct subsets of $I$, the values
$h_A(\ell)$ for $A\in F$ can be prescribed arbitrarily by one $\ell\in L$.

## Proof

For each $A\in F$ choose one point of $A\mathbin{\triangle}B$ for
every other $B\in F$. Split the chosen points into those inside $A$
and those outside it to obtain a pair $(P,N)$. Only $h_A$ among
these tests includes this coordinate. Sum the vectors supported at
the respective pairs with their desired values and use $0$ in the
first factor. $\blacksquare$

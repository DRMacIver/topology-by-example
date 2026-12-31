---
name: 'Testing the $\alpha$-properties on compact subspaces of a space of pointwise countable type'
kind: general
concerns:
  properties: [pointwise-countable-type, compact, alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4]
status: lean
lean: TopologyByExample.Alpha.of_pointwise_compact
---
## Statement

Let $X$ have [pointwise countable type](../properties/pointwise-countable-type.md).
For each of [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md) and
[$\alpha_4$](../properties/alpha-4.md), $X$ has the property if and
only if all its [compact](../properties/compact.md) subspaces have it.

## Proof

These properties are [hereditary](alpha-properties-hereditary.md).
Conversely, suppose all compact subspaces have the chosen property.

Let the countably infinite sets $S_n$ converge to $x$, taking them
pairwise disjoint when required. Choose a compact set $K$ through $x$
with a decreasing base $(B_n)$ of open neighbourhoods. Set
$$
T_n=S_n\cap B_n,\qquad L=K\cup\bigcup_n T_n.
$$
Each $S_n\setminus T_n$ is finite. Also $L$ is compact. In any open cover
of $L$ by ambient open sets, finitely many cover $K$. Their union contains
some $B_N$ and hence every $T_n$ with $n\ge N$. It misses only finitely
many points of each of the finitely many earlier rows since it contains
$x$.

Apply the chosen property in $L$ to the $T_n$. The resulting set
converges to $x$ in $X$. It still meets the required rows, infinitely
if required, and containing all but finitely many points of $T_n$
also gives all but finitely many points of $S_n$. $\blacksquare$

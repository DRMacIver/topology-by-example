---
name: A partition criterion for covering dimension
kind: general
concerns: {properties: [normal, finite-dimensional, dim-at-most-one]}
status: lean
lean: TopologyByExample.ChartDimension.Partitions.coveringDimLe
references:
- {source: engelking-dimension-1978, locator: "Theorem 3.2.6, p. 230", note: "the characterisation for normal spaces, in both directions"}
- {source: engelking-dimension-1978, locator: "Theorem 1.7.9 and Remark 1.7.10, pp. 67–68", note: "the implication proved here"}
---
## Statement

Let $X$ be [normal](../properties/normal.md) and $n\ge 0$.
A partition between disjoint closed sets $A,B$ means the complement
of $L\cup R$ for disjoint open sets $L\supseteq A$ and $R\supseteq B$.

Suppose that for any $n+1$ pairs $(A_i,B_i)$ of disjoint closed
sets there are partitions $P_i$ between $A_i$ and $B_i$ with
$\bigcap_i P_i=\varnothing$. Then the [covering dimension](../properties/finite-dimensional.md)
of $X$ is at most $n$.

## Proof

Start with a finite open cover $(U_j)$. For each choice of $n+2$
distinct indices, shrink the current cover so that those $n+2$
members have empty intersection. Earlier empty intersections are
preserved by further shrinking, so after finitely many steps no point
belongs to more than $n+1$ members.

For one step call the chosen indices $j,i_0,\ldots,i_n$. Take a
closed shrinking $(K_k)$ of the current cover. This exists by
normality, shrinking each open set in turn around the closed set
missed by the other current members.

For each $i=i_0,\ldots,i_n$ take the pair $(K_i,X\setminus U_i)$.
Choose the $n+1$ partitions with empty intersection and write $L_i$
and $R_i$ for their open sides in that order. Replace $U_i$ by
$L_i$ and replace $U_j$ by $U_j\cap\bigcup_i R_i$. The chosen
members now have empty intersection.

A point outside the new cover would have to lie in $K_j$, since
all the other closed members are still covered. It could then lie
in no $L_i$ or $R_i$, contradicting the empty intersection of
the partitions. $\blacksquare$

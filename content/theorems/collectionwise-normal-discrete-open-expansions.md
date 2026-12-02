---
name: Discrete open expansions in collectionwise-normal spaces
kind: general
status: lean
lean: TopologyByExample.CollectionwiseNormalSpace.discrete_open_expansion
references:
  - {source: bing-1951-metrization, locator: "Theorem 10, p. 182"}
---
## Statement

Let $(F_i)_{i\in I}$ be a discrete family of closed sets in a
[collectionwise-normal space](fully-t4-implies-collectionwise-normal.md),
and let $O_i$ be open with $F_i\subseteq O_i$. There is a discrete family
of open sets $W_i$ with $F_i\subseteq W_i\subseteq O_i$.

## Proof

Choose pairwise disjoint open expansions $U_i$ and put $V_i=U_i\cap O_i$.
The union $F=\bigcup_iF_i$ is closed, since the family is locally finite.
Collectionwise normality implies normality by applying it to a two-member
family of disjoint closed sets. Hence there is an open set $A$ with
$$F\subseteq A\subseteq\overline A\subseteq\bigcup_iV_i.$$
Set $W_i=V_i\cap A$.

At a point of $\overline A$, some $V_i$ is a neighbourhood meeting no
$W_j$ for $j\ne i$. Outside $\overline A$, its complement is a
neighbourhood missing every $W_i$. Thus the family is discrete.
$\blacksquare$

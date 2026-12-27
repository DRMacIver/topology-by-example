---
name: Connected subsets of a Tychonoff space with countable deletions
kind: general
concerns:
  properties: [completely-regular, t1, connected]
status: lean
lean: TopologyByExample.CountableDeletion.preconnected_subset
---
## Statement

Let $X$ be [completely regular](../properties/completely-regular.md) and
[$T_1$](../properties/t1.md). Every connected subset of $X$ remains
connected in the [countable-deletion refinement](../families/countable-deletions/index.md)
$X'$.

## Proof

Let $A\subseteq X$ be connected with at least two points. The subspace
topology on $A$ induced by $X'$ has a base of sets $(A\cap V)\setminus C$,
where $V$ is open in $X$ and $C$ is countable.

*Large relative open sets.* Every nonempty open subset $U$ of $A$ in
the original topology is uncountable. Choose $x\in U$ and a second
point $y\in A$. Complete regularity of $A$ gives a continuous function
$g:A\to[0,1]$ equal to $1$ at $x$ and zero on the closed set
$(A\setminus U)\cup\{y\}$. Its image is connected and contains $0$ and
$1$, so $g(U)$ contains $(0,1]$.

*Connectedness after refinement.* Suppose two disjoint relatively open
sets cover $A$ in the refined topology. At each point take a relatively
open neighbourhood in the original topology contained in its part except
for a countable set. Neighbourhoods for points of opposite parts have
countable intersection, hence are disjoint. Taking unions according to
the parts gives a separation in the original topology if both parts are
nonempty. The empty set and singletons are connected in either topology. $\blacksquare$

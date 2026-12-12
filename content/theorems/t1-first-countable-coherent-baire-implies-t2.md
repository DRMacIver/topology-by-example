---
name: Coherent first-countable Baire T₁ spaces are Hausdorff
kind: implication
hypotheses: [t1, first-countable, coherent, baire]
conclusion: t2
status: lean
lean: TopologyByExample.t2Space_of_t1_firstCountable_coherent_baire
---
## Statement

Every [coherent](../properties/coherent.md), [first-countable](../properties/first-countable.md) [Baire](../properties/baire.md) [$T_1$](../properties/t1.md) space is [Hausdorff](../properties/t2.md).

## Proof

First, any open subspace with at least two points contains two disjoint nonempty open sets. Otherwise every nonempty open subset of the subspace would be dense in it. The intersection of a countable open neighbourhood base at a point would then be dense, since open subspaces are Baire. Yet this intersection is a closed singleton by $T_1$.

Suppose distinct points $x,y$ have no disjoint neighbourhoods. Take decreasing open neighbourhood bases $(U_n)$ and $(V_n)$ at $x$ and $y$. The sets $W_n=U_n\cap V_n$ are nonempty and decreasing, with empty intersection.

We construct pairwise disjoint nonempty open sets $A_n\subseteq W_n$. Start with $T=X$. At step $n$, the open set $T$ meets every $W_m$ and misses all earlier $A_i$. So $T\cap W_n$ also meets every $W_m$ and must contain at least two points. Choose disjoint nonempty open sets $B,C$ inside it. If $B$ meets every $W_m$, take $A_n=C$ and replace $T$ by $B$. Otherwise take $A_n=B$ and replace $T$ by $T\cap W_m$ for some $W_m$ disjoint from $B$.

Choose $a_n\in A_n$. The sequence converges to both $x$ and $y$, so adjoining either point to its range gives a compact set. Both sets are saturated by $T_1$. Coherence makes their intersection, the range itself, compact. But the $A_n$ cover the range and no finite subfamily does. $\blacksquare$

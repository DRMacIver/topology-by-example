---
name: Subspaces whose points admit no disjoint ambient neighbourhoods
kind: general
concerns:
  properties: [hereditarily-paracompact, noetherian]
status: lean
lean: TopologyByExample.MonotoneLight.noetherian_of_contact
---
## Statement

Let $B$ be a subset of a
[hereditarily paracompact](../properties/hereditarily-paracompact.md)
space $X$. Suppose any two open subsets of $X$ meeting $B$ meet one
another. Then $B$ is [Noetherian](../properties/noetherian.md).

## Proof

Take a nonempty subset $A$ of $B$. It is closed in the subspace
$$
T=A\cup (X\setminus\overline A).
$$
Any two relatively open subsets of $T$ meeting $A$ meet one another
in $T$. Indeed, lift them to open sets of $X$. Their intersection is
nonempty, and if it misses $A$ it lies outside $\overline A$.

Given an open cover of $A$, extend its members to open sets of $T$
and add $T\setminus A$. Paracompactness of $T$ gives a locally finite
open refinement. Fix $a\in A$. Every member of the refinement meeting
$A$ meets every neighbourhood of $a$ in $T$, so there are only finitely
many such members. They yield a finite subcover of $A$.

Thus every subset of $B$ is compact. $\blacksquare$

---
name: Noetherian space with almost disjoint blocks and binary branches
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: "⟨.none⟩"}
lean:
  type: TopologyByExample.BranchMAD.Space
  module: TopologyByExample.Spaces.BranchMAD
forms:
  subject: the Noetherian space with almost disjoint blocks and binary branches
---
## Definition

Fix an infinite maximal almost disjoint family $\mathcal A$ of infinite
subsets of $\mathbb N$. Distinct members meet in finite sets, and every
infinite subset of $\mathbb N$ meets some member in an infinite set.

Take the disjoint union of $\mathbb N$, the set $D$ of pairs $(n,F)$
with $n\in\mathbb N$ and $F$ a finite subset of $\mathbb N$, and one
further point $p$. For every $A\subseteq\mathbb N$ let
$$
B_A=\{(n,A\cap\{0,\ldots,n-1\}):n\in\mathbb N\}.
$$
This is the branch of finite initial segments of the characteristic
function of $A$. Form a block $C_A$ by adjoining the natural numbers
in $A$ to $B_A$ if $A\in\mathcal A$, and put $C_A=B_A$ otherwise.
Take the blocks and the singletons as a closed subbasis.

## Description

The [Noetherian space of a maximal almost disjoint family](../noetherian-mad/index.md)
is the subspace on $\mathbb N\cup\{p\}$. The natural numbers are dense
and [no sequence of them converges to $p$](frechet-urysohn.md).
The branches supply intermediate limits. A sequence enumerating a member
$A$ of $\mathcal A$ without repetitions converges to every point of $B_A$.
Together the branches so obtained contain a sequence converging to every
point of the space, including $p$.

This makes it possible for the whole space to be [sequential](sequential.md).
It is also [Noetherian](noetherian.md), so every open neighbourhood is compact.

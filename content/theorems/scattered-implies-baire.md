---
name: Scattered spaces are Baire
kind: implication
hypotheses: [scattered]
conclusion: baire
status: lean
lean: TopologyByExample.baireSpace_of_scatteredSpace
---
## Statement

Every [scattered](../properties/scattered.md) space is a [Baire](../properties/baire.md) space.

## Proof

Let $(D_n)_{n \in \mathbb{N}}$ be a sequence of dense open subsets of a scattered
space $X$, and let $U \subseteq X$ be a nonempty open set. Because $X$ is
scattered, $U$ has a point $x \in U$ that is isolated in $U$. There is therefore
an open neighbourhood $V$ of $x$ in $X$ with $V \cap U = \{x\}$. Since $U$ is
open, $\{x\}$ is a nonempty open subset of $X$. Every dense subset $D_n$ meets
$\{x\}$, so $x \in D_n$ for every $n$. Thus $x \in U \cap \bigcap_{n \in \mathbb{N}} D_n$,
showing that $\bigcap_{n \in \mathbb{N}} D_n$ is dense in $X$. $\blacksquare$

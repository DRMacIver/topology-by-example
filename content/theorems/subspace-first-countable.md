---
name: Subspaces of first countable spaces are first countable
kind: general
status: lean
lean: TopologicalSpace.Subtype.firstCountableTopology
concerns:
  properties: [first-countable]
---
## Statement

Every subspace of a [first countable](../properties/first-countable.md) space is
first countable.

## Proof

Let $X$ be first countable, $S \subseteq X$ and $s \in S$, and let $\mathcal{B}$ be
a countable neighbourhood base at $s$ in $X$. The sets $B \cap S$,
$B \in \mathcal{B}$, are countably many neighbourhoods of $s$ in $S$. Every
neighbourhood of $s$ in $S$ contains a set $U \cap S$ with $U$ open in $X$ and
$s \in U$, and some $B \in \mathcal{B}$ lies in $U$, so $B \cap S \subseteq U \cap S$.
So these sets form a neighbourhood base at $s$ in $S$. $\blacksquare$

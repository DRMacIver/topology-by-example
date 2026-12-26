---
name: Closures after countable deletions in the remainder
order: 7
status: lean
lean: TopologyByExample.LevelRefinement.Beta.closure_free
---
## Statement

Let $V$ be open in the ordinary remainder $\mathbb N^*$ and let
$S\subseteq R$ be countable. The closure of $V\setminus S$ in the
refined remainder $R$ is the ordinary closure of $V$ in $\mathbb N^*$.

## Proof

Every nonempty ordinary open set $W$ in $\mathbb N^*$ is uncountable.
Otherwise a singleton obtained by deleting all but one of its points
would be a nonempty refined $G_\delta$, contrary to the
[infinite interior property](ordinary-interior.md).

Take $p$ in the ordinary closure of $V$. Each basic neighbourhood of
$p$ in the refined remainder has the form $U\setminus T$ with $U$
ordinary open and $T$ countable. Then $U\cap V$ is nonempty and
ordinary open, so it contains a point outside $S\cup T$. This proves
the required inclusion. The opposite inclusion follows since the
refined topology is finer than the ordinary one. $\blacksquare$

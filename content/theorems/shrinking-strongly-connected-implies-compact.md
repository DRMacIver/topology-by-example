---
name: 'Strongly connected shrinking spaces are compact'
kind: implication
hypotheses: [shrinking, strongly-connected]
conclusion: compact
status: lean
lean: TopologyByExample.SatM.compactSpace_of_shrinking_stronglyConnected
---
## Statement

Every [shrinking](../properties/shrinking.md) [strongly connected](../properties/strongly-connected.md)
space is [compact](../properties/compact.md). More precisely, a nonempty such space has a point whose only
neighbourhood is the whole space.

## Proof

A shrinking space is [normal](../properties/normal.md), and a normal strongly connected space is
[ultraconnected](../properties/ultraconnected.md): any two nonempty closed sets meet. We may assume that
$X$ is nonempty.

Let $\mathcal U$ be an open cover of $X$ with a shrinking $\{W_U : U \in \mathcal U\}$, so that each $W_U$ is
open, $\overline{W_U} \subseteq U$, and the sets $W_U$ cover $X$. Suppose $U \neq X$. Then $\overline{W_U}$
and $X \setminus U$ are disjoint closed sets and $X \setminus U$ is nonempty, so by ultraconnectedness
$\overline{W_U} = \emptyset$ and $W_U = \emptyset$. Since the sets $W_U$ cover the nonempty space $X$,
some member $U$ of $\mathcal U$ has $W_U \neq \emptyset$, and therefore $U = X$. Thus every open cover of
$X$ contains $X$ itself, and in particular has a finite subcover. So $X$ is compact.

Applying the same fact to the cover by all open sets different from $X$: this family cannot contain $X$, so
it cannot be a cover. Hence some point lies in no proper open set, which means its only neighbourhood is
$X$. $\blacksquare$

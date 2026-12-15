---
name: 'Normal strongly connected spaces are ultranormal'
kind: implication
hypotheses: [normal, strongly-connected]
conclusion: ultranormal
status: lean
lean: TopologyByExample.SatM.ultranormalSpace_of_normal_stronglyConnected
---
## Statement

Every [normal](../properties/normal.md) [strongly connected](../properties/strongly-connected.md) space is
[ultranormal](../properties/ultranormal.md). No separation axiom on points is assumed.

## Proof

Let $A$ and $B$ be disjoint closed sets in a normal strongly connected space $X$. Suppose both are nonempty,
and pick $a \in A$ and $b \in B$. The closures $\overline{\{a\}} \subseteq A$ and $\overline{\{b\}} \subseteq B$
are disjoint closed sets. Urysohn's lemma holds in every normal space and gives a continuous
$f \colon X \to [0,1]$ equal to $0$ on $\overline{\{a\}}$ and to $1$ on $\overline{\{b\}}$. Then $f$ is not
constant, contradicting strong connectedness. Hence one of $A$ and $B$ is empty. If $A = \emptyset$, the
clopen set $\emptyset$ contains $A$ and has complement $X \supseteq B$; if $B = \emptyset$, the clopen set
$X$ contains $A$ and its complement $\emptyset$ contains $B$. $\blacksquare$

---
name: Countably compact ultraconnected spaces are sequentially compact
kind: implication
hypotheses: [ultraconnected, countably-compact]
conclusion: sequentially-compact
status: lean
lean: TopologyByExample.UltraconnectedSpace.seqCompact_of_countablyCompact
---
## Statement

Every [countably compact](../properties/countably-compact.md)
[ultraconnected](../properties/ultraconnected.md) space is
[sequentially compact](../properties/sequentially-compact.md).

## Proof

Let $(u_n)_{n \in \mathbb{N}}$ be a sequence in $X$. Because $X$ is
ultraconnected, any two nonempty closed sets meet; by induction on $k$, every
finite collection $\{u_{n_1}, \dots, u_{n_k}\}$ has a point in the intersection
$\bigcap_{j=1}^k \overline{\{u_{n_j}\}}$. If no point belonged to
$\bigcap_{n \in \mathbb{N}} \overline{\{u_n\}}$, the open sets
$X \setminus \overline{\{u_n\}}$ would form a countable open cover of $X$ with
no finite subcover, contradicting countable compactness. Choose
$z \in \bigcap_{n \in \mathbb{N}} \overline{\{u_n\}}$. Every open neighbourhood
of $z$ contains every $u_n$, so $(u_n)$ itself converges to $z$. $\blacksquare$

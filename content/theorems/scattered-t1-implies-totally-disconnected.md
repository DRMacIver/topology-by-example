---
name: Scattered T₁ spaces are totally disconnected
kind: implication
hypotheses: [scattered, t1]
conclusion: totally-disconnected
status: lean
lean: TopologyByExample.ScatteredSpace.totallyDisconnectedSpace
cross_ids:
  pi-base: [T000043]
---
## Statement

Every [scattered](../properties/scattered.md) [T₁](../properties/t1.md) space is
[totally disconnected](../properties/totally-disconnected.md): every connected
subset has at most one point.

## Proof

Let $X$ be scattered and T₁, and suppose, for a contradiction, that $C \subseteq X$
is a [connected](../properties/connected.md) set with at least two points. Since
$X$ is scattered, some $z \in C$ is isolated in $C$: there is an open set $V$ with
$V \cap C = \{z\}$. Since $X$ is T₁, the set $W = X \setminus \{z\}$ is open, and
$W \cap C = C \setminus \{z\}$. So $C$ is the union of the sets $V \cap C = \{z\}$
and $W \cap C = C \setminus \{z\}$, which are open in $C$ and disjoint, and both are
nonempty because $C$ has a point other than $z$. This contradicts the connectedness
of $C$. $\blacksquare$

The T₁ hypothesis is needed: the two-point space $\{0, 1\}$ whose open sets are
$\emptyset$, $\{1\}$ and $\{0, 1\}$ is scattered (the point $1$ is isolated in every
set containing it, and the open set $\{0, 1\}$ meets $\{0\}$ in $\{0\}$ alone) and
connected, since its only open and closed sets are $\emptyset$ and $\{0, 1\}$.

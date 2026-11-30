---
name: Hereditarily Lindelöf scattered spaces are countable
kind: implication
hypotheses: [hereditarily-lindelof, scattered]
conclusion: countable
status: lean
lean: TopologyByExample.ScatteredSpace.countable
cross_ids:
  pi-base: [T000263]
---
## Statement

Every [hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
[scattered](../properties/scattered.md) space is [countable](../properties/countable.md).

## Proof

Let $X$ be hereditarily Lindelöf and scattered. Let $C$ be the set of points of
$X$ every neighbourhood of which is uncountable. We show that $X \setminus C$ is
countable and that $C$ is empty.

*$X \setminus C$ is countable.* If $X \setminus C$ is empty there is nothing to
prove. Otherwise each $x \in X \setminus C$ has a countable neighbourhood, and hence
a countable open neighbourhood $V_x$ (its interior). The sets
$V_x \cap (X \setminus C)$, for $x \in X \setminus C$, form a cover of the subspace
$X \setminus C$ by sets open in it. That subspace is Lindelöf, so countably many of
them cover it: $X \setminus C \subseteq V_{x_0} \cup V_{x_1} \cup \cdots$ for some
points $x_0, x_1, \dots$ (repetitions allowed). A countable union of countable sets
is countable, so $X \setminus C$ is countable.

*$C$ is empty.* Suppose not. Since $X$ is scattered, some $x \in C$ is isolated in
$C$: there is an open set $U \ni x$ with $U \cap C = \{x\}$. Then
$U \subseteq (X \setminus C) \cup \{x\}$, which is countable, so $x$ has a
countable neighbourhood, contrary to $x \in C$.

So $X = X \setminus C$ is countable. $\blacksquare$

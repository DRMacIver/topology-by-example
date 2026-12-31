---
name: 'Counting a closed set from its compact traces in a $k$-Menger space'
kind: general
concerns:
  properties: [weakly-first-countable, k-menger, countable, compact]
status: lean
lean: TopologyByExample.RadialMore.Weak.countable_of_compact_traces
---
## Statement

Let $S$ be a closed set in a
[weakly first countable](../properties/weakly-first-countable.md)
[$k$-Menger](../properties/k-menger.md) space $X$.
If $S\cap K$ is [countable](../properties/countable.md) for every
[compact](../properties/compact.md) subset $K$ of $X$, then $S$ is
countable.

## Proof

Choose a decreasing weak base $B_n(y)$ at each point $y$. Each open
neighbourhood of $y$ contains $B_n(y)$ for all sufficiently large $n$.
The [compact bound lemma](compact-bound-eventual-k-menger.md)
applied to $\{y\}$ gives some $B_{n(y)}(y)$ contained in a compact set.
Thus $C(y)=S\cap B_{n(y)}(y)$ is countable.

Starting with $\{x\}$, repeatedly adjoin $C(y)$ for each point $y$
already present. The union $A_x$ after countably many steps is countable
and contains $C(y)$ whenever $y\in A_x$. Hence $A_x\cup(X\setminus S)$
is open by the weak base criterion. These sets cover $X$, which is
[Menger](k-menger-implies-menger.md) and therefore
[Lindelöf](menger-implies-lindelof.md). A countable subcover expresses
$S$ as a countable union of countable sets. $\blacksquare$

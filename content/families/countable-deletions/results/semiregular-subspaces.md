---
name: Semiregular subspaces are countable
order: 3
when: [hereditarily-lindelof, countable-tightness]
status: lean
lean: TopologyByExample.CountableDeletion.countable_of_semiregular
---
## Statement

Let $X$ be [hereditarily Lindelöf](../../../properties/hereditarily-lindelof.md)
with [countable tightness](../../../properties/countable-tightness.md).
Every [semiregular](../../../properties/semiregular.md) subspace of $X'$
is countable.

## Proof

Suppose $A\subseteq X'$ is uncountable. We find a point of $A$ with a
relative neighbourhood containing no regular open neighbourhood in $A$.

*Points of uncountable local size.* Let $E$ consist of the points of $A$
with an open neighbourhood in $X$ meeting $A$ countably. Since $E$ is
Lindelöf in the original topology, countably many such neighbourhoods cover
it. Thus $E$ is countable. Fix $p\in A\setminus E$. In $X$, every neighbourhood
of $p$ meets $A\setminus(E\cup\{p\})$, so by countable tightness there is
a countable $D$ in this last set with $p\in\overline D$ in $X$.

*An obstruction to regular open neighbourhoods.* The set $D$ is
[closed in $X'$](../values/countable-sets-closed.md). Suppose $G$ is a
regular open neighbourhood of $p$ in $A$, with the topology induced by
$X'$, and $G\subseteq A\setminus D$. Take an open neighbourhood $V$ of
$p$ in $X$ such that $(A\cap V)\setminus G$ is countable.

Each $q\in(A\cap V)\setminus E$ lies in the closure of $G$ in $A$.
Indeed a relative neighbourhood of $q$ contains $A\cap W$ minus a
countable set for some open neighbourhood $W$ of $q$ in $X$.
The set $A\cap V\cap W$ is uncountable, so the neighbourhood meets $G$.
Now $(A\cap V)\setminus E$ is relatively open in the refined topology.
It lies in the interior of the relative closure of $G$, which is $G$.

But $V$ meets $D$ and $D$ misses $E$. Thus $G$ meets $D$, a contradiction.
So $A$ cannot be semiregular. $\blacksquare$

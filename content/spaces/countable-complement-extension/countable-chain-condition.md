---
value: true
status: lean
lean: TopologyByExample.CountableComplementExtension.countableChainCondition
---
Let $\mathcal{W}$ be a family of pairwise disjoint nonempty open sets. By the description of the
[open sets](results/open-sets.md), each $W \in \mathcal{W}$ is $U_W \setminus C_W$ with $U_W$
Euclidean open and $C_W$ countable; $U_W$ is nonempty, as it contains $W$.

For distinct $W, W' \in \mathcal{W}$, a point of $U_W \cap U_{W'}$ outside $C_W \cup C_{W'}$
would lie in $W \cap W' = \emptyset$. So $U_W \cap U_{W'}$ is a Euclidean open set contained in the
countable set $C_W \cup C_{W'}$; a nonempty Euclidean open set is uncountable, so
$U_W \cap U_{W'} = \emptyset$. Thus the sets $U_W$ are pairwise disjoint nonempty Euclidean open
sets, indexed by $\mathcal{W}$. Each contains a rational number, and distinct ones contain distinct
rationals, so $\mathcal{W}$ is countable. $\blacksquare$

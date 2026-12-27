---
name: 'A Lindelöf P-group separating two stability bounds'
kind: general
concerns: {properties: [countable-network, p-space, lindelof, admits-topological-group-structure]}
status: lean
lean: TopologyByExample.ThinBranch.sparse_groups
---
## Statement

Suppose some infinite set has a
[large sparse family](large-sparse-countable-sets.md) of nonempty
countable subsets. Then there are an uncountable $I$ and a thin
$B\subseteq I^{\mathbb N}$ with $|B|>|I|$ for which the
[group of initial chains](../families/branch-groups/index.md)
is Lindelöf and [$\aleph_0$-stable](../families/branch-groups/results/stability.md).
It admits a continuous bijection onto a Hausdorff space of weight
at most $|I|$, but has network weight greater than $|I|$.

## Proof

Take the given set as $I$. It is uncountable, since otherwise
the whole sparse family would be countable. Choose a sequence
enumerating each member, allowing repetitions. These branches
are distinct by their ranges, so their family $B$ has size
greater than $|I|$. Sparseness says precisely that every countable
alphabet contains the ranges of only countably many of them.
Thus $B$ is thin. Apply the
[stability obstruction](../families/branch-groups/results/obstruction.md). $\blacksquare$

---
name: "Combining two normal Ψ-spaces with the same set of tips"
kind: general
concerns:
  properties: [normal]
status: lean
lean: TopologyByExample.Alpha.TransversalLevels.normal_tagged
---
## Statement

Let $(A_i^1)_{i\in I}$ and $(A_i^2)_{i\in I}$ be
[almost disjoint families](../families/psi-spaces/index.md) of infinite
subsets of $\mathbb N$. Code pairs of natural numbers by a bijection
with $\mathbb N$ and set
$$
C_i=\{(1,k)\mid k\in A_i^1\}\cup\{(2,k)\mid k\in A_i^2\}.
$$
If the two original Ψ-spaces are [normal](../properties/normal.md),
then the Ψ-space of $(C_i)_{i\in I}$ is normal.

## Proof

Two distinct $C_i$ have finite intersection, since the intersection
is finite on each tag. Each $C_i$ is infinite.

For $J\subseteq I$ take [partitioners](../families/psi-spaces/results/normality.md)
$Z_1,Z_2\subseteq\mathbb N$ for $J$ in the original families.
The set
$$
Z=\{(1,k)\mid k\in Z_1\}\cup\{(2,k)\mid k\in Z_2\}
$$
contains all but finitely many points of $C_i$ for $i\in J$, since
it does so on each tag. For $i\notin J$ the intersection $Z\cap C_i$
is finite for the same reason. Thus every $J$ has a partitioner,
which proves normality by the same criterion. $\blacksquare$

---
name: 'Normality and pseudonormality'
order: 4
status: lean
lean: TopologyByExample.FiniteTests.Data.normal_criteria
---
## Statement

The space is [normal](../../../properties/normal.md) if and only if
each cut is separated by finite test sets. It is
[pseudonormal](../../../properties/pseudonormal.md) if and only if
this holds for every countable $A\subseteq Y$.

## Proof

*Sufficiency.* Given disjoint closed sets $F,G$, take $A=F\cap Y$.
In the pseudonormal case take $F$ countable. Choose
[disjoint open neighbourhoods](cut-test.md) $U,V$ of the two sides.
Then
$$
H=F\cup(U\setminus G)
$$
contains $F$ and misses $G$. Each tip in $H$ lies in the open
subset $U\setminus G$ of $H$. Every other tip lies in the open
set $V\setminus F$ disjoint from $H$. As the records are isolated,
$H$ is clopen.

*Necessity.* Both sides of any cut are closed by the
[description of the tips](tips.md). Apply the relevant separation
property and the [single cut criterion](cut-test.md). $\blacksquare$

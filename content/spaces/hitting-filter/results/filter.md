---
name: Constructing the filter
order: 1
status: lean
lean: TopologyByExample.HittingFilter.exists_good
---
## Statement

Under the [continuum hypothesis](../../../axioms/ch.md) there is a
filter on $\mathbb N$ containing all cofinite sets and satisfying both
[requirements in the definition](../index.md).

## Proof

List all sequences of subsets of $\mathbb N$ in order type $\omega_1$.
Starting with the cofinite filter, enlarge the filter at each stage.
Keep a family of strictly increasing sequences $e$ for which
$$
 |C_n(e)\cap U|\longrightarrow\infty
 \qquad\text{for every current filter member }U.
$$
Initially keep the identity sequence, whose blocks have sizes $n+1$.
The displayed condition ensures that the filter stays proper.

At limit stages take unions of the filters and of the families of
sequences. Each filter member and each sequence occur together at some
earlier stage, so the condition persists. Before each stage the filter
has a countable base and the family is countable, since at most one
generator and one sequence are added per stage and each stage has
countably many predecessors.

Let $(A_i)$ be the sequence listed at the current stage.

*Choosing a sequence.* If every $A_i$ is positive for the current filter,
choose a decreasing base $(V_i)$ for it. Choose $e(i)\in A_i\cap V_i$
in strictly increasing order. Every such intersection is infinite since
the filter contains the cofinite sets. For any filter member $U$, all
sufficiently late $e(i)$ belong to $U$. Since $n^2+n+j\ge n$, all
sufficiently late blocks lie in $U$. Add $e$ to the family.

*Enlarging the filter.* If every $A_i$ is infinite, list the current
family as $(e_j)$, allowing repetitions. Choose $y_0\in A_0$. Having
chosen $y_i$, take $y_{i+1}\in A_{i+1}$ larger than $y_i$ and than
every element of the finitely many blocks
$$
 C_n(e_j),\qquad j\le i,\quad n\le y_i.
$$
Put $H=\{y_i:i\in\mathbb N\}$. Fix $j$. For $n>y_j$, if
$y_i\in C_n(e_j)$ then $y_i\ge n$ and $i>j$. Thus $y_{i+1}$
lies above the whole block and $|H\cap C_n(e_j)|\le1$.
Adjoin $\mathbb N\setminus H$ to the filter. Each new filter member
contains $U\setminus H$ for some old member $U$, so the intersections
in the displayed condition lose at most one point per sufficiently
late block.

Take the union after all $\omega_1$ stages. A sequence of sets positive
for the final filter was positive at its stage, so the first step
gave the required choices. For any sequence of infinite sets the
second step gave a filter member omitting a point from each.
$\blacksquare$

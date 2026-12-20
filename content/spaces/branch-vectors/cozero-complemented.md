---
value: false
status: lean
lean: TopologyByExample.BranchVectors.not_cozero_of_marking
---
Use the cozero set $U$ and the compact parameter space from the
[argument under Martin's axiom](results/cozero.md).
Only the choice of a limit parameter there uses the axiom. We give
that step for the [chosen marking](results/marking.md) in ZFC.

Suppose a cozero set $V$ is disjoint from $U$ with $U\cup V$ dense.
As in that argument, take a closed set $F\subseteq V$ and an uncountable
set $S$ of tuples $(t,(c_i),(b_i))$ with distinct first coordinates.
Each tuple gives $x=\sum_i c_i e_{b_i}\in F$ with
$11/8\le x(t|n)\le 13/8$ for every $n$. The nonempty compact set $K$
of condensation points of $S$ meets $S$ uncountably in every nonempty
relatively open set.

Apply the marking property on $K$ to $t$ and the finitely many
coordinates $b_i$, repeating them to form a sequence. At the resulting
point $p$ the value of $t$ is unmarked, since $t$ cannot be constant
on any nonempty relatively open set. Each $b_i$ is either unmarked at
$p$ or locally constant there. The map taking a tuple to $x$ is thus
continuous at $p$. Since $p$ is in the closure of $S\cap K$, its vector
belongs to $F$ and satisfies the same inequalities along its branch $t$.
The unmarked branch argument gives $x\in\overline U$, contradicting
$x\in V$ since $V$ is open and disjoint from $U$. $\blacksquare$

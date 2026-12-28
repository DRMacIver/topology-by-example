---
name: 'Winning three cover games with one selection'
order: 16
status: lean
lean: TopologyByExample.ThinBranch.strategy
when: [listed]
---
## Statement

If $B$ admits lists, the second player has a winning strategy
selecting one set per inning in the games with [open covers](../../../properties/strategically-rothberger.md),
[$\omega$-covers](../../../properties/omega-rothberger.md) and
[$k$-covers](../../../properties/strategically-k-rothberger.md). In each game the chosen sets must
form a cover of the same kind.

## Proof

The targets to cover are singletons in the first game, finite
sets in the second and compact sets in the third. Compact sets
here are [finite](../../../theorems/p-space-t1-implies-anticompact.md).

Fix witnessing lists, discarding entries outside $B$. For a
countable $A\subseteq I$ let $Q(A)$ be the subgroup generated
by the finite chains over $A$ and the paths of branches on lists
at nodes over $A$. This is countable and grows with $A$.

For each legal cover $\mathcal U$ and finite target $F$ of the
appropriate kind, fix a member $V(\mathcal U,F)$ containing $F$.
Choose a countable alphabet $D(\mathcal U,F)$ such that any point
agreeing on the nodes over it with some member of $F$ belongs to
$V(\mathcal U,F)$. Take the union of the letters in finitely many
basic tests. For any other finite $F$ use an arbitrary member and
the empty alphabet.

Starting with $A_0=\varnothing$, after receiving $\mathcal U_n$
form
$$
A_{n+1}=A_n\cup
\bigcup_{F\in[Q(A_n)]^{<\omega}}D(\mathcal U_n,F).
$$
Each $A_n$ is countable. Fix enumerations, allowing repetitions,
of each countable family of finite subsets used here, and pair
$(n,j)\in\mathbb N^2$ bijectively with innings $m\ge n$. In inning
$m$ choose $V(\mathcal U_m,F)$ for the $j$th finite subset $F$
of $Q(A_n)$. Only earlier covers are needed to determine $A_n$.
Since $Q(A_n)\subseteq Q(A_m)$, all tested letters belong to
$S=\bigcup_n A_n$.

On $T_S$ every finite chain and every path leaving $S$ agrees
with a finite chain over $S$, which belongs to some $Q(A_n)$.
Every branch of $B$ staying in $S$ occurs on a list at a finite
prefix over $S$, so its path too belongs to some $Q(A_n)$.
Taking finite sums, every point agrees on $T_S$ with one in
some $Q(A_n)$. Thus any target has a set of representatives
of the appropriate kind at a single stage. The inning assigned
to that finite set covers the target. $\blacksquare$

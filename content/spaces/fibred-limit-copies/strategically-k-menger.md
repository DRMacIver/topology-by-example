---
value: true
status: lean
lean: TopologyByExample.FibredLimitCopies.strategicKMenger
---
Give $J$ the subspace topology of $S$. For $m\in\mathbb N$ and $F\subseteq J$ let
$$ T(m,F)=\{p\}\cup(S\times\{0,\dots,m-1\})\cup(F\times\mathbb N). $$
If $F$ is finite, then $T(m,F)$ is compact. Every compact subset of $X$
[is contained in some $T(m,F)$ with $F$ finite](../../theorems/copies-with-limit-compact-sets.md).

*Families of open subsets of $J$.* Suppose that the first player presents the $k$-cover $\mathcal U_n$ of $X$ in round
$n$. For an open $U\subseteq X$ let $U^*=\{y\in J:(y,i)\in U\text{ for all }i\}$. If $p\in U$, then $U^*$ is open in $J$.
Indeed, let $y\in U^*$, and let $N$ and $m$ be as in the definition of the topology of $X$. Then $U^*$ contains
$J\cap N\cap\bigcap_{i<m}U_i$. Let $\mathcal V_n$ be the family of all $U^*$ with $U\in\mathcal U_n$ and
$T(n,\varnothing)\subseteq U$. Every finite $F\subseteq J$ lies in a member of $\mathcal V_n$, because some member of
$\mathcal U_n$ contains $T(n,F)$.

*The strategy.* The [theorem on strategies for finite sets](../../theorems/countable-errors-strategy.md) applies to $J$
with the subspace topology, to $K=[0,1]$ with the Euclidean topology and to the identity maps. Indeed, let $W$ be open in
$J$ and $y\in W$. There are a Euclidean open neighbourhood $V$ of $y$ and a countable $C$ with $V\setminus C\subseteq W$,
and $C\setminus\{y\}$ has the same property. The theorem gives a strategy that selects finitely many members of each
$\mathcal V_n$. For each selected member the second player selects one $U\in\mathcal U_n$ with
$T(n,\varnothing)\subseteq U$ such that $U^*$ is this member.

*The strategy wins.* Let $A\subseteq X$ be compact, and let $A\subseteq T(m,F)$ with $F$ finite. For all large $n$ the
set $F$ lies in a member of $\mathcal V_n$ that is selected in round $n$. Take such an $n\ge m$ and the corresponding
$U\in\mathcal U_n$. Then $A\subseteq T(m,F)\subseteq T(n,F)\subseteq U$. $\blacksquare$

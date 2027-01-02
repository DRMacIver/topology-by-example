---
name: 'A diagonal bound for sets with sublinear column sizes'
kind: general
status: lean
lean: TopologyByExample.Alpha.Transversal.AllRowsExample.diagonal
---
## Statement

Let $q$ be a [free ultrafilter](../glossary/filter-and-ultrafilter.md)
on $\mathbb N$. On $D=\mathbb N^2$ write $\pi(n,m)=n$ and
$C_n=\{n\}\times\mathbb N$. We say that $A\subseteq D$ has
*sublinear column sizes along $q$* if for every $k\in\mathbb N$
$$
 \{n:A\cap C_n\text{ is finite and } k|A\cap C_n|\le n\}\in q.
$$
Write $\mathcal B_q$ for the family of such sets.

For every sequence $(S_i)_{i\in\mathbb N}$ in $\mathcal B_q$
there is a single $G\in\mathcal B_q$ such that
$$
 \pi[S_i\setminus G]\notin q\qquad\text{for every }i.
$$

## Proof

The aim is to include all of $S_i\cap C_n$ in $G$ on a set of
column indices belonging to $q$, for each fixed $i$. We can let
the number of sets included vary from column to column.

*Finite unions.* The family $\mathcal B_q$ is closed under subsets.
Given $A,B\in\mathcal B_q$ and a fixed $k$, intersect the two
members of $q$ supplied by the bounds for $2k$. On the intersection
both sections are finite and
$$
 2k|(A\cup B)\cap C_n|
 \le 2k|A\cap C_n|+2k|B\cap C_n|\le 2n.
$$
Thus $\mathcal B_q$ is closed under finite unions.

*Choosing how many sets to include.* Put $P_d=\bigcup_{i<d}S_i$.
For each $n$ take the greatest $d\le n$ for which
$$
 P_d\cap C_n\text{ is finite}
 \quad\text{and}\quad d|P_d\cap C_n|\le n.
$$
Write $g(n)$ for this integer. The choice $d=0$ is available since
$P_0=\emptyset$. For any fixed $d$, the bound just displayed
holds on a member of $q$ since $P_d\in\mathcal B_q$. Also
$\{n:n\ge d\}\in q$ by freeness. On the intersection $d$ is a
candidate in the maximum, so
$$
 \{n:g(n)\ge d\}\in q.
$$

*The diagonal set.* Define $G$ by $G\cap C_n=P_{g(n)}\cap C_n$.
This section is finite. Wherever $g(n)\ge k$ we have
$$
 k|G\cap C_n|\le g(n)|G\cap C_n|\le n.
$$
Thus $G\in\mathcal B_q$. For each $i$, every column with
$g(n)\ge i+1$ has $S_i\cap C_n\subseteq G$. These column indices
form a member of $q$ disjoint from $\pi[S_i\setminus G]$, as
required. $\blacksquare$

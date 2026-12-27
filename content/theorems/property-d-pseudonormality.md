---
name: 'Testing pseudonormality on discrete sets'
kind: general
status: lean
lean: TopologyByExample.Forcing.PropertyDCohen.Principle.pseudonormal_iff
references:
  - source: dow-2005-property-d-pseudonormality
    locator: 'Theorem 1, p. 370'
    note: 'Proves that property D gives pseudonormality in the Cohen extension, by a different argument.'
---
## Statement

A space has *property D* if each countable closed discrete set and
any disjoint closed set have disjoint open neighbourhoods.

Assume the [countable test principle](cohen-countable-tests.md).
A [first countable](../properties/first-countable.md)
[regular](../properties/regular.md) [$T_1$](../properties/t1.md)
space is [pseudonormal](../properties/pseudonormal.md) if and only if
it has property D.

## Proof

*From property D.* Let $Q,F$ be disjoint closed sets with $Q$
countable. The empty case is immediate, so enumerate $Q$ as
$(q_n)$, allowing repetitions. Choose a decreasing open neighbourhood
basis $(U(r,k))_{k\in\mathbb N}$ at each $q_r$ with
$\overline{U(r,0)}\cap F=\varnothing$. Regularity gives the first
neighbourhood. At stage $k$ remove each $q_n\ne q_r$ with $n\le k$,
using $T_1$.

For each $n$ choose $b(n)$ so large that
$$
r<n,\quad q_n\in U(r,0)\quad\Longrightarrow\quad
U(n,b(n))\subseteq U(r,0).
$$
Only finitely many restrictions are involved. Put $p(r,n)$ if
$q_n\notin U(r,0)$ and take the functions $a_i$ and sets $D(a_i)$
given by [selection with a common bound](countable-tests-selection.md).

Each $E_i=\{q_n:n\in D(a_i)\}$ is closed discrete. Off $Q$ this
follows from closedness of $Q$. At $q_r$ take the neighbourhood
$U(r,\max\{r,a_i(r)\})$. If it contains a selected $q_n$ then
$n\le r$ or $n\le a_i(r)$, since $p(r,n)$ fails. The finite exclusions
therefore force $q_n=q_r$.

By property D choose an open $V_i$ containing $E_i$ whose closure
misses $F$. For $n\in D(a_i)$ choose $t_i(n)$ with
$U(n,t_i(n))\subseteq V_i$ and assign zero elsewhere. Let $g\ge b$
be the resulting common bound. We claim
$$
W=\bigcup_n U(n,g(n))
$$
has closure disjoint from $F$.

Otherwise first countability gives a sequence $w_j\to x\in F$ with
$w_j\in U(s_j,g(s_j))$. Each fixed first neighbourhood $U(r,0)$
eventually misses the sequence, since its closure misses $F$. Thus
$s_j\to\infty$. Moreover, for fixed $r$ and large $j$, membership
of $q_{s_j}$ in $U(r,0)$ would imply $w_j\in U(r,0)$ by the choice
of $b$. Hence $p(r,s_j)$ holds eventually. Selection gives a single
$i$ and infinitely many $j$ with $s_j\in D(a_i)$ and
$t_i(s_j)\le g(s_j)$. For all these $j$ we have $w_j\in V_i$,
contradicting $x\notin\overline{V_i}$. This proves the claim.
Use $W$ and the complement of its closure as the two neighbourhoods.

*From pseudonormality.* The required separation already holds for
every countable closed set. $\blacksquare$

---
name: Polish spaces have groupable ω-subcovers
kind: implication
hypotheses: [polish]
conclusion: omega-choose-groupable
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaChooseGroupable.of_polish
---
## Statement

Every [Polish](../properties/polish.md) space has the
[groupable ω-subcover property](../properties/omega-choose-groupable.md).

## Proof

Let $\mathcal U$ be an $\omega$-cover of a Polish space $X$. Each finite power
$X^d$ is second countable, so the cover of $X^d$ by the sets $U^d$ has a
countable subcover. Collecting the corresponding members of $\mathcal U$ for
all $d$ gives a countable $\omega$-subcover. It remains an $\omega$-cover
after any finite deletion, since we can enlarge the finite set to be covered
by one point missed by each deleted member. Enumerate it without repetitions
as $(U_i)_{i\in\mathbb N}$.

The disjoint union of all the $X^d$, including the empty tuple, is a nonempty
Polish space. Take a continuous surjection onto it from Baire space
$\mathbb N^{\mathbb N}$. Let $T_i$ be the open set of parameters whose tuple
lies entirely in $U_i$. Any two parameters belong together to infinitely many
$T_i$, by applying the preceding observation to the union of their tuples.

Call a set $A$ of parameters bounded if there is a function $f$ such that
each $x\in A$ belongs to some $T_i$ with $n\le i\le f(n)$ for every sufficiently
large $n$. Countable unions of bounded sets are bounded, by taking at $n$
the maximum of the first $n+1$ bounds.

For any unbounded $A$ there is an arbitrarily large cutoff $a$ such that
$$
A\setminus\bigcup_{a\le i\le m}T_i
$$
remains unbounded for every $m$. Otherwise, for each large $a$ choose an
endpoint $m(a)$ making this difference bounded. A bound for the union of
the differences, enlarged at $a$ to at least $m(a)$, then bounds $A$.

Suppose Baire space is unbounded. Start with two copies $A,B$ and such cutoffs
$a\le b$. At step $n$, remove from $A$ all the sets $T_i$ for $a\le i\le b$.
Fix the $n$th coordinate on an unbounded part of what remains, which is
possible by the countable union observation. Replace $A$ by that part
and choose a new cutoff with the same unboundedness property $a'>b$. Do the same for $B$, removing the sets
$T_i$ for $b\le i\le a'$ and choosing a cutoff $b'>a'$.

The fixed coordinates on the two sides determine two parameters, each in
the closure of every successive set on its side. Since $T_i$ is open,
each parameter misses every $T_i$ removed on its side. Hence the two
parameters belong together to no $T_i$ beyond the initial cutoff,
a contradiction.

Take a bound $f$ for Baire space. Put $k_0=0$ and
$k_{n+1}=1+\max\{k_n,f(k_n)\}$. The sets $U_i$ for $k_n\le i<k_{n+1}$
form the required blocks, since every finite set occurs as a tuple.
$\blacksquare$

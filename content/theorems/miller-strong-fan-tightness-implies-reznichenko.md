---
name: Strong fan tightness and the Reznichenko property in the Miller model
kind: implication
hypotheses: [t1, countable-strong-fan-tightness]
conclusion: reznichenko
axioms: [miller-principles]
status: lean
lean: TopologyByExample.ReznichenkoSpace.of_strongFan_miller
lean_proof: "TopologyByExample.ReznichenkoSpace.of_strongFan_miller (X := X) (h := h2) a1"
---
## Statement

Under the [Miller principles](../axioms/miller-principles.md), every
[T₁](../properties/t1.md) space of
[countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
has the [Reznichenko property](../properties/reznichenko.md).

## Proof

Fix $x\in\overline A\setminus A$. Applying strong fan tightness to
the constant sequence of sets $A$ gives a countable subset of $A$
whose closure contains $x$. It is infinite since $X$ is T₁.
Enumerate it without repetitions as $(v_i)_{i\in\mathbb N}$.
Write $S_U=\{i:v_i\in U\}$ for each open neighbourhood $U$ of $x$.

Suppose no disjoint finite blocks in $A$ witness the Reznichenko
property at $x$. For each $g:\mathbb N\to\mathbb N$ some $S_U$
then misses $[n,g(n)]$ for arbitrarily large $n$. Otherwise the
blocks of values with successive index intervals $[n,\max\{n,g(n)\}]$,
starting each just after the previous one, would work.

**Cut points.** We adapt the [argument for groupable covers](miller-k-rothberger-implies-omega-choose-groupable.md).
Take a reaping family $\mathcal B$ of size at most $\aleph_1$.
For $b\in\mathcal B$ put $t_b(j)=\min(b\setminus[0,j])$. Consider
the family of sets
$$
D_b(U)=\{j:S_U\cap[j,t_b(j)]=\varnothing\}
$$
as $U$ varies. For each $f:\mathbb N\to\mathbb N$, taking
$g(n)=\max_{j\le f(n)}t_b(j)$ above gives a $D_b(U)$ containing
$[n,f(n)]$ for arbitrarily large $n$.

By grouping, some infinite $C\subseteq\mathbb N$ is almost contained
in a $D_b(U_b)$ for each $b$. Let $p(i)$ be the last member of $C$
at most $i$, or $0$ if none exists. Whenever $i\in S_{U_b}$ is
sufficiently large, $j=p(i)$ belongs to $D_b(U_b)$, so
$j<t_b(j)<i$. Thus $p(t_b(j))=p(i)$. In particular
$$
p(i)\in p[b]\qquad\text{for all sufficiently large }i\in S_{U_b}.
$$

**Sparse choices.** Each $p[b]$ is infinite since $p(i)$ tends to
infinity. Write $f_b$ for its increasing enumeration, indexed from $0$.
Simultaneous approximation applied to the constant family
$\{f_b:b\in\mathcal B\}$ gives $g$ such that for every $b$ some $n$
satisfies $f_b(n)<g(n)$. Put $d(m)=\max_{n\le m}g(n)$.

Each set $\{v_i:p(i)\ge d(m)\}$ still has $x$ in its closure, since
only finitely many points were removed. Strong fan tightness gives
one choice $v_{i_m}$ from each such set, with $x$ in the closure of
the chosen points. Put $Q=\{p(i_m):m\in\mathbb N\}$. No $p[b]$ is
contained in $Q$. Indeed, for the $n$ above, its first $n+1$ values
are below $g(n)$, while only the first $n$ choices can give values
below $g(n)$.

Apply reaping to $p^{-1}(Q)$. No $b$ is contained in this set, so some
$b$ misses it. But $U_b$ contains $v_{i_m}$ for arbitrarily large
indices $i_m$, since $X$ is T₁ and the chosen points accumulate at $x$.
For such an index, $p(i_m)\in p[b]\cap Q$, a contradiction.
$\blacksquare$

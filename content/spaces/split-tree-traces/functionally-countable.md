---
value: true
status: lean
lean: TopologyByExample.SplitTreeTraces.functionallyCountable
---
Suppose $D\subseteq\mathbb N$ meets infinitely many branches in
infinite sets. Then $D$ contains an infinite thin set. To see this,
take an accumulation point $x$ of these branches in
[Cantor space](../cantor-set/index.md). For each $n$, choose such a
branch $b_n\ne x$ agreeing with $x$ on the first $n$ bits. Take
$e_n>n$ in $D\cap B_{b_n}$ off $B_x$, coding an initial segment of
length greater than $n$. This excludes only finitely many candidates.
The set of the $e_n$ is infinite and misses $B_x$. If $z$ differs
from $x$ at bit $k$, no $e_n$ with $n>k$ lies in $B_z$. This proves
the claim.

Now let $f$ be continuous and real-valued. The odd numbers converge
to $p_A$ for every thin $A\in\mathcal A$, so these points all have a
common value $c$. For an open interval $V$ containing $c$, the set
$$
D_V=\{j\in\mathbb N:f(j)\notin V\}
$$
contains no infinite thin set $E$. Such a set would contradict
continuity at $p_{E\cup O}$. Thus only finitely many branches meet
$D_V$ infinitely often.

Take a countable neighbourhood base of open intervals at $c$. If
$f(p_{B_b})\ne c$, some interval $V$ in the base has closure missing
$f(p_{B_b})$. Then all but finitely many members of $B_b$ lie in
$D_V$. This leaves at most countably many exceptional branches.
Their images, $c$ and the values on the natural numbers account for
the whole range. $\blacksquare$

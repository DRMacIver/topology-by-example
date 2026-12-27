---
property: strongly-zero-dimensional
value: true
status: lean
lean: TopologyByExample.FiniteLevels.Point.strong
lean_proof: 'TopologyByExample.FiniteLevels.Point.strong'
---
Write the disjoint zero sets as the zero sets of $a$ and $b$.
The continuous function $f=|a|/(|a|+|b|)$ is zero on the first
and one on the second. We construct a continuous function $g$
with values in $\{0,1\}$ agreeing with $f$ wherever $f$ takes
either of these values. Then $g^{-1}(0)$ is the desired clopen
set. The case $k\ge n$ is discrete, so put $r=n-k>0$.

*Control on short extensions.* Say that a function on the levels
from $j$ to $n$ satisfies the following condition. For each $s$
and each neighbourhood $U$ of its value, some finite set
$F\subseteq D\setminus s$ ensures that the value at $t$ lies in
$U$ whenever
$$
  s\subseteq t,\qquad |t|\le\min(n,|s|+r),\qquad t\cap F=\varnothing .
$$
On the original levels this is continuity.

*Extending downwards.* Suppose $f$ has this property from
level $j+1$ to $n$, with $j<k$. For $|s|=j$, all but countably
many $f(s\cup\{i\})$ have one common value. Indeed, take a
countably infinite list of distinct $i$ outside $s$. For each
listed $i$ and each positive integer $m$, the values at
$s\cup\{i,l\}$ are within $1/m$ of $f(s\cup\{i\})$ except for
finitely many $l$. Outside the list and all these exceptions, each
$l$ gives that same sequence of pair values, with limit
$f(s\cup\{l\})$ by the condition at $s\cup\{l\}$. Uniqueness of
the limit proves the assertion.

Assign this common value to $s$. If the condition fails at $s$,
take an open neighbourhood $U$ witnessing failure and an open
neighbourhood $W$ with $\overline W\subseteq U$. Recursively
choose offending extensions $t_m$ whose added parts are pairwise
disjoint. At each $t_m$ only finitely many one-element extensions
can have value in $\overline W$. Choose $i$ outside all these
exceptions and all the $t_m$, with $f(s\cup\{i\})=f(s)$.
The sets $t_m\cup\{i\}$ have size at most $j+r+1\le n$.
They extend $s\cup\{i\}$ by at most $r$ elements and eventually
avoid every prescribed finite set disjoint from it. Their values
must eventually lie in $W$, a contradiction. Repeat down to the
empty set.

*Choosing binary values.* Define $g$ in order of increasing size,
maintaining the same condition with the same $r$ on all levels
defined so far. At $y$ look for a proper subset $x$ such that
$$
     g(z)=g(z\cap x)\qquad(z\subsetneq y).
$$
All such $x$ predict the same value $g(x)$, by intersecting any
two of them. Use that prediction if available and zero otherwise,
always giving priority to $f(y)$ if it is zero or one.

When adding a new level, consider any earlier point $x$. Combine
the finite tests for $g$ at all subsets of $x$ on the earlier
levels, discarding the elements of $x$ from their forbidden sets.
Include the test at $x$ keeping $f$ away from $1-g(x)$. If $y$
on the new level extends $x$ by at most $r$ elements and passes
these tests, each $z\subsetneq y$ extends $z\cap x$ by a subset
of those same added elements. Thus $x$ predicts $g(x)$ and the
test on $f$ prevents a conflicting choice. This proves the
condition by induction. Restricting $g$ back to the original
levels gives continuity. $\blacksquare$

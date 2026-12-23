---
name: Images of the scattered rank space that are not realcompact
status: lean
lean: TopologyByExample.Scatter.not_realcompact_of_label
---
## Statement

Let $X$ be the [scattered rank space](../index.md) with rank $r$ and label $h$, and let
$t\in\mathbb R$. Let $q:X\to Y$ and $f:Y\to\mathbb R$ be continuous maps with
$f\circ q=h$. Suppose that each $y\in Y$ with $f(y)=t$ has a neighbourhood $V$ and
a countable ordinal $\delta$ such that $r(x)\le\delta$ whenever $q(x)\in V$. Then $Y$
is not [realcompact](../../../properties/realcompact.md).

## Proof

We construct a proper filter on $X$ along which every continuous
real function is eventually constant. The filter escapes every
bounded set of ranks, and it contains the set of points with label $t$.

**Predictions.** Assign a value $p_i\in\{0,1\}$ to each valid test
by recursion on its stage. At a centred tag put $p_i=0$. At a tag
without a centre put $p_i=1$ if the following condition holds, and
$p_i=0$ otherwise.

> For each countable set $M$ of earlier valid tags there are points
> $b\in A_i$ of arbitrarily high rank with $h(b)=t$ and
> $t_j(b)=p_j$ for all $j\in M$.

We will realise the predictions on any countable family of valid
tags at label $t$ and arbitrarily high rank. The main issue is
to force membership in the inputs with prediction $1$.

**Reducing a neighbourhood.** Suppose $b\in A_i$ has label $t$ and
agrees with the predictions on a set $M$ of earlier valid tags.
There are a finite $K\subseteq M$, a finite set $E$ of ranks and
commands on finitely many tags outside $M$ such that $x\in A_i$
whenever

* $h(x)=t$, $r(x)<r(b)$ and $r(x)\notin E$,
* $t_j(x)=p_j$ for $j\in K$, and
* the code of $x$ obeys the commands.

To see this, choose a basic neighbourhood of $b$ inside $A_i$
using earlier tags. Keep the tests in $M$. For each remaining
centred test taking value $1$ at $b$, prescribe bit $1$ and
require membership in its input. The centre has rank at least
$r(b)$, so this suffices. For a centred test taking value $0$
prescribe bit $0$ and exclude the rank of its centre. For an
uncentred test taking a nonzero value prescribe that constant
function and require membership in its input. At a zero value
prescribe a sufficiently small positive constant, so the test
is in the required neighbourhood of zero whether or not $x$
is in the input.

Expand each required membership in turn using a basic neighbourhood
of $b$ in that input. This process is finite, since it branches
finitely and the stages strictly decrease along each branch.
Repeated prescriptions agree, taking the small positive constant
small enough for all occurrences. This proves the reduction.

**Fresh commands.** Suppose $p_i=1$. There is a countable set $T_i$
of earlier valid tags such that, at every sufficiently high rank
$\delta$, we can do the following for any countable forbidden set
$N$ of tags. Prescribe finitely many commands outside $N$ ensuring
$x\in A_i$ at rank $\delta$ and label $t$ whenever $x$ agrees
with the predictions in $T_i$.

Otherwise start with $T^0=\varnothing$. Choose strictly increasing
bad ranks $\delta_n$ and corresponding forbidden sets $N_n$ for
$T^n$, adding all earlier valid tags of $N_n$ to $T^n$ to form
$T^{n+1}$. By the prediction rule choose $b\in A_i$ of label $t$
above every $\delta_n$, agreeing with the predictions on
$M=\bigcup_n T^n$. Apply the neighbourhood reduction. For some
$n$ the finite set $K$ is contained in $T^n$ and $\delta_n$ misses
$E$. The commands use only earlier valid tags outside $M$, so
they avoid $N_n$. They therefore work at the supposedly bad rank
$\delta_n$, a contradiction.

**Simultaneous realisation.** For an uncentred tag with prediction
zero, the failure of the prediction condition supplies a countable
set $T_i$ of earlier valid tags and a bound above which agreement on
$T_i$ at label $t$ precludes membership in $A_i$. For centred tags
take $T_i=\varnothing$ and use the rank of the centre as bound.

Close the given countable family under $i\mapsto T_i$ by countably
many steps. Choose a rank above all bounds for the resulting
countable set $R$, including the thresholds for fresh commands.
For each tag with prediction $1$ in $R$ in turn choose its finite
commands outside $R$ and all tags used for previously chosen commands.
On $R$ itself prescribe the zero bit and the constant function $1$.
A single code obeys all these prescriptions. At the chosen rank,
label $t$ and this code, induction on the stages shows $t_i(x)=p_i$
for every $i\in R$. Indeed, the predictions on $T_i$ have already
been realised, so the required membership or nonmembership follows.
For centred tags the rank alone suffices.

**The filter.** Require the rank to exceed a given bound and the
tests to agree with the predictions on a given countable family.
Require also label $t$. These conditions form a filter base by simultaneous
realisation.
For a continuous $g:X\to\mathbb R$, take uncentred tags with inputs
$\{x:g(x)<s\}$ for $s\in\mathbb Q$. On a single filter member all
these tests agree with their predictions. Since each input is the
nonzero set of its test, all rational cuts of $g$ are fixed there.
Thus $g$ is constant on that member.

**The limit.** Suppose that $Y$ is realcompact, and embed it as a closed subspace
of a power of the real line. Each coordinate, composed with $q$, is eventually constant
along the filter. So the image of the filter under $q$ converges in the power, and by
closedness it converges to a point $y\in Y$. Since $f\circ q=h$ is $t$ on a member of
the filter, $f(y)=t$. Take $V$ and $\delta$ for $y$ as in the hypothesis. Then
$q^{-1}(V)$ belongs to the filter and contains only points of rank at most $\delta$.
But the points of rank above $\delta$ also form a member of the filter, a
contradiction. $\blacksquare$

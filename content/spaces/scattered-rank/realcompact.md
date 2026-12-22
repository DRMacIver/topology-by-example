---
value: false
status: lean
lean: TopologyByExample.Scatter.not_realcompact
---
We construct a proper filter on $X$ along which every continuous
real function is eventually constant. The filter escapes every
bounded set of ranks.

**Predictions.** Assign a value $p_i\in\{0,1\}$ to each valid test
by recursion on its stage. At a centred tag put $p_i=0$. At a tag
without a centre put $p_i=1$ if the following condition holds, and
$p_i=0$ otherwise.

> For each countable set $M$ of earlier valid tags there are points
> $b\in A_i$ of arbitrarily high rank with $h(b)=0$ and
> $t_j(b)=p_j$ for all $j\in M$.

We will realise the predictions on any countable family of valid
tags at label zero and arbitrarily high rank. The main issue is
to force membership in the inputs with prediction $1$.

**Reducing a neighbourhood.** Suppose $b\in A_i$ has label zero and
agrees with the predictions on a set $M$ of earlier valid tags.
There are a finite $K\subseteq M$, a finite set $E$ of ranks and
commands on finitely many tags outside $M$ such that $x\in A_i$
whenever

* $h(x)=0$, $r(x)<r(b)$ and $r(x)\notin E$,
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
$x\in A_i$ at rank $\delta$ and label zero whenever $x$ agrees
with the predictions in $T_i$.

Otherwise start with $T^0=\varnothing$. Choose strictly increasing
bad ranks $\delta_n$ and corresponding forbidden sets $N_n$ for
$T^n$, adding all earlier valid tags of $N_n$ to $T^n$ to form
$T^{n+1}$. By the prediction rule choose $b\in A_i$ of label zero
above every $\delta_n$, agreeing with the predictions on
$M=\bigcup_n T^n$. Apply the neighbourhood reduction. For some
$n$ the finite set $K$ is contained in $T^n$ and $\delta_n$ misses
$E$. The commands use only earlier valid tags outside $M$, so
they avoid $N_n$. They therefore work at the supposedly bad rank
$\delta_n$, a contradiction.

**Simultaneous realisation.** For an uncentred tag with prediction
zero, the failure of the prediction condition supplies a countable
set $T_i$ of earlier valid tags and a bound above which agreement on
$T_i$ at label zero precludes membership in $A_i$. For centred tags
take $T_i=\varnothing$ and use the rank of the centre as bound.

Close the given countable family under $i\mapsto T_i$ by countably
many steps. Choose a rank above all bounds for the resulting
countable set $R$, including the thresholds for fresh commands.
For each tag with prediction $1$ in $R$ in turn choose its finite
commands outside $R$ and all tags used for previously chosen commands.
On $R$ itself prescribe the zero bit and the constant function $1$.
A single code obeys all these prescriptions. At the chosen rank,
label zero and this code, induction on the stages shows $t_i(x)=p_i$
for every $i\in R$. Indeed, the predictions on $T_i$ have already
been realised, so the required membership or nonmembership follows.
For centred tags the rank alone suffices.

**The filter.** Require the rank to exceed a given bound and the
tests to agree with the predictions on a given countable family.
These conditions form a filter base by simultaneous realisation.
For a continuous $f:X\to\mathbb R$, take uncentred tags with inputs
$\{x:f(x)<q\}$ for $q\in\mathbb Q$. On a single filter member all
these tests agree with their predictions. Since each input is the
nonzero set of its test, all rational cuts of $f$ are fixed there.
Thus $f$ is constant on that member.

A closed embedding into a power of the real line would take the
filter to one converging in every coordinate, hence in the product.
Closedness would place the limit in the image, giving a limit in
$X$. But the centred test with input $X$ at any point gives it a
neighbourhood of bounded rank. $\blacksquare$

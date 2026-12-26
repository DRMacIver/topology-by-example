---
name: Choice of the branches
status: lean
lean: TopologyByExample.SplitRationals.complete
order: 1
---
## Statement

Under the [continuum hypothesis](../../../axioms/ch.md) the chosen family
has pairwise finite intersections, detects every positive set of bounded
height, and for each undetected bounded set has a disjoint branch
of cut zero. Every countable subfamily of branches of cut zero is
met by a single branch.

## Proof

Write $\omega_1$ for the first uncountable ordinal. In $\omega_1$ stages
list all subsets of $X$ and, interspersed with them, a second copy of
$\omega_1$. This is possible since $X$ is countably infinite and
$2^{\aleph_0}=\aleph_1$. At each stage add one branch meeting each
earlier branch in only finitely many points.

Call a point *available* for a given finite list of earlier branches if
it lies outside them all. Every nonempty open interval of positive
heights contains the height of an available point, by the interval
argument in the [definition](../index.md). In the tests for positivity
at this stage use only earlier branches. Number those branches injectively
by natural numbers. When selecting a sequence of available points,
at step $n$ avoid all earlier branches numbered at most $n$.

*Detecting a positive set.* Suppose the stage lists a positive $K$ of
bounded height. Call $t\geq 0$ *good* if for every $b>t$ and every finite
list of earlier branches there is an available point outside $K$ of
height in $(t,b)$. All sufficiently large $t$ are good. The infimum $r$
of the good heights is good, since for $b>r$ one may choose a good
$t<b$ and use $(t,b)\subseteq(r,b)$.

For every finite list of earlier branches, available points of $K$ have
positive heights arbitrarily close to $r$ and different from $r$. For
$r=0$ this is positivity. For $r>0$, given $a<r$ take
$\max(a,0)<d<r$. Since $d$ is not good, some $e>d$ and some finite list
of earlier branches have the property that all points of height in
$(d,e)$ outside those branches belong to $K$. Choose a point of height
in $(d,\min(e,r))$ avoiding both lists.

Take $r$ as the cut. At step $n$ choose one available point of $K$ as
above with height within $1/(n+1)$ of $r$ and one available point outside
$K$ of height in $(r,r+1/(n+1))$. Use their respective ranges as the lower
and upper parts. Both ranges are infinite since the heights approach $r$
without attaining it. This branch detects $K$.

*Avoiding a set.* If the listed set $K$ is bounded but not positive,
its complement is positive. Indeed, for some $a>0$ the points of $K$
with heights in $(0,a)$ lie in finitely many earlier branches. One
can avoid these along with any further finite list at arbitrarily
small positive heights. Choose available points outside $K$ with
heights in $(0,1/(n+1))$ and use their range as the upper part of a
branch with cut zero and empty lower part. At a stage listing an
unbounded set make the same choice with no restriction from $K$.

*Meeting earlier branches.* At a stage from the second copy of
$\omega_1$, first choose an upper part at cut zero as in the unrestricted
case. For every earlier branch $C$ of cut zero, say numbered $n$, choose
$x_C\in U_C$ of height less than $1/(n+1)$, outside the new upper part
and all earlier branches numbered below $n$. These requirements exclude
only finitely many points of $U_C$. Take the $x_C$ as the lower part.
Only finitely many of them have heights above any fixed positive bound.
An earlier branch numbered $m$ can contain only those $x_C$ with $n\le m$.

*The resulting family.* Every branch meets each earlier branch finitely
by the choices of points. A positive set for the final family was
positive when listed, so every such bounded set was detected. Each
bounded set not detected then was avoided by a branch of cut zero.
A countable subfamily comes from a bounded set of stages, since a
countable union of countable ordinals is countable. The stages from
the second copy are uncountable, so one comes later than all of those
stages. Its branch meets each member of the subfamily of cut zero.
$\blacksquare$

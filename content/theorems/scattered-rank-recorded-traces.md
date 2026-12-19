---
name: Realising the recorded open traces in the scattered rank space
kind: general
concerns:
  properties: [scattered, zero-dimensional]
  spaces: [scattered-rank-single-quotient, scattered-rank-double-quotient]
status: lean
lean: TopologyByExample.Scatter.reflect_root
---
## Statement

Use the [scattered rank construction](../spaces/scattered-rank-single-quotient/index.md)
before collapse. For a tag $i$ write $\eta_i$ for its stage and $A_i$ for
its input. A tag is valid if $A_i$ is open at its stage. For open $P$ in
the real line let $d_P$ be distance to the complement of $P$, using the
constant one for the whole line.

A *condition* $p$ has a countable partial assignment $i\mapsto P_i$ of
subsets of the line to tags, called the root, and at each rank $\alpha$
a countable partial assignment of commands to tags, called the row at
$\alpha$. A command prescribes the bit and continuous function read at
a tag. Each tag must be absent from all sufficiently late rows. A
strengthening below a stage $\xi$ extends the root at all tags of stages
less than $\xi$ and extends the rows from some rank onwards.

A point $x$ passes the tests below $\xi$ if its code obeys the commands
at its rank below $\xi$ and it meets the following requirements at root
tags of stages below $\xi$.

* At a tag with centre, $x\notin C_i$.
* At a tag without centre, $f_i(x)=d_{P_i}(h(x))$.

The formulas for $C_i,f_i$ apply to any tag even if it was not used in
the topology. For arbitrary $P_i$ use the same distance formula as for
open sets. Fix a countable base of the real line. The *trace* of $W$ below
$\xi$ is the union of the basic open sets $J$ such that, at all sufficiently
large ranks, every point passing the tests below $\xi$ with label in $J$
belongs to $W$.

Call $p$ legal below $\xi$ if, for each root tag $i$ below $\xi$, the
tag is valid and every strengthening below $\eta_i$ legal below $\eta_i$
gives $A_i$ the trace $P_i$ below $\eta_i$. This recursion involves only
smaller stages. In particular $p$ itself is legal below each smaller bound
and every recorded $P_i$ below $\xi$ is open.

If $p$ is legal below $\xi$, there is a set-theoretic section $b$ of $h$ with
$b^{-1}(A_i)=P_i$ for every tag $i$ of its root below $\xi$.

## Proof

We use two facts from the
[approximation argument](../spaces/scattered-rank-single-quotient/results/inseparable-fibres.md).
Any countable collection of valid tags below $\xi$ can be included
in the root by a legal strengthening. Also, fix a root tag $i$ below
$\xi$ and a basic open set $J$ not contained in $P_i$. At infinitely many
ranks $\alpha$ there is a countable set $D_\alpha$ of earlier valid tags
such that no finite commands on earlier valid tags outside $D_\alpha$
ensure membership in $A_i$ among points at rank $\alpha$ passing the
tests below $\eta_i$ with label in $J$. Here earlier means strictly
below the stage of $i$.

Starting at $p$, form successive legal strengthenings. For every root
tag below $\xi$ and basic open set as above, choose countably infinitely
many such ranks and their corresponding sets $D_\alpha$. Put all tags
in these sets into the next root. After countably many steps let $M$
be the union of the root domains below $\xi$.

Take a countable ordinal $\delta$ above the chosen ranks and the ranks
of centres from $M$. Require also that the rows at $\delta$ extend
one another and avoid $M$. Finally, for each condition in the sequence
and each root tag $i$ below $\xi$, require that every point of rank
$\delta$ passing its tests below $\eta_i$ with label in $P_i$ belongs to
$A_i$. This holds eventually by the definition of the trace and
countability of the base. All these countably many requirements hold
on a single tail of ranks. Choose a code $z$ obeying all the rows at
$\delta$ and giving $(0,d_{P_i})$ at each $i\in M$. Put $b(t)=(\delta,t,z)$.

We prove $b(t)\in A_i$ exactly when $t\in P_i$, by induction on $\eta_i$
for $i\in M$. Earlier root tests hold at $b(t)$ by the induction
hypothesis and choice of code. Thus the requirement at $\delta$ gives
membership in $A_i$ if $t\in P_i$.

Conversely, if $b(t)\in A_i$, take a basic neighbourhood of $b(t)$ inside $A_i$
at the input stage given by finitely many tests. Retain label tests and tests on $M$. Replace all
other tests by commands and possibly earlier input requirements as follows.

* For membership in a centred generator prescribe bit one and require
  membership in its input. Its centre has rank at least $\delta$, so
  this works at every lower rank. For nonmembership prescribe bit zero
  and exclude the rank of the centre.
* For a function test with nonzero value at $b(t)$ prescribe that
  constant and require membership in its input. For value zero prescribe
  a small positive constant in the tested open set. This works whether
  or not a point belongs to the input.

Expand required inputs about $b(t)$ in the same way. This ends since
branching is finite and stages strictly decrease. Repeated commands
are compatible by taking the same sufficiently small positive constant
throughout. When the retained root tests hold, the retained restrictions
on the label are open by continuity of the functions $d_{P_j}$. Take
a basic open $J$ containing $t$ inside them.

At a step where $i$ and all retained tags are in the root these finite
commands outside $M$ would force membership in $A_i$ over $J$ among
points passing the tests below $\eta_i$, at every rank below $\delta$
except the finitely many excluded. If $J$ were not contained in $P_i$,
one of the infinitely many ranks chosen at this step would avoid all
these exceptions. Its forbidden set is contained in $M$, contradicting
the choice of the rank. Hence $t\in P_i$ as required. $\blacksquare$

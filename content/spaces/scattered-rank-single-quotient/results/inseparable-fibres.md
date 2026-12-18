---
name: No clopen separator between the fibres
status: lean
lean: TopologyByExample.Scatter.no_separator
---
## Statement

In the space $X$ before collapse, no clopen set contains $F_0$ and misses $F_1$.

## Proof

Suppose $W$ were such a set. For a suitable rank $\delta$ and code $z$,
both $W$ and its complement will pull back to open sets under
$t\mapsto b_t=(\delta,t,z)$. These sets would separate $0$ and $1$ in
the connected real line. The choice of $\delta,z$ depends on $W$.

Write $d_P$ for the distance to the complement of an open set
$P\subseteq\mathbb R$, with $d_{\mathbb R}=1$. Its positive set is $P$.
Only tags used in generating the topology will be needed. A *command* at a
tag prescribes the pair consisting of its bit and continuous function.

**Approximations.** Up to a stage $\xi$, use the tags of stages strictly
below $\xi$. An approximation $p$ gives each of countably many tags $i$
an open set $P_i$ in the line. Call this assignment the *root*. At each
rank $\alpha$, also prescribe commands at countably many tags. Each
tag receives such commands only at a bounded set of ranks. A stronger
approximation extends the root and, at all sufficiently large ranks, extends
the prescriptions.

A point passes the tests of $p$ up to $\xi$ if its code obeys the prescriptions
at its rank for the tags in use and it passes the root tests on these tags.
For a root tag with a centre the test is $x\notin C_i$. For a blank the
test is $f_i(x)=d_{P_i}(h(x))$. The *trace* of $A\subseteq X$ is the union
of all rational open intervals $J$ such that, at every sufficiently large
rank, all points passing these tests with label in $J$ belong to $A$.
One bound works for the entire trace since the intervals are countable in
number. Strengthening can only enlarge a trace.

An approximation *decides* $A$ if its trace cannot grow under any legal
strengthening. Legality is defined recursively. For each root tag $i$ at
stage $\eta$, restriction to the stages below $\eta$ must be legal there
and decide the input of $i$ with trace $P_i$.

A countable sequence of successive legal strengthenings has a common
legal strengthening. Unite the roots. Above a common bound for all the
extension thresholds, unite the prescriptions rank by rank, using empty
prescriptions below the bound. Each tag still receives commands only at
boundedly many ranks. Legality follows by induction on the stage, since
every decision persists under legal strengthening. By the same induction
a strengthening on an initial segment extends to the whole approximation
by keeping later entries unchanged.

To decide any set, consider each rational interval in turn, strengthening
to put it inside the trace whenever possible. A common strengthening then
decides the set, since any larger open trace would contain some further
rational interval. Thus one can add any tag to the root by first deciding
its input at its own stage and recording the resulting trace. Iteration
allows the addition of any countable family.

**Obstructions.** Fix a root tag $i$ with input $A$ and a rational
interval $J\not\subseteq P_i$. Use only stages below that of $i$. At
infinitely many ranks $\alpha$ there is a countable set $D_\alpha$ of
tags with the following property. No finite prescription outside
$D_\alpha$ suffices to ensure membership in $A$ for all points of rank
$\alpha$ passing the tests of $p$, obeying the finite prescription and
having label in $J$.

Indeed, otherwise at every sufficiently large rank such a finite
prescription could be chosen avoiding any prescribed countable set.
Choose them recursively, avoiding both the existing prescriptions at the
current rank and all tags used in earlier choices. Each rank has only
countably many predecessors. Adjoining these prescriptions preserves
legality by induction on the stage, and puts $J$ in the trace, contrary
to the decision.

Start with an approximation containing two root tags with inputs $W$
and $X\setminus W$ at a stage where both are available. For each root tag
and interval as above, select countably infinitely many obstructing ranks
and put all their sets $D_\alpha$ into the next root. Repeat this step
countably often. Write $M$ for the union of the root domains.

Choose a countable ordinal $\delta$ above all selected ranks and all
ranks of centres in $M$. Take it also above the bounds for successive
extensions, the bounds on prescriptions at tags in $M$ and the thresholds
in the trace inclusions for every root input at its own stage throughout
the sequence. Only countably many bounds occur. At $\delta$ the
prescriptions therefore extend one another and avoid $M$. Choose a single
code $z$ satisfying them all and assigning $(0,d_{P_i})$ at each $i\in M$.

**Reading the tests.** By induction on the stages of tags $i\in M$,
membership of $b_t$ in their inputs $A$ is equivalent to $t\in P_i$.
Indeed, the earlier root tests hold at $b_t$ by induction. All their
centres are below $\delta$, and at a blank the function $d_{P_j}$ is
nonzero precisely on the recorded set. Thus $t\in P_i$ gives $b_t\in A$
by the trace inclusion.

Conversely suppose $b_t\in A$. Choose a finite basic neighbourhood inside
$A$ using earlier tags. Retain tests on labels and on tags in $M$.
Eliminate other tests by the following rules.

* For membership in $C_j$, prescribe bit $1$ and require membership in
  its input. Its centre has rank at least $\delta$, so this suffices at
  all lower ranks. For nonmembership prescribe bit $0$ and exclude the
  rank of its centre.
* For a function test prescribe the constant $f_j(b_t)$ if this value
  is nonzero, requiring membership in the input. If it is zero, prescribe
  a sufficiently small positive constant. The test then holds both on
  and off the input.

Expand each required input by choosing a basic neighbourhood of $b_t$
inside it. This process ends after finitely many tests by finite branching
and strict decrease of stages. Repeated tests on the same tag agree in
their prescriptions, taking the positive constant small enough for all
tests at zero.

Take an approximation in the sequence whose root contains $i$ and all
retained tags. The retained tests hold throughout some rational interval
$J$ about $t$ when evaluated by the root functions and the label, since
these are continuous and all retained clopen tests require nonmembership.
Thus at every rank below $\delta$ except finitely many, the finite
prescription outside $M$ ensures membership in $A$ for points passing this
approximation's tests below the stage of $i$ with label in $J$. If
$J\not\subseteq P_i$, infinitely many obstructing ranks for this
approximation lie below $\delta$ with their forbidden sets inside $M$.
This is impossible. Hence $t\in P_i$, completing the induction.

The two initial tags now give the asserted separation of the real line,
a contradiction. $\blacksquare$

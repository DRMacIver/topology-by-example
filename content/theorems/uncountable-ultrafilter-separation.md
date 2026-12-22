---
name: Simultaneous separation on an uncountable alphabet
kind: general
concerns: {properties: [rigid, countable-sets-closed]}
status: lean
lean: TopologyByExample.LargeBlockTrees.simultaneous
---
## Statement

Let $A$ be a set of uncountable cardinality $\kappa$, and let
$P=A\sqcup\{*\}$. Take the alphabet $D$ of triples $(F,H,a)$
where $F$ is a finite subset of $A$, $H$ is a finite family of
finite subsets of $A$, and $a\in A$.

There are ultrafilters $u_x$ on $D$, for $x\in P$, each extending
the cocountable filter, such that for every $x$ and every $g:D\to D$
there is a set $B$ belonging to every $u_y$ with $y\ne x$ and
satisfying $g^{-1}(B)\notin u_x$.

## Proof

Use the [simultaneous separation argument](simultaneous-ultrafilter-separation.md)
with $2^\kappa$ tests and the cocountable filter as the initial
filter at every point. For $R\subseteq A$ the test at $(F,H,a)$ is
whether $R\cap F\in H$. Each finite pattern of test results occurs
at $\kappa$ letters. Choose $F$ so that the sets in the pattern have
distinct traces, put their positive traces in $H$, and vary $a$.
Thus every pattern occurs in every initial filter member.

Maintain this condition for the tests still available. To decide a
set $C$ in one filter, first try adjoining $C$. If the condition
fails, some member of that filter misses $C$ on a finite pattern.
Retire the tests of this pattern and adjoin the complement of $C$.
Indeed one can intersect with that member and impose the retired
pattern alongside any remaining finite pattern.

Process the pairs $(x,g)$ in the initial ordinal of $2^\kappa$.
At each step let $E$ be the truth set of an available test. Decide
$g^{-1}(E)$ in filter $x$. Take $B=D\setminus E$ for a positive
decision and $B=E$ otherwise. Adjoin $B$ to every other filter,
using only the chosen test there. Retire the chosen test and those
spent in the decision across all filters.

Take unions at limits. At each step fewer than $2^\kappa$ tests
have been used, since each earlier step consumed only finitely
many. Extend the final filters to ultrafilters. All the decisions
persist. $\blacksquare$

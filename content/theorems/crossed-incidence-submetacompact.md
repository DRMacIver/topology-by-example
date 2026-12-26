---
name: Submetacompact crossed extensions of incidence spaces
kind: general
concerns:
  properties: [submetacompact]
  operators: [crossed-extension]
status: lean
lean: TopologyByExample.ScottIncidence.Pattern.submetacompact_crossed
---
## Statement

Let $X$ be an [incidence space built from chains with tests](scott-incidence-spaces.md).
Thus the open test sets $P_{i,n}$ decrease with $n$, and for each test
$t$ there is some $n$ with $t\notin P_{i,n}$ for every label $i$.
Then its [crossed extension](../operators/crossed-extension.md)
is [submetacompact](../properties/submetacompact.md).

## Proof

Restrict an open cover of the extension to $X$. In the
[refinements by branch tails](scott-incidence-covers.md), replace
each initial threshold $f(i)$ by $\max\{f(i),n\}$ at stage $n$.
At each test $t$ all sufficiently late tails miss $t$ simultaneously,
by the uniform bound at $t$. Only the neighbourhood of the root
remains there. Every other point meets only finitely many members
at every stage.

[Lift each refinement](crossed-extension-metacompact.md) and add
a point-finite open refinement on the columns. A point in a column
can meet a lifted set only through one of finitely many roots $r_x$.
Choose a stage past the finite-order thresholds at all the corresponding
points $x$. Only finitely many members of the combined refinement then
contain the given point. The traces on $X$ already have the required
property. $\blacksquare$

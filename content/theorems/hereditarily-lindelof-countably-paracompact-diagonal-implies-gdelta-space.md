---
name: Closed sets in countably paracompact hereditarily Lindelöf spaces with a $G_\delta$ diagonal
kind: implication
hypotheses: [hereditarily-lindelof, countably-paracompact, gdelta-diagonal]
conclusion: gdelta-space
status: lean
lean: TopologyByExample.GDeltaSpace.of_hereditarilyLindelof_diagonal
---
## Statement

Every [hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
[countably paracompact](../properties/countably-paracompact.md) space
with a [$G_\delta$ diagonal](../properties/gdelta-diagonal.md)
is a [$G_\delta$ space](../properties/gdelta-space.md).

## Proof

Write the diagonal as a countable intersection of open sets in $X^2$.
For each such open set, cover $X$ by open sets whose squares lie inside it
and take a countable subcover. Together the subcovers give a countable
family $\mathcal B$ of open sets separating ordered pairs. For $x\ne y$,
one of the open sets in the intersection misses $(x,y)$, so any member of
the corresponding subcover containing $x$ misses $y$.

Fix an open set $U$ and $x\in U$. The sets $U\cup B$, for
$B\in\mathcal B\cup\{\varnothing\}$ missing $x$, form a countable open
cover. Choose a locally finite open refinement. Some open neighbourhood
$V$ of $x$ meets only finitely many members of this refinement.
These members cover $\overline V$, since any open set meeting the
closure meets $V$. Hence
$$
x\in \overline V\setminus M\subseteq U
$$
for a finite union $M$ of members of $\mathcal B$ missing $x$.

There are only countably many possible $M$. For each one take all open
$V$ with $\overline V\setminus M\subseteq U$. Their union is Lindelöf,
so countably many suffice for that union. The corresponding closed sets
$\overline V\setminus M$, over all $M$, cover $U$ and lie in $U$.
Taking complements gives the result. $\blacksquare$

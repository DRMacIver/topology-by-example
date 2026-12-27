---
name: 'Continuity of a compact set and its boundary'
kind: general
concerns: {properties: [compact, t2]}
status: lean
lean: TopologyByExample.continuousAt_nonemptyCompacts_of_stable_interior
---
## Statement

Let $B_x$ and $A_x=\partial B_x$ be nonempty compact subsets of a
Hausdorff space $Y$ depending on $x\in X$. At $a\in X$ suppose that

* every open set meeting $A_a$ meets all nearby $A_x$,
* every open set containing $B_a$ contains all nearby $B_x$,
* for every $z\in\operatorname{int} B_a$ the point $(a,z)$ is interior
  to $S=\{(x,y):y\in B_x\}$.

Then $A$ and $B$ are both continuous at $a$ for the Vietoris topology.

## Proof

Continuity for this topology amounts to persistence of intersections
with open sets and persistence of containment in open sets.
An open set meeting $B_a$ meets either $A_a$ or the interior of $B_a$.
In the first case use the first hypothesis and $A_x\subseteq B_x$,
in the second the third hypothesis.

For the remaining condition let $U$ be open and contain $A_a$.
Then $\{a\}\times B_a$ lies in the open set
$\operatorname{int}S\cup(X\times U)$. By compactness there are open
neighbourhoods $W$ of $a$ and $V$ of $B_a$ whose product lies in
this open set. Shrink $W$ so that $B_x\subseteq V$ throughout $W$.
If $x\in W$ and $y\in A_x$, then $(x,y)$ cannot be interior to $S$,
since this would put $y$ in the interior of $B_x$. Hence $y\in U$. $\blacksquare$

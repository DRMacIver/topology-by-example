---
value: false
status: lean
lean: TopologyByExample.Spaces.RigidTree.not_lindelofSpace
---
Let $x$ be a word and $A$ a set of fewer than $\kappa(x)$ children of $x$. Then $A$ is closed. At
$x$, the set $B(x, S)$, for $S$ the set of letters $i$ with $ix \in A$, misses $A$. At a word
$z \neq x$ that $x$ extends, all words extending $x$ lie above one child of $z$, and deleting that
child gives a basic neighbourhood of $z$ missing $A$. At any other point
$z \notin A$, the set $B(z, \emptyset)$ misses $A$. Every subset of $A$ is again such a set, so $A$ is
closed and discrete. Now choose words $x$ and $y$ with $\kappa(y) < \kappa(x)$; a set of $\kappa(y)$
children of $x$ is an uncountable closed discrete set, which rules out the Lindelöf
property. $\blacksquare$

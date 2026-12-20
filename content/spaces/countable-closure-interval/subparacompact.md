---
value: true
status: lean
lean: TopologyByExample.CountableClosureInterval.subparacompact
---
Fix an open cover $\mathcal{U}$ of $X$. As in the
[first move of the Menger game](strategically-menger.md), take finitely
many open sets $U_x$ covering $J$, each with a countable closed subset
$C_x$ of $J$ such that $U_x\setminus C_x$ lies in a member of
$\mathcal{U}$.

Each $U_x\setminus C_x$ is open in $J$, hence a countable union of
closed sets in $J$. Indeed, unless it is all of $J$, take the sets of
points at distance at least $1/n$ from its complement for positive
integers $n$. These closed sets remain closed in $X$. Add the singletons
of the at most countably many points outside the chosen differences.
This gives a countable closed refinement covering $X$.

For each closed set $F$ of this refinement, keep one member of
$\mathcal{U}$ containing $F$ and delete $F$ from every other member.
The resulting open cover refines $\mathcal{U}$ and covers each point
of $F$ exactly once. Listing these covers, with repetitions if needed,
gives the required sequence. $\blacksquare$

---
name: Refining a countably complete filter on a strategically Menger space
kind: general
concerns: {properties: [strategically-menger]}
status: lean
lean: TopologyByExample.CoverGames.Wins.refine_open_covers
---
## Statement

Let $\mathcal F$ be a proper countably complete filter on a
[strategically Menger](../properties/strategically-menger.md) space
$X$. There is a proper countably complete filter $\mathcal G$ containing
$\mathcal F$ such that every open cover of $X$ has a finite subfamily
whose union belongs to $\mathcal G$.

## Proof

Fix a winning strategy. At each finite history $p$ consider the family
of sets
$$
C(p,\mathcal U)=\bigcup\{\text{members selected in response to }\mathcal U
                        \text{ after }p\},
$$
where $\mathcal U$ ranges over the open covers of $X$. If at some history
we can adjoin all these sets to $\mathcal F$ and close under countable
intersections and supersets without obtaining the empty set, we are done.

Otherwise, for each $p$ there is $A_p\in\mathcal F$ disjoint from an
intersection of countably many of the sets $C(p,\mathcal U)$. Indeed, among countably
many generators with empty intersection we can combine all the members
of $\mathcal F$ into one by countable completeness.

Starting with the empty history, build a tree by appending just these
countably many covers at each node. The tree is countable. Choose $x$
in the intersection of the $A_p$ over its nodes, using countable
completeness and properness. At every node some successor gives a response
missing $x$. Following such successors produces a play in which $x$ is
never covered, a contradiction. $\blacksquare$

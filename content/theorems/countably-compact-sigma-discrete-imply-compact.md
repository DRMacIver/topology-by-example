---
name: Countably compact $\sigma$-discrete spaces are compact
kind: implication
hypotheses: [countably-compact, sigma-discrete]
conclusion: compact
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.compact_of_countablyCompact
---
## Statement

Every [countably compact](../properties/countably-compact.md)
[$\sigma$-discrete](../properties/sigma-discrete.md) space is
[compact](../properties/compact.md).

## Proof

If the space is not compact, choose a family of closed sets
with the finite intersection property and empty intersection.
By Zorn's lemma extend it to a maximal such family $\mathcal M$.

We show that every discrete subspace $D$ misses some member of
$\mathcal M$. Let $U$ be the union of all open sets meeting $D$
in at most one point. Since $D$ is discrete, $D\subseteq U$.
If $X\setminus U$ belongs to $\mathcal M$ we are done.
Otherwise, by maximality and closure under finite intersections,
some $C\in\mathcal M$ lies in $U$.

Now $C\cap D$ is finite. Otherwise an injective sequence in
$C\cap D$ would have a cluster point in $C$ by countable
compactness. That point lies in $U$ and therefore has an
open neighbourhood meeting the sequence in at most one term.
For each of the finitely many points of $C\cap D$, choose
a member of $\mathcal M$ missing that point. Intersecting
these members with $C$ gives a member missing $D$.

Take a countable cover by discrete subspaces. For each of them
choose a member of $\mathcal M$ missing it. The chosen members
have empty intersection, contrary to countable compactness.
$\blacksquare$

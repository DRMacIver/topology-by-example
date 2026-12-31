---
name: Lindelöfness from countable extent and a countable homeomorphism group under countable metacompactness
kind: implication
hypotheses: [countable-homeomorphism-group, meta-lindelof, countably-metacompact, countable-extent]
conclusion: lindelof
status: lean
lean: TopologyByExample.ExceptionalClosedPoints.lindelof_of_meta_countablyMetacompact
---
## Statement

Every [countably metacompact](../properties/countably-metacompact.md)
[meta-Lindelöf](../properties/meta-lindelof.md) space of
[countable extent](../properties/countable-extent.md)
with a [countable homeomorphism group](../properties/countable-homeomorphism-group.md)
is [Lindelöf](../properties/lindelof.md).

## Proof

For $x\in X$, every open set meeting $K=\overline{\{x\}}$ contains $x$.
Thus $K$ is compact. Indeed, taking a point-countable refinement after
adjoining $X\setminus K$ reduces any open cover of $K$ to a countable one,
and after adjoining $X\setminus K$ again a point-finite refinement uses only finitely many
members meeting $K$.

The [set of points with indistinguishable partners](countable-homeomorphism-group-finite-inseparable-points.md)
is finite. Call it $E$. Every singleton closure disjoint from $E$ is
compact and $T_0$, so contains a closed point. As the closure is closed
in $X$, such a point is closed in $X$ too.

Take a point-countable open refinement of any open cover of $X$.
By Zorn's lemma choose a maximal set $C$ of closed points meeting
each member of the refinement at most once. Indeed, unions over chains
retain this property. At any point a member containing it can be made
disjoint from all other points of $C$ by removing at most one closed
point. Thus $C$ has no accumulation point, so it is countable.

Only countably many members of the refinement meet $C\cup E$.
They cover every closed point by maximality of $C$. Hence they meet
every singleton closure and so cover $X$. Choosing a corresponding
member of the original cover for each gives a countable subcover.
$\blacksquare$

---
name: Weak Lindelöfness from pseudocompactness and submetacompactness
kind: implication
hypotheses: [completely-regular, pseudocompact, submetacompact]
conclusion: weakly-lindelof
status: lean
lean: TopologyByExample.weaklyLindelof_of_pseudocompact_submetacompact
---
## Statement

Every [completely regular](../properties/completely-regular.md)
[pseudocompact](../properties/pseudocompact.md)
[submetacompact](../properties/submetacompact.md) space is
[weakly Lindelöf](../properties/weakly-lindelof.md).

## Proof

Let $\mathcal V_n$ be open covers refining a given open cover, chosen
so that each point belongs to only finitely many members of some
$\mathcal V_n$.

For each $n$ there are finitely many members of $\mathcal V_n$ whose
union meets every nonempty open set meeting only finitely many members
of $\mathcal V_n$. Otherwise choose a sequence of such open sets,
each missing all members of $\mathcal V_n$ meeting any earlier set.
Every member meets at most one of the chosen sets, so the sequence is
locally finite. Completely regular spaces admit continuous nonnegative
functions vanishing off each chosen set and taking the value $n+1$ at
some point of the $n$th set. Their sum would be continuous and unbounded.

The sets of points belonging to exactly $m$ members of $\mathcal V_n$,
for $n,m\in\mathbb N$, cover the space. By the
[Baire property](completely-regular-pseudocompact-implies-baire.md),
every nonempty open set contains a nonempty open part $P$ on which
one such set is dense. Take a point of this set in $P$ and intersect
$P$ with the $m$ members containing it. No further member of
$\mathcal V_n$ meets this intersection, by density. Thus the finitely
many members retained for this $n$ have union meeting $P$.

Choosing one original cover member containing each retained member
gives a countable subfamily with dense union. $\blacksquare$

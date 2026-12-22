---
name: T₀ submetacompact spaces of countable extent are Lindelöf
kind: implication
hypotheses: [t0, submetacompact, countable-extent]
conclusion: lindelof
status: lean
lean: TopologyByExample.lindelof_of_submetacompact_countableExtent_t0
---
## Statement

Every [T₀](../properties/t0.md) [submetacompact](../properties/submetacompact.md) space
of [countable extent](../properties/countable-extent.md) is [Lindelöf](../properties/lindelof.md).

## Proof

Every point [specialises to a closed point](t0-submetacompact-nonempty-implies-has-closed-point.md),
so an open family covering the closed points covers the whole space.
We apply the [T₁ selector argument](countable-extent-t1-submetacompact-implies-lindelof.md)
only at these points.

Given an open cover, take open refinements $\mathcal V_n$ witnessing
submetacompactness. Let $S_n$ consist of the closed points belonging to only
finitely many members of $\mathcal V_n$. By Zorn's lemma choose a maximal
$C_n\subseteq S_n$ meeting each member of $\mathcal V_n$ in at most one
point. Unions of chains preserve this condition.

Each $C_n$ has no accumulation point. At any $x$ choose a member of
$\mathcal V_n$ containing $x$. If it contains a point of $C_n$ different from
$x$, remove that closed point. Thus $C_n$ is countable by countable extent.

Only countably many members of $\mathcal V_n$ meet $C_n$, and by maximality
they cover $S_n$. Taking all these members over all $n$ covers every closed
point and hence the space. Replacing each by an original cover member
containing it gives a countable subcover. $\blacksquare$

---
name: T₀ meta-Lindelöf countably metacompact spaces of countable extent are Lindelöf
kind: implication
hypotheses: [t0, meta-lindelof, countably-metacompact, countable-extent]
conclusion: lindelof
status: lean
lean: TopologyByExample.lindelof_of_countableExtent_t0_meta_countablyMetacompact
---
## Statement

Every [T₀](../properties/t0.md) [meta-Lindelöf](../properties/meta-lindelof.md)
[countably metacompact](../properties/countably-metacompact.md) space of
[countable extent](../properties/countable-extent.md) is [Lindelöf](../properties/lindelof.md).

## Proof

Every point [specialises to a closed point](t0-meta-lindelof-countably-metacompact-nonempty-implies-has-closed-point.md).
Thus an open family covering the closed points covers the whole space.

Refine the given cover to a point-countable open cover $\mathcal V$. By Zorn's
lemma take a maximal set $C$ of closed points meeting each member of
$\mathcal V$ at most once. Unions of chains satisfy this same condition.
For any $x$, choose a member containing $x$ and, if it meets $C$ at a point
other than $x$, remove that closed point. This gives a neighbourhood witnessing
that $x$ is not an accumulation point of $C$.

By countable extent, $C$ is countable. Only countably many members of
$\mathcal V$ meet $C$, and these cover all the closed points by maximality.
They therefore cover the space. Replacing each by a member of the original
cover containing it gives a countable subcover. $\blacksquare$

---
name: Non-Noetherian T₀ Toronto spaces failing T₁ are Artinian
kind: implication
hypotheses: [t0, toronto, ~t1, ~noetherian]
conclusion: artinian
status: lean
lean: TopologyByExample.TorontoOrder.artinian_of_not_noetherian
---
## Statement

Every [T₀](../properties/t0.md) [Toronto space](../properties/toronto.md)
which is neither [T₁](../properties/t1.md) nor
[Noetherian](../properties/noetherian.md) is [Artinian](../properties/artinian.md).

## Proof

Such a space is infinite. By the [order classification](toronto-order-classification.md)
it has the upper set or lower set topology of an initial ordinal. The upper
set topology is [Noetherian](compact-t0-toronto-not-t1-implies-noetherian.md),
since each nonempty subspace has a least point. Thus the open sets are
all lower sets.

Let $\mathcal U$ be a nonempty family of open sets. If some member
is proper, take the least point missed by any member. A member missing
that point contains every smaller point and no larger point, so is
least under inclusion. If every member is the whole space, it is
already least. $\blacksquare$

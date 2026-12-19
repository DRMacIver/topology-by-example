---
name: Non-Noetherian countable T₀ Toronto spaces failing T₁ are locally finite
kind: implication
hypotheses: [toronto, countable, t0, ~t1, ~noetherian]
conclusion: locally-finite
status: lean
lean: TopologyByExample.TorontoOrder.locallyFinite
---
## Statement

Every [countable](../properties/countable.md) [T₀](../properties/t0.md)
[Toronto space](../properties/toronto.md) which is neither
[T₁](../properties/t1.md) nor [Noetherian](../properties/noetherian.md)
is [locally finite](../properties/locally-finite.md).

## Proof

Finite spaces are Noetherian. The
[countable order classification](countable-toronto-order-rays.md) thus
leaves the topologies of final and initial segments of $\mathbb N$.
The final segment topology is Noetherian, since every nonempty subspace
has a least point and every open cover has a member containing that
point and hence the whole subspace. In the initial segment topology
each $n$ has the finite open neighbourhood $\{0,\ldots,n\}$.
$\blacksquare$

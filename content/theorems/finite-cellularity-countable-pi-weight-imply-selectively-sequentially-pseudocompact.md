---
name: "Convergent selections from finite cellularity"
kind: implication
hypotheses: [countably-many-regular-open-sets, countable-pi-weight]
conclusion: selectively-sequentially-pseudocompact
status: lean
lean: TopologyByExample.CountablyManyRegularOpenSets.selectivelySequentiallyPseudocompact
---
## Statement

A space with [countably many regular open sets](../properties/countably-many-regular-open-sets.md)
and [countable $\pi$-weight](../properties/countable-pi-weight.md)
is [selectively sequentially pseudocompact](../properties/selectively-sequentially-pseudocompact.md).

## Proof

Some irreducible component meets infinitely many terms of the given
sequence of nonempty open sets, since there are only [finitely many
components](finite-regular-open-algebra.md) of this kind. Pass to this
subsequence $(V_n)$. Take a [sequence $(z_m)$ converging to every point
of the component](finite-cellularity-component-sequences.md). Choose
$m_n\ge n$ with $z_{m_n}\in V_n$, possible since $V_n$ contains some
point to which $(z_m)$ converges. These choices converge to every point
of the same component. Make arbitrary choices in the omitted terms. $\blacksquare$

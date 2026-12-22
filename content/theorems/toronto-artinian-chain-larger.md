---
name: Increasing the size of a Toronto space on a well-order
kind: general
concerns: {properties: [toronto, artinian, hereditarily-connected, t0, lindelof, below-measurable]}
status: lean
lean: TopologyByExample.LowerOrdinal.larger_toronto
---
## Statement

Above any infinite cardinal $\kappa$ there exist both a
[Lindelöf](../properties/lindelof.md) and a non-Lindelöf
[Toronto](../properties/toronto.md), [Artinian](../properties/artinian.md),
[hereditarily connected](../properties/hereditarily-connected.md)
[T₀](../properties/t0.md) space whose cardinality lies
[below every measurable cardinal](../properties/below-measurable.md)
if and only if $\kappa$ does.

## Proof

Write $\kappa=\aleph_\alpha$. By the
[cofinality criterion](toronto-artinian-chain-cardinal.md), we may take
the sizes $\aleph_{\alpha+\omega}$ and $\aleph_{\alpha+1}$ respectively.
It suffices to show that if $\kappa$ lies below every measurable
cardinal then so do these two larger sizes, since the converse is immediate.

The bound passes to successors because $\lambda^+\leq 2^\lambda$ and
the bound [passes to power sets](cardinality-at-most-2-to-c-implies-below-measurable.md).
In particular all the cardinals $\aleph_{\alpha+n}$ for $n<\omega$
have the bound. Take the product of sets of these sizes. Any countably
complete ultrafilter on the product is principal on each coordinate,
so it contains the intersection of countably many coordinate fibres,
which is a singleton. This proves the bound for the product. Its size
is at least the supremum $\aleph_{\alpha+\omega}$, as required.
$\blacksquare$

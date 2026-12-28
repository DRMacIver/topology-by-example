---
name: Local countable $k$-networks in nodec spaces give countable dimension
kind: implication
hypotheses: [nodec, locally-countable-k-network]
conclusion: countable-dimensional
status: lean
lean: TopologyByExample.NodecSpace.countableDimensional_of_locallyCountableKNetwork
---
## Statement

Every [nodec](../properties/nodec.md) space that
[locally has a countable $k$-network](../properties/locally-countable-k-network.md)
is [countable-dimensional](../properties/countable-dimensional.md).

## Proof

Take the [Kolmogorov quotient](../operators/kolmogorov-quotient.md).
It embeds as a subspace by choosing one point in each class, since
open sets are unions of classes. Thus the quotient still
[locally has a countable $k$-network](subspace-locally-countable-k-network.md).
It is $T_0$ and [nodec](kolmogorov-quotient-nodec.md), so it is
[locally countable](nodec-locally-countable-k-network-t0-imply-locally-countable.md)
and hence [σ-discrete](nodec-locally-countable-imply-sigma-discrete.md).
This gives [countable dimension](sigma-discrete-implies-countable-dimensional.md),
which [passes back to the space](kolmogorov-quotient-countable-dimensional.md).
$\blacksquare$

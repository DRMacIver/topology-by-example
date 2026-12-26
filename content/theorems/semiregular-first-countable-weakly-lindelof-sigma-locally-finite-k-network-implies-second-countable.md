---
name: Second countability from a σ-locally finite $k$-network under semiregularity
kind: implication
hypotheses: [semiregular, first-countable, weakly-lindelof, sigma-locally-finite-k-network]
conclusion: second-countable
status: lean
lean: TopologyByExample.SigmaLocallyFiniteKNetwork.secondCountable_of_semiregular
---
## Statement

Every [semiregular](../properties/semiregular.md)
[first countable](../properties/first-countable.md)
[weakly Lindelöf](../properties/weakly-lindelof.md) space with a
[σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md)
is [second countable](../properties/second-countable.md).

## Proof

By the [countable π-base argument](first-countable-weakly-lindelof-sigma-locally-finite-k-network-implies-countable-pi-weight.md),
only countably many network members are somewhere dense. Take the
interiors of the closures of all finite unions of those members.

To see that these open sets form a base, take $x$ in a regular open
set $U$. As in that argument, there is a finite union of network members
containing a neighbourhood $V$ of $x$ and contained in $U$. Take $V$
open. The union $A$ of the somewhere dense members of this finite
family contains a dense subset of $V$, since the remaining members
are nowhere dense. Hence
$$
x\in V\subseteq\operatorname{int}\overline A
\subseteq\operatorname{int}\overline U=U.
$$
Semiregularity now gives the result. $\blacksquare$

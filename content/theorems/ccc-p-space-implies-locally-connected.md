---
name: Every ccc P-space is locally connected
kind: implication
hypotheses: [countable-chain-condition, p-space]
conclusion: locally-connected
status: lean
lean: TopologyByExample.locallyConnected_of_ccc_pSpace
---
## Statement

Every [P-space](../properties/p-space.md) satisfying the
[countable chain condition](../properties/countable-chain-condition.md)
is [locally connected](../properties/locally-connected.md).

## Proof

Fix $x$ and any open neighbourhood $U$ of $x$. By the
[ccc P-space argument](semiregular-ccc-p-space-implies-alexandrov.md),
there is an open neighbourhood $W$ of $x$ contained in the closure
of every open neighbourhood of $x$.

Then $V=U\cap W$ is connected. Indeed, if $V$ split into two
nonempty disjoint relatively open sets, both would be open in the
whole space. The closure of the one containing $x$ would contain
$W$, hence also the other open set, contradicting disjointness.
$\blacksquare$

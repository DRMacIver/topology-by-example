---
name: 'Local second countability from a $k$-network under semiregularity'
kind: implication
hypotheses: [locally-ccc, semiregular, first-countable, sigma-locally-finite-k-network]
conclusion: locally-second-countable
status: lean
lean: TopologyByExample.SigmaLocallyFiniteKNetwork.locallySecondCountable
---
## Statement

A [locally ccc](../properties/locally-ccc.md),
[semiregular](../properties/semiregular.md),
[first countable](../properties/first-countable.md) space with a
[σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md)
is [locally second countable](../properties/locally-second-countable.md).

## Proof

Take the interior $S$ of a neighbourhood satisfying the countable
chain condition. Then $S$ still satisfies the chain condition and is
[weakly Lindelöf](countable-chain-condition-implies-weakly-lindelof.md).
It is first countable. Since $S$ is open, taking the interior of the
closure commutes with taking traces on $S$. Hence the regular open
sets of $S$ form a base.

Traces also preserve the locally finite layers of the $k$-network,
and the finite covering condition persists because compact subsets
of $S$ are compact in the whole space. Thus $S$ is
[second countable](semiregular-first-countable-weakly-lindelof-sigma-locally-finite-k-network-implies-second-countable.md).
$\blacksquare$

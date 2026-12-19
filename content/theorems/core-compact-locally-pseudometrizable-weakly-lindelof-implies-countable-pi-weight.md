---
name: Weakly Lindelöf core-compact locally pseudometrizable spaces have countable $\pi$-weight
kind: implication
hypotheses: [core-compact, locally-pseudometrizable, weakly-lindelof]
conclusion: countable-pi-weight
status: lean
lean: TopologyByExample.countablePiWeight_of_coreCompact_locallyPseudoMetrizable_weaklyLindelof
---
## Statement

Every [weakly Lindelöf](../properties/weakly-lindelof.md)
[core-compact](../properties/core-compact.md)
[locally pseudometrizable](../properties/locally-pseudometrizable.md)
space has [countable $\pi$-weight](../properties/countable-pi-weight.md).

## Proof

First we show that every point $x$ has a second countable open
neighbourhood. Choose a pseudometrizable open neighbourhood $U$ of $x$
and an open neighbourhood $V$ of $x$ way below $U$. Fix a compatible
pseudometric on $U$. For each positive integer $n$, the balls of radius
$1/n$ cover $U$, so finitely many of them cover $V$. Their traces on
$V$, taken over all $n$, form a countable base. Indeed, any such ball
containing a point $y$ lies in the ball of radius $2/n$ about $y$.

Cover the space by these second countable open neighbourhoods and
select countably many with dense union. Every nonempty open set meets
a selected neighbourhood and hence contains a nonempty member of its
base. Taking the nonempty members of the selected countable bases gives
a countable $\pi$-base. $\blacksquare$

---
name: 'Fréchet selection via an injection into a monotonically normal space'
kind: general
concerns:
  properties: [countable-fan-tightness, sequential, frechet-urysohn, monotonically-normal]
status: lean
lean: TopologyByExample.FanTightness.frechet_monotone_injection
---
## Statement

Let $X$ be [sequential](../properties/sequential.md) with
[countable fan tightness](../properties/countable-fan-tightness.md).
If there is a continuous injection $f$ of $X$ into a
[monotonically normal](../properties/monotonically-normal.md) space,
then $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

Work on a [closed separable subspace](sequential-fan-separable.md)
$C$ of $X$. Its image is separable and
[monotonically normal](subspace-monotonically-normal.md), so it is
[hereditarily Lindelöf](monotonically-normal-countable-chain-condition-imply-hereditarily-lindelof.md).
Separating any point from all others and using a countable subcover
of its complement gives countable closed pseudocharacter in $f(C)$.
This [pulls back](continuous-injections-countable-closed-pseudocharacter.md)
to $C$. Since $C$ inherits [sequentiality](closed-subspace-sequential.md)
and countable fan tightness, the
[closed neighbourhood argument](sequential-fan-closed-pseudocharacter-frechet.md)
applies. $\blacksquare$

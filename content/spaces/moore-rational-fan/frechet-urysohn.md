---
value: true
status: lean
lean: TopologyByExample.MooreRationalFan.frechet
---
## Proof

The product before identification is Fréchet–Urysohn by the
[product argument](../moore-rationals/frechet-urysohn.md), taking
as second factor the rationals times the metrizable fan.
The quotient map $q$ is [closed](../../operators/knaster-quotient.md).
Thus $q[\overline{q^{-1}(A)}]$ is closed and contains $A$.
Each point of $\overline A$ therefore has a lift in
$\overline{q^{-1}(A)}$. A sequence in $q^{-1}(A)$ converging to
that lift projects to the required sequence. $\blacksquare$

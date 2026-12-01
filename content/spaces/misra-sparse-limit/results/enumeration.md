---
name: Enumeration of the countable limit ordinals
status: lean
lean: TopologyByExample.MisraSparse.increasing_limitEnumeration
---
## Statement

The map $e(\beta)=\omega\cdot(1+\beta)$, for $\beta<\omega_1$, is strictly increasing, and its range is exactly the set of nonzero countable limit ordinals.

## Proof

Addition on the left by $1$ and multiplication on the left by $\omega$ are strictly increasing functions of the right argument. Their composite $e$ is therefore strictly increasing. Ordinal sums and products of countable ordinals are countable, and a positive multiple of $\omega$ is a nonzero limit ordinal. Conversely, every nonzero limit ordinal has the form $\omega\cdot\delta$ with $\delta>0$. Ordinal subtraction gives $1+(\delta-1)=\delta$, so it is $e(\delta-1)$. The index is countable because $\delta-1\le\omega\cdot\delta$. $\blacksquare$

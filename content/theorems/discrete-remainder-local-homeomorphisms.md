---
name: Existence of local homeomorphisms between discrete remainders
kind: general
concerns:
  operators: [discrete-remainder]
  spaces: [stone-cech-remainder, omega-one-remainder]
status: lean
lean: TopologyByExample.DiscreteRemainder.exists_localHomeomorph_iff
---
## Statement

Let $X$ be infinite and $Y$ any set. A map is a *local homeomorphism*
if every point has an open neighbourhood mapped homeomorphically onto
an open set. There is a local homeomorphism $X^*\to Y^*$ between the
[discrete remainders](../operators/discrete-remainder.md) if and
only if $|X|\le |Y|$.

## Proof

*The inequality gives a local homeomorphism.* Choose an injection
from $X$ into $Y$. It [embeds the first remainder](discrete-remainder-injection.md)
as a clopen subset of the second.

*A local homeomorphism gives the inequality.* Its
[image is represented by a set](discrete-remainder-local-images.md)
$B\subseteq Y$ with $|X|=|B|\le |Y|$. $\blacksquare$

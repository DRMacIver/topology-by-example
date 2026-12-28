---
name: Singleton saturations and quasi-sobriety in nodec spaces
kind: general
concerns: {properties: [nodec, quasi-sober, almost-p-space]}
status: lean
lean: TopologyByExample.NodecSpace.quasiSober_of_saturations
---
## Statement

Let $X$ be a [nodec](../properties/nodec.md) space. Suppose that
for each $x\in X$ the intersection $S(x)$ of all open neighbourhoods
of $x$ has nonempty interior. Then $X$ is
[quasi-sober](../properties/quasi-sober.md).

## Proof

Suppose a nonempty irreducible closed set $F$ has no generic point.
For each $x\in F$, the set $\overline{\{x\}}$ has empty interior.
Indeed, if the interior were nonempty, it would be a nonempty
relatively open subset of $F$, hence dense there, making $x$ generic.
Thus every singleton in $F$ is nowhere dense and therefore closed.

If $F$ has empty interior, every subset of $F$ is likewise nowhere
dense and closed. Then $F$ is discrete, so irreducibility makes
it a singleton, a contradiction.

Take $x$ in the interior of $F$. Then $S(x)$ lies in $F$.
Every $y\in S(x)$ satisfies $x\in\overline{\{y\}}=\{y\}$, so
$S(x)=\{x\}$. Its nonempty interior contradicts the nowhere
denseness of $\{x\}$. $\blacksquare$

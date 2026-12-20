---
name: An orbit crossing a clopen partition has two points when homeomorphisms commute
kind: general
concerns: {properties: [abelian-homeomorphism-group, connected-quasicomponents]}
status: lean
lean: TopologyByExample.IndependentProjection.orbit_pair_of_abelian
---
## Statement

Suppose the [homeomorphism group](../properties/abelian-homeomorphism-group.md)
of $X$ is abelian. Let $A$ be clopen, let $x\in A$ and suppose some
self-homeomorphism $g$ satisfies $g(x)\notin A$. The orbit of $x$ is
exactly $\{x,g(x)\}$.

## Proof

Write $X$ as the sum $A\sqcup(X\setminus A)$.
Every homeomorphism preserving both summands fixes $x$. Indeed, modify
it to be the identity off $A$. This modification fixes $g(x)$, so
commutation with $g$ forces it to fix $x$ as well.

As in the proof of the [clopen subspace criterion](sum-clopen-match-abelian.md),
every homeomorphism can be modified to preserve both summands while
retaining its action wherever it already preserves the summand. Hence
$x$ is the only point of the orbit in $A$. Applying the same argument
to $g(x)$ in the other summand completes the proof. $\blacksquare$

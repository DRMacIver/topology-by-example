---
name: A pointed contraction at a prescribed point and the Kolmogorov quotient
kind: general
concerns:
  properties: [pointed-contractions, t0]
  operators: [kolmogorov-quotient]
status: lean
lean: TopologyByExample.PointedContractions.separation_iff
---
## Statement

Let $q \colon X \to Q$ be the
[Kolmogorov quotient](../operators/kolmogorov-quotient.md).
The space $X$ admits a
[pointed contraction](../properties/pointed-contractions.md) at $x$
if and only if $Q$ admits one at $q(x)$.

## Proof

Choose a section $s$ of $q$ with $s(q(x))=x$. It is
[continuous](kolmogorov-quotient-homotopy-equivalence.md) since every
open set of $X$ is saturated.

*From $X$ to $Q$.* A contraction fixing $x$ gives a contraction fixing
$q(x)$ by [passing to the retract](pointed-contraction-retract.md)
using $s$ and $q$.

*From $Q$ to $X$.* If $H$ contracts $Q$ while fixing $q(x)$, then
$(t,y) \mapsto s(H(t,q(y)))$ deforms $s \circ q$ to the constant at
$x$, fixing $x$. Precede it by the homotopy from the identity to
$s \circ q$ that switches to $s \circ q$ at time $1$. This is continuous
because $s(q(y))$ and $y$ belong to exactly the same open sets, and it
fixes $x$ by the choice of section. $\blacksquare$

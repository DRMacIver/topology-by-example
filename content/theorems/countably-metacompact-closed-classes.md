---
name: Closed classes from countable dimension or the absence of convergent injections
kind: general
concerns:
  properties: [countably-metacompact, countable-dimensional, has-nontrivial-convergent-sequence]
status: lean
lean: TopologyByExample.MinimalCompact.closedClass
---
## Statement

Suppose $X$ is [countably metacompact](../properties/countably-metacompact.md)
and either [countable-dimensional](../properties/countable-dimensional.md)
or has [no nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md).
Every point closure in $X$ contains a closed class of topologically
indistinguishable points.

## Proof

Write $q:X\to Y$ for the [Kolmogorov quotient](../operators/kolmogorov-quotient.md).
Then $Y$ is $T_0$ and
[countably metacompact](kolmogorov-quotient-countably-metacompact.md).
It inherits [countable dimension](kolmogorov-quotient-countable-dimensional.md)
when $X$ has it. An injective convergent sequence in $Y$ would lift to
one in $X$ along a continuous section, so absence of such sequences
also passes to $Y$.

Fix $x\in X$. In either case the closure of $\{q(x)\}$ contains a
closed point $p$, by the respective arguments for
[countable dimension](t0-countably-metacompact-countable-dimensional-closed-point.md)
and [absence of convergent injections](t0-countably-metacompact-no-converging-injection-closed-point.md).
The fibre over $p$ is a closed class. Every open set meeting it is
the preimage of an open neighbourhood of $p$, hence contains $x$.
Thus this class lies in $\overline{\{x\}}$. $\blacksquare$

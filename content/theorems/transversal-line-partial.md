---
name: 'The partial transversal dichotomy on a line of common limits'
kind: general
concerns:
  properties: [partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.LimitLine.partial_iff
---
## Statement

Let $x$ be a point of a space $X$. The [line of common limits](../families/lines-of-common-limits/index.md)
$L_x$ satisfies the [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md)
if and only if it holds at $x$ in $X$.

## Proof

The isolated copy of $X$ and the real line cover $L_x$. Fix a
point $r\in\mathbb R$. The real inclusion is an embedding, since
adjoining the whole isolated copy to a real open set gives an open
set in $L_x$. Hence it preserves and reflects convergence to $r$.

The image of $A\subseteq X$ in the isolated copy converges to $r$
whenever $A$ converges to $x$, by definition. Conversely, adjoining
the real line to an open neighbourhood of $x$ gives an open
neighbourhood of $r$ in $L_x$. Convergence of the image therefore
forces convergence to $x$ in $X$.

Each subspace of $\mathbb R$ is first countable. A countable local
base is a $cs^*$-network, so the [test on countable subspaces](transversal-network-tests.md)
gives the dichotomy on $\mathbb R$. The
[test by two injections](transversal-partial-covering-injections.md)
now identifies the dichotomy at $r$ in $L_x$ with that at $x$ in $X$.

*From $x$ to $L_x$.* This gives the dichotomy at all real points.
No infinite row converges to an isolated point.

*From $L_x$ to $x$.* Apply the equivalence at the real point $0$.
$\blacksquare$

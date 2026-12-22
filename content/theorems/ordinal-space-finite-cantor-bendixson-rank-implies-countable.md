---
name: 'Ordinal spaces of finite Cantor–Bendixson rank are countable'
kind: implication
hypotheses: [ordinal-space, finite-cantor-bendixson-rank]
conclusion: countable
status: lean
lean: TopologyByExample.OrdinalTopologySpace.countable_of_finite_rank
---
## Statement

An [ordinal space](../properties/ordinal-space.md) of [finite Cantor–Bendixson rank](../properties/finite-cantor-bendixson-rank.md) is
[countable](../properties/countable.md).

## Proof

Let $X$ be the space, with a well order that gives its topology, and identify each point with the order type of
the set of points below it. So $X$ is an ordinal. Write $X^{(n)}$ for the $n$-th iterated derived set.

We show by induction on $n$ that $X^{(n)}$ contains every point of the form $\omega^n \cdot \kappa$ with
$\kappa > 0$. This is trivial for $n = 0$. Let $x = \omega^{n+1} \cdot \kappa = \omega^n \cdot (\omega \cdot \kappa)$
with $\kappa > 0$. By induction $x \in X^{(n)}$. If $a < x$, then, since $\omega \cdot \kappa$ is a limit ordinal,
there is $\gamma < \omega \cdot \kappa$ with $a < \omega^n \cdot \gamma < x$. The point $\omega^n \cdot \gamma$ is in
$X^{(n)}$ by induction. So $x$ is a limit of other points of $X^{(n)}$, that is, $x \in X^{(n+1)}$.

If $X^{(n)} = \emptyset$, then $\omega^n$ is not a point of $X$, so $X \le \omega^n$. The ordinal $\omega^n$ is countable, so $X$ is countable. $\blacksquare$

---
name: 'Ordinal spaces of finite Cantor–Bendixson rank have finitely many homeomorphism orbits'
kind: implication
hypotheses: [ordinal-space, finite-cantor-bendixson-rank]
conclusion: finitely-many-orbits
status: lean
lean: TopologyByExample.OrdinalTopologySpace.finitelyManyOrbits_of_finite_rank
---
## Statement

An [ordinal space](../properties/ordinal-space.md) of [finite Cantor–Bendixson rank](../properties/finite-cantor-bendixson-rank.md) has
[finitely many homeomorphism orbits](../properties/finitely-many-orbits.md).

## Proof

Let $X$ be the space, with a well order that gives its topology, and identify each point with the order type of
the set of points below it. So $X$ is an ordinal. Write $X^{(n)}$ for the $n$-th iterated derived set.

We show by induction on $n$ that $X^{(n)}$ contains every point of the form $\omega^n \cdot \kappa$ with
$\kappa > 0$. This is trivial for $n = 0$. Let $x = \omega^{n+1} \cdot \kappa = \omega^n \cdot (\omega \cdot \kappa)$
with $\kappa > 0$. By induction $x \in X^{(n)}$. If $a < x$, then, since $\omega \cdot \kappa$ is a limit ordinal,
there is $\gamma < \omega \cdot \kappa$ with $a < \omega^n \cdot \gamma < x$. The point $\omega^n \cdot \gamma$ is in
$X^{(n)}$ by induction. So $x$ is a limit of other points of $X^{(n)}$, that is, $x \in X^{(n+1)}$.

If $X^{(n)} = \emptyset$, then $\omega^n$ is not a point of $X$, so $X \le \omega^n$.

We show that every point $x > 0$ is the image of some $\omega^i$ with $i < n$ under a homeomorphism of $X$.
The finitely many points $0, \omega^0, \dots, \omega^{n-1}$ that lie in $X$ then represent all orbits. By the
Cantor normal form $x = \beta + \omega^i$ for some ordinals $\beta$ and $i$. Since $\omega^i \le x < \omega^n$, we
have $i < n$. Put $y = \omega^i$. If $\beta < \omega^i$, then $x = \beta + \omega^i = \omega^i = y$.

Suppose that $\beta \ge \omega^i = y$. The intervals $(0, y]$ and $(\beta, x]$ are clopen and disjoint. The map
$\xi \mapsto \beta + \xi$ is an order isomorphism of $(0, y]$ onto $(\beta, x]$. It is therefore a homeomorphism
between them. The map that exchanges the two intervals by this homeomorphism and its inverse, and fixes all other
points, is a homeomorphism of $X$ that sends $y$ to $x$. $\blacksquare$

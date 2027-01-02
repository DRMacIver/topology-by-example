---
name: 'Both transversal dichotomies from generated ideals off each point'
kind: general
concerns:
  properties: [countable, frechet-urysohn, t1, full-transversal-dichotomy, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.Separation.dichotomies_of_generated_punctured
---
## Statement

Let $X$ be a [countable](../properties/countable.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md)
[T₁](../properties/t1.md) space. At each $x\in X$ consider two
ideals on $D=X\setminus\{x\}$.

* $\mathcal C_{x,D}$ consists of sets converging to $x$, meaning
  that every neighbourhood of $x$ misses only finitely many of
  their points.
* $\mathcal J_{x,D}$ consists of sets missing some neighbourhood
  of $x$.

Suppose at least one ideal at each point belongs to the
[class $\mathcal G$ generated from finite-set ideals](transversal-generated-separation.md).
The choice may vary from point to point. Then $X$ satisfies both
the [full](../properties/full-transversal-dichotomy.md) and the
[partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).

## Proof

At each $x$ the two ideals are
[mutual orthogonals](transversal-punctured-network.md).
The [separation theorem for generated ideals](transversal-generated-separation.md)
therefore separates the pair by countably many sets. If the
generated ideal is $\mathcal J_{x,D}$, complement its separators
in $D$ to put $\mathcal C_{x,D}$ first.

By the [network criterion for a pair](transversal-separated-pair.md)
there is a countable $cs^*$-network at $x$ on $D$. Removing $x$
from an infinite set converging to $x$ leaves an infinite set
still converging to $x$, so the network works on $X$ as well.

Thus $X$ has countable $cs^*$-character. Every subspace inherits
it by taking traces of the networks at its points. Indeed, an
open neighbourhood in the subspace is the trace of an ambient
open neighbourhood, and convergence in the subspace implies
convergence in $X$. Now the
[countable subspace criterion](transversal-network-tests.md)
gives both dichotomies. $\blacksquare$

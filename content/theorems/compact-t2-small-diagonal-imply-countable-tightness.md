---
name: Countable tightness for compact spaces with a small diagonal
kind: implication
hypotheses: [compact, t2, small-diagonal]
conclusion: countable-tightness
status: lean
lean: TopologyByExample.SmallDiagonal.countablyTight
references:
- source: dow-pavlov-2006
  locator: Proposition 2
  note: The authors attribute this result to Juhász and Szentmiklóssy.
---
## Statement

Every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
space with a [small diagonal](../properties/small-diagonal.md) has
[countable tightness](../properties/countable-tightness.md).

## Proof

First, no closed subspace maps continuously onto the Cantor cube
$2^{\omega_1}$. Indeed, each closed subspace inherits compactness and
the small diagonal property. The cube is separable, so the
[image argument](compact-t2-small-diagonal-ccc-imply-countable-pi-weight.md)
would give it countable $\pi$-weight. But from any countable family
of nonempty open sets, choose a basic cylinder inside each one. The union
of the finite supports is countable. Fixing a coordinate outside that
union gives a nonempty open set containing none of the cylinders.
By Šapirovskiĭ's mapping theorem, every nonempty closed subspace $F$
therefore has a point with a countable local $\pi$-base in $F$.

Suppose the tightness were uncountable. A compact Hausdorff space of
uncountable tightness contains a *free sequence* of length $\omega_1$:
points $x_\alpha$ for $\alpha<\omega_1$ such that the closures of
$\{x_\beta:\beta<\alpha\}$ and $\{x_\beta:\beta\geq\alpha\}$ are
disjoint for every $\alpha$. When every nonempty closed subspace of a
compact Hausdorff space has a point with a countable local $\pi$-base,
such a sequence yields a convergent free sequence of length $\omega_1$.
Its points are distinct, since the two closures at every cut are disjoint.
Every neighbourhood of the limit contains all but countably many
terms, contradicting the [convergence criterion](small-diagonal-cocountable-limits.md).
$\blacksquare$

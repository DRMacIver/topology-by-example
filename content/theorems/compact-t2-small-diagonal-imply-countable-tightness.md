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

If tightness were uncountable, the convergent free sequence theorem
would now give a convergent free sequence
of length $\omega_1$. Its points are distinct, since at every cut the
closures of the initial segment and remaining tail are disjoint.
Every neighbourhood of the limit contains all but countably many
terms, contradicting the [convergence criterion](small-diagonal-cocountable-limits.md).
$\blacksquare$

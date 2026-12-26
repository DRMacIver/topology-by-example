---
name: 'The cardinalities of pseudonormal Ψ-like spaces'
kind: general
status: lean
lean: TopologyByExample.PsiPartitions.realizes_iff
references:
  - source: hernandez-hernandez-hrusak-2005-q-sets
    locator: 'pp. 163–164'
    note: 'The equivalence with λ-sets, stated for cardinality 𝔡.'
---
## Statement

Call a locally compact first countable Hausdorff space *Ψ-like*
if it has a countable dense set of isolated points with discrete
complement. For an uncountable cardinal $\kappa$, there is a
pseudonormal Ψ-like space of cardinality $\kappa$ if and only
if there is a [$\lambda$-set](psi-branches-pseudonormal.md) of
cardinality $\kappa$ in the Cantor space.

## Proof

*Sufficiency.* Take the [Ψ-space](../families/psi-spaces/index.md)
of the branches of the $\lambda$-set. It is
[pseudonormal](psi-branches-pseudonormal.md) and has
[cardinality $\aleph_0+\kappa=\kappa$](../families/psi-spaces/results/cardinality.md).
It is [Hausdorff](../families/psi-spaces/values/t2.md) with a
[compact open basis](../families/psi-spaces/values/compact-open-basis.md).
At a tip, deleting increasingly long initial segments of the
natural numbers gives a countable neighbourhood basis.
The natural numbers are [dense](../families/psi-spaces/values/separable.md)
and isolated with [discrete complement](../families/psi-spaces/results/tips.md).

*Necessity.* The complement of the countable dense set of isolated
points is closed and discrete, of cardinality $\kappa$ since
$\kappa$ is uncountable.
[First countability implies the Fréchet–Urysohn property](first-countable-implies-frechet-urysohn.md).
Apply the [closed discrete set criterion](closed-discrete-lambda.md). $\blacksquare$

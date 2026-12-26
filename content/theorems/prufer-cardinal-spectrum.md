---
name: 'Cardinalities of centre sets for pseudonormal Prüfer surfaces'
kind: general
status: lean
lean: TopologyByExample.Pruefer.spectrum
---
## Statement

For any cardinal $\kappa$ there is a
[pseudonormal Prüfer surface](../families/prufer-surfaces/index.md)
$P_A$ with $|A|=\kappa$ if and only if the Cantor space contains a
[$\lambda$-set](psi-branches-pseudonormal.md) of cardinality $\kappa$.

## Proof

*Given a $\lambda$-set.* Take its image $A$ in the real Cantor set.
The homeomorphism preserves the $\lambda$-set condition, so
$P_A$ is [pseudonormal](../families/prufer-surfaces/results/pseudonormality.md).

*Given the surface.* The surface is
[separable](../families/prufer-surfaces/values/separable.md),
[Hausdorff](../families/prufer-surfaces/values/t2.md) and
[first countable](../families/prufer-surfaces/values/first-countable.md),
hence Fréchet–Urysohn. Its [zero section](../families/prufer-surfaces/results/zero-section.md)
is closed and discrete of cardinality $\kappa$. Apply the
[closed discrete set criterion](closed-discrete-lambda.md). $\blacksquare$

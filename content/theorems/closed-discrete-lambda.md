---
name: 'Closed discrete sets in separable pseudonormal Fréchet–Urysohn spaces'
kind: general
status: lean
lean: TopologyByExample.PsiPartitions.closedDiscrete_iff
---
## Statement

A separable pseudonormal Fréchet–Urysohn Hausdorff space with a
closed discrete subspace of cardinality at least $\kappa$ exists
if and only if the Cantor space contains a
[$\lambda$-set](psi-branches-pseudonormal.md) of cardinality $\kappa$.

## Proof

*Sufficiency.* Use the [Ψ-space](../families/psi-spaces/index.md)
of the branches of this $\lambda$-set. It is
[pseudonormal](psi-branches-pseudonormal.md),
[separable](../families/psi-spaces/values/separable.md) and
[Hausdorff](../families/psi-spaces/values/t2.md). At each tip,
deleting increasingly long initial segments of $\mathbb N$ gives
a countable neighbourhood basis, so the space is Fréchet–Urysohn.
The [tips](../families/psi-spaces/results/tips.md) give the required
closed discrete subspace.

*Necessity.* Take a closed discrete set $E$ of size at least
$\kappa$ in such a space. Every countable $S\subseteq E$ and its
complement in $E$ are disjoint closed sets, hence have disjoint
open neighbourhoods by pseudonormality. [Coding these separations](separable-traces.md)
gives an almost disjoint family with partitioners for every countable
subfamily. Its [characteristic functions](../families/psi-spaces/results/codes.md)
form a $\lambda$-set of cardinality $|E|$. Choose any subset of
cardinality $\kappa$. It is again a $\lambda$-set by restriction of
relative $G_\delta$ sets. $\blacksquare$

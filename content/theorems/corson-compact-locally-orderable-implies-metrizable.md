---
name: Locally orderable Corson compact spaces are metrizable
kind: implication
hypotheses: [corson-compact, locally-orderable]
conclusion: metrizable
status: lean
lean: TopologyByExample.CorsonCompactSpace.metrizable_of_locallyOrderable
---
## Statement

Every [locally orderable](../properties/locally-orderable.md)
[Corson compact](../properties/corson-compact.md) space is
[metrizable](../properties/metrizable.md).

## Proof

At each point choose a [linearly orderable](../properties/linearly-orderable.md)
neighbourhood $U$. By regularity of compact Hausdorff spaces, there
is a closed neighbourhood $K$ of the same point inside $U$. The order
of $U$ restricts to a linear order on $K$ whose open rays are open in
the subspace topology. The identity from $K$ with its compact subspace
topology to $K$ with its Hausdorff order topology is therefore a
continuous bijection, hence a homeomorphism.

Restricting the embedding into a $\Sigma$-product of real lines shows
that $K$ is Corson compact. Thus $K$ is
[metrizable by linear orderability](corson-compact-linearly-orderable-implies-metrizable.md)
and hence separable by compactness.

Finitely many of these neighbourhoods cover the space, since their
interiors form an open cover. Taking a countable dense set in each
and forming their union proves separability. Since
[separable Corson compact spaces are metrizable](corson-compact-separable-implies-metrizable.md),
the result follows.
$\blacksquare$

---
name: 'Pseudonormal Ψ-like spaces up to the bounding number'
kind: general
status: lean
lean: TopologyByExample.PsiPartitions.realizes_of_le
references:
  - source: hernandez-hernandez-hrusak-2005-q-sets
    locator: 'p. 156'
    note: 'The existence of a λ-set of size 𝔟.'
---
## Statement

For each cardinal $\aleph_0<\kappa\le\mathfrak b$ there is a
pseudonormal [Ψ-like space](psi-cardinal-spectrum.md) of cardinality
$\kappa$.

## Proof

The [graphs of a bounding scale](../families/psi-spaces/results/scale-graphs.md)
give a family of size $\mathfrak b$ with partitioners for all
countable subfamilies. Their [characteristic functions](../families/psi-spaces/results/codes.md)
form a $\lambda$-set of that size. A subset of size $\kappa$
is again a $\lambda$-set, by restricting the relative $G_\delta$
descriptions. Now use the [cardinality criterion](psi-cardinal-spectrum.md). $\blacksquare$

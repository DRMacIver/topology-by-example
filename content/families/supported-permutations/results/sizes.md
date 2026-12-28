---
name: 'Cardinalities at the three support bounds'
order: 17
status: lean
lean: TopologyByExample.PointwisePerm.Data.sizes
---
## Statement

With $\kappa=|I|$,
$$
|\operatorname{Fin}(I)|=\kappa,\qquad
|\operatorname{Count}(I)|=\kappa^{\aleph_0},\qquad
|\operatorname{Sym}(I)|=2^\kappa.
$$

## Proof

Record a permutation by the graph of its restriction to its
support. This gives the upper bounds by counting finite,
countable and arbitrary subsets of $I\times I$, respectively.
A countable graph can be listed in a sequence with repetitions,
padding by a fixed diagonal pair if necessary.

For the first lower bound use transpositions at one fixed input.
For the second, partition $I$ into countably many blocks of size
$\kappa$. The [block construction](blocks.md) codes every sequence
of choices of one point per block, using at most two moved points
per block. For the last bound use $\kappa$ disjoint pairs and
choose independently whether to swap the points of each pair. $\blacksquare$

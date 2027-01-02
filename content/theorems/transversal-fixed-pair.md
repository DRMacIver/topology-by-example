---
name: 'Allowing overlaps at a pair approached by two injective sequences'
kind: general
concerns:
  properties: [full-transversal-dichotomy, has-nontrivial-convergent-sequence]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.fullAt_prod_iff_unrestricted_of_sequences
---
## Statement

Let $x\in X$ and $y\in Y$ each be the limit of an injective
sequence in the respective space. At $(x,y)$ the
[full transversal dichotomy](../properties/full-transversal-dichotomy.md)
is equivalent to its [unrestricted form](transversal-overlap.md),
which allows rows to overlap.

## Proof

Suppose the full dichotomy holds at the pair. We first show the
unrestricted form at $x$. Give $X\times\mathbb N$ the topology
induced by the projection to $X$. The sequence approaching $y$
lets us [label the points](transversal-product-labels.md) and
deduce the full dichotomy at $(x,0)$ in this new space.
By the [fibre multiplicity test](transversal-full-fibres.md)
this handles every countable array at $x$, since each point has
infinitely many preimages.

Interchange the coordinates and use the sequence approaching $x$
to get the unrestricted form at $y$. Apply the
[product argument for unrestricted rows](transversal-product-overlap.md)
at the pair. Conversely one can always restrict the test to
disjoint rows. $\blacksquare$

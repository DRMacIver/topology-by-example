---
name: "The Euclidean and indiscrete factors of a real vector topology"
kind: general
concerns: {operators: [kolmogorov-quotient], properties: [real-tvs-topology, finite-dimensional, indiscrete]}
status: lean
lean: TopologyByExample.VectorRecognition.split_euclidean
---
## Statement

A [real topological vector space](../properties/real-tvs-topology.md)
of [finite covering dimension](../properties/finite-dimensional.md)
is homeomorphic to $\mathbb R^n\times I$ for some $n\geq 0$, where $I$
is the closure of zero with its [indiscrete](../properties/indiscrete.md) topology.

## Proof

The closure $I$ of zero is a vector subspace. Its cosets are exactly
the fibres of the [Kolmogorov quotient](../operators/kolmogorov-quotient.md).
The quotient is a Hausdorff topological vector space of the same
[covering dimension](kolmogorov-quotient-covering-dimension.md).
If this dimension is at most $d$, then $d+1$ independent vectors would
embed the compact $(d+1)$-cube by linear combinations. Its image would
be closed, contradicting the dimension of the cube. Thus the quotient
has a finite basis, whose coordinates identify it homeomorphically with
$\mathbb R^n$. Choose a representative of each coset. Subtracting this
representative identifies each fibre with $I$, giving a bijection onto
the product. This is a homeomorphism because on each side the opens
are exactly the inverse images of opens of the quotient. $\blacksquare$

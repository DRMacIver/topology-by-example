---
name: Zero-dimensional subspaces from rationality patterns
kind: general
concerns: {properties: [embeddable-in-euclidean-space, zero-dimensional]}
status: lean
lean: TopologyByExample.EuclideanEmbeddable.patterns
---
## Statement

A space embedding into a product $\mathbb R^I$ has a cover by
[zero-dimensional](../properties/zero-dimensional.md) subspaces
indexed by the functions $I\to\{0,1\}$.

## Proof

For each function, take the points with rational coordinates where
its value is $1$ and irrational coordinates where its value is $0$.
The rationals and irrationals each have a clopen base of intervals
cut out by endpoints in the other set. Products of spaces with clopen
bases have clopen bases by using cylinders restricting only finitely
many coordinates. Each of our subspaces lies in such a product, so
restricting this base gives the result. $\blacksquare$

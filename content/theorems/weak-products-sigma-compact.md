---
name: 'σ-compactness of weak products'
kind: general
concerns: {properties: [sigma-compact, compact, t1]}
status: lean
lean: TopologyByExample.WeakProduct.sigmaCompact_iff
---
## Statement

A [weak product](weak-products-normality.md) of [T₁](../properties/t1.md)
spaces $X_i$ is [σ-compact](../properties/sigma-compact.md)
if and only if every $X_i$ is σ-compact.

## Proof

*From the factors to the weak product.* Choose an increasing
compact exhaustion $(K_{in})_{n\in\mathbb N}$ of each $X_i$.
Include the central value $b_i$ at every stage. In the compact
product $\prod_i K_{in}$ keep the tuples differing from $b$
at most $n$ times. This condition is closed, since failure is
witnessed by $n+1$ entries in open complements of singletons.
The resulting compact sets cover the weak product. Each tuple has
only finitely many noncentral entries to accommodate.

*From the weak product to each factor.* Every coordinate projection
is a continuous surjection. Projecting the compact cover gives
a compact cover of the factor with at most countably many members. $\blacksquare$

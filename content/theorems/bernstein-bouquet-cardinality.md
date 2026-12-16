---
name: Cardinality of a Bernstein bouquet
kind: transfer
operator: bernstein-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.cardinality-at-most-c, result.cardinality-c]
  - [~arg1.cardinality-2-to-c, result.cardinality-2-to-c]
  - [~result.cardinality-at-most-2-to-c, arg1.cardinality-at-most-2-to-c]
status: lean
lean: TopologyByExample.BernsteinBouquet.cardinality
lean_proof: "⟨TopologyByExample.BernsteinBouquet.cardinality_c, TopologyByExample.BernsteinBouquet.cardinality_pow, TopologyByExample.BernsteinBouquet.cardinality_bound⟩"
---
## Statement

For a nonempty index set $X$, the [Bernstein bouquet](../operators/bernstein-bouquet.md)
has cardinality
$$
|B_\ast(X)|=\max\{\mathfrak c, |X|\}.
$$
In particular $|B_\ast(X)|=\mathfrak c$ if $|X|\le\mathfrak c$ and
$|B_\ast(X)|=2^{\mathfrak c}$ if $|X|=2^{\mathfrak c}$.
A bouquet with at most $2^{\mathfrak c}$ points has at most
$2^{\mathfrak c}$ indices.

## Proof

Each branch has [cardinality $\mathfrak c$](../spaces/bernstein-connected-set/cardinality-c.md),
so the union of all branches has at most
$|X|\cdot\mathfrak c=\max\{\mathfrak c,|X|\}$ points.
It contains a whole branch and also the $|X|$ distinct points $e_i(b)$
obtained by fixing $b\ne p$ and varying $i$. $\blacksquare$

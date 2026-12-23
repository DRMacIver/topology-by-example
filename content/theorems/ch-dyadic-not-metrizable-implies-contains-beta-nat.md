---
name: 'Under $\mathsf{CH}$, nonmetrizable dyadic compacta contain a copy of $\beta\mathbb N$'
kind: implication
hypotheses: [dyadic, ~metrizable]
conclusion: contains-beta-nat
axioms: [ch]
status: lean
lean: TopologyByExample.CompactHausdorff.containsBetaNat_of_dyadic_of_ch
lean_proof: "TopologyByExample.CompactHausdorff.containsBetaNat_of_dyadic_of_ch a1 h2"
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). Every [dyadic](../properties/dyadic.md) space that is not [metrizable](../properties/metrizable.md) [contains a copy of $\beta\mathbb N$](../properties/contains-beta-nat.md).

## Proof

A nonmetrizable dyadic space contains a copy of the [Cantor cube $2^{\omega_1}$](../spaces/cantor-cube-omega-one/index.md), by the construction in the proof of the theorem on [small bases and dyadic spaces](small-weight-or-dyadic-metrizability.md). Under the continuum hypothesis this cube is homeomorphic to $2^{\mathcal P(\mathbb N)}$, since both have $\mathfrak c=\aleph_1$ coordinates. The map
$$
\beta\mathbb N\to 2^{\mathcal P(\mathbb N)},\qquad p\mapsto(\mathbf 1_p(A))_{A\subseteq\mathbb N},
$$
which sends an ultrafilter to its characteristic function, is continuous and injective. Its domain is compact and its codomain is Hausdorff, so it is an embedding. $\blacksquare$

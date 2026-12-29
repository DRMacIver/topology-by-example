---
name: 'From $\alpha_4$ to $\alpha_1$ with local countable $k$-networks'
kind: implication
hypotheses: [locally-countable-k-network, alpha-4]
conclusion: alpha-1
status: lean
lean: TopologyByExample.LocallyCountableKNetwork.alphaOne
lean_proof: "@TopologyByExample.LocallyCountableKNetwork.alphaOne X t h1 h2"
---
## Statement

An [$\alpha_4$](../properties/alpha-4.md) space that
[locally has a countable $k$-network](../properties/locally-countable-k-network.md)
is an [$\alpha_1$](../properties/alpha-1.md) space.

## Proof

Fix $x$ and a neighbourhood $S$ of $x$ with a countable $k$-network.
The subspace $S$ inherits $\alpha_4$, since the witnessing set lies
in the union of the given sets and convergence there agrees with
convergence in the ambient space. The $k$-network is
[σ-locally finite](countable-k-network-implies-sigma-locally-finite-k-network.md),
so $S$ has
[property $\alpha_1$](alpha-4-sigma-locally-finite-k-network-implies-alpha-1.md).

Given countably infinite sets $A_n$ converging to $x$, intersect each
with $S$. Each loses only finitely many points. A set witnessing
$\alpha_1$ in $S$ for the intersections still converges to $x$ and
contains all but finitely many points of each $A_n$. $\blacksquare$

---
name: 'Strong Fréchet–Urysohn selection and local countable $k$-networks'
kind: implication
hypotheses: [locally-countable-k-network, strongly-frechet-urysohn]
conclusion: locally-second-countable
status: lean
lean: TopologyByExample.LocallyCountableKNetwork.locallySecondCountable
---
## Statement

Every [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md)
space that [locally has a countable $k$-network](../properties/locally-countable-k-network.md)
is [locally second countable](../properties/locally-second-countable.md).

## Proof

Take a neighbourhood with a countable $k$-network. The strong
Fréchet–Urysohn property [passes to this subspace](strong-frechet-induced.md),
so it is [Fréchet–Urysohn](strongly-frechet-urysohn-implies-frechet-urysohn.md)
and has [property $\alpha_4$](strongly-frechet-urysohn-implies-alpha-4.md).

Putting one network member in each layer gives a
[σ-locally finite $k$-network](countable-k-network-implies-sigma-locally-finite-k-network.md).
Thus the neighbourhood is
[first countable](alpha-4-sigma-locally-finite-k-network-frechet-urysohn-implies-first-countable.md).
Interiors of finite unions of network members now form a
[countable base](first-countable-countable-k-network-implies-second-countable.md).
$\blacksquare$

---
name: A σ-locally finite network from local countable networks and submetacompactness
kind: implication
hypotheses: [submetacompact, locally-countable-network]
conclusion: sigma-locally-finite-network
status: lean
lean: TopologyByExample.LocallyCountableNetwork.sigmaLocallyFinite_of_submetacompact
---
## Statement

A [submetacompact](../properties/submetacompact.md) space that
[locally has a countable network](../properties/locally-countable-network.md)
has a [σ-locally finite network](../properties/sigma-locally-finite-network.md).

## Proof

Cover $X$ by the interiors of neighbourhoods with countable networks.
Take a sequence of refining open covers such that each point belongs
to only finitely many members of at least one cover. Each cover member
still has a countable network, since traces of a network on a subspace
form a network there.

Fix one such cover $\mathcal V$ and put
$$
S=\{x\in X:x\text{ belongs to only finitely many members of }\mathcal V\}.
$$
For each $V\in\mathcal V$ choose a countable network on $V\cap S$.
Collect their members as a family $\mathcal B$ of subsets of $X$.

Each $W\in\mathcal V$ meets only countably many members of
$\mathcal B$. Indeed, $W\cap S$ has a countable network, so it is
[separable](countable-network-implies-hereditarily-separable.md).
Every $V$ meeting $W\cap S$ meets a fixed countable dense set there
because $V$ is open. Each point of that dense set belongs to only
finitely many $V$. Thus only countably many $V$ can contribute
network members meeting $W$, and each contributes only countably many.

Apply the [finite order construction](locally-finite-layers-at-points-of-finite-order.md)
to $\mathcal V$ and $\mathcal B$. For $x\in S$ and an open set $U$
containing $x$, choose $V\in\mathcal V$ containing $x$. The network
on $V\cap S$ supplies $B\in\mathcal B$ with $x\in B\subseteq U$.
The construction gives $x\in L\subseteq B$ in one of its locally
finite families. Taking all these families over the sequence of covers
reaches every point of $X$, as required. $\blacksquare$

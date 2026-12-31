---
name: A σ-locally finite network is locally countable in a core-compact space
kind: implication
hypotheses: [core-compact, sigma-locally-finite-network]
conclusion: locally-countable-network
status: lean
lean: TopologyByExample.CoreCompactSpace.locallyCountableNetwork_of_network
---
## Statement

Every [core-compact](../properties/core-compact.md) space with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
has a [countable network locally](../properties/locally-countable-network.md).

## Proof

Write the network as $\bigcup_n\mathcal N_n$ with each $\mathcal N_n$
locally finite. Given $x\in X$, choose an open neighbourhood
$V$ of $x$ way below $X$. For fixed $n$, cover $X$ by open sets each
meeting only finitely many members of $\mathcal N_n$. Finitely many
of these open sets cover $V$, so only finitely many members of
$\mathcal N_n$ meet $V$. Thus the nonempty traces of the network
members on $V$ form a countable network for $V$. $\blacksquare$

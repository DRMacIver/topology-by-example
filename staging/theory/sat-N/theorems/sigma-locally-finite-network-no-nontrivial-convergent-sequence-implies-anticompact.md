---
name: Spaces with a σ-locally finite network and no nontrivial convergent sequence are anticompact
kind: implication
hypotheses: [~has-nontrivial-convergent-sequence, sigma-locally-finite-network]
conclusion: anticompact
status: lean
lean: TopologyByExample.SatN.anticompactSpace_of_sigmaLocallyFiniteNetwork
---
## Statement

Every space that has a [σ-locally finite network](../properties/sigma-locally-finite-network.md) and does not [have a nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md) is [anticompact](../properties/anticompact.md). No separation axiom is assumed.

## Proof

Let $K$ be a compact subspace of $X$. The traces on $K$ of the members of a σ-locally finite network of $X$ form a σ-locally finite network of $K$. A locally finite family of nonempty sets in a compact space is finite: finitely many open sets, each meeting only finitely many members of the family, cover the space. So each of the countably many locally finite layers of the network of $K$ contains only finitely many nonempty sets, and $K$ has a countable network. A space with a countable network is hereditarily Lindelöf: given a cover of a subset $A$ by open sets, choose for each network member meeting $A$ and lying inside some cover member one such cover member; countably many are chosen, and they cover $A$, since each point of $A$ lies in a network member inside a cover member.

Hence every compact subspace of $X$ is hereditarily Lindelöf, and a space with no nontrivial convergent sequence all of whose compact subspaces are hereditarily Lindelöf is anticompact. $\blacksquare$

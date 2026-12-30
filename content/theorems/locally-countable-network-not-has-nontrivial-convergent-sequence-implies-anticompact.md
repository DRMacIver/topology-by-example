---
name: Local countable networks and the absence of nontrivial convergent sequences
kind: implication
hypotheses: [locally-countable-network, ~has-nontrivial-convergent-sequence]
conclusion: anticompact
status: lean
lean: TopologyByExample.LocallyCountableNetwork.anticompact_of_no_sequence
---
## Statement

If $X$ [locally has a countable network](../properties/locally-countable-network.md)
and has no [nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md),
then $X$ is [anticompact](../properties/anticompact.md).

## Proof

Let $K$ be a compact subspace of $X$. It
[locally has a countable network](subspace-locally-countable-network.md).
For each point choose a neighbourhood in $K$ with a countable network.
The interiors of the chosen neighbourhoods cover $K$.
Finitely many of these interiors suffice. The union of the corresponding
networks is a [countable network](locally-countable-network-lindelof-implies-countable-network.md)
for $K$, since every open set can be refined at each of its points within
one of those neighbourhoods.

As $K$ is [countably compact](compact-implies-countably-compact.md),
it is [sequentially compact](countable-network-countably-compact-imply-sequentially-compact.md).
If $K$ were infinite, it would contain a
[nontrivial convergent sequence](sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence.md).
The sequence would also converge in $X$, a contradiction.
Thus $K$ is finite. $\blacksquare$

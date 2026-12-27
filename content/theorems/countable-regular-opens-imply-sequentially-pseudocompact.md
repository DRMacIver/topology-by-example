---
name: 'Finite cellularity implies sequential pseudocompactness'
kind: implication
hypotheses: [countably-many-regular-open-sets]
conclusion: sequentially-pseudocompact
status: lean
lean: TopologyByExample.CountablyManyRegularOpenSets.sequentiallyPseudocompact
---
## Statement

A space with [countably many regular open sets](../properties/countably-many-regular-open-sets.md)
is [sequentially pseudocompact](../properties/sequentially-pseudocompact.md).

## Proof

There are [finitely many irreducible components](finite-regular-open-algebra.md),
and they cover the space. Given nonempty open sets $U_n$, retain a subsequence
meeting a single component $Z$. Choose any $x\in Z$. An open neighbourhood
of $x$ in the whole space meets every term of this subsequence, since its
trace on $Z$ and the trace of that term are two nonempty open sets in a
hyperconnected subspace. $\blacksquare$

---
name: Weakly locally compact anticompact spaces are Alexandrov
kind: implication
hypotheses: [anticompact, weakly-locally-compact]
conclusion: alexandrov
status: lean
lean: TopologyByExample.alexandrovDiscrete_of_anticompactSpace_of_weaklyLocallyCompactSpace
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md) [anticompact](../properties/anticompact.md) space is [Alexandrov](../properties/alexandrov.md).

## Proof

Each point $x$ has a finite neighbourhood $K$. Among any family of open sets containing $x$, choose one representative for each distinct trace on $K$. Intersecting those finitely many representatives with the interior of $K$ gives an open neighbourhood of $x$ contained in every member of the family. $\blacksquare$

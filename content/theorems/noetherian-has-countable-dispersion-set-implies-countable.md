---
name: Noetherian spaces with a countable dispersion set are countable
kind: implication
hypotheses: [noetherian, has-countable-dispersion-set]
conclusion: countable
status: lean
lean: TopologyByExample.HasCountableDispersionSet.countable_of_noetherianSpace
---
## Statement

Every [Noetherian](../properties/noetherian.md) space with a [countable dispersion set](../properties/has-countable-dispersion-set.md) is [countable](../properties/countable.md).

## Proof

A subspace of a Noetherian space is Noetherian, so a totally disconnected subspace has finitely many irreducible components. Each irreducible component is connected, so it has at most one point. Hence a totally disconnected subspace of a Noetherian space is finite. If $D$ is a countable dispersion set, then $X = D \cup (X \setminus D)$ is the union of a countable set and a finite set. $\blacksquare$

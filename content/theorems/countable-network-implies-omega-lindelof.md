---
name: 'A space with a countable network is $\omega$-Lindelöf'
kind: implication
hypotheses: [countable-network]
conclusion: omega-lindelof
status: lean
lean: TopologyByExample.NetworkPairs.omegaLindelof
---
## Statement

A space with a countable network is $\omega$-Lindelöf.

## Proof

Let $\mathcal N$ be a [countable network](../properties/countable-network.md)
and $\mathcal U$ an [$\omega$-cover](../properties/omega-lindelof.md).
For each finite union of members of $\mathcal N$ contained in some
$U\in\mathcal U$, choose one such $U$. There are only countably many
choices.

Given a finite set $F$, take an original cover member containing it.
For each point of $F$ take a network member containing that point and
contained in the chosen open set. The union of these finitely many network
members contains $F$, so the open set selected for the union contains $F$
as well. $\blacksquare$

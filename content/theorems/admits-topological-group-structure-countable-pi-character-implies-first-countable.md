---
name: 'Countable π-character in topological groups'
kind: implication
hypotheses: [admits-topological-group-structure, countable-pi-character]
conclusion: first-countable
status: lean
lean: TopologyByExample.first_of_group_pi
cross_ids:
  pi-base: [T000904]
---
## Statement

Every topological group of countable $\pi$-character is first countable.

## Proof

Take a countable local $\pi$-base at the identity and choose a point
$a_V$ from each member $V$. Then $a_V^{-1}V$ is an open neighbourhood
of the identity. Given any neighbourhood $U$ of the identity, continuity
provides an open neighbourhood $W$ there with $W^{-1}W\subseteq U$.
Choose $V\subseteq W$ from the local $\pi$-base. Then $a_V^{-1}V\subseteq U$,
as required. Translate this countable basis to each point.
$\blacksquare$

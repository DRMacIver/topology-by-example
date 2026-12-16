---
name: Topological groups of countable π-character are first countable
kind: implication
hypotheses: [admits-topological-group-structure, countable-pi-character]
conclusion: first-countable
status: lean
lean: TopologyByExample.firstCountable_of_group_piCharacter
---
## Statement

A space admitting a [topological group structure](../properties/admits-topological-group-structure.md)
and having [countable $\pi$-character](../properties/countable-pi-character.md)
is [first countable](../properties/first-countable.md).

## Proof

Fix a point $x$ and a countable local $\pi$-base $\mathcal B$ at $x$.
For $V\in\mathcal B$, the set $VV^{-1}x$ is a neighbourhood of $x$.
Indeed, choosing $a\in V$ gives an open set $Va^{-1}x$ containing $x$
and contained in $VV^{-1}x$.

Given a neighbourhood $U$ of $x$, continuity of $(b,a)\mapsto ba^{-1}x$
at $(x,x)$ gives an open neighbourhood $W$ of $x$ with $WW^{-1}x\subseteq U$.
Some $V\in\mathcal B$ lies in $W$, so $VV^{-1}x\subseteq U$. These sets
therefore form a countable neighbourhood basis at $x$. $\blacksquare$

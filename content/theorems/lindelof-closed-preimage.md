---
name: Lindelöf preimages under closed maps
kind: general
concerns: {properties: [lindelof]}
status: lean
lean: TopologyByExample.isLindelof_preimage_of_closedMap
---
## Statement

Let $f:X\to Y$ be a closed map with [Lindelöf](../properties/lindelof.md) fibres.
If $S\subseteq Y$ is Lindelöf, then so is $f^{-1}(S)$.

## Proof

Given a cover of $f^{-1}(S)$ by open sets of $X$, cover each
fibre over $y\in S$ by countably many members with union $U_y$.
Then $Y\setminus f[X\setminus U_y]$ is an open neighbourhood of
$y$ whose preimage lies in $U_y$. Countably many such neighbourhoods
cover $S$, so the corresponding countable families together give a
countable subcover of $f^{-1}(S)$. $\blacksquare$

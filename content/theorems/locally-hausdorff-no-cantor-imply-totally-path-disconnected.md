---
name: Paths in locally Hausdorff spaces without Cantor sets
kind: implication
hypotheses: [locally-hausdorff, ~contains-cantor-set]
conclusion: totally-path-disconnected
status: lean
lean: TopologyByExample.ContainsCantorSet.totallyPathDisconnected_of_locallyHausdorff
---
## Statement

Every [locally Hausdorff](../properties/locally-hausdorff.md) space
containing no [Cantor set](../properties/contains-cantor-set.md) is
[totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

Let $\gamma\colon[0,1]\to X$ be a path. For each $t\in[0,1]$ choose
a Hausdorff neighbourhood $W$ of $\gamma(t)$. Since $W$ contains no
Cantor set, it is
[totally path disconnected](no-cantor-t2-totally-path-disconnected.md).
By continuity there is an interval neighbourhood of $t$ in $[0,1]$
whose image lies in $W$. Any two points of this interval are joined
by a path in it, so they have equal images.

Thus $\gamma$ is locally constant. Each fibre is open, and its complement
is a union of open fibres, so connectedness of $[0,1]$ forces $\gamma$
to be constant. $\blacksquare$

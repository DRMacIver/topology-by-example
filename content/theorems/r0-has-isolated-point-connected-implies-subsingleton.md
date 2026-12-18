---
name: A connected $R_0$ space with an isolated point is a singleton
kind: implication
hypotheses: [r0, has-isolated-point, connected]
conclusion: subsingleton
status: lean
lean: TopologyByExample.subsingleton_of_r0_isolated_preconnected
cross_ids:
  pi-base: [T000308]
---
## Statement

A connected $R_0$ space with an isolated point has just one point.

## Proof

Let $x$ be isolated. Every point of $\overline{\{x\}}$ is
topologically indistinguishable from $x$ by $R_0$, so it belongs to
the open set $\{x\}$. Thus $\{x\}$ is clopen and connectedness
forces it to be the whole space. $\blacksquare$

---
property: compact-open-basis
value: true
when: [no-ultrafilter]
status: lean
lean: TopologyByExample.AlmostDisjointMotion.MotionSpace.prespectralSpace
---
We use assertion 1 about [compact sets and homeomorphisms](../results/compact-sets-and-homeomorphisms.md). If only the empty set is thin, then all subsets of $X$ are compact.

Suppose that all subsets of $E$ are thin, and let $U$ be open and $x\in U$. The set $E\setminus\{x\}$ is thin and hence closed. So $V=U\setminus(E\setminus\{x\})$ is open, $x\in V\subseteq U$, and $V\cap E\subseteq\{x\}$. Every thin set is a subset of $E$, and therefore $V$ is compact. $\blacksquare$

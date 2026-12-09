---
name: Connected locally compact metrizable spaces are σ-compact
kind: implication
hypotheses: [connected, locally-compact, metrizable]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.connected_locallyCompact_metrizable_sigmaCompact
---
## Statement

Every [connected](../properties/connected.md), [locally compact](../properties/locally-compact.md), [metrizable](../properties/metrizable.md) space is [$\sigma$-compact](../properties/sigma-compact.md).

## Proof

Because $X$ is locally compact and Hausdorff, each point has an open neighbourhood with compact closure. Because $X$ is metrizable, it is paracompact, so this open cover admits a locally finite open refinement $\{V_a\}$ whose members all have compact closure. Fix a basepoint $x_0 \in X$, set $K_0 = \{x_0\}$, and recursively define $K_{n+1} = K_n \cup \bigcup \{\overline{V_a} : V_a \cap K_n \ne \emptyset\}$. By local finiteness, each compact set $K_n$ meets only finitely many sets $V_a$, so $K_{n+1}$ is compact by induction.

Let $W = \bigcup_{n=0}^{\infty} K_n$. For any $y \in K_n$, choosing $V_a$ containing $y$ gives $V_a \subseteq \overline{V_a} \subseteq K_{n+1} \subseteq W$, so $W$ is open. For any $y \in \overline{W}$, choosing $V_a$ containing $y$ meets some $K_n$, whence $y \in \overline{V_a} \subseteq K_{n+1} \subseteq W$, so $W$ is closed. Because $X$ is connected and $x_0 \in W$, we have $W = X$, exhibiting $X$ as a countable union of compact sets. $\blacksquare$

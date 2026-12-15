---
name: Lindelöf core-compact spaces are σ-relatively compact
kind: implication
hypotheses: [core-compact, lindelof]
conclusion: sigma-relatively-compact
status: lean
lean: TopologyByExample.SatE.coreCompact_lindelof_sigmaRelative
---
## Statement

Every Lindelöf core-compact space is σ-relatively compact: it is a countable union of sets each of which is covered by finitely many members of every open cover of the space.

## Proof

Apply core-compactness to the open set $X$ itself. Every point $x$ has an open neighbourhood $V_x$ with $V_x \ll X$, which says that every open cover of $X$ has a finite subfamily covering $V_x$. By the Lindelöf property the cover $\{V_x : x \in X\}$ has a countable subcover $\{V_{x_n} : n \in \mathbb{N}\}$. Each $V_{x_n}$ is covered by finitely many members of every open cover of $X$, and the sets $V_{x_n}$ cover $X$. $\blacksquare$

---
name: 'Core-compact paracompact spaces are locally relatively compact'
kind: implication
hypotheses: [core-compact, paracompact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.SatQ.locallyRelativelyCompact_of_paracompact
---
## Statement

Every core-compact paracompact space is locally relatively compact. No separation axiom is assumed.

## Proof

Let $X$ be core-compact and paracompact. Write $V \ll X$ as in the definition of core-compactness. The open
sets $V \ll X$ cover $X$, so they have a locally finite open refinement $\mathcal{W}$. Let $a \in X$ and let $O$
be an open neighbourhood of $a$ meeting only finitely many members $W_1, \dots, W_n$ of $\mathcal{W}$.

Every point of $\overline{O}$ lies in some member of $\mathcal{W}$, and that member meets $O$, so
$\overline{O} \subseteq W_1 \cup \dots \cup W_n$. Each $W_i$ lies in some $V_i \ll X$, and a finite union of open
sets way below $X$ is way below $X$ (take a finite subcover for each and combine them), so
$\overline{O} \subseteq V_1 \cup \dots \cup V_n \ll X$. Now a closed set $D$ contained in an open set $V \ll X$
is compact: given an open cover of $D$, add $X \setminus D$, extract a finite subcover of $V$, and discard
$X \setminus D$. Hence $\overline{O}$ is compact. $\blacksquare$

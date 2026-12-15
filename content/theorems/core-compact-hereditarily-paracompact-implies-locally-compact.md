---
name: 'Core-compact hereditarily paracompact spaces are locally compact'
kind: implication
hypotheses: [core-compact, hereditarily-paracompact]
conclusion: locally-compact
status: lean
lean: TopologyByExample.SatQ.locallyCompact_of_hereditarilyParacompact
---
## Statement

Every core-compact hereditarily paracompact space is locally compact. No separation axiom is assumed.

## Proof

Let $X$ be core-compact and hereditarily paracompact, let $U$ be an open set, and let $a \in U$. The subspace
$U$ is paracompact. Write $V \ll U$ for the way-below relation between open sets of $X$. Since $X$ is
core-compact, the open sets $V \ll U$ cover $U$, so their traces on $U$ have a refinement $\mathcal{W}$ by sets
open in $U$ that is locally finite in $U$. Let $O$ be a set open in $U$ with $a \in O$ that meets only finitely
many members $W_1, \dots, W_n$ of $\mathcal{W}$, and let $C$ be the closure of $O$ in $U$.

Every point of $C$ lies in some member of $\mathcal{W}$, and that member meets $O$; so
$C \subseteq W_1 \cup \dots \cup W_n \subseteq V_1 \cup \dots \cup V_n$ with each $V_i \ll U$. A finite union of
open sets way below $U$ is way below $U$. The set $C$ is closed in $U$, so $U \setminus C$ is open in $X$. Given an
open cover of $C$, add $U \setminus C$; it covers $U$, so finitely many members cover $V_1 \cup \dots \cup V_n
\supseteq C$, and the added set can be dropped. Thus $C$ is compact. It contains the set $O$, open in $U$ and
hence in $X$, so $C$ is a compact neighbourhood of $a$ lying inside $U$. As $U$ and $a \in U$ were arbitrary,
every neighbourhood of $a$ contains a compact neighbourhood of $a$. $\blacksquare$

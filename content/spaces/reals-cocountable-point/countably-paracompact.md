---
value: false
status: lean
lean: TopologyByExample.RealsCocountablePoint.not_countablyParacompactSpace
---
For $n \in \mathbb{N}$ let $F_n = \{n, n + 1, n + 2, \dots\} \subseteq \mathbb{R}$. Each $F_n$ is
closed in $X$: its complement has the Euclidean open real part $\mathbb{R} \setminus F_n$, whose
complement $F_n$ in $\mathbb{R}$ is countable. The sets $F_n$ decrease and have empty intersection. Let
$G_n \supseteq F_n$ be open sets. Each $G_n$ is a nonempty open set, and every
[neighbourhood of $\infty$ is dense](results/neighbourhoods-of-infinity-dense.md), so every
neighbourhood of $\infty$ meets $G_n$; hence $\infty \in \overline{G_n}$ for every $n$, and $\bigcap_n \overline{G_n} \ne \emptyset$.
By the theorem on
[decreasing closed sets with empty intersection in a countably paracompact space](../../theorems/countably-paracompact-decreasing-closed-sets.md),
the space is not countably paracompact. $\blacksquare$

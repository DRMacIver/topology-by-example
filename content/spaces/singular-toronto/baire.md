---
value: false
status: lean
lean: TopologyByExample.SingularToronto.not_baireSpace
---
The space is the countable union of its layers $D_n$, each of cardinality $\aleph_n < \aleph_\omega$. Every subset of cardinality strictly less than $\aleph_\omega$ is closed, so each complement $X \setminus D_n$ is open. It is also dense: if a nonempty open set $U$ were contained in $D_n$, then $|U| < \aleph_\omega$ while $|X \setminus U| < \aleph_\omega$ by openness of $U$, contradicting [$|X| = \aleph_\omega$](results/cardinality.md). Yet $\bigcap_{n \in \mathbb{N}} (X \setminus D_n) = \emptyset$, which is not dense because $X$ is nonempty, so the space is not a Baire space. $\blacksquare$

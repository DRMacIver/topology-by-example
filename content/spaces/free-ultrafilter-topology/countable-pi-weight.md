---
value: false
status: lean
lean: TopologyByExample.SatX3.not_countablePiWeight_hyperfilter
---
Suppose a countable family $B$ of nonempty open sets were a $\pi$-base. Every nonempty open set belongs to
the free ultrafilter $F$, so $B = \{e_0, e_1, \dots\}$ with each $e_n \in F$, and the sets
$d_n = e_0 \cap \dots \cap e_n$ also belong to $F$. A member of $F$ is infinite, since the complement of a
finite set belongs to $F$. Choose points $x_0 < x_1 < \cdots$ with $x_n \in d_n$ (so $x_m \in e_n$ whenever
$m \ge n$) and put $S = \{x_{2k} : k \in \mathbb{N}\}$. If $S \in F$, then $S$ is open and nonempty, so it
contains some $e_n$; but $x_{2n+1} \in e_n$ and $x_{2n+1} \notin S$, since the $x_j$ are distinct. If
$S \notin F$, then $\mathbb{N} \setminus S \in F$ is open and nonempty, so it contains some $e_n$; but
$x_{2n} \in e_n \cap S$. Either way we have a contradiction, so there is no countable $\pi$-base.
$\blacksquare$

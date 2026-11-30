---
name: It is also the one-point compactification of the metric fan
status: lean
lean: TopologyByExample.OpcSequentialFan.nonempty_homeomorph_onePoint_metricFan
order: 1
---
## Statement

The space $X^*$ is homeomorphic to the one-point compactification of the
[metric fan](../../metric-fan/index.md).

## Proof

Let $Y$ be the metric fan, with vertex $w$ and points $p_{m,n}$ ($m, n \ge 1$), and write
$T_m = \{p_{m+1,n+1} : n \in \mathbb{N}\}$ for its spines, now counted from $0$. Let
$Y^* = Y \cup \{\infty_Y\}$. We show that the bijection $f \colon Y^* \to X^*$ with
$f(\infty_Y) = v$, $f(w) = \infty$ and $f(p_{m+1,n+1}) = (m, n)$ is a homeomorphism, by describing the open sets of both spaces in
the same terms. The points of the spines are isolated in both, so only the conditions at
the two remaining points matter.

*The open sets of $X^*$.* A set $W \subseteq X^*$ is open if and only if
(a) when $\infty \in W$, $W$ contains every spine $S_m$ from some index on, and
(b) when $v \in W$, $W$ contains all but finitely many points of every spine. Condition
(b) says that $W \cap X$ is open in $X$. If $W$ is open and $\infty \in W$, then
$X \setminus W$ is compact, so it meets only finitely many spines, since
[a compact subset of $X$ meets only finitely many spines](../../sequential-fan/results/compact-sets.md):
this is (a). Conversely, assume (a) and (b) and $\infty \in W$, and let
$C = X \setminus W$, which lies in $I = \{v\} \cup S_0 \cup \dots \cup S_{N-1}$. If
$v \in C$, then $C$ is closed in $X$, as every set containing $v$ is, so it is compact,
being closed in the compact set $I$. If $v \notin C$, then by (b) $C$ meets each of
the finitely many spines $S_0, \dots, S_{N-1}$ in a finite set, so it is finite. Either
way $C$ is compact and $W$ is open.

*The open sets of $Y^*$.* A set $W \subseteq Y^*$ is open if and only if (a′) when
$\infty_Y \in W$, $W$ contains all but finitely many points of every spine $T_m$, and
(b′) when $w \in W$, $W$ contains every spine $T_m$ from some index on. Condition (b′)
says that $W \cap Y$ is open in $Y$, by
[the description of the open sets of the metric fan](../../metric-fan/results/open-sets.md).
Given (b′), the set $C = Y \setminus W$ is closed in $Y$, and by
[the description of its compact sets](../../metric-fan/results/compact-sets.md) it is
compact exactly when it meets each spine in a finite set, which is (a′).

The map $f$ carries (a′) to (b) and (b′) to (a), so a set is open in $X^*$ exactly when
its preimage is open in $Y^*$. $\blacksquare$

Compact subsets of the metric fan may meet every spine, so the point at infinity of $Y^*$
has the neighbourhoods of the vertex of the sequential fan, while the vertex of the metric
fan keeps its own: the two non-isolated points simply exchange roles.

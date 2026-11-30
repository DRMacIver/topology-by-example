---
name: The endpoints of the deleted intervals
status: lean
lean: TopologyByExample.KnasterKuratowski.cantorSet_endpoints_structure
order: 1
---
## Statement

The Cantor set $C$ contains no interval $[a, b]$ with $a < b$, and no point of $C$ is isolated in
$C$. The set $E$ of endpoints of deleted intervals is countable, and every point of $C$ is a limit
both of points of $E$ and of points of $F = C \setminus E$: for $c \in C$ and $\varepsilon > 0$
there are $e \in E$ and $f \in F$ with $|e - c| < \varepsilon$ and $|f - c| < \varepsilon$.

## Proof

Write $C = \bigcap_n C_n$, where $C_0 = [0, 1]$ and $C_{n+1}$ is obtained from $C_n$, a union of
$2^n$ disjoint closed intervals of length $3^{-n}$, by removing the open middle third of each. The
endpoints of the intervals of each $C_n$ lie in every later $C_m$, hence in $C$.

*No interval.* An interval $[a, b] \subseteq C$ lies in $C_n$, so in one of its intervals, and
$b - a \le 3^{-n}$ for every $n$; hence $a = b$.

*No isolated point.* Let $c \in C$ and $n \in \mathbb{N}$. The point $c$ lies in an interval of
$C_n$ of length $3^{-n}$; its two endpoints lie in $C$, and one of them differs from $c$ and is
within $3^{-n}$ of it.

*$E$ is countable.* Let $E_+$ be the set of $c \in C$ with some $d > c$ such that no point of
$(c, d)$ lies in $C$, and $E_-$ likewise with $d < c$ and $(d, c)$; then $E \subseteq E_+ \cup E_-$.
For $c \in E_+$ choose such a $d$ and a rational $q_c \in (c, d)$, so that no point of $(c, q_c)$ lies
in $C$. If $c < c'$ both lie in $E_+$ and $q_c = q_{c'}$, then $c' \in C$ lies in $(c, q_c)$,
which is impossible. So $c \mapsto q_c$ is injective from $E_+$ to $\mathbb{Q}$, and $E_+$ is
countable. Exchanging the roles of left and right (the reflection $x \mapsto -x$ of the line) shows
that $E_-$ is countable.

*Points of $E$ near $c$.* Let $c \in C$ and $\varepsilon > 0$. Suppose first that $c < 1$, and let
$b = \min(c + \varepsilon, 1)$. Since $C$ contains no interval, some $u$ with $c < u < b$ is not in
$C$. The set $C \cap [c, u]$ is closed, bounded and contains $c$; let $e$ be its supremum. Then
$e \in C$ and $e \le u$, so $e < u$ since $u \notin C$. No point of $(e, u)$ lies in $C$, by the
choice of $e$, and $u \le 1$, so $e \in E$; and $0 \le e - c < u - c < \varepsilon$. If $c = 1$,
let $b = \max(1 - \varepsilon, 0)$, choose $u \notin C$ with $b < u < 1$, and let $e$ be the
infimum of $C \cap [u, 1]$; in the same way $e \in E$, with no point of $(u, e)$ in $C$, and
$1 - e < \varepsilon$.

*Points of $F$ near $c$.* Let $V = C \cap (c - \varepsilon, c + \varepsilon)$, a nonempty open
subset of $C$. The space $C$ is compact and Hausdorff, so it is a
[Baire space](../../../theorems/regular-weakly-locally-compact-implies-baire.md). If $V$ were
contained in $E$, then $C$ would be the union of the countably many closed sets $C \setminus V$
and $\{e\}$, $e \in V$; by the Baire property the union of their interiors is dense in $C$, so it
meets $V$. The interior of $C \setminus V$ does not meet $V$, and each $\{e\}$ has empty interior,
since no point of $C$ is isolated. This is a contradiction, so $V$ contains a point of $F$.
$\blacksquare$

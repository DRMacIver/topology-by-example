---
value: true
status: lean
lean: TopologyByExample.HawaiianEarring.instCompactSpace
---
Let $T = \{0\} \cup \{r_n : n \in \mathbb{N}\}$. It is compact: it consists of $0$ and the terms of
the sequence $(r_n)$, which converges to $0$, so an open set containing $0$ contains all but
finitely many points of $T$. The set
$$K = \{(x, s) : s \in T,\ 0 \le x \le 2s\}$$
is closed in the plane, since $T$ is closed and the inequalities $0 \le x \le 2s$ are preserved by
limits, and it is contained in the compact set $[0, 2] \times T$, so it is compact. For
$\sigma = \pm 1$ the map
$$f_\sigma(x, s) = \Bigl(x, \sigma \sqrt{\max(2sx - x^2, 0)}\Bigr)$$
is continuous. We show that $E = f_1(K) \cup f_{-1}(K)$; then $E$ is compact by the theorem that
[continuous images of compact spaces are compact](../../theorems/continuous-image-compact.md),
since a union of two compact sets is compact.

For $(x, s) \in K$ we have $2sx - x^2 = x(2s - x) \ge 0$. If $s = 0$, then $x = 0$ and
$f_\sigma(x, s) = o \in E$. If $s = r_n$, then $(x - r_n)^2 + (2 r_n x - x^2) = r_n^2$, so
$f_\sigma(x, s) \in C_n$. Conversely, let $(x, y) \in C_n$. Then $0 \le x \le 2 r_n$, so
$(x, r_n) \in K$, and $y^2 = 2 r_n x - x^2$, so $y = \sigma \sqrt{2 r_n x - x^2}$ with $\sigma = 1$
if $y \ge 0$ and $\sigma = -1$ if $y < 0$; that is, $(x, y) = f_\sigma(x, r_n)$. $\blacksquare$

---
value: true
status: lean
lean: TopologyByExample.OpenLongRay.instCountablyParacompactSpace
---
We apply the theorem that
[a space covered by countably compact sets inside a locally finite family of open sets is countably paracompact](../../theorems/countably-paracompact-locally-finite-cover.md)
to the sets
$$C_\infty = \{x : x \ge r_1\}, \qquad C_n = [r_{n+3}, r_{n+1}] \quad (n \in \mathbb{N}),$$
$$W_\infty = \{x : x > r_2\}, \qquad W_n = (r_{n+4}, r_n) \quad (n \in \mathbb{N}).$$

*The sets $C_i$ are countably compact.* Every sequence in the ray $C_\infty$
[has a cluster point in it](results/rays-countably-compact.md), so the subspace $C_\infty$ is
[countably compact](../../properties/countably-compact.md), in the sequence form. If countably many
open sets of $M$ have a union containing $C_\infty$, their traces form a countable open cover of the
subspace $C_\infty$, so finitely many of them cover $C_\infty$: this is the sense the theorem uses.
Each $C_n$ is a closed interval of the long ray lying in $M$, hence
[homeomorphic to $[0, 1]$](../long-ray/results/closed-intervals-arcs.md) and compact.

*Each $W_i$ is open and contains $C_i$*, since $r_{n+4} < r_{n+3}$, $r_{n+1} < r_n$ and $r_2 < r_1$.

*The $C_i$ cover $M$.* Let $p \in M$. If $p \ge r_1$, then $p \in C_\infty$. Otherwise, as shown on the
page proving that $M$ is [not countably compact](countably-compact.md), some $r_m$ lies below $p$; let
$m$ be the least such index. Since $r_0 > r_1 > p$, we have $m \ge 2$, and $r_{m-1} \ge p$ by
minimality. So $r_{m+1} < r_m < p \le r_{m-1}$, and $p \in C_{m-2}$.

*The family $(W_i)$ is locally finite.* Let $p \in M$, and choose $k$ with $r_k < p$, as above. The
open ray $\{x : x > r_k\}$ is a neighbourhood of $p$. If it meets $W_n$, then $r_k < r_n$, so $n < k$.
So it meets only $W_\infty$ and $W_0, \dots, W_{k-1}$.

So $M$ is countably paracompact. $\blacksquare$

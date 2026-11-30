---
name: Every point is a cut point
status: lean
lean: TopologyByExample.KhalimskyLine.not_isPreconnected_compl_singleton
order: 1
---
## Statement

For every $n \in \mathbb{Z}$, the subspace $\mathbb{Z} \setminus \{n\}$ is not connected.

## Proof

Let $A = \{m : m < n\}$ and $B = \{m : m > n\}$ if $n$ is even, and $A = \{m : m \le n\}$ and
$B = \{m : m \ge n\}$ if $n$ is odd. In both cases $A$ and $B$ are open: an even point $m$ of $A$
is less than $n$, and if $n$ is even then $m \le n - 2$, while if $n$ is odd then $m \le n - 1$;
either way $m + 1 \in A$, and $m - 1 \in A$ trivially. The reflection $m \mapsto 2n - m$ preserves parity, so it
maps each $U_m$ onto $U_{2n - m}$ and is a homeomorphism; it maps $A$ onto $B$, so $B$ is open
too. The sets $A$ and $B$ cover $\mathbb{Z} \setminus \{n\}$, each
meets it (in $n - 1$ and $n + 1$ respectively), and $A \cap B$ is empty or $\{n\}$, which does not
meet $\mathbb{Z} \setminus \{n\}$. So $\mathbb{Z} \setminus \{n\}$ is not connected.
$\blacksquare$

So the space is connected and every point disconnects it, as in the real line.

---
value: false
status: lean
lean: TopologyByExample.LadderHeights.noCompactCharacter
---
## Proof

Suppose $K$ is nonempty and compact with a countable outer base
$(U_n)_{n\in\mathbb N}$ of open sets. In each [row](index.md) $r$,
the heights of points of $K$ have a countable ordinal bound $g(r)$.
Indeed, the open sets obtained by bounding heights in that row
and keeping all other rows form an increasing cover.

Fix $x\in K$. For each $n$ cover the complement of $U_n$ by finitely
many rows and finitely many $C_\beta$ missing $x$. Start a strictly
increasing sequence of countable ordinals $(a_j)$ above all the
indices $\beta$ used. Choose $a_{j+1}$ greater than all $g(r)$
with $r\le a_j$. This is possible since only countably many bounds
are involved.

Let $\delta=\sup_j a_j$. The sequence itself witnesses that $\delta$
admits a ladder, so $L_\delta$ is infinite. Since $g(r)<\delta$ for
all $r<\delta$, the closed set $C_\delta$ misses $K$.
Yet every $U_n$ meets $C_\delta$, because the sets covering its
complement meet $C_\delta$ in only finitely many rows.
Thus no $U_n$ lies in the open complement of $C_\delta$, a contradiction.
$\blacksquare$

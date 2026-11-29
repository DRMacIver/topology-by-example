---
name: Zero-dimensional
status: lean
lean: TopologyByExample.DoubleArrow.instZeroDimensionalSpace
order: 4
---
## Statement

The sets that are both open and closed form a base of the topology of $D$.

## Proof

Let $U \subseteq D$ be open and $p \in U$. We find a set $W$, open and closed,
with $p \in W \subseteq U$. The set $U$ contains a basic open set $B$ containing
$p$: $D$, an open ray or an open interval.

If $B$ has a lower end $l < p$, the proof that
[$D$ is totally separated](totally-separated.md) gives $c < d$ with $l \le c$,
$d \le p$ and no point strictly between them. Let $W_1 = \{s : s \ge d\}$. It is
open and closed, by the theorem that
[a jump in a linear order gives a clopen set](../../../theorems/jump-gives-clopen-sets.md)
(applied to $c$ and $d$: $W_1$ is the complement of $\{s : s \le c\}$). It
contains $p$, and every $s \in W_1$ satisfies $s \ge d > c \ge l$. If $B$ has no
lower end, let $W_1 = D$. In the same way, if $B$ has an upper end $r > p$, there
are $c' < d'$ with $p \le c'$, $d' \le r$ and nothing between them, and
$W_2 = \{s : s \le c'\}$ is open and closed, contains $p$ and lies below $r$; if
$B$ has no upper end, let $W_2 = D$.

Then $W = W_1 \cap W_2$ is open and closed, contains $p$, and lies in $B$, since
its points lie strictly between the ends of $B$ that exist. So $W \subseteq U$.
$\blacksquare$

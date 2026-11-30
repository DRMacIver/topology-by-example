---
value: false
status: lean
lean: TopologyByExample.IntegerBroom.not_not_isMeagre_univ
---
We show that $B$ is meagre in itself: since it is [countable](countable.md), it suffices that each
of its points is nowhere dense.

*The origin.* The set $\{o\}$ is closed, since its complement $Y$ is open, and its interior is
empty, since the only open set containing $o$ is $B \ne \{o\}$.

*A point $p = (n, \theta)$ of $Y$.* Its closure lies in the closed set
$F = (\{k : k \le n\} \times T) \cup \{o\}$, whose complement $\{k : k > n\} \times T$ is open. A
nonempty open set $U \subseteq F$ cannot contain $o$ (else $U = B$), so it is open in $Y$ and contains
a basic set $\{k : k \ge m\} \times V$ with $V$ nonempty; this contains a point $(k, \varphi)$ with
$k > n$, which is not in $F$. So the closure of $\{p\}$ has empty interior. $\blacksquare$

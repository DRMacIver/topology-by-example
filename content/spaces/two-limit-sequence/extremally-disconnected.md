---
value: false
status: lean
lean: TopologyByExample.TwoLimitSequence.not_extremallyDisconnected
---
Let $E$ be the set of even natural numbers. It is open, as it contains no limit. Every
basic neighbourhood $A_N$ of $a$ contains the even number $2N$, so
$a \in \overline{E}$. If $\overline{E}$ were open, it would contain every $n \ge N$ for
some $N$, in particular the odd number $2N + 1$; but $2N + 1$ is isolated and not in $E$,
so it is not in $\overline{E}$. So the closure of the open set $E$ is not open, and $X$ is
not [extremally disconnected](../../properties/extremally-disconnected.md).
$\blacksquare$

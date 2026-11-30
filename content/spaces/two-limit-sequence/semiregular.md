---
value: false
status: lean
lean: TopologyByExample.TwoLimitSequence.not_semiregularSpace
---
We show that no regular open set $V$ satisfies $a \in V \subseteq A_0$; since $A_0$ is an
open neighbourhood of $a$, the regular open sets then do not form a base, and $X$ is not
[semiregular](../../properties/semiregular.md).

Suppose that $V$ is regular open with $a \in V \subseteq A_0$. Being open and containing
$a$, $V$ contains every $n \ge N$ for some $N$. Then $B_N \subseteq \overline{V}$: its
natural numbers lie in $V$, and every basic neighbourhood $B_K$ of $b$ contains the
larger of $K$ and $N$, a point of $V$, so $b \in \overline{V}$. As $B_N$ is open,
$b \in \operatorname{int} \overline{V} = V \subseteq A_0$, which is false.
$\blacksquare$

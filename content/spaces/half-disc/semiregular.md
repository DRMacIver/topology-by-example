---
value: false
status: lean
lean: TopologyByExample.HalfDisc.not_semiregularSpace
---
Let $V$ be a regular open set containing $o = (0, 0)$; we show that $V$ contains a point $(a, 0)$
with $a > 0$, so that $V \not\subseteq \{o\} \cup H_1(0)$. The set $V$ contains some
$\{o\} \cup H_r(0)$. Let $a = \min(r, 1)/2$ and $s = (r - a)/2$. Then $H_s(a) \subseteq H_r(0)$, and
$(a, 0)$ lies in the closure of $H_r(0)$, being the limit of the points $(a, t)$, $t \to 0^+$. So the
open set $\{(a, 0)\} \cup H_s(a)$ lies in $\overline{V}$, and $(a, 0) \in \operatorname{int}
\overline{V} = V$. So no regular open set containing $o$ lies in the neighbourhood
$\{o\} \cup H_1(0)$ of $o$, and the regular open sets do not form a base. $\blacksquare$

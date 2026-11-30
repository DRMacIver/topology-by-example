---
value: false
status: lean
lean: TopologyByExample.DivisorTopology.not_semiregularSpace
---
Suppose that the [regular open](../../properties/semiregular.md) sets form a base. Then some
regular open set $W$ satisfies $4 \in W \subseteq U_4 = \{2, 4\}$. Being open and containing $4$,
$W$ contains $U_4$, so $W = \{2, 4\}$. The closure of $W$ contains the
[closure of $\{2\}$, the set of even numbers](results/closure-of-point.md). The elements
$2, 4, 8$ of $U_8$ are all even, so $U_8 \subseteq \overline{W}$, and since $U_8$ is open,
$8 \in \operatorname{int} \overline{W} = W$. This contradicts $W = \{2, 4\}$. $\blacksquare$

---
value: false
status: lean
lean: TopologyByExample.OpcRationals.not_semiregularSpace
---
A set is *regular open* if it is the interior of its closure, and the space is
[semiregular](../../properties/semiregular.md) if the regular open sets form a
base. We show that the only regular open set containing $\infty$ is $X^*$
itself.

Let $W$ be a regular open set with $\infty \in W$. Then $W$ is a neighbourhood
of $\infty$, so [it is dense](results/neighbourhoods-of-infinity-dense.md), and
$W = \operatorname{int} \overline{W} = \operatorname{int} X^* = X^*$.

Now $\{0\}$ is a compact subset of $\mathbb{Q}$, so $X^* \setminus \{0\}$ is an
open set containing $\infty$. No regular open set $W$ satisfies
$\infty \in W \subseteq X^* \setminus \{0\}$, so the regular open sets do not
form a base. $\blacksquare$

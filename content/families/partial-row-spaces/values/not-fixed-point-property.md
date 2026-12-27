---
property: fixed-point-property
value: false
when: [dense, countable]
status: lean
lean: TopologyByExample.InitialRows.not_fixed
---
Index the first $\omega$ positions of $L$ by the natural numbers.
Choose a binary sequence $u$ different from the restriction of every
row in $D$ to these positions. This is possible since $D$ is countable.

For a prefix $p$, let $k(p)$ be the first position where $p$ is
undefined or disagrees with $u$. It exists because $p$ comes from
$D$. Map $p$ to the prefix of $u$ of length $k(p)+1$. All these finite
prefixes occur by [density](../results/windows.md), and the image
agrees with $u$ at $k(p)$, so the map has no fixed point.

Requiring agreement with $u$ at all positions below $k(p)$ gives a
neighbourhood of $p$. There the first failure occurs no earlier, so
all images [extend the image of $p$](../results/specialisation.md)
and belong to each of its open neighbourhoods. This proves continuity. $\blacksquare$

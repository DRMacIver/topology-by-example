---
property: noetherian
value: false
when: [not-well-ordered]
status: lean
lean: TopologyByExample.WordSum.not_noetherianSpace
---
There is a strictly decreasing sequence $x_0>x_1>\cdots$ in $X$: in a block without a least element
if there is one, and otherwise by choosing one point in each of a decreasing sequence of blocks
given by $Z$. The open sets $\{y:y\ge x_n\}$ increase strictly with $n$, so $X$ is not Noetherian.
$\blacksquare$

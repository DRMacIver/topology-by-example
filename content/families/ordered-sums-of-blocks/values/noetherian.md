---
property: noetherian
value: true
when: [well-ordered]
status: lean
lean: TopologyByExample.WordSum.noetherianSpace
---
The sequence of blocks is well-ordered, and each block is $\mathbf{1}$ or $\omega$. An ordered sum
of well-ordered sets over a well-ordered set is well-ordered, so $X$ is well-ordered. A nonempty
open set $U$ therefore has a least element $m$, and an open set containing $m$ contains $U$. So
every open set is compact, which means that $X$ is Noetherian. $\blacksquare$

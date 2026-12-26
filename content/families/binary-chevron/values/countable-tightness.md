---
property: countable-tightness
value: false
when: [uncountable]
status: lean
lean: TopologyByExample.BinaryChevron.not_countablyTight
---
Let $C$ be the first $\omega_1$ coordinates of $I$, and let $x$ be zero
on $C$ with $D_x=C$. Write $A$ for the nodes with countable domain.
Every $N(x,F)$ contains a proper restriction of $x$ in $A$, obtained
by stopping before some $i\in C$ greater than every member of $F$.
Thus $x\in\overline A$.

For countable $B\subseteq A$ the domains of the nodes in $B$ have
countable union. At a coordinate of $C$ outside this union the test at
$x$ excludes every node of $B$, so $x\notin\overline B$.
$\blacksquare$

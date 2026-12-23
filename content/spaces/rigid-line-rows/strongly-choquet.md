---
value: true
status: lean
lean: TopologyByExample.RigidLineRows.stronglyChoquetSpace
---
The second player replies to a marked point $x$ in an open set $U$ as follows.

- If $x\in D$, the reply is $\{x\}$.
- If $x=\infty_i$, the reply is $U\cap(D\cup\{\infty_i\})$. This set is open.
- If $x\in J$, the reply is $U$.

If a point $x\in D$ is ever marked, all later sets are equal to $\{x\}$, and $x$ belongs to all sets of the play.
Suppose that no point of $D$ is marked. If $\infty_i$ is marked at some stage, then all later sets are contained in
$D\cup\{\infty_i\}$, so $\infty_i$ is marked at all later stages, and it belongs to all sets of the play. In the
remaining case all marked points lie in $J$. For each set $U_n$ of the play, $U_n\cap J$ is a nonempty open subset of
$J$, so $J\setminus U_n$ is countable. As $J$ is uncountable, some point of $J$ belongs to all the $U_n$.
$\blacksquare$

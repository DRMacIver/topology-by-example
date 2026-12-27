---
name: A countable part dense along a tail
status: lean
lean: TopologyByExample.Ostaszewski.tail_of_uncountable
---
## Statement

For every uncountable $A\subseteq O$ there is a $\gamma<\omega_1$ with
$O\setminus B_\gamma\subseteq\overline{A\cap B_\gamma}$.

## Proof

The levels meeting $A$ are unbounded. Their limit points form a
club, so choose a nonzero limit $\gamma$ in this club for which
$D_\gamma=A\cap B_\gamma$. No $K_m$ at stage $\gamma$ contains
$D_\gamma$, since the level of each point of a basic neighbourhood
is at most that of its centre. Thus the closure of $D_\gamma$ in
$B_\gamma$ is noncompact. Every point of $L_\gamma$ receives
infinitely many open sets meeting this closure and hence meeting
$D_\gamma$.

Now suppose $\gamma<\alpha$ and all the intervening levels from
$\gamma$ onwards lie in the closure of $D_\gamma$. At a limit stage
these levels are unbounded in $\alpha$. At a successor stage the
last of them is infinite and each $K_m$ meets it in only finitely
many points. In either case the closure in $B_\alpha$ escapes every
$K_m$. The pairs $(x,\gamma)$ again ensure that every $x\in L_\alpha$
lies in the closure of $D_\gamma$. This proves the assertion by
induction. $\blacksquare$

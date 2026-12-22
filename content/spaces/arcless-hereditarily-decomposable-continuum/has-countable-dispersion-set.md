---
value: true
status: lean
lean: TopologyByExample.OpenProblemSpaceProperties.arclessDecomposableContinuum_hasCountableDispersionSet
---
Write $\pi_n\colon M\to X_n$ for the coordinate projection.
For $x\notin D_n$ the fibre of $p_n$ at $x$ consists of one point
outside $D_{n+1}$. Inductively all later coordinates over $x$ are
uniquely determined. The earlier ones are determined by the bonding
maps, so $\pi_n^{-1}(x)$ is a singleton.

We construct countable sets $B_n\subseteq X_n\setminus D_n$ with
totally disconnected complements. For $B_0$ take a countable dense set
of irrational points of $I$. Given $B_n$, include $p_n^{-1}(B_n)$
in $B_{n+1}$. On each inserted interval also include a countable dense
set of points of irrational height. This gives a countable set since
$D_n$ is countable and each point of $B_n$ has just one lift.
It misses $D_{n+1}$ by construction. Every nonempty connected set
avoiding $B_{n+1}$ projects into $X_n\setminus B_n$, hence into a
single point. If the corresponding fibre is an inserted interval, the
chosen heights leave no nondegenerate interval in it. Every other
fibre is a singleton.

Now $\bigcup_n\pi_n^{-1}(B_n)$ is countable. A connected set avoiding
this union has at most one point in each coordinate projection, so
it has at most one point. $\blacksquare$

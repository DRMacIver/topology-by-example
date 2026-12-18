---
value: false
status: lean
lean: TopologyByExample.MeasureAlgebraStoneSpace.not_countablePiCharacter
---
Suppose $U_0,U_1,\ldots$ is a local $\pi$-base at $x$.
Pick $p_n\in U_n$ and put $D=\{p_n:n\in\mathbb N\}$.

Every nonempty open set contains a nonempty clopen set missing $D$.
Indeed, take a basic clopen $[A]$ inside it, with $\mu(A)>0$.
As in the [nonseparability argument](separable.md), repeated bisection
gives $E_n\in p_n$ of measure less than $2^{-n-2}\mu(A)$.
Then $[A\setminus\bigcup_n E_n]$ works.

Now choose two nonempty clopens $V_n,W_n$ inside each $U_n$, in turn,
avoiding $D$ and all earlier choices. This is possible because deleting
the finitely many earlier clopens leaves an open set containing $p_n$.
The unions $\bigcup_n V_n$ and $\bigcup_n W_n$ are disjoint open sets.
Every neighbourhood of $x$ contains some $U_n$, so $x$ belongs to both
closures. This contradicts [extremal disconnectedness](extremally-disconnected.md).
$\blacksquare$

---
value: true
status: lean
lean: TopologyByExample.IncidenceFan.frechet
---
Let $p\in\overline A\setminus A$. A leaf is isolated, so cannot be $p$.
For $p=\infty$ some row must contain infinitely many leaves in $A$.
Otherwise the tip and the leaves outside $A$ would form a neighbourhood
disjoint from $A$. A sequence of distinct such leaves in one row suffices.

For $p\in X$ put $B=\{x\in X:x\in A\text{ or }x'\in A\}$.
Every open neighbourhood in $X$ together with its leaves is open in
the fan, so $p$ belongs to the closure of $B$ in $X$. By
[second countability](../../families/incidence-spaces/values/second-countable.md)
choose $x_n\in B$ converging to $p$. Take whichever of $x_n,x_n'$
belongs to $A$, choosing either if both do. The sequence still converges
to $p$ since any open set containing $x_n$ contains $x_n'$ too. $\blacksquare$

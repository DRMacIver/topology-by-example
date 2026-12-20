---
value: true
status: lean
lean: TopologyByExample.SplitChain.alphaThree
---
Let $S_n$, $n\in\mathbb N$, be countably infinite sets converging
to $x$. We seek a countably infinite subset of their union converging
to $x$ and meeting infinitely many $S_n$ in infinite sets.

*If $x\in T$.* The open rays containing $x$ give a decreasing
countable neighbourhood base $(U_n)$, repeating the smallest one
if the base is finite. Take $A=\bigcup_n(S_n\cap U_n)$.
Each intersection is infinite. For fixed $k$, all terms with $n\ge k$
lie in $U_k$, and the earlier terms each contribute only finitely
many points outside $U_k$. Thus $A$ converges to $x$.

*If $x\in K$.* If infinitely many sets $S_n$ have infinite trace
on $T$, take $A=T\cap\bigcup_n S_n$. Every neighbourhood of $x$
contains $T$, so this works.

Otherwise, discard finitely many initial sets so that all remaining
traces $S_n\cap K$ are infinite. These traces converge to $x$ in $K$.
Since $K$ has [property $\alpha_1$](../split-compactum/alpha-1.md),
there is a countably infinite subset of their union converging to $x$
and containing all but finitely many points of every remaining trace.
This set also converges to $x$ in $X$ and has the required intersections.
$\blacksquare$

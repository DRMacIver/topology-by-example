---
value: true
status: lean
lean: TopologyByExample.PerfectSetSequences.sequentialSpace
---
Let $F\subseteq X$ contain the limits of all convergent sequences of its points. Then $F\cap M$ is closed in $M$, because $M$ has a
countable base. So $F$ is closed if $\infty\in F$.

Suppose that $\infty\notin F$. Every sequence $s_A$ converges to $\infty$, and so do its subsequences. So $F$ contains only finitely many terms
of each $s_A$. The set $F\cap C$ is closed in $C$. If it were uncountable, it would be one of the sets $A$, and it would contain all terms
of $s_A$. So it is countable, and $X\setminus F$ is open. $\blacksquare$

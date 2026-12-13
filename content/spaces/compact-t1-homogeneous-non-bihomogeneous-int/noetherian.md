---
value: true
status: lean
lean: TopologyByExample.NoetherianValues.integers
---
Consider the translates
$$A_k=k+\{4^n:n\in\mathbb N\},\qquad B_k=k+\{2\cdot4^n:n\in\mathbb N\}.$$
A closed set meeting $A_k$ in infinitely many points contains $A_k$. Meeting $B_k$ in infinitely many points forces it to contain $A_k\cup A_{k+1}\cup B_k$. Consequently every subset of each translate is compact. For a nonempty subset, any open set meeting it misses only finitely many of its points.

Now take an open cover of any nonempty subset $S$, and choose one member $U$ meeting $S$. The proper closed set $\mathbb Z\setminus U$ lies in a finite union of such translates together with a finite set. The intersections of $S$ with the translates are compact, so finitely many members of the cover suffice for these intersections. Adding $U$ and covering any remaining points individually gives a finite subcover. $\blacksquare$

---
property: frechet-urysohn
value: true
status: lean
lean: instance
---
Let $x\in\overline A$. The space $M$ has a countable base. We construct countable sets
$C\subseteq A$ and $J\subseteq I$ such that $J$ contains the supports of $x$ and of all elements of $C$, and such that $C$
meets every neighbourhood of $x$ given by conditions from the base on finitely many coordinates
in $J$. Start from the support of $x$. At each step choose a point of $A$ in each of the countably many neighbourhoods
of this kind on the coordinates found so far, and add the supports of the chosen points. After countably many steps take the unions.

All points of $C\cup\{x\}$ are supported in $J$, so they lie in a copy of the metrizable space $M^J$. There $x$ is in the
closure of $C$, so some sequence in $C$ converges to $x$. $\blacksquare$

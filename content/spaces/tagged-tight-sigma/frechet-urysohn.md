---
value: true
status: lean
lean: TopologyByExample.TaggedTightSigma.frechet
---
## Proof

Let $p\in\overline A$. If $A$ contains a point belonging to every
neighbourhood of $p$, the constant sequence at that point suffices.
Otherwise one of the points $x\in K$ required in every neighbourhood
of $p$ lies in the closure in $K$ of $A\cap K$. Indeed, if each such
point had an open neighbourhood in $K$ missing $A$, their union
together with $p$ and the tags forced by $p$ would be an open
neighbourhood of $p$ missing $A$.

Construct a sequence $(x_n)$ from $A\cap K$. List the support of $x$
and, as each $x_n$ is chosen, list its support too. At step $n\ge 1$
require $|x_n(i)-x(i)|<1/n$ on the first $n$ entries of each list
already available, taking the whole list if it is shorter.
These are finitely many open conditions at $x$, so the choice is
possible. Each coordinate that ever occurs in a support is tested
at all sufficiently late steps. The others are always zero.
Consequently $x_n\to x$ in $K$, and the same sequence converges
to $p$ in $X$. $\blacksquare$

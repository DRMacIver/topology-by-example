---
value: true
status: lean
lean: TopologyByExample.Alpha.franklin
---
For each point $x$ choose a set $D_x$ such that both of the following hold.

* Each neighbourhood of $x$ misses only finitely many points of $D_x$.
* Each set converging to $x$ has only finitely many points outside $D_x$.

Then $D_x \cap \bigcup_n S_n$ is a countably infinite set converging to
$x$ and containing all but finitely many points of each input set $S_n$.

At an isolated point take the singleton. At $A \in \mathcal A$ take the
neighbourhood $\{A\} \cup A$, whose natural numbers converge to $A$.

At infinity take $D_\infty = \{\infty\} \cup \mathcal A$. Every compact
subset of the underlying $\Psi$-space meets $\mathcal A$ in finitely many
points since $\mathcal A$ is closed and discrete there. Hence every
neighbourhood of infinity contains all but finitely many points of
$D_\infty$. If a set converging to infinity contained infinitely many
natural numbers, maximal almost disjointness would give some $A$ meeting
those numbers infinitely often. But $\{A\} \cup A$ is compact, and its
complement is a neighbourhood of infinity. This contradicts convergence.
$\blacksquare$

---
value: true
status: lean
lean: TopologyByExample.NegativeSplit.tight
---
## Proof

Suppose $x\in\overline A$. If $x$ is isolated, $x\in A$ suffices.
Otherwise $x\in R$. If $x\in\overline{A\cap N}$, the countable
set $A\cap N$ suffices. In the remaining case $x\in\overline{A\cap R}$.

For $y\in A\cap R$ take the first index $d(y)$ with $x_{d(y)}=0$
and $y_{d(y)}=1$. If no such index exists for some $y$, then $y$
belongs to every neighbourhood of $x$ and $\{y\}$ suffices. Otherwise
infinitely many different indices occur. A finite list would give
a neighbourhood of $x$ missing $A\cap R$ by imposing zero at all
listed coordinates.

Choose a sequence of points in $A\cap R$ with distinct first indices.
For any $i$ with $x_i=0$, at most one chosen point has value $1$
at $i$. Indeed, if $y_i=z_i=1$ and $d(y)$ precedes $d(z)$, then
$d(y)$ precedes $i$. On the remainder, two positive coordinate sets
are [nested or disjoint](../split-compactum/results/second-countable-closure.md),
with the later one contained in the earlier if they meet.
Here they meet at $y$, so $z_{d(y)}=1$, contradicting minimality
of $d(z)$. Each basic neighbourhood therefore excludes only finitely
many terms of the sequence, which converges to $x$. $\blacksquare$

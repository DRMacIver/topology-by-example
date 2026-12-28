---
value: false
status: lean
lean: TopologyByExample.LabelledClosed.not_three
---
## Proof

Choose a sequence of distinct members $B_n$ of $\mathcal B$.
There are infinitely many to choose from since $\mathbb N$ is
[positive](index.md). Each $B_n$ converges to $0$ by almost
disjointness. Every basic neighbourhood deletes only finitely
many of its points.

If $Y$ meets infinitely many $B_n$ in infinite sets, it too is positive.
Then some $A\in\mathcal A$ meets $Y$ in an infinite set. The complement
of $A\setminus\{0\}$ is a neighbourhood of $0$ missing infinitely many
points of $Y$, so $Y$ cannot converge to $0$. $\blacksquare$

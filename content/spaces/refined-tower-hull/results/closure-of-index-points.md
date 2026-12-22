---
name: The closure of $A$
status: lean
lean: TopologyByExample.TowerHull.closure_indexCodes
order: 40
---
## Statement

The closure of $A$ in $\mathbb R^X$ is $A\cup\{0\}$.

## Proof

We show that $0\in\overline A$ and that $A\cup\{0\}$ is closed.

The coordinates of $c(\alpha)$ at natural numbers are $0$, and the coordinate at an index $\beta$ is $1$ if $\alpha\le\beta$ and $0$ otherwise. The ordinal $\tau$ has no greatest element. So for finitely many given coordinates there is an index $\alpha$ such that they are all $0$ at $c(\alpha)$. Hence $0\in\overline A$.

Let $B$ be the set of all $f\in\mathbb R^X$ with the following properties: every coordinate is $0$ or $1$, the coordinates at natural numbers are $0$, and $f_\alpha\le f_\beta$ for $\alpha\le\beta$. This set is closed and contains $A\cup\{0\}$. Let $f\in B$ with $f\neq0$. Then there is a least index $\alpha$ with $f_\alpha=1$, and $f_\beta=1$ holds if and only if $\alpha\le\beta$. So $f=c(\alpha)\in A$. Hence $A\cup\{0\}=B$ is closed. $\blacksquare$

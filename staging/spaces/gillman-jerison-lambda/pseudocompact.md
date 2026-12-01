---
value: true
status: lean
lean: instance
---
## Proof

Suppose a continuous real function $f$ on Λ were unbounded above. Density makes its restriction to $\mathbb R$ unbounded above. Since $\mathbb R\setminus\mathbb N$ is dense, choose $x_n\notin\mathbb N$ with $f(x_n)>n$. The set $A=\{x_n:n\in\mathbb N\}$ is closed in $\mathbb R$: a convergent subsequence with strictly increasing indices would have convergent function values, whereas these values tend to infinity.

The disjoint closed real sets $A$ and $\mathbb N$ have disjoint Stone–Čech hulls, by extending a continuous function separating them. Hence the compact hull of $A$ lies in Λ. The values $f(x_n)>n$ contradict boundedness of $f$ on that compact hull. Applying the same argument to $-f$ gives a lower bound. $\blacksquare$

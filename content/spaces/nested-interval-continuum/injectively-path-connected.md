---
value: true
status: lean
lean: TopologyByExample.NestedIntervalContinuum.injectivelyPathConnectedSpace
---
Every nonempty open set contains the entire block $\{0\} \times \mathbb{R}$, since $0$ is the greatest element in the reversed order on $\mathbb{N}$ and the second factor $Y$ is indiscrete. Let $x = (m, a)$ and $y = (n, b)$ be distinct points of $N \times Y$, and choose a real number $c > \max(a, b)$. Define $f : I \to N \times Y$ by $f(t) = (0, c + t)$.

The map $f$ is injective, and it is continuous because its first coordinate is constant and its second factor $Y$ is indiscrete. Every point of $f(I)$ has second coordinate at least $c > \max(a, b)$, so $f(I)$ misses both $x$ and $y$. Moreover, $f(0)$ and $f(1)$ lie in $\{0\} \times \mathbb{R}$, which is contained in every neighbourhood of $x$ and every neighbourhood of $y$, so $x \in \overline{\{f(0)\}}$ and $y \in \overline{\{f(1)\}}$. By the theorem for [specialising the endpoints of an injective path](../../theorems/specializing-arc-endpoints.md), replacing the values of $f$ at $0$ and $1$ by $x$ and $y$ produces an injective path from $x$ to $y$ in $N \times Y$. $\blacksquare$

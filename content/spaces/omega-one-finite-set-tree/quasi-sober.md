---
value: true
status: lean
lean: TopologyByExample.DescendingTree.quasiSober
---
## Proof

Let $C$ be a nonempty irreducible closed set. If $C$ contains an isolated point, let $x$ be such a point, and otherwise let $x$ be any point of $C$. In the second case $C$ consists of vertices, no two of which are comparable. So in both cases no point of $C$ is strictly above $x$. Let $y\in C$. The least neighbourhoods of $x$ and $y$ meet $C$, so by irreducibility some $z\in C$ satisfies $x\le z$ and $y\le z$. Then $z=x$, and $y\le x$. So $C$ is contained in the closure $\{y:y\le x\}$ of $x$, and it is equal to it because $C$ is closed. $\blacksquare$

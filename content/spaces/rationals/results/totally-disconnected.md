---
name: The rationals are totally disconnected
status: lean
lean: Rat.instTotallyDisconnectedSpace
order: 2
---
## Statement

Every connected subset of $\mathbb{Q}$ has at most one point. (The empty set
counts as connected.)

## Proof

Let $C \subseteq \mathbb{Q}$ contain two points $p < q$, and choose an irrational
$r$ with $p < r < q$. The sets $\{x \in C : x < r\}$ and $\{x \in C : x > r\}$
are open in $C$, disjoint, and nonempty, containing $p$ and $q$ respectively,
and their union is $C$, since $r \notin C$. So $C$ is not connected.
$\blacksquare$

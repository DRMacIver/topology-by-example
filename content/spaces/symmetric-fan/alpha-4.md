---
value: false
status: lean
lean: TopologyByExample.SymmetricFan.not_alphaFour
---
## Justification

For each $i$ the sequence $(a_{i,k})_k$ converges to $p$. Indeed, every
open neighbourhood of $p$ contains some $b_{i,j}$ and therefore contains
a tail of that sequence.

For any $d:\mathbb N\to\mathbb N$, the complement of
$\{a_{i,d(i)}:i\in\mathbb N\}$ is open. At $p$ it contains the entire
first ball, at each $b_{i,j}$ take level $d(i)+1$, and each remaining
$a_{i,k}$ is isolated. Thus a set meeting infinitely many rows cannot
converge to $p$. Choose a point in each row it meets and extend the chosen
indices to a function $d$. $\blacksquare$

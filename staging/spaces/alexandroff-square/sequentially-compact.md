---
value: true
status: lean
lean: TopologyByExample.AlexandroffSquare.seqCompactSpace
---
## Proof

Let $(p_n)$ be a sequence in $X$, $p_n = (x_n, y_n)$.

*Case 1: infinitely many terms lie on one vertical line $\{x\} \times [0, 1]$.* Pass to the
subsequence of those terms. Since $[0, 1]$ is sequentially compact, a further subsequence has
$y_{n_k} \to y$; as [the vertical line through $x$ is an arc](results/arcs.md),
$p_{n_k} = (x, y_{n_k}) \to (x, y)$.

*Case 2: each vertical line contains only finitely many terms.* Choose a subsequence with
$y_{n_k} \to y$. We show $p_{n_k} \to (y, y)$ by checking the generating sets containing $(y, y)$. A
strip $[0, 1] \times U$ with $y \in U$ contains $p_{n_k}$ for all large $k$. The complement of a
vertical line contains all but finitely many terms. No punctured vertical line contains $(y, y)$.
$\blacksquare$

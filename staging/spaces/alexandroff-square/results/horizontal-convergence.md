---
name: Horizontal lines converge to the diagonal
status: lean
lean: TopologyByExample.AlexandroffSquare.tendsto_horizontal
order: 3
---
## Statement

For each $s \in [0, 1]$, every neighbourhood of $(s, s)$ contains $(x, s)$ for all but finitely
many $x \in [0, 1]$.

## Proof

It suffices to check the generating sets containing $(s, s)$. A strip $[0, 1] \times U$ with
$s \in U$ contains every $(x, s)$. The complement of a vertical line through $x' \ne s$ contains
$(x, s)$ for every $x \ne x'$. No punctured vertical line contains $(s, s)$. So each finite
intersection of generating sets containing $(s, s)$ misses only finitely many points $(x, s)$.
$\blacksquare$

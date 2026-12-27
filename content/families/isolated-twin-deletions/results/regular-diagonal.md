---
name: 'A regular $G_\delta$ diagonal'
order: 6
status: lean
lean: TopologyByExample.IsolatedTwins.Data.regular_diagonal
---
## Statement

The diagonal of $K$ is the intersection of the closures of
countably many open neighbourhoods of itself in $K^2$.

## Proof

For a [continuous function](zero-set.md) $f$ with zero set
the diagonal, take the sets where $|f|<1/(n+1)$.
Their closures lie in the sets where $|f|\leq 1/(n+1)$. $\blacksquare$

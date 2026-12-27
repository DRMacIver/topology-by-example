---
name: 'The common-rank diagonal is discrete'
order: 6
status: lean
lean: TopologyByExample.TodorcevicPairs.Threshold.isDiscrete_diagonal
---
## Statement

For $n\geq0$ the [common-rank diagonal](diagonal-size.md) $D_n$ is discrete in its subspace topology.

## Proof

At $r_\alpha$ require $t_\alpha=1$ in every coordinate. This gives an open neighbourhood as there are only $n+1$ coordinates. For $\beta\ne\alpha$ the tuple $r_\beta$ fails the test in coordinate $i=c_n(\beta,\alpha)$, where the sheet label equals the reduced colour. Hence the neighbourhood meets $D_n$ only at $r_\alpha$. $\blacksquare$

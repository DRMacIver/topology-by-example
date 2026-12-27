---
name: 'A zero-set diagonal'
order: 5
status: lean
lean: TopologyByExample.IsolatedTwins.Data.zero_diagonal
---
## Statement

The diagonal of $K$ is the zero set of a continuous real-valued
function on $K^2$.

## Proof

Choose a compatible metric $d$ on Cantor space. Use the
constant $1$ on the [clopen relation](pairs.md) $R$ of distinct
twins and $d(p(x),p(y))$ on its complement. This defines a
continuous function on $K^2$ since [the projection is continuous](cuts.md).
It vanishes exactly on the diagonal. $\blacksquare$

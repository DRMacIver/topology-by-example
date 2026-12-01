---
name: A discrete subspace of single-jump functions
order: 10
status: lean
lean: TopologyByExample.Helly.discrete_jumps
references:
  - {source: steen-seebach-2e, locator: 'Example 107, item 4'}
---
## Statement

Helly space contains a discrete subspace of cardinality $\mathfrak c$.

## Proof

For $t\in I$ define $j_t$ to be zero below $t$, to take the value $1/2$
at $t$, and to be one above $t$. The condition $0<f(t)<1$ defines an
open set of Helly space. Among the functions $j_s$ it picks out just
$j_t$. In particular the map $t\mapsto j_t$ is injective, and its image
is discrete in the subspace topology. $\blacksquare$

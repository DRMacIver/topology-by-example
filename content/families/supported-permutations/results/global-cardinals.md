---
name: 'Cardinal functions controlled by the set permuted'
order: 10
status: lean
lean: TopologyByExample.PointwisePerm.Data.globalCardinals
---
## Statement

The weight, network weight, $\pi$-weight, density, cellularity,
extent, spread, Lindelöf degree, hereditary density and hereditary
Lindelöf degree of $G$ all equal $|I|$.

## Proof

The cylinders are indexed by finite subsets of $I\times I$,
so the weight is at most $|I|$. This bounds every listed invariant
from above. At a fixed $x\in I$, the fibres of $g\mapsto g(x)$
form a partition into $|I|$ nonempty clopen sets. A dense set,
a network and a $\pi$-base each require at least one representative
per fibre, and the partition has no proper subcover.
This gives the lower bounds except for extent and spread.

Choose a single point from each fibre, for example the transposition
$(x\,y)$ from the fibre at $y$, using the identity at $y=x$.
Each selected point is isolated in the selected set, and every
other point has an open neighbourhood in its fibre missing the
selected point there. Thus the set is closed discrete. $\blacksquare$

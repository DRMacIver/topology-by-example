---
property: has-countable-dispersion-set
value: true
status: lean
lean: TopologyByExample.FamilyMainClosures.lineWithOrigins_hasCountableDispersionSet
---
Let $D$ be the set of points whose projection to $\mathbb{R}$ is a nonzero rational number. Away
from $0$ the projection is injective, so $D$ is countable. Let $S$ be a connected subset disjoint
from $D$. Its continuous image in $\mathbb{R}$ is an interval containing no nonzero rational, so
the projection is constant on $S$. If the constant value is nonzero, $S$ has at most one point. If
it is $0$, then $S$ consists solely of origins; since each sheet is open and contains a unique
origin, the origins form a discrete subspace, so $S$ again has at most one point. Thus the
complement of $D$ is totally disconnected. $\blacksquare$

---
name: Compact clopen neighbourhoods and coherent stages
status: lean
lean: TopologyByExample.NyikosDowker.compact_clopen_bases_and_stages
references:
- {source: nyikos-1999-dowker, locator: "Section 1.2, pp. 266–269"}
---
## Statement

The sets $V_r(x)$ in the construction are compact and clopen. They remain
neighbourhood bases in the final topology, and every earlier stage is an open
subspace of the final space.

## Proof

At each attachment the selected centres form a closed discrete subset of the
countable earlier stage. That stage is locally compact Hausdorff and
$\sigma$-compact, hence paracompact. Discrete open neighbourhoods of the centres
can therefore be shrunk to compact clopen neighbourhoods while satisfying the
finitely many avoidance requirements at each centre.
Group the finitely many pieces with the same $(p,q,n)$.
For fixed $(p,q)$, the union of these grouped pieces over $n$ is a topological
sum of compact spaces. Adjoining $(\lambda+p,q)$ gives its one-point
compactification; deleting finitely many summands gives precisely $V_r$.
Thus $V_r$ is compact and open. The resulting space is Hausdorff, so $V_r$ is
also closed.

Each attachment leaves the old space open with its exact old topology.
At a limit, a set is open precisely when its trace on each earlier stage is
open. These facts preserve each earlier neighbourhood basis. Compactness is
preserved by the inclusions, and compact sets remain closed in the Hausdorff
union. $\blacksquare$

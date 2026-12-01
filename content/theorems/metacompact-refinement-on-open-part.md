---
name: Refining the topology on an open metacompact part
kind: general
status: lean
lean: TopologyByExample.metacompactSpace_of_refinement_on_open_part
concerns:
  properties: [metacompact]
---
## Statement

Let $\tau\subseteq\tau'$ be topologies on $X$, with every subspace of
$(X,\tau)$ metacompact. Suppose $D$ is $\tau'$-open and metacompact in its
$\tau'$ subspace topology, and the two topologies have the same neighbourhoods
at every point outside $D$. Then $(X,\tau')$ is metacompact.

## Proof

Given a $\tau'$-open cover, let $O$ be the union of the $\tau$-interiors of
its members. The neighbourhood hypothesis gives $X\setminus D\subseteq O$.
Refine these interiors on the metacompact subspace $(O,\tau)$ by a point-finite
open family. Its members are $\tau$-open in $X$, since $O$ is $\tau$-open, and
hence are $\tau'$-open.

Independently refine the restricted cover on $(D,\tau')$ by a point-finite
open family. These sets are $\tau'$-open in $X$ because $D$ is open. Combining
the two families gives a point-finite open refinement covering $X$.
$\blacksquare$

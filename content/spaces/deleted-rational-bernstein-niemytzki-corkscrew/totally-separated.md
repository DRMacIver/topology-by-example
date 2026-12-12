---
value: true
status: lean
lean: TopologyByExample.CorkscrewFunctions.deleted_totallySeparated
---
Every point except the ideal end has a countable open neighbourhood. Indeed, in each level take all the points above the axis and retain just the axis point with the chosen coordinate if the given point is on the axis. This set is open since the omitted axis points form a closed set. Taking the same selection in every level respects the identifications, and the resulting union is countable.

Given two distinct points, choose one of them $x$ different from the ideal end. By [regularity](regular.md) and the [Hausdorff property](t2.md), $x$ has a countable closed neighbourhood $K$ missing the other point. The subspace $K$ is regular and Lindelöf, hence normal. Urysohn’s lemma gives a continuous function on $K$ taking value $0$ at $x$ and $1$ on $K\setminus\operatorname{int} K$. Choose $t\in(0,1)$ outside its countable range. The strict sublevel set at $t$ is clopen in $K$. It is closed in the whole space since $K$ is closed, and open since it lies in the interior of $K$. It separates the chosen points.

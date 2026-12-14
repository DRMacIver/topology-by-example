---
name: 'Every subspace is $\sigma$-metacompact'
status: lean
lean: TopologyByExample.CpOrdinal.sigmaMetacompact_subset_pointwiseFunctionSpace
order: 1
---
## Statement

Every subspace $S$ of $C_p([0, \omega_1])$ is $\sigma$-metacompact: every open cover of $S$ has an
open refinement $\bigcup_n \mathcal{V}_n$ in which each family $\mathcal{V}_n$ is point-finite.

## Proof

Two facts about a continuous $f$ on $[0, \omega_1]$: for every $\eta > 0$ it has only finitely many
*jumps* $|f(\alpha + 1) - f(\alpha)| > \eta$; and for every $\delta > 0$ it is within $\delta$
everywhere of a step function with rational values whose steps occur at a finite set $F$ of
points where $f$ jumps (that is, $f(\alpha + 1) \ne f(\alpha)$ for $\alpha \in F$). Both follow
from compactness of $[0, \omega_1]$ and the fact that each initial segment $[0, \alpha]$ is clopen.

Let $\mathcal{U}$ be an open cover of $S$. Each $f \in S$ lies in a member $U_f$ that contains every
$g \in S$ within some $\rho_f > 0$ of $f$ at every point (an open set of the product contains a
basic cylinder around $f$). Choose $n$ with $2/(n+1) < \rho_f$, a rational step function $\sigma$
within $1/(n+1)$ of $f$ with step set $F$ as above, and $k$ with $1/(k+1)$ below the jumps of $f$
at the points of $F$. Call $(n, k, \sigma)$, which determines $F$, the *tuple* of $f$. For each tuple
that occurs fix one representative $h$, and let $O$ be the set of $g \in U_h$ whose jumps at all
points of $F$ exceed $1/(k+1)$; this is open in $S$ and contains every $f$ with this tuple, since
such $f$ is within $2/(n+1) < \rho_h$ of $h$.

Group these open sets by the pair $(n, k)$ and the finite list of rational values of $\sigma$:
there are countably many such keys, and the sets with a given key form one layer. The layers
together cover $S$ and refine $\mathcal{U}$. Each layer is point-finite: a point $g$ lies only in sets
whose step set $F$ is contained in the finite set of points where $g$ jumps by more than $1/(k+1)$,
and once the key is fixed, $F$ determines the set. $\blacksquare$

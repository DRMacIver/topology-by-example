---
name: Good’s ordinal Dowker space
requires: [club-guessing-star]
construction: base
references:
  - {source: good-1996-dowker-manifolds, locator: "Example 2.1 and Fact 2.2, pp. 3–4"}
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.GoodDowker.OrdinalDowker required_pos_club_2d_guessing_2d_star
  module: TopologyByExample.Spaces.ClubDiagonal.Applications
forms:
  subject: Good’s ordinal Dowker space
---
## Definition

Assume [club guessing with cofinal intersections](../../axioms/club-guessing-star.md)
and fix witnessing ladders $r_\alpha:\mathbb N\to\alpha$ at the nonzero
countable limit ordinals. Partition $\omega_1$ into stationary sets
$L_0,L_1,\ldots$ and write $\ell(\alpha)=n$ for $\alpha\in L_n$.
Here a stationary set meets every closed unbounded subset of $\omega_1$.

Define a decreasing local base $B(\alpha,k)$ on $\omega_1$ by recursion on
$\alpha$. At zero and successor ordinals use singletons. At a nonzero limit
$\alpha$ put $\beta_j=r_\alpha(j+1)$. Let $P_j$ be the first basic
neighbourhood of $\beta_j$ contained in $(r_\alpha(j),\beta_j]$. Set
$$
 B(\alpha,k)=\{\alpha\}\cup
 \bigcup_{\substack{j\ge k\\\ell(\beta_j)+1=\ell(\alpha)}} P_j .
$$
The required neighbourhoods exist by induction. Each basic set lies at
or below its centre, and the ladder is cofinal, so increasing $k$ puts
the entire set above any prescribed smaller ordinal. At points other than
the centre a basic set contains a basic neighbourhood by induction inside
the corresponding piece. Thus these families form local bases for a topology.
Write $X$ for $\omega_1$ with this topology.

## Description

The [ordinal Dowker construction](../../theorems/good-ordinal-dowker.md)
yields a [normal](normal.md) space which fails to be
[countably metacompact](countably-metacompact.md). The stationary levels
make the space [σ-discrete](sigma-discrete.md).

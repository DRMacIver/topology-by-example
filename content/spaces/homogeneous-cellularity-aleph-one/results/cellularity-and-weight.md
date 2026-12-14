---
name: Cellularity $\aleph_1$ and weight $2^{\aleph_1}$
status: lean
lean: TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne.topCellularity_eq_and_topWeight_eq
order: 1
---
## Statement

The cellularity of $X$ is $\aleph_1$ and its weight is $2^{\aleph_1}$.

## Proof

A single level-0 row whose gating formulas are all true gives $\aleph_1$ pairwise disjoint nonempty
clopen sets, one for each value. Conversely, if there were $\aleph_2$ pairwise disjoint nonempty
open sets, choosing in each a point and a finite dependency-closed set of rows determining a basic
neighbourhood, a delta-system argument (using the regularity of $\aleph_2$) yields two of the
neighbourhoods that agree on their common rows, and a point lying in both, a contradiction.

The basic cylinder sets form a base of cardinality at most $2^{\aleph_1}$. For a lower bound, the
$2^{\aleph_1}$ copies $r_c$ of a single level-0 row give $2^{\aleph_1}$ distinct clopen sets
$\{x : x(r_c) = i\}$. Each is compact, hence a finite union of members of any given base
$\mathcal{B}$; so $2^{\aleph_1}$ is at most the number of finite subsets of $\mathcal{B}$, which is
$|\mathcal{B}|$ since $\mathcal{B}$ is infinite. $\blacksquare$

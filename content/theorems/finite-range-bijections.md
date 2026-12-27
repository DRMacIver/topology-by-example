---
name: Homotopy equivalences represented by bijections of labels
kind: general
concerns:
  properties: [contractible, connected]
  spaces: [finite-range-evaluations]
status: lean
lean: TopologyByExample.BingFunctions.equiv_reindex
---
## Statement

If $A$ is uncountable, every homotopy equivalence $X_A\to X_B$
of [finite-range function spaces](../spaces/finite-range-evaluations/index.md)
is homotopic to the [reindexing map](finite-range-reindexing.md)
of a bijection $A\to B$.

## Proof

Contractibility is preserved by homotopy equivalence, so
[$B$ is uncountable](finite-range-contractible.md). Represent the
equivalence and its homotopy inverse by $R_p$ and $R_q$.
Composition of reindexing maps agrees with composition of functions,
by taking inverse images. Comparing $qp$ and $pq$ with the identity
by the [reindexing criterion](finite-range-reindexing-criterion.md)
shows that each fixes all but countably many labels.

The fixed sets of $qp$ and $pq$ correspond bijectively by $p$ and
$q$. Remove countably infinitely many matched pairs. The remaining
bijection extends to a bijection of the whole sets, since the two
complements are now countably infinite. The new function differs
from $p$ on at most countably many labels, so it induces a homotopic
map. $\blacksquare$

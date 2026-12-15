---
name: Real topological vector spaces are locally contractible
kind: implication
hypotheses: [real-tvs-topology]
conclusion: locally-contractible
status: lean
lean: TopologyByExample.locallyContractible_of_vector
---
## Statement

Every [real topological vector space](../properties/real-tvs-topology.md)
is [locally contractible](../properties/locally-contractible.md).

## Proof

Call a set $V$ balanced if $tV\subseteq V$ whenever $|t|\leq 1$.
Given a neighbourhood $U$ of zero, continuity of scalar multiplication
and compactness of $[-1,1]$ give an open neighbourhood $W$ of zero
with $tW\subseteq U$ for every $t\in[-1,1]$. Indeed, finitely many
open rectangles on which multiplication takes values in $U$ cover
$[-1,1]\times\{0\}$, and we may intersect their second factors.

The union $V=\bigcup_{|t|\leq 1}tW$ is balanced and open, as the term
$0W=\{0\}$ is already contained in $W$ and each nonzero dilation is
a homeomorphism. Thus open balanced sets form a neighbourhood basis
at zero. Their translates $x+V$ form one at $x$, and
$(y,t)\mapsto x+(1-t)(y-x)$ contracts $x+V$ to $x$. $\blacksquare$

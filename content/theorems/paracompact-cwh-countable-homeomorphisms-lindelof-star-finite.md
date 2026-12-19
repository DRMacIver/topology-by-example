---
name: Star-finite refinements in Lindelöf spaces with a countable homeomorphism group
kind: implication
hypotheses: [paracompact, lindelof, collectionwise-hausdorff, countable-homeomorphism-group]
conclusion: strongly-paracompact
status: lean
lean: TopologyByExample.ExceptionalClosedPoints.stronglyParacompact_of_paracompact_lindelof
---
## Statement

A [paracompact](../properties/paracompact.md),
[Lindelöf](../properties/lindelof.md),
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
space with [countable homeomorphism group](../properties/countable-homeomorphism-group.md)
is [strongly paracompact](../properties/strongly-paracompact.md).

## Proof

Given an open cover of a nonempty space, take a countable subcover
$(U_i)$, allowing repetitions. The empty space is immediate.
The [construction with finitely many exceptional points](paracompact-cwh-countable-homeomorphisms-pseudocompact-compact.md)
gives continuous functions $f_n:X\to[0,1]$ which are locally eventually
one and satisfy $\{f_n>0\}\subseteq\bigcup_{i<n+N}U_i$ for a fixed
$N$. That construction uses pseudocompactness only after the functions
have been obtained.

Put $Z_j=\{x:\exists n,\ n+1\le j f_n(x)\}$. These sets are closed
since only $n<j$ can contribute. They increase from the empty set to
cover $X$. The open sets
$$
A_{j,n}=\{x:n+1<(j+2)f_n(x)\}\setminus Z_j
$$
cover $X$, as each point first enters some $Z_{j+1}$.
Each nonempty $A_{j,n}$ has $n\le j$ and meets sets only at stages
$j-1,j,j+1$, since it lies in $Z_{j+2}$ and misses $Z_j$.
Intersect each $A_{j,n}$ with the finitely many $U_i$ for $i<n+N$.
The pieces still cover $X$ and form a star-finite open refinement. $\blacksquare$

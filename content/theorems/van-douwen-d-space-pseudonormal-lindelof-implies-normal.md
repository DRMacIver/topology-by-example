---
name: Pseudonormal Lindelöf D-spaces are normal
kind: implication
hypotheses: [van-douwen-d-space, pseudonormal, lindelof]
conclusion: normal
status: lean
lean: TopologyByExample.MinimalSeparation.lindelof_dSpace
---
## Statement

Every [pseudonormal](../properties/pseudonormal.md)
[Lindelöf](../properties/lindelof.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
is [normal](../properties/normal.md).

## Proof

The closure of each singleton is a nonempty
[closed subspace of a D-space](closed-subspace-van-douwen-d-space.md).
It is therefore a D-space and [has a closed point](nonempty-van-douwen-d-space-implies-has-closed-point.md),
which is also closed in the whole space.

Take disjoint closed sets $A,B$, both nonempty since otherwise separation
is immediate. For any $x\in A$, choose a closed point
$y\in\overline{\{x\}}\subseteq A$. By pseudonormality there are disjoint
open neighbourhoods of $y$ and $B$. The first contains $x$ as well and
its closure misses $B$.

Since $A$ is Lindelöf, countably many such neighbourhoods $U_n$ cover
$A$. Likewise take open $V_n$ covering $B$ whose closures miss $A$.
Allow repetitions in finite covers. Then
$$
\bigcup_n\left(U_n\setminus\bigcup_{i\le n}\overline{V_i}\right)
\quad\text{and}\quad
\bigcup_n\left(V_n\setminus\bigcup_{i\le n}\overline{U_i}\right)
$$
are open neighbourhoods of $A$ and $B$. They are disjoint since the
later of any two terms excludes the earlier one. $\blacksquare$

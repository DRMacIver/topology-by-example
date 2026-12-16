---
value: false
status: lean
lean: TopologyByExample.UltrafilterCubeExtension.not_hasCountableDispersionSet
---
Let $D\subseteq X$ be countable. None of the faces $K_p$ prescribes
any coordinate $(\emptyset,q)$. Fix these coordinates throughout a
subcube $Q$ of $Y$ to a vector different from the restrictions of all
points of $D\cap Y$. This is possible even using only vectors with a
single $1$, since $P$ is uncountable. Keep the points of $Q$ and all the
$a_p$ outside $D$. This subspace misses $D$ and contains at least two
points.

The [cylinder argument for connectedness](biconnected.md) applies to
this subspace as well. The fixed coordinates do not prevent a cylinder
in $Q$ from meeting $K_p$ whenever $p$ avoids the finitely many small
sets in the cylinder's support. Changing an unused coordinate
$(\{p\},q)$ still leaves the point in $Q$. Thus $Q$ is dense in the
subspace, and the closure of each nonempty relatively open set contains
all the retained $a_p$ outside a small set of labels. Since the retained
labels form a large set, no two nonempty relatively clopen sets can be
disjoint. This proves connectedness. $\blacksquare$

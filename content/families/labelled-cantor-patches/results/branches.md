---
name: 'From children to coherent patches'
order: 4
status: lean
lean: TopologyByExample.FibrePatches.Forest.construct
---
## Statement

At each point $x$, either give no children or specify children
$c_n$ and pairwise disjoint clopen sets $V_n\subseteq C$ such that
$p(c_n)\in V_n$, $p(x)\notin V_n$ and $q(c_n)\in U_n(q(x))$.
Suppose $V_n$ lies eventually in each neighbourhood of $p(x)$,
and the child relation is well founded.

There is a system of patches in which childless points have singleton
patches. With children the equation is
$$
P_x=\{x\}\cup\bigcup_n\big(P_{c_n}\cap p^{-1}(W_n)\big)
$$
where $W_n$ is $V_n$ restricted to a cylinder about $p(c_n)$
small enough to keep all labels in this part of $P_{c_n}$ inside
$U_n(q(x))$.

## Proof

Use well-founded recursion. Once each child patch has been built,
continuity of its labels in the code allows us to choose the stated
cylinder. The resulting patch is countable. Its projection is
injective by disjointness of the blocks and avoidance of the centre.
Each restricted child patch has compact projection, and every
neighbourhood of $p(x)$ covers all but finitely many of these
projections. This proves compactness of $p[P_x]$.

Labels are continuous at the centre in the code topology. All late
blocks have labels in any prescribed neighbourhood of $q(x)$,
and the finitely many early blocks can be avoided by a cylinder.
Within each block the patch agrees locally with the child patch,
so continuity there follows by induction. At a point of the block,
intersect that local agreement with the cylinder witnessing coherence
inside the child patch. This gives coherence at the point. At the
centre it holds identically. $\blacksquare$

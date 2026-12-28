---
name: Finite generation of fundamental groups of nodec spaces with finite discrete subspaces
kind: implication
hypotheses: [nodec, no-infinite-discrete-subspace]
conclusion: finitely-generated-fundamental-group
status: lean
lean: TopologyByExample.NodecSpace.fg_pi1
---
## Statement

A [nodec](../properties/nodec.md) space $X$ with
[no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
has [finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md).

## Proof

Fix $b\in X$ and let $C$ be its path component. The space is
[Noetherian](no-infinite-discrete-subspace-nodec-imply-noetherian.md),
hence compact, so the union $O$ of all hyperconnected open sets
misses only [finitely many closed points](nodec-compact-hyperconnected.md).
There are [countably many](no-infinite-discrete-subspace-implies-countable-regular-opens.md),
hence [finitely many](finite-regular-open-algebra.md), regular open sets.
Thus $C\cap O$ has only finitely many path components. Indeed, points
with the same regular open memberships are
[joined in $O$](nodec-regular-opens-path-components.md).

For each point of $C$ fix a path from $b$ to it, constant for $b$
itself. For a path $p$ from $a$ to $c$ in $C$, let $v(p)\in\pi_1(X,b)$
be the class of the loop obtained by going to $a$ along the chosen
path, following $p$, and returning from $c$ along the reverse of
its chosen path. Write products in composition order, so following
$p$ by $q$ gives $v(q)v(p)$.

The sets $U_i=O\cup\{i\}$, for $i\in(X\setminus O)\cup\{b\}$,
form a finite open cover. Within each $U_i$ any two paths with the
same endpoints are [homotopic relative to their endpoints in $X$](nodec-free-fundamental-groups.md).
For each path component of $U_i\cap C$ choose a reference point.
For $a$ in that component let $g_i(a)$ be the value of a path
from $a$ to the reference point. Extend each $g_i$ arbitrarily to $C$.
Then for any path $p$ from $a$ to $c$ in $U_i\cap C$,
$$
v(p)=g_i(c)^{-1}g_i(a).
$$
Consequently $k_i(a)=g_i(a)g_b(a)^{-1}$ is constant on each path
component of $O\cap C$, since there the formula holds for both
indices $i$ and $b$. Since $C\setminus O$ is finite, each $k_i$ takes
just finitely many values on $C$.

Subdivide any loop at $b$ into finitely many paths in members of
the cover. For a piece $p$ from $a$ to $c$ in $U_i$,
$$
g_b(c)v(p)g_b(a)^{-1}=k_i(c)^{-1}k_i(a).
$$
On multiplying, the intermediate $g_b$ factors cancel. Thus
$g_b(b)$ and all the values of the $k_i$ generate $\pi_1(X,b)$.
$\blacksquare$

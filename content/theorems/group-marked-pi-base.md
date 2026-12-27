---
name: 'A local criterion for a point-countable $\pi$-base in a group'
kind: general
concerns: {properties: [admits-topological-group-structure]}
status: lean
lean: TopologyByExample.SigmaGroup.Scales.piBase
---
## Statement

Let $G$ be a [topological group](../properties/admits-topological-group-structure.md)
with an open neighbourhood base $(U_j)_{j\in J}$ at the identity.
Suppose that there are open sets $A_j$ in $G$ and a neighbourhood $W$
of the identity such that

* each point lies in $A_j$ for only countably many $j$,
* $xU_j$ meets $A_j$ for every $x\in W$ and every $j\in J$.

Then $G$ has a *point-countable $\pi$-base*, a family of nonempty
open sets such that every nonempty open set contains a member and
each point belongs to at most countably many members.

## Proof

*Translate the open sets.* Take a maximal pairwise disjoint family
$\mathcal D$ of nonempty open sets $D$, each contained in some left
translate $g_D W$. Such a family exists by Zorn's lemma, since the
union of a chain of disjoint families is disjoint. Its union is dense.
Indeed, any open set missed by the union has, around each of its
points $x$, a smaller open set inside $xW$.
Put
$$
B_j=\bigcup_{D\in\mathcal D}(D\cap g_D A_j).
$$
The $B_j$ are open and each point lies in at most countably many of
them, because the point belongs to at most one $D$.

*Take small disjoint refinements.* For each $j$ take a maximal
pairwise disjoint family $\mathcal B_j$ of nonempty open subsets of
$B_j$ each contained in a left translate of $U_j$. The same argument
gives a dense union in $B_j$. The family $\bigcup_j\mathcal B_j$
is point-countable, with at most one contribution per $j$ at each
point of $B_j$.

*Refine any nonempty open set $V$.* Pick $D\in\mathcal D$ and
$x\in V\cap D$. Take an open symmetric identity neighbourhood $T$
with $xT^3\subseteq V\cap D$, and choose $j$ with $U_j\subseteq T$.
Since $g_D^{-1}x\in W$, some $y\in U_j$ satisfies
$g_D^{-1}xy\in A_j$. Thus $xy\in xT\cap B_j$. Some
$R\in\mathcal B_j$ meets this open set. As $R$ lies in a left
translate of $U_j$, we have
$$
R\subseteq xT U_j^{-1}U_j\subseteq xT^3\subseteq V.
$$
Hence the union of the families is a $\pi$-base. $\blacksquare$

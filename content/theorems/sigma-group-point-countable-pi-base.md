---
name: 'Point-countable $\pi$-bases for groups in $\Sigma$-products'
kind: general
concerns: {properties: [admits-topological-group-structure, first-countable]}
status: lean
lean: TopologyByExample.SigmaGroup.point_countable
references:
  - source: tkachuk-point-countable-pi-bases
    locator: 'Theorem 3.23, p. 67 and Problem 4.9, p. 68'
    note: 'The result for pointwise function spaces and the question for groups.'
  - source: qagt-v35n1-p1-tkachuk
    locator: 'Theorem 6.9 and Problem 58, p. 32'
    note: 'The group case of the question about subspaces of Σ-products.'
---
## Statement

Let $G$ be a [topological group](../properties/admits-topological-group-structure.md)
that embeds as a space in a $\Sigma$-product of
[first countable](../properties/first-countable.md) spaces. Thus
$G$ embeds in a product $\prod_{i\in I}Y_i$ and the image of each
point differs from a fixed tuple at only countably many coordinates.

Then $G$ has a **point-countable $\pi$-base**. There is a family of
nonempty open sets such that every nonempty open set contains a member
and each point lies in at most countably many members. The factors
$Y_i$ need no group structure.

## Proof

Write $\kappa$ for the least size of a neighbourhood base at the
identity and fix such a base of open sets $(U_j)_{j<\kappa}$.
By the [local criterion](group-marked-pi-base.md) it suffices to find
open sets $A_j$ of countable incidence at each point and a
neighbourhood $W$ of the identity such that $xU_j$ meets $A_j$
for every $x\in W$ and every $j$. For $\kappa\le\aleph_0$ take
$W=A_j=G$. Assume $\kappa>\aleph_0$.

*Coordinate tests.* Identify $G$ with its image. Each $x\in G$
differs from the identity in only a countable set $L(x)$ of
coordinates. At each coordinate take the inverse images $Q(i,n)$
of a countable decreasing open neighbourhood base at the identity
coordinate. Apply the
[disjoint coordinate tests theorem](group-disjoint-identity-tests.md)
with these tests, using its fixed sequence $E_n(P)$ for each
identity neighbourhood $P$.

If $\kappa$ is regular, take $\lambda=\kappa$, $C=\kappa$ and
$H=\varnothing$ there. The resulting sets $A_j$ work on $W=E_0(P)$.

*Smaller regular cardinals.* Suppose $\kappa$ is singular and let
$\theta=\operatorname{cf}\kappa$. Take a cofinal set $T\subseteq\kappa$
of order type $\theta$. At stage $t\in T$ we find an open identity
neighbourhood $P_t$, open sets $A_{tj}$ and pairwise disjoint sets of
coordinates $S_{tj}$ as in the disjoint coordinate tests theorem,
for $C_t=\{j:j\le t\}$. We require the union of the $S_{tj}$ at stage
$t$ to have size less than $\kappa$.

Indeed let $H$ be the union of all sets of coordinates used at
earlier stages. This union has size less than $\kappa$, since
there are fewer than $\theta$ earlier stages.
Use the successor cardinal of
$\max(\aleph_0,|C_t|,|H|)$ as $\lambda$. It is regular and strictly
less than the singular cardinal $\kappa$. The theorem gives the
required sets, all $S_{tj}$ disjoint from $H$ and together of size
at most $\lambda$. This completes the recursion.

*Uncountable cofinality.* If $\theta>\aleph_0$, the
[common neighbourhood theorem](sigma-product-local-intersections.md)
applied to the $E_0(P_t)$ gives a subset $T'\subseteq T$ of size
$\theta$ and an open identity neighbourhood $W$ such that each
$x\in W$ belongs to $E_0(P_t)$ for all but countably many $t\in T'$.
Here we may take the interior of the neighbourhood supplied by the
theorem. For every $x\in W$ and $j<\kappa$ some such $t$ satisfies
$t\ge j$, so $xU_j$ meets $A_{tj}$.

Put $A_j=\bigcup_{t\in T}A_{tj}$. Membership of $x$ in $A_j$ requires
$L(x)$ to meet $\bigcup_{t\in T}S_{tj}$. These unions are disjoint
for distinct $j$, giving countable incidence.

*Countable cofinality.* If $\theta=\aleph_0$, we translate the
construction at each stage to reach every point of $G$. Fix $t$ and
write $P=P_t$ and $E_n=E_n(P)$. Set $D_0=\{1\}$ and
$D_{n+1}=D_nE_{n+1}$. Inductively $D_nE_n\subseteq E_0$, since
$E_{n+1}^2\subseteq E_n$. Well-order $G$ and put
$$
O(g,n)=\operatorname{int}\left(gD_{n+1}
                 \setminus\bigcup_{h<g}hD_{n+1}\right).
$$
For fixed $n$ these open sets are pairwise disjoint, with
$O(g,n)\subseteq gP$.

For each $x$ take the first $g$ for which $x\in gD_n$ for some $n$,
and fix such an $n$. Then $xE_{n+2}\subseteq O(g,n)$. Indeed this
open set lies in $gD_{n+1}$, and meeting $hD_{n+1}$ for $h<g$
would give $x\in hD_{n+1}E_{n+2}=hD_{n+2}$ by symmetry.

Put
$$
B_{tj}=\bigcup_{g,n}\bigl(O(g,n)\cap g A_{tj}\bigr).
$$
If $j\le t$, the test theorem at $g^{-1}x$ gives
$y\in U_j\cap E_{n+2}$ with $g^{-1}xy\in A_{tj}$, since
$g^{-1}xE_{n+2}\subseteq P$. Hence $xy\in B_{tj}$.
For fixed $x$ and $n$ only one $g$ can contribute to membership
in $B_{tj}$, and $g^{-1}x$ lies in only countably many $A_{tj}$.
Thus taking $A_j=\bigcup_{t\in T}B_{tj}$ preserves countable incidence
and works on $W=G$.

In each case the local criterion gives the required $\pi$-base.
$\blacksquare$

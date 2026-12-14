---
name: The torus homotopy type of a compact aspherical CW-complex with abelian fundamental group
kind: general
concerns:
  properties: [cw-complex, compact, connected, aspherical, abelian-fundamental-group]
status: lean
lean: TopologyByExample.CWComplexes.cw_abelian_aspherical_torus
---
## Statement

Every nonempty [compact](../properties/compact.md) [connected](../properties/connected.md)
[aspherical](../properties/aspherical.md) [CW-complex](../properties/cw-complex.md)
with [abelian fundamental group](../properties/abelian-fundamental-group.md) is homotopy
equivalent to a torus $(S^1)^n$ for some $n\ge 0$, where the empty product is a point.

## Proof

The fundamental group of such a complex $X$ is
[finitely generated](cw-compact-implies-finitely-generated-pi1.md) and
[torsion-free](cw-compact-connected-aspherical-implies-torsion-free-pi1.md).
It is therefore isomorphic to $G=\mathbb Z^n$ for some $n$.
Its universal cover $E$ is a [contractible CW-complex](cw-simply-connected-aspherical-implies-contractible.md)
because lifting preserves the higher homotopy groups. The torus has universal cover
$\mathbb R^n$, also contractible, with the same group of deck transformations.

We show that for either choice of one of these covers as source $P$ and the other
as target $Q$, there is a $G$-equivariant map $P\to Q$, unique up to equivariant
homotopy. The same argument applies when $P=Q$. Composing the maps in opposite
directions and passing to the quotients then gives the required homotopy equivalence.

Write $p:P\to P/G$ for the projection. Take finitely many evenly covered open sets
$U_i$ and continuous functions $\rho_i:P/G\to[0,1]$ supported in $U_i$ such that
the sets where $\rho_i=1$ cover $P/G$. These exist by compactness and Urysohn's
lemma. Over each $U_i$ choose one sheet. For $z\in p^{-1}(U_i)$ write $c_i(z)$
for the unique group element taking this sheet to the one containing $z$.
The function $c_i$ is locally constant and $c_i(gz)=g c_i(z)$.

Let $D_t$ contract $Q$ from the identity to a point. For a fixed $z\in P$ and
time $t\in[0,1]$, apply the following operations successively to a point $w\in Q$,
using the identity whenever $p(z)\notin U_i$.
$$
w\longmapsto c_i(z)D_{t\rho_i(p(z))}\bigl(c_i(z)^{-1}w\bigr).
$$
Each operation is continuous in all variables, since it is the identity off the
support of the cutoff, and is equivariant for simultaneous translation of $z,w$.
At time one some step discards all dependence on $w$. Thus the final value defines
an equivariant map of $z$ alone. Starting with $w=f(z)$ for any equivariant map $f$
gives an equivariant homotopy from $f$ to this same map. $\blacksquare$

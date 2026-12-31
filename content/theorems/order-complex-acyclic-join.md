---
name: Joining a finite order complex to an acyclic one
kind: general
concerns:
  properties: [acyclic, simply-connected, contractible, cw-complex]
status: lean
lean: TopologyByExample.ConeSquare.join_contractible
---
## Statement

Let $P,A$ be finite partially ordered sets with $P$ nonempty.
Their *ordinal sum* $P+A$ keeps each order and puts every element
of $P$ strictly below every element of $A$. Write $|S|$ for the
geometric realisation of the order complex of $S$, whose nonempty
simplices are the nonempty chains.

If $|A|$ is [acyclic](../properties/acyclic.md), then $|P+A|$ is
[contractible](../properties/contractible.md).

## Proof

We show by induction on the number of points of $P$ that $|P+A|$ is
acyclic and simply connected. For a one-point $P$, adjoining that
point to any chain of $A$ gives a chain. The complex is a cone.

Otherwise choose a minimal $p\in P$. For a point of the realisation,
let $t$ be its barycentric weight at $p$. The two open sets $U=\{t>0\}$
and $V=\{t<1\}$ cover the realisation. The set $U$ contracts linearly
to $p$ inside each simplex. The set $V$ deformation retracts to
$|(P\setminus\{p\})+A|$ by deleting the weight at $p$, dividing the
remaining weights by $1-t$, and interpolating linearly to this
normalised vector. Thus $V$ is acyclic and simply connected by induction.

On $U\cap V$, the normalised vector and $t$ identify the intersection
with
$$
(0,1)\times |P_{>p}+A|,\qquad P_{>p}=\{x\in P:p<x\}.
$$
Indeed the other supported vertices are all above $p$ by minimality,
and the inverse multiplies their weights by $1-t$ and inserts the weight
$t$ at $p$. If $P_{>p}$ is empty the second factor is $|A|$. Otherwise
the induction hypothesis applies. In either case the intersection is
nonempty, path connected and acyclic.

By [Seifert–van Kampen](seifert-van-kampen.md), the union is simply
connected. Its [first homology is zero](simply-connected-implies-trivial-first-homology.md). In each
degree $n\ge2$, Mayer–Vietoris places its homology between
$H_n(U)\oplus H_n(V)$ and $H_{n-1}(U\cap V)$, both zero.

The union is therefore
[aspherical](acyclic-simply-connected-implies-aspherical.md).
The finitely many open simplices give the cells of a compact CW-complex,
so [Whitehead's theorem](cw-compact-simply-connected-aspherical-implies-contractible.md)
gives a contraction. $\blacksquare$

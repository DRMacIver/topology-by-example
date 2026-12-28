---
name: Commuting normal subgroups in an even triangle group
kind: general
status: lean
lean: TopologyByExample.TriangleGroups.Signature.no_commuting
---
## Statement

Let $H$ be a perfect subgroup of the even subgroup $D$ of the
[triangle group](triangle-group-reduction.md). If $x,y\in H$ and
$zxz^{-1}$ commutes with $y$ for every $z\in H$, then $x=1$ or $y=1$.

## Proof

**The skew part of an isometry.** Use the form $(\ ,\ )$ on
$\mathbb R^3$ of the triangle representation. A nonidentity element
of $D$ fixing a point of the sheet fixes just one. Indeed the
[wall stabilizer](triangle-group-tiling.md) at a point of the
closed triangle has trivial even part except at a vertex, where
every nonidentity even element is a genuine rotation. This also
shows the representation on $D$ is faithful.

For $g\in D$ put $K_g=g-g^{-1}$ as a linear operator. It is
skew-adjoint, so there is a unique vector $v_g$ with
$$
(K_g a,b)=\det(v_g,a,b).
$$
Indeed the three components of $v_g$ are the values of the alternating
form on successive cyclic pairs of coordinate vectors. If $g^2\ne1$,
then $v_g\ne0$ and $\ker K_g=\mathbb R v_g$. Every vector fixed by
$g$ lies on this line. Every $u\in D$ has determinant one, whence
$v_{ugu^{-1}}=uv_g$. In particular, elements commuting with $g$
fix $v_g$ and those fixing $v_g$ commute with $K_g$.

**Pointwise stabilizers of lines are abelian.** Suppose a subgroup
fixes $v\ne0$. If all its elements square to the identity it is
abelian by the rule for inverting products. Otherwise take $g$
in the subgroup with $g^2\ne1$. Now $v$ spans the line of $v_g$,
so the entire subgroup commutes with $K=K_g$.

Choose $z$ of positive square with $(v_g,z)\ne0$ and $Kz\ne0$.
Some coordinate vector pairs nontrivially with $v_g$. If it lies
on the line of $v_g$, take another coordinate vector, since all
coordinate vectors have positive pairings with each other.
The vector $Kz$ is nonzero and perpendicular to $z$, so has
negative square. Now $z,Kz,K^2z$ are independent. In a relation,
pair first with $v_g$ to remove the coefficient of $z$, then
with $Kz$ to remove the second coefficient. The last vanishes
since $(K^2z,z)=-(Kz,Kz)\ne0$.
Every operator commuting with $K$ is therefore a polynomial in
$K$. Choose the polynomial to give the desired value on $z$ and
then use commutation on the other two basis vectors. This proves
the assertion. In particular a perfect subgroup preserving a line
is trivial, since the action on the line has abelian image.

**Finding an invariant line.** Suppose $x,y\ne1$. If $y^2=1$, it
has a fixed point $p$ on the sheet by the orbit-sum argument for
[elements of finite order](triangle-group-torsion.md). Uniqueness
forces every $zxz^{-1}$ to fix $p$. Thus each $z^{-1}p$ is a fixed
point of $x$, and all are equal to $p$.

If $y^2\ne1$, choose a nonzero vector $v$ fixed by everyone
commuting with $x$. Take $v_x$ if $x^2\ne1$ and otherwise the
unique fixed point on the sheet. For every $z\in H$ the element
$z^{-1}yz$ commutes with $x$, so $y$ fixes $zv$. All these vectors
lie on the line of $v_y$, including $v$ itself. Again $H$ preserves
a line, contradicting $x\ne1$. $\blacksquare$

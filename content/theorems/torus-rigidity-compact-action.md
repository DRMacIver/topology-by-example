---
name: Torus rigidity under a transitive compact group action
kind: general
concerns:
  properties: [compact, connected, homogeneous, topological-manifold]
status: lean
lean: TopologyByExample.TorusRigidity.equivariant_homeomorph
---
## Statement

Let $X$ be a nonempty compact connected Hausdorff space locally
homeomorphic to $\mathbb R^d$. Suppose a compact Hausdorff group $G$
acts continuously and transitively on $X$. Every homotopy equivalence
$f:X\to\mathbb T^n$ to a finite torus is homotopic to a homeomorphism
$b:X\to\mathbb T^n$. Moreover there are an open subgroup $K$ of $G$
and a continuous surjective homomorphism $\chi:K\to\mathbb T^n$ such that
$$
b(gx)=\chi(g)b(x)\qquad(g\in K,\ x\in X).
$$

## Proof

*Surjectivity.* Every map $X\to X$ homotopic to the identity is onto.
In dimension at least two it induces the identity on the
[nonzero top homology modulo two](compact-manifold-mod-two-top-homology.md).
A map missing a point would factor through a space whose
[top homology vanishes](manifold-punctured-top.md). In dimension one
apply this argument to the product of the map with itself on $X\times X$.
In dimension zero $X$ is a point. The same conclusion holds for
$\mathbb T^n$.

*Normalized arguments.* Fix $o\in X$ and consider one circle coordinate
$a$ of $f$. For $g\in G$ write $r_g(x)=a(gx)/a(x)$. Those elements
$g$ for which $r_g$ has a continuous real argument form a subgroup,
since $r_{gh}(x)=r_g(hx)r_h(x)$ and
$r_{g^{-1}}(x)=1/r_g(g^{-1}x)$. It is open since $g\mapsto r_g$
is continuous in the compact-open topology and
[admitting an argument is an open condition](circle-clopen-arguments.md).

Intersect these subgroups for all coordinates to obtain $K$, taking
$K=G$ when $n=0$. This is an open subgroup and hence closed and compact.
It still acts transitively. Indeed for any $x\in X$ the orbit map
$g\mapsto gx$ is a quotient map by compactness. The inverse image of
$Kx$ is a union of right translates of $K$, so $Kx$ is open. All the
orbits are open and $X$ is connected.

For $g\in K$ choose a continuous argument $u_g$ of $r_g$ and put
$D(g,x)=u_g(x)-u_g(o)$. The difference of any two arguments takes
values in $2\pi\mathbb Z$, hence is constant on $X$. This proves
independence of the choice and gives
$$
D(gh,x)=D(g,hx)-D(g,ho)+D(h,x).
$$
The function $D$ is jointly continuous. Near a fixed $g_0$, compactness
of $X$ places all ratios $r_g(x)/r_{g_0}(x)$ in a single arc about $1$
admitting a continuous argument. Add this argument to $u_{g_0}$ and
subtract the resulting value at $o$.

*Averaging.* With left Haar probability $\mu$ on $K$, set
$$
F(x)=\int_K D(g^{-1},x)\,d\mu(g).
$$
This is continuous since the integrands vary uniformly in $g$ as $x$
varies near any fixed point, by compactness of $K$. Left invariance
allows the substitution $g\mapsto h^{-1}g$, giving
$$
F(x)=F(hx)-F(ho)+D(h,x).
$$
Thus the coordinate $b_a(x)=\exp(i F(x))a(x)$ satisfies
$$
\frac{b_a(hx)}{b_a(x)}
  =\exp(i F(ho))\frac{a(ho)}{a(o)}.
$$
The ratio is independent of $x$, and applying this identity successively
to two elements shows that it defines a continuous character of $K$.

Combine the corrected coordinates to form $b$ and the characters to
form $\chi$. Scaling each $F$ to zero gives $b\simeq f$. For a homotopy
inverse $j$ the composite $bj$ is homotopic to the identity, hence onto.
Thus $b$ is onto. The relation $b(Ko)=\chi(K)b(o)$ and transitivity
give surjectivity of $\chi$.

*Correcting the section.* The torus-valued map $y\mapsto y/b(j(y))$
is homotopic to the constant $1$. Lifting this homotopy through the
exponential from $\mathbb R^n$, starting at zero at the constant end,
gives a continuous $v:\mathbb T^n\to\mathbb R^n$ with
$\exp(i v(y))=y/b(j(y))$ coordinatewise. Take the
[lift of the exponential](compact-group-torus-exponential.md)
$s:\mathbb R^n\to K$ through $\chi$ with $s(0)=1$. Then
$$
k(y)=s(v(y))j(y)
$$
satisfies $bk=\mathrm{id}$. Scaling $v$ to zero gives $k\simeq j$,
so $kb\simeq\mathrm{id}_X$ is onto. This makes $k$ onto and therefore
$b$ bijective. Compactness and the Hausdorff property make $b$ a
homeomorphism. $\blacksquare$

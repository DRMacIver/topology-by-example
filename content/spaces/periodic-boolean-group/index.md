---
name: Periodic Boolean group
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.PeriodicBooleanGroup.Space"
  module: TopologyByExample.Spaces.PeriodicBooleanGroup.Group
forms:
  subject: the periodic Boolean group
references:
- {source: van-mill-1983-translations, locator: "§3.2, for the diagonal construction"}
---
## Definition

Let $\mathbb F$ be the field with two elements, $\kappa=2^{\mathfrak c}$, and $I$ a set of cardinality $\mathfrak c$. Let $D$ be the direct sum of copies of
$\mathbb F$ indexed by $I$. It has $\mathfrak c$ elements. Its dual space $D^*$ has $2^{\mathfrak c}=\kappa$ elements, so it has a basis
$(b_j)_{j\in J}$ with $|J|=\kappa$. Let $R$ be the direct sum of copies of $\mathbb F$ indexed by $J$, and $K=D\times R$. We have
$|R|=|K|=\kappa$ and $\kappa^{\mathfrak c}=\kappa$.

A *pattern* is a function $x:U\to\mathbb F$ with $U\subseteq J$ and $|U|\le\mathfrak c$. There are $\kappa$ patterns.

*The matrix.* There are linear maps $c_j:R\to\mathbb F$, $j\in J$, with the following properties.

- (A) For every pattern $x:U\to\mathbb F$ there are $\kappa$ elements $r\in R$ with $c_j(r)=x(j)$ for all $j\in U$.
- (B) Let $(d_n,r_n)_{n\in\mathbb N}$ be a sequence in $K$ and $(t_n)$ a sequence in $\mathbb F$. Suppose that for every $j\in J$ some linear
  $l:R\to\mathbb F$ satisfies $b_j(d_n)+l(r_n)=t_n$ for all $n$. Then $b_j(d_n)+c_j(r_n)=t_n$ for all $n$, for some $j\in J$.

There are $\kappa$ pairs of sequences as in (B), so we can list them as $(\rho_j)_{j\in J}$, with repetitions. For $j\in J$ let
$\rho_j=((d_n,r_n),(t_n))$, and let $S_j\subseteq J$ be the countable set of all coordinates at which some $r_n$ does not vanish. If there is
a linear $l$ with $b_j(d_n)+l(r_n)=t_n$ for all $n$, let $l_j$ be one, and let $l_j=0$ otherwise. Choose an injective function that assigns to
each pair of a pattern $x$ and an element $a\in J$ an element $\langle x,a\rangle\in J$. Let $u_i$, $i\in J$, be the standard basis of
$R$, and define
$$
c_j(u_i)=\begin{cases}l_j(u_i)&\text{if }i\in S_j,\\x(j)&\text{if }i\notin S_j,\ i=\langle x,a\rangle\text{ and }j\text{ is in the domain of
}x,\\0&\text{otherwise.}\end{cases}
$$
If $x$ is a pattern with domain $U$, then $\bigcup_{j\in U}S_j$ has at most $\mathfrak c$ elements. So
$\langle x,a\rangle$ lies outside this set for $\kappa$ elements $a$, and each $r=u_{\langle x,a\rangle}$ of this kind satisfies $c_j(r)=x(j)$ for all $j\in U$.
This proves (A). For (B) choose $j$ such that $\rho_j$ is the given pair. All $r_n$ are linear combinations of the $u_i$ with $i\in S_j$, so
$c_j(r_n)=l_j(r_n)$.

*The topology.* For $y=(d,r)\in K$ let $\phi(y)\in\mathbb F^J$ be given by $\phi(y)_j=b_j(d)+c_j(r)$. The homomorphism $\phi$ is injective. Indeed,
the $b_j$ span $D^*$, so $\phi(d,0)\ne0$ for $d\ne0$. If $r\ne0$, apply (B) to the constant sequence $(d,r)$ and $t_n=1$. The assumption of (B) holds,
since a linear function can take any value at $r$. So some coordinate of $\phi(d,r)$ is $1$. Give $K$ the topology that makes $\phi$ an
embedding into the product $\mathbb F^J$ of discrete spaces. Then $K$ is a Hausdorff topological group. The subgroup $D\times\{0\}$ is dense
in $K$: as finitely many of the $b_j$ are linearly independent, their values at some $d\in D$ can be prescribed.

*The subgroup.* Let $u:D\to K$ be a function. Define $f_u:R\to R$ as follows. If $u(d)$ converges to a point of $K$ as $(d,0)$ tends to
$(0,r)$, let $f_u(r)$ be the second component of the limit, and let $f_u(r)=0$ otherwise. The limit is unique, since $D\times\{0\}$ is dense in
the Hausdorff space $K$. There are $\kappa^{\mathfrak c}=\kappa$ functions $u$.
The [diagonal construction](results/diagonal.md), applied to the functions $f_u$ and the sets of (A), gives a subgroup $H\ne R$ with the following
properties.

- (C) For every pattern $x:U\to\mathbb F$ there is $r\in H$ with $c_j(r)=x(j)$ for all $j\in U$.
- (D) If $f_u(H)\subseteq H$, then there is $S\subseteq R$ with $|S|<\kappa$ such that for every $r\in R$ one of $f_u(r)$ and $f_u(r)+r$ belongs to $S$.

The space is the subgroup $X=D\times H$ of $K$. Every element satisfies $x+x=0$. The subgroup $\{0\}\times H$ is also dense in $K$, by (C).

## Description

The space is a [topological group](admits-topological-group-structure.md) that is [Hausdorff](t2.md),
[zero-dimensional](zero-dimensional.md), [not compact](compact.md) and [not separable](separable.md).
[Every homeomorphism has finite order](torsion-homeomorphism-group.md). All translations have order at most two, and there are many other
homeomorphisms: as a group the space is homogeneous, and
[homogeneous totally separated spaces are strongly 2-homogeneous](../../theorems/homogeneous-totally-separated-implies-strongly-2-homogeneous.md).

In [van Mill's Boolean group](../van-mill-boolean-group/index.md), which is connected, every homeomorphism is a translation. Here the
translation vector $h(x)-x$ of a homeomorphism $h$ may vary with $x$, but [it takes only finitely many values](torsion-homeomorphism-group.md).

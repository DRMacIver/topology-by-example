---
name: Punctured periodic Boolean groups with the topology of dense open sets
parameters: 'a finite set $F$ of nonzero elements of a countable subgroup'
conditions:
  - id: nonempty-deletion
    statement: '$F$ is not empty'
    lean: '(F.Nonempty)'
  - id: one-point
    statement: '$F$ has exactly one element'
    lean: '(F.card = 1)'
    implies: [nonempty-deletion]
    implies_proof: 'Finset.card_pos.1 (by omega)'
  - id: two-points
    statement: '$F$ has exactly two elements'
    lean: '(F.card = 2)'
    implies: [nonempty-deletion]
    implies_proof: 'Finset.card_pos.1 (by omega)'
lean:
  binders: '(F : Finset TopologyByExample.PeriodicBooleanGroup.Hole)'
  space: TopologyByExample.PeriodicBooleanGroup.PuncturedDenseOpen F
  module: TopologyByExample.Spaces.PeriodicBooleanGroup.PuncturedDenseOpen
forms:
  subject: 'a punctured periodic Boolean group with the topology of dense open sets'
references:
- {source: van-mill-1983-translations, locator: "§3.2, for the diagonal construction"}
---
## Definition

**The group.** Let $\mathbb F$ be the field with two elements and $\kappa=2^{\aleph_0}$. Let $D$ be the direct sum of countably many copies of $\mathbb F$. It is countable, and its dual space $D^*$ has $\kappa$ elements. So $D^*$ has a basis $(b_j)_{j\in J}$ with $|J|=\kappa$. Let $R$ be the direct sum of copies of $\mathbb F$ indexed by $J$, and
$K=D\times R$. We have $|R|=|K|=\kappa$ and $\kappa^{\aleph_0}=\kappa$.

A *pattern* is a function $x:U\to\mathbb F$ with $U\subseteq J$ countable. There are $\kappa$ patterns.

*The matrix.* There are linear maps $c_j:R\to\mathbb F$, $j\in J$, with the following properties.

- (A) For every pattern $x:U\to\mathbb F$ there are $\kappa$ elements $r\in R$ with $c_j(r)=x(j)$ for all $j\in U$.
- (B) Let $(d_n,r_n)_{n\in\mathbb N}$ be a sequence in $K$ and $(t_n)$ a sequence in $\mathbb F$. Suppose that for every $j\in J$ some linear
  $l:R\to\mathbb F$ satisfies $b_j(d_n)+l(r_n)=t_n$ for all $n$. Then $b_j(d_n)+c_j(r_n)=t_n$ for all $n$, for some $j\in J$.

There are $\kappa$ pairs of sequences as in (B), so we can list them as $(\sigma_j)_{j\in J}$. For $j\in J$ let
$\sigma_j=((d_n,r_n),(t_n))$, and let $S_j\subseteq J$ be the countable set of all coordinates at which some $r_n$ does not vanish. If there is
a linear $l$ with $b_j(d_n)+l(r_n)=t_n$ for all $n$, let $l_j$ be one, and let $l_j=0$ otherwise. Choose an injective function that assigns to
each pair of a pattern $x$ and an element $a\in J$ an element $\langle x,a\rangle\in J$. Let $u_i$, $i\in J$, be the standard basis of
$R$, and define
$$
c_j(u_i)=\begin{cases}l_j(u_i)&\text{if }i\in S_j,\\x(j)&\text{if }i\notin S_j,\ i=\langle x,a\rangle\text{ and }j\text{ is in the domain of
}x,\\0&\text{otherwise.}\end{cases}
$$
If $x$ is a pattern with domain $U$, then $\bigcup_{j\in U}S_j$ is countable. So
$\langle x,a\rangle$ lies outside this set for $\kappa$ elements $a$, and each $r=u_{\langle x,a\rangle}$ of this kind satisfies $c_j(r)=x(j)$ for all $j\in U$.
This proves (A). For (B) choose $j$ such that $\sigma_j$ is the given pair. All $r_n$ are linear combinations of the $u_i$ with $i\in S_j$, so
$c_j(r_n)=l_j(r_n)$.

*The group topology.* For $y=(d,r)\in K$ let $\phi(y)\in\mathbb F^J$ be given by $\phi(y)_j=b_j(d)+c_j(r)$. The homomorphism $\phi$ is injective. Indeed,
the $b_j$ span $D^*$, so $\phi(d,0)\ne0$ for $d\ne0$. If $r\ne0$, apply (B) to the constant sequence $(d,r)$ and $t_n=1$. The assumption of (B) holds,
since a linear function can take any value at $r$. So some coordinate of $\phi(d,r)$ is $1$. Give $K$ the topology that makes $\phi$ an
embedding into the product $\mathbb F^J$ of discrete spaces. Then $K$ is a Hausdorff topological group. The subgroup $D\times\{0\}$ is dense in $K$: as finitely many of the $b_j$ are linearly independent, their values at some $d\in D$ can be prescribed.

*The subgroup.* Let $h:D\to K$ be a function. Define $f_h:R\to R$ as follows. If $h(d)$ converges to a point of $K$ as $(d,0)$ tends to
$(0,r)$, let $f_h(r)$ be the second component of the limit, and let $f_h(r)=0$ otherwise. The limit is unique, since $D\times\{0\}$ is dense in the Hausdorff space $K$. There are $\kappa^{\aleph_0}=\kappa$ functions $h$.
The [diagonal construction](../../spaces/periodic-boolean-group/results/diagonal.md), applied to the functions $f_h$ and the sets of (A), gives a subgroup $H$ of $R$ with the following
properties.

- (C) For every pattern $x:U\to\mathbb F$ there is $r\in H$ with $c_j(r)=x(j)$ for all $j\in U$.
- (D) If $f_h(H)\subseteq H$, then there is $S\subseteq R$ with $|S|<\kappa$ such that for every $r\in R$ one of $f_h(r)$ and $f_h(r)+r$ belongs to $S$.

Let $X=D\times H$ with the topology as a subspace of $K$. This is a Hausdorff topological group with a base of clopen sets, and $x+x=0$ for all $x\in X$. The set $D\times\{0\}$ is dense in $K$, and hence in $X$.

**The space.** Let $F$ be a finite set of nonzero elements of $D$, and
$$
Y=X\setminus\{(d,0):d\in F\}.
$$
The *group topology* on $Y$ is the topology as a subspace of $X$. In the topology of the space $Y$ the open sets are the empty set and all sets that are open and dense in the group topology. These sets are closed under finite intersections and unions. The closed sets are $Y$ and all closed sets of the group topology with empty interior.

**Properties of the group topology.** We use the following facts about $Y$ with the group topology.

- (E) *For every pattern $x:U\to\mathbb F$ there is $y\in Y$ with $\phi(y)_j=x(j)$ for all $j\in U$.* By (C) there is such a point in $\{0\}\times H$, which is a subset of $Y$.
- (F) *There are no isolated points.* A neighbourhood of $y$ contains all $z\in Y$ for which $\phi(z)$ agrees with $\phi(y)$ on a certain finite set $U\subseteq J$. By (E) there is such a $z$ whose value at a further coordinate is different.
- (G) *Exchanges. Let $a\ne b$ be points of $Y$, and let $M$ and $N$ be open sets of the group topology with $a\in M$ and $b\in N$. There is a homeomorphism $e$ of $Y$ with the group topology such that $e(a)=b$ and, for every $y\in Y$, $e(y)=y$, or $y\in M$ and $e(y)\in N$, or $y\in N$ and $e(y)\in M$.* As $Y$ is open in $X$, there is a clopen set $A$ of $X$ with
  $a\in A\subseteq M$ such that $A+(b-a)$ is contained in $N$ and disjoint from $A$. Let $e$ exchange $A$ and $A+(b-a)$ by the translation by $b-a$, which is its own inverse, and fix all other points.

## Description

The space is [T₁](values/t1.md) and [hyperconnected](values/hyperconnected.md). Although its topology is coarser than the group topology, both topologies have
[the same homeomorphisms](results/homeomorphisms.md).

Now let $F$ be nonempty. Then each homeomorphism has [only finitely many displacements](results/finite-displacements.md), and hence [finite order](values/torsion-homeomorphism-group.md). The space is
[strongly 2-homogeneous](values/strongly-2-homogeneous.md) and [strongly locally homogeneous](values/strongly-locally-homogeneous.md). It is [not compact](values/not-compact.md), and its homeomorphism group is
[not a topological group in the compact-open topology](values/not-compact-open-homeo-group.md).

If one point is removed, then [every homeomorphism has a fixed point](values/homeomorphism-fixed-point-property.md). If two points are removed, then
[a translation that exchanges them has none](values/not-homeomorphism-fixed-point-property.md).

The same construction of a group with a larger group $D$ gives the [periodic Boolean group](../../spaces/periodic-boolean-group/index.md), which is [not separable](../../spaces/periodic-boolean-group/separable.md).

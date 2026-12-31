---
name: Ordinal rows with labelled closed blocks
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.Alpha.NoethTower.Point
  module: TopologyByExample.Spaces.AlphaProductsNoethTowerProfile
references:
  - {source: van-douwen-1993-anti-hausdorff, locator: 'Lemmas 7.2–7.5, pp. 153–155', note: 'The countable labelling of the family.'}
forms:
  subject: the ordinal rows with labelled closed blocks
---
## Definition

Let $\Omega=[0,\omega_1)$, let $H$ be the set of finite subsets of
$\mathbb N$, and put
$$
 D=\Omega\times H,\qquad X=D\cup\{\infty\}.
$$
Call the points of $D$ nodes. Row $\delta$ is $\{\delta\}\times H$,
with anchor $a_\delta=(\delta,\varnothing)$.
Write $D_\delta=[0,\delta]\times H$.

### Auxiliary coordinates

Let $C=2^{\mathbb N}$ be Cantor space and fix an injection
$j_0:\Omega\to C$. Put $K=C\times C$ and define
$$
 j(\beta,t)=(j_0(\beta),\mathbf 1_t),\qquad
 g(\beta,t)=(\beta,j(\beta,t)).
$$
Index the construction by points $p=(\delta,u)$ of $E=\Omega\times K$,
called stages. Give $E$ the product topology using the order topology
on $\Omega$.

At each stage $p$ choose a decreasing countable neighbourhood base
$(U_{p,n})_n$. For $x\in D_\delta$ let $r_p(x)$ be the least $n$
such that $g(x)\notin U_{p,n}$, using $0$ if $g(x)=p$.
The sets of nodes with a given $r_p$ are the shells at $p$.

### Labels and blocks

Take a [labelled maximal almost-disjoint family](../../theorems/countable-slicing-of-mad-family.md)
$\mathcal M$ on $\mathbb N$, with labels $\ell:\mathcal M\to\mathbb N$.
A set of integers meeting infinitely many members of $\mathcal M$
in infinite sets meets infinitely many of each label in infinite sets.

Reserve distinct members $B_n$ of label $2$. Fix an injection
$c:\mathbb N^2\to\mathbb N$ with
$c(n,k)\in B_n\setminus\bigcup_{m<n}B_m$.
Such a [matrix](../../theorems/alpha-4-incompatible-labelled-tests.md)
exists by almost disjointness. For each $\delta$ fix an injection
$e_\delta:D_\delta\to\mathbb N$ and put
$$
  f_p(x)=c(r_p(x),e_\delta(x)),\qquad
  T(p,A)=\{x\in D_\delta:f_p(x)\in A\}.
$$

At stage $p=(\delta,u)$ the permitted nodes are
$P_p=D_{\delta+1}\cup j^{-1}[\{u\}]$.
Give each of them two names, all distinct integers greater than $2$.
Write $d_p(m)$ for the node named by $m$, using $a_\delta$ if $m$
is unused. For each **unreserved** $A\in\mathcal M$ form the block
$$
 F(p,A)=T(p,A)\cup\{a_\delta,d_p(\ell(A))\}\cup j^{-1}[\{u\}].
$$
Use these blocks and all singletons as a closed subbasis on $X$.

## Description

This [Noetherian](noetherian.md) space of [size $\aleph_1$](cardinality-aleph-one.md)
is [Baire](baire.md) and [hyperconnected](hyperconnected.md).
The Cantor coordinates give a [countable network](countable-network.md).
The anchors give a [compact Hausdorff test](results/interval.md)
which makes the space [compactly generated](k2-space.md) even though
it is [nonsequential](sequential.md).

The two names at each stage give enough freedom for
[$\alpha_4$](alpha-4.md). A single stage already witnesses
[failure of $\alpha_3$](alpha-3.md).

---
name: Sine continuum network
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SineContinuumNetwork.Space
  module: TopologyByExample.Spaces.SineContinuumNetwork
forms:
  subject: the sine continuum network
---
## Definition

Let $K$ be the [iterated radial sine continuum](../arcless-hereditarily-decomposable-continuum/index.md).
Give $C(K,\mathbb R)$ the supremum norm and
$E=\mathbb R\times C(K,\mathbb R)$ the maximum norm. Write $q$ for the
first projection. Fix a countable dense set $D$ in $E$. Such a set exists
since $K$ is compact metrizable and
[$C(K,\mathbb R)$ is separable](../../theorems/continuous-map-second-countable-separable.md)
in the compact-open topology, which here agrees with the topology of
uniform convergence.

Choose a sequence of copies $K_n\subseteq E$ of $K$ with the following
two properties.

* For each $a,b\in D$ and $\varepsilon>0$, some $K_n$ contains $a$,
  meets $B(b,\varepsilon)$ and lies in $B(a,\|b-a\|+\varepsilon)$.
* There are pairwise disjoint countable sets $E_n\subseteq\mathbb R$
  such that $K_n\cap q^{-1}(t)$ is countable whenever $t\notin E_n$.

The **sine continuum network** is the subspace $X=\bigcup_n K_n$
of $E$.

To obtain such copies, write $\pi\colon K\to[0,1]$ for the initial
coordinate of the inverse limit. Over an irrational point there is a
single point of the inverse limit, since each successive lift is unique and again misses the
selected set. Choose an irrational $p\in(0,\tfrac12)$ and put
$$
h(z)=\frac{|\pi(z)-p|}{1-p}.
$$
This function takes values in $[0,1]$ and attains both endpoints.
Let $A$ consist of the values $|r-p|/(1-p)$ for rational $r\in[0,1]$.
Then $A$ is countable, $0\notin A$, and every fibre of $h$ outside $A$
has at most two points.

Enumerate the triples $(a,b,\varepsilon)$ with $a,b\in D$ and
$\varepsilon=1/(k+1)$ for $k\in\mathbb N$. At step $n$, with
$a=(a_1,a_2)$ and $b=(b_1,b_2)$, choose a nonzero real $\lambda$
within $\varepsilon$ of $b_1-a_1$ such that
$E_n=a_1+\lambda A$ misses every earlier $E_m$. This excludes only
countably many slopes because $0\notin A$.

Fix a compatible metric $d$ on $K$, put $\iota(z)=d(z,\cdot)$ and take
$z_0$ with $h(z_0)=0$. Choose $\delta>0$ so small that
$\delta\|\iota(z)-\iota(z_0)\|<\varepsilon$ for all $z$, using
compactness. Take $K_n$ to be the image of
$$
z\longmapsto
\left(a_1+\lambda h(z),\quad
a_2+h(z)(b_2-a_2)+\delta(\iota(z)-\iota(z_0))\right).
$$
The map is continuous since $\iota$ is an isometry by the triangle
inequality and evaluation at $z$. The first coordinate determines
$h(z)$, so the second determines $\iota(z)$ and hence $z$. Compactness
makes this an embedding. The image contains $a$ and lies pointwise
within $\varepsilon$ of $a+h(z)(b-a)$. In particular it meets
$B(b,\varepsilon)$ and lies in $B(a,\|b-a\|+\varepsilon)$. Each level
outside $E_n$ meets this copy in at most two points.

## Description

The network is [connected](connected.md) and
[locally connected](locally-connected.md), although
[every path in it is constant](totally-path-disconnected.md). The
copies through any centre in $D$ that stay inside a given ball
about that centre have dense union in the ball. On the other hand,
some copy must meet the image of any path in a set with nonempty
interior in that image.

The network is [metrizable](metrizable.md) and
[$\sigma$-compact](sigma-compact.md). It has no
[isolated points](../../theorems/connected-t1-has-isolated-point-implies-subsingleton.md)
since it has [at least two points](subsingleton.md). Hence it is
[nowhere locally compact](../../theorems/locally-connected-metrizable-pathless-no-isolated-implies-nowhere-locally-compact.md)
and [of first category](../../theorems/sigma-compact-kc-nowhere-locally-compact-implies-first-category.md).

The network has a [countable dispersion set](has-countable-dispersion-set.md).
Its [square](../sine-continuum-network-square/index.md) has none.

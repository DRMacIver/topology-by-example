---
name: Quadratic transversal graphs
parameters: 'a countable field $F$ and countable sets $D$, $L$ and $J$ with $L$ nonempty'
conditions:
  - id: characteristic-zero
    statement: '$F$ has characteristic $0$'
    lean: 'CharZero F'
    implies: [two-nonzero]
    implies_proof: 'two_ne_zero'
  - id: positive-characteristic
    statement: '$F$ has positive characteristic'
    lean: '∃ n : ℕ, 0 < n ∧ (n : F) = 0'
  - id: characteristic-two
    statement: '$F$ has characteristic $2$'
    lean: '(2 : F) = 0'
    implies: [positive-characteristic]
    implies_proof: '⟨2, two_pos, by exact_mod_cast h_characteristic_two⟩'
  - id: two-nonzero
    statement: 'the characteristic of $F$ is not $2$'
    lean: '(2 : F) ≠ 0'
  - id: finite-index
    statement: '$D$ is finite'
    lean: 'Finite D'
  - id: infinite-index
    statement: '$D$ is infinite'
    lean: 'Infinite D'
  - id: finite-rows
    statement: '$L$ is finite'
    lean: 'Finite L'
  - id: infinite-rows
    statement: '$L$ is infinite'
    lean: 'Infinite L'
  - id: unreflected
    statement: '$J$ is empty'
    lean: 'IsEmpty J'
  - id: reflected
    statement: '$J$ is nonempty'
    lean: 'Nonempty J'
lean:
  binders: '(F D L J : Type) [NormedField F] [TopologyByExample.SharpGraphs.TrivialNorm F] [CompleteSpace F] [Countable F] [TopologicalSpace D] [DiscreteTopology D] [Countable D] [TopologicalSpace L] [DiscreteTopology L] [Countable L] [Nonempty L] [Countable J]'
  space: TopologyByExample.SharpGraphs.QuadraticGraph F D L J
  module: TopologyByExample.Spaces.SharpGraphs.QuadraticGraphs
forms:
  subject: a quadratic transversal graph
references:
- source: van-mill-1983-translations
  locator: 'Theorem 3.1'
  note: 'A subgroup whose homeomorphisms are translations is constructed there by a transfinite recursion.'
---
## Definition

Let $F$ be a countable field, let $D$, $L$ and $J$ be countable sets, and let $L$ be nonempty.

*The space of functions.* Let $W$ be the vector space of measurable functions $[0,1]\to F$, where
functions that agree almost everywhere are identified. The norm $\|w\|$ is the Lebesgue measure of
$\{w\ne0\}$. Write $\chi_t$ for the indicator function of $[0,t]$. Functions in $W$ can be multiplied pointwise, and
$\|wz\|\le\min(\|w\|,\|z\|)$.

*The quadratic function.* Let $G_D$ be the space of all families in $W$ indexed by $D$, with the supremum norm. Let $P$ be the space
of all families $(f_{n,l})$ in $W$ indexed by $\mathbb N\times L$ with only finitely many nonzero
entries. Give $P$ the topology of uniform convergence on each *row* $\{n\}\times L$. Let $U$ be the same vector space
with the supremum norm. Put
$$
M=G_D\times P\times P,\qquad Q\colon M\to U,\quad Q(a,f,g)=fg,
$$
where $fg$ is the product taken in each coordinate. Then
$$
Q(c+c')=Q(c)+Q(c')+\beta(c,c'),\qquad \beta\big((a,f,g),(a',f',g')\big)=fg'+f'g .
$$

*The ambient space.* Let $K=J\cup\{*\}$ with a new element $*$, and let
$$
E=(W^5\times M)^K\times U,\qquad \theta=\big((\chi_1,0,0,0,0),0\big)\in W^5\times M .
$$
Write $\pi_k(e)$ for the coordinate of $e\in E$ with index $k\in K$, write $m(e)$ for the component in
$M$ of $\pi_*(e)$, and $\upsilon(e)\in U$ for the last coordinate.

*The graph.* The [construction of transversal graphs](../../theorems/transversal-graph-construction.md) gives linear
subspaces $B_k\subseteq W^5\times M$ with $\theta\notin B_k$, for $k\in K$, and a linear map $\lambda$ into $U$ with
$\lambda(\theta)=0$. For $p\in\mathbb N\times L$ and $w\in W$ let $e_pw$ be the family with the entry $w$ at $p$ and zeros elsewhere. We prescribe
$$
(0,c)\in B_k,\quad\lambda(0,c)=-Q(c)\qquad\text{for }c\in\big\{(0,e_p\chi_1,0),\ (0,0,e_p\chi_1),\ (0,e_p\chi_{1/2},e_p\chi_{1/2})\big\}
$$
and all $p$ and $k$. This choice is [possible](results/construction.md).
We fix subspaces $B_k$ and a map $\lambda$ with these properties. The proofs use only the properties named here.

The space $X$ consists of all $e\in E$ such that
$$
\upsilon(e)=Q(m(e))+\lambda(\pi_*(e)),\qquad \pi_*(e)\in B_*,\qquad \pi_j(e)\in B_j\cup(B_j+\theta)\ \text{ for }j\in J .
$$
It has the subspace topology of $E$. The coordinates with index in $J$ are called *reflected*.

## Description

A point of $X$ is determined by its coordinates $\pi_k$, and $Q(m(e))+\lambda(\pi_*(e))$ gives the last coordinate. So $X$ is the graph of a function of the
coordinates $\pi_k$. This function is discontinuous, since $X$ has [points](../../theorems/transversal-graph-nearby-points.md) with any prescribed last coordinate $u\ne0$ in $U$ whose
coordinates $\pi_k$ are arbitrarily close to $0$. The graph is so thick that every homeomorphism acts by $\pm1$ and a translation in each coordinate $\pi_k$. Hence $X$ is
[uniquely homogeneous](values/uniquely-homogeneous.md), and for $x\in X$ the only homeomorphism that maps $0$
to $x$ can be written down.

The parameters control the homeomorphism group. It is [a torsion group](values/torsion-homeomorphism-group.md) if $F$ has positive characteristic, and
[not a torsion group](values/not-torsion-homeomorphism-group.md) in characteristic $0$. Without reflected coordinates the
group is [abelian](values/abelian-homeomorphism-group.md). The term $\beta$ in the homeomorphisms decides whether the group is topological in the compact-open
topology. It is for [finite $L$](values/compact-open-homeo-group.md) in the absence of reflected coordinates, but not for
[infinite $L$](values/not-compact-open-homeo-group.md). The space is
[separable](values/separable.md) for finite $D$ and [not separable](values/not-separable.md) for infinite $D$.

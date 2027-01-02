---
name: Almost disjoint motion spaces
parameters: 'three independent choices: a group of motions with or without an element that has no fixed point, with or without infinite products of involutions, and one of three families of thin sets'
conditions:
  - id: fixed-points
    statement: 'the homomorphism $\rho_0$ is trivial on $G$'
    lean: '(free = false)'
  - id: free-motion
    statement: 'the construction starts with two points and $G=\Gamma$'
    lean: '(free = true)'
  - id: no-products
    statement: 'no infinite products of involutions are used'
    lean: '(many = false)'
  - id: infinite-products
    statement: 'infinite products of involutions are used'
    lean: '(many = true)'
  - id: no-thin-sets
    statement: 'only the empty set is thin'
    lean: '(k = TopologyByExample.AlmostDisjointMotion.ReserveFilter.trivial)'
    implies: [no-ultrafilter]
    implies_proof: 'by simp [h_no_thin_sets]'
  - id: ultrafilter
    statement: 'the thin sets are given by an ultrafilter'
    lean: '(k = TopologyByExample.AlmostDisjointMotion.ReserveFilter.ultrafilter)'
    implies: [infinite-thin-sets]
    implies_proof: 'by simp [h_ultrafilter]'
  - id: all-thin
    statement: 'all subsets of the reserved set are thin'
    lean: '(k = TopologyByExample.AlmostDisjointMotion.ReserveFilter.all)'
    implies: [no-ultrafilter, infinite-thin-sets]
    implies_proof: 'by simp [h_all_thin]'
  - id: no-ultrafilter
    statement: 'the thin sets are not given by an ultrafilter'
    lean: '(k ≠ TopologyByExample.AlmostDisjointMotion.ReserveFilter.ultrafilter)'
  - id: infinite-thin-sets
    statement: 'there are infinite thin sets'
    lean: '(k ≠ TopologyByExample.AlmostDisjointMotion.ReserveFilter.trivial)'
lean:
  binders: '(free many : Bool) (k : TopologyByExample.AlmostDisjointMotion.ReserveFilter)'
  space: TopologyByExample.AlmostDisjointMotion.MotionSpace free many k
  module: TopologyByExample.Spaces.AlmostDisjointMotion.Spaces
forms:
  subject: 'an almost disjoint motion space'
---
## Definition

**The group and the set.** Define finite groups $\Gamma_n$ acting on finite sets $X_n$ by recursion. Let $X_0=\{0\}$ or $X_0=\{0,1\}$, and let $\Gamma_0$ be the group of
all permutations of $X_0$. Given $\Gamma_n$ and $X_n$, let
$$
\Gamma_{n+1}=\Gamma_n\times\operatorname{Sym}(X_n),\qquad X_{n+1}=X_n\sqcup\bigl(\mathcal P(\Gamma_{n+1})\times X_0\bigr),
$$
where $\operatorname{Sym}(X_n)$ is the group of all permutations of $X_n$ and $\mathcal P$ denotes the set of all subsets. An element $g=(g',\sigma)$ of $\Gamma_{n+1}$ acts on
$X_n$ by $\sigma$, and on the other points by $g(A,b)=(gA,g_0(b))$, where $g_0\in\Gamma_0$ is obtained from $g$ by taking first components repeatedly.

Identify $g\in\Gamma_n$ with the element $(g,\sigma_g)$ of $\Gamma_{n+1}$, where $\sigma_g$ is the permutation of $X_n$ given by $g$. This is an injective homomorphism, and it is compatible with the
actions on $X_n$. Let $\Gamma=\bigcup_n\Gamma_n$ and $X=\bigcup_nX_n$. The group $\Gamma$ acts on the countable set $X$. The projections $\Gamma_{m+1}\to\Gamma_m$ are the
identity on the subgroups $\Gamma_m$. Hence they can be composed to homomorphisms $\rho_n:\Gamma\to\Gamma_n$ that are the identity on $\Gamma_n$ and satisfy $\rho_m\rho_n=\rho_m$ for
$m\le n$.

A group $G\subseteq\Gamma$ is chosen in one of three ways.

* $X_0=\{0\}$ and $G=\Gamma$. Then $\Gamma_0$ is trivial, and $\rho_0(g)=1$ for all $g\in G$.
* $X_0=\{0,1\}$ and $G=\Gamma$.
* $X_0=\{0,1\}$ and $G=\ker\rho_0$. Again $\rho_0$ is trivial on $G$.

Let $G_n=G\cap\Gamma_n$. Then $\rho_n$ maps $G$ into $G_n$. The elements of $G$ are called *motions*.

**The system and the reserved set.** Fix a set $\mathcal D$ of subsets of $X$ and a set $E\subseteq X$ as in the theorem on
[the system and the reserved set](results/system.md), for the group $G$ and for one of two cases: with or without infinite products. The first way of choosing $G$ is used only without infinite products, and the third
only with infinite products. A set is *small* if it is the
union of a finite set and finitely many members of $\mathcal D$. The theorem says in particular that $\mathcal D$ is invariant under $G$, that its members are infinite, that any two of them
have a finite intersection, and that each of them has a finite intersection with the infinite set $E$.

**Thin sets.** One of three families of subsets of $E$ is chosen, whose members are called *thin*.

* Only the empty set is thin.
* All subsets of $E$ are thin.
* A set $A\subseteq E$ is thin if $gA\notin u$ for all $g\in G_0$. Here $u$ is a fixed [free ultrafilter](../../glossary/filter-and-ultrafilter.md) on $X$ with $E\in u$.

In each case subsets of thin sets are thin. Finite unions of thin sets are thin, since a finite union belongs to an ultrafilter only if one of the sets does. As $E$ is invariant under $G_0$, the sets $gA$ with $A$ thin and
$g\in G_0$ are thin.

**The topology.** The closed sets of the space $X$ are all intersections of sets $C\cup A$ with $C$ small and $A$ thin, including the empty intersection $X$. The sets $C\cup A$ are closed under finite unions, so this is a topology.

## Description

The spaces are [countable](values/countable.md), [T₁](values/t1.md) and [hyperconnected](values/hyperconnected.md), hence not Hausdorff. Every homeomorphism permutes the
members of $\mathcal D$, and $\mathcal D$ is chosen so that few permutations do this. Therefore
[every homeomorphism has finite order](values/torsion-homeomorphism-group.md). Nevertheless
the spaces are [strongly 2-homogeneous](values/strongly-2-homogeneous.md) and
[strongly locally homogeneous](values/strongly-locally-homogeneous.md).

The three choices settle further properties.

* If $\rho_0$ is trivial on $G$, then [every homeomorphism has a fixed point](values/homeomorphism-fixed-point-property.md). If $X_0=\{0,1\}$ and $G=\Gamma$, then
  [some homeomorphism has none](values/not-homeomorphism-fixed-point-property.md).
* Without infinite products the homeomorphisms are the motions, and [there are only countably many](values/countable-homeomorphism-group.md). With infinite products
  [there are uncountably many](values/not-countable-homeomorphism-group.md).
* If only the empty set is thin, then the space is [compact](values/compact.md). Otherwise it is [not compact](values/not-compact.md). If the thin sets are not
  given by an ultrafilter, then the space has a [base of compact open sets](values/compact-open-basis.md), and the homeomorphism group is a
  [topological group in the compact-open topology](../../theorems/periodic-homeomorphisms-compact-open-basis.md). In the case of an ultrafilter
  [it is not](values/not-compact-open-homeo-group.md).

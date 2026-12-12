---
name: Incidence spaces of groups
parameters: 'a countably infinite group $G$ with finite conjugacy classes and a set $S\subseteq G$ satisfying the conditions below'
conditions:
  - {id: boolean, statement: 'every element of $G$ is its own inverse', lean: '∀ x : M.G, x⁻¹ = x'}
  - {id: nonboolean, statement: 'some element of $G$ differs from its inverse', lean: '∃ x : M.G, x⁻¹ ≠ x'}
  - {id: abelian, statement: '$G$ is abelian', lean: '∀ a b : M.G, a * b = b * a'}
  - {id: nonabelian, statement: '$G$ is nonabelian', lean: '∃ a b : M.G, a * b ≠ b * a'}
  - {id: torsion, statement: '$G$ is a torsion group', lean: '∀ g : M.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1'}
  - {id: nontorsion, statement: '$G$ has an element of infinite order', lean: '∃ g : M.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1'}
lean:
  binders: '(M : TopologyByExample.Spaces.Incidence.Model)'
  space: TopologyByExample.Spaces.Incidence.Model.X M
  module: TopologyByExample.Spaces.IncidenceExamples
forms:
  subject: an incidence space of a group
---
## Definition

Let $G$ be a countably infinite group in which every conjugacy class is finite.
Choose an infinite set $S\subseteq G$. For each $d\ne 1$ require that
$$
m(d)=|\{s\in S:sd\in S\}|
$$
be finite and that $m(d)=m(e)$ imply $e=d$ or $e=d^{-1}$ for $e\ne 1$.
Assume also that at least one of the following holds.

* Every element of $G$ is its own inverse.
* The group is abelian and $aS^{-1}\not\subseteq S$ for every $a\in G$.
* There are two noncommuting involutions in $G$.

Call the left translates $gS$ **blocks**. A nonempty subset $U$ of $G$ is
open if its complement is covered by finitely many blocks and finitely
many points, and $U$ contains all but finitely many points of every block
it meets. These sets and the empty set form a topology. Indeed, a nonempty
union inherits a bound on its complement from one nonempty term, and
each block met by the union meets one of the terms. For finite intersections
combine the finite covers of the complements and the finite exceptions
on each block.

## Description

These spaces are [Noetherian](values/noetherian.md),
[T₁](values/t1.md) and [hyperconnected](values/hyperconnected.md).
The number of blocks through two distinct points $x,y$ recovers their
difference $x^{-1}y$ up to inversion. The additional group hypotheses
force all [homeomorphisms](values/uniquely-homogeneous.md) to be left
translations.

### Choosing the set of labels

Enumerate the nonidentity elements of $G$, skipping any difference already
treated up to inversion. Build $S$ by finite stages. For a new difference
$d$, adjoin pairs $u,ud$ of fresh points until $m(d)$ exceeds the size of
the set at the start of the stage. At each addition forbid all previously
treated differences between an old and a new point, counting points
added earlier in this stage as old. This excludes only finitely many
choices of $u$, since for each old point and forbidden difference each
equation determines at most one $u$. The two new points together give
only $d$ and $d^{-1}$, so all earlier counts stay fixed. The new count
increases at every addition. In the union each treated count retains its
finite value, and the set is infinite since all differences occur.

In the abelian examples requiring asymmetry, start with $1,p,q$ such
that $p\ne1$, $p^2\ne1$, $q\notin\{1,p,p^2,p^{-1}\}$ and $q^2\ne p$.
Treat $p$ and $p^{-1}$ as already processed, and never add $pq^{-1}$.
The only pair of difference $p$ remains $(1,p)$. If $aS^{-1}\subseteq S$,
the pair $(ap^{-1},a)$ forces $a=p$, contrary to the omission of $pq^{-1}$.

---
name: Rational height lines
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.HeightLines.Point
  module: TopologyByExample.Spaces.HeightLines.Profile
forms:
  subject: the space of rational height lines
---
## Definition

Let $I=\mathbb N^{\mathbb N}$. Take an origin $p$ of height zero and points
$(i,n,q)$ of height $q$, for $i\in I$, $n\in\mathbb N$ and $q$ a positive
rational. Write $h$ for height. Branches will be placed at every real
cut $t\ge 0$, including the irrational cuts.

**Upper sides.** Choose rational numbers
$t<q(t,n)<t+1/(n+1)$ and put
$$
U(t,i)=\{(i,n,q(t,n)):n\in\mathbb N\}.
$$
For fixed $t$ these sets are disjoint. Say that a set *approaches* $t$ if
every open interval about $t$ contains the heights of all but finitely
many of its points.

**Transversals.** For each injection $f\colon\mathbb N\to I$ we want a
branch that meets all the $U(t,f(n))$. To arrange this, let $m(f,n)$
encode the pair consisting of $n$ and the finite array
$(f(i)(j))_{i,j<n}$. Use an injective coding by natural numbers with
$m(f,n)\ge n$, for example by pairing $n$ with a code for the array.
Take the point of index $m(f,n)$ in $U(t,f(n))$ for each $n$. The
resulting set $T(t,f)$ approaches $t$ and meets each upper side there
at most once. For distinct $f,g$ these two transversals at $t$ meet
only finitely. A common point forces equal codes, hence the same
$n$ and agreement on the first $n$ rows and columns. Once $n$ exceeds
both indices of a disagreement this is impossible.

**Branches.** At each $t$ extend the family of transversals to a maximal
almost disjoint family of countably infinite sets of positive-height
points approaching $t$ and meeting each $U(t,i)$ finitely. Zorn's lemma
applies since the union of a chain is again such a family. Give its
members distinct labels in $I$. There are enough labels since the space
has [cardinality $\mathfrak c$](cardinality-c.md) and
$\mathfrak c^{\aleph_0}=\mathfrak c$. Write $A(t,i)$ for the member
labelled $i$, or $\varnothing$ for an unused label. The branch
$$
B(t,i)=A(t,i)\cup U(t,i)
$$
has upper side $U(t,i)$ and lower side $A(t,i)\setminus U(t,i)$.
Distinct branches meet finitely, by construction at the same cut and
by taking disjoint intervals at different cuts. By maximality, every
countably infinite set of positive-height points approaching $t$
meets some $B(t,i)$ infinitely.

**Topology.** Begin with a ray $\{h<a\}$ for a real $a$. Delete finitely
many points and finitely many branches, allowing each branch deletion
to spare a finite subset of its lower side. The sets so obtained form
a basis. Intersections use the smaller cutoff and all the deletions of
both sets.

## Description

This [core-compact](core-compact.md) space is
[nowhere locally compact](nowhere-locally-compact.md). A point can be
isolated in every compact subspace containing it and still
[fail to be isolated](k1-space.md) in the whole space.

The second player has a [winning strategy with single choices](strategically-rothberger.md)
from ordinary open covers. For covers that have to contain every
compact set in some member, even [a countable subcover of the same
kind](k-lindelof.md) can fail to exist.

---
name: 'Under CH every subspace can pass the closed $\alpha_2$ tests while the branches fail $\alpha_{1.5}$'
kind: general
concerns:
  properties: [alpha-1-5, alpha-2]
  operators: [one-point-compactification]
  spaces: [cantor-set]
axioms: [ch]
status: lean
lean: TopologyByExample.Alpha.Branch.uniform_not_half
---
## Statement

Let $T$ be a subset of [Cantor space](../spaces/cantor-set/index.md)
$2^{\mathbb N}$. Code the finite binary strings by distinct
natural numbers. The *branch* of $t\in T$ is the set of all its
finite initial segments. Distinct paths have only finitely many
common initial segments. Write $K(T)$ for the
[one-point compactification](../operators/one-point-compactification.md)
of the [Ψ-space](../families/psi-spaces/index.md) of these branches.

Assume the [continuum hypothesis](../axioms/ch.md). There is such
a $T$ with both of the following properties.

* For every $D\subseteq T$ and every family $A_x\subseteq\mathbb N$
  indexed by $x\in D$ with $\{x\in D:m\in A_x\}$ closed in $D$
  for each $m$, the associated
  [space on $\mathbb N$](alpha-family-diagonal.md) has
  [$\alpha_2$](../properties/alpha-2.md).
* $K(T)$ has $\alpha_2$ and fails
  [$\alpha_{1.5}$](../properties/alpha-1-5.md).

In the space on $\mathbb N$ all nonzero points are isolated.
A set containing $0$ is open exactly when it contains all but finitely many
points of every set meeting each $A_x$ finitely.

## Proof

*The labels.* Take the [hereditary selection example](alpha-rich-selective.md)
$S\subseteq\mathbb R$ with its continuous map
$r:S\to(\mathbb N\cup\{\infty\})^{\mathbb N}$. Each factor is the
[one-point compactification of the discrete natural numbers](../spaces/opc-discrete-naturals/index.md).
Every subspace of $S$ satisfies
[$S_1(\Gamma,\Gamma)$](selection-principles.md).

Every such subspace is [Hurewicz](../properties/hurewicz.md).
Indeed, given a sequence of open covers without finite subcovers,
take countable subcovers by
[second countability](second-countable-implies-lindelof.md).
The finite initial unions in each subcover form an open
[$\gamma$-cover](gamma-and-omega-covers.md). They are increasing
and proper, and cover the subspace, so there are infinitely many
distinct unions and each point belongs to all but finitely many.
Selecting one union from each row by $S_1(\Gamma,\Gamma)$ gives
the required finite selections.

Apply the [Hurewicz hull criterion](hurewicz-g-delta-hulls.md) to
$S\setminus\mathbb Q$ in the
[$G_\delta$](../glossary/g-delta-and-f-sigma-sets.md) set
$\mathbb R\setminus\mathbb Q$. Each compact piece of the resulting
hull misses the rationals and hence is nowhere dense. Adding
$\mathbb Q$ shows that $S$ is
[meagre](../glossary/meagre-and-nowhere-dense.md).
By the [Baire category theorem](completely-metrizable-implies-baire.md)
the complement of $S$ is dense in $\mathbb R$. Choose a countable
dense subset of that complement by taking a point in every nonempty
open interval with rational endpoints. Intervals with endpoints
in the chosen set give a countable
[clopen](../glossary/clopen-set.md) base on $S$. Recording membership
in these basic sets gives a homeomorphism
$e:S\to T\subseteq 2^{\mathbb N}$.
Indeed, the coordinates are continuous, separate points and recover
every basic open set.

*The closed tests.* Every $D\subseteq T$ inherits
$S_1(\Gamma,\Gamma)$ from its homeomorphic copy in $S$. The
[closed membership criterion](alpha-gamma-closed-tests.md) gives
the first assertion. Taking $D=T$ and coding finite binary strings
by natural numbers gives the family of branches. For a used number the
membership set is a clopen cylinder relative to $T$. For an unused
number it is empty. Hence $K(T)$ has
$\alpha_2$ by the [compactified Ψ-space test](compact-psi-alpha-correspondence.md).

*Failure of $\alpha_{1.5}$.* Form $f:T\to\mathbb N^{\mathbb N}$
by replacing every $\infty$ in $r(e^{-1}(t))$ by $0$.
The map is *Borel*, meaning that inverse images of open sets belong
to the family generated from open sets by complements and countable
unions. Indeed, the condition $f(t)(n)=k$ is clopen for $k>0$.
For $k=0$ it is closed, since the original coordinate must lie
in $\{0,\infty\}$. Every open set in the target is a countable
union of basic cylinders.

Given $g:\mathbb N\to\mathbb N$, apply the property of $r$ to
$n\mapsto g(n)+1$. For some $t\in T$ we have $f(t)(n)>g(n)$
for infinitely many $n$. This contradicts the
[eventual bound required by $\alpha_{1.5}$](alpha-branch-borel.md)
on $K(T)$. $\blacksquare$

---
name: 'Open membership tests for $\alpha_4$ and Borel tests for $\alpha_1$'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-4, hurewicz]
status: lean
lean: TopologyByExample.Alpha.Orthogonal.four_open_iff_one_borel
---
## Statement

Suppose every closed subset of $X$ is a
[$G_\delta$](../glossary/g-delta-and-f-sigma-sets.md). Consider
[families $A_x$ on the integers](alpha-family-diagonal.md),
parametrised by $x\in X$, with convergence to zero meaning
finite intersection with every $A_x$. The following conditions
are equivalent.

1. Every family with **open** memberships $\{x:m\in A_x\}$ has
   [$\alpha_4$](../properties/alpha-4.md).
2. Every family with Borel memberships has
   [$\alpha_1$](../properties/alpha-1.md).

## Proof

*From open memberships to Borel bounds.* Suppose condition 1
holds. Given lower semicontinuous coordinates $f_i:X\to\mathbb N$,
apply the [uniform diagonal theorem](alpha-family-diagonal.md) to
$$
V_{i,k}=\{x:k<f_i(x)\}.
$$
The diagonal function eventually bounds every sequence
$(f_i(x))_i$. By the
[lower semicontinuous test](lower-semicontinuous-borel-bounds.md),
every Borel map $X\to\mathbb N^{\mathbb N}$ therefore has
[eventually bounded](bounding-dominating-splitting-numbers.md) range.

*From bounds to $\alpha_1$.* Given a family with Borel
memberships, let $S_i$ be converging rows and put
$$
f_i(x)=\max\bigl(\{0\}\cup(S_i\cap A_x)\bigr).
$$
Every strict superlevel set is a countable union of Borel
membership sets. Take an eventual bound $g$ for the resulting
Borel map and keep only the part of each $S_i$ above $g(i)$.
For each $x$, only finitely many retained rows meet $A_x$ and
each meets it finitely. Their union witnesses $\alpha_1$.

*From $\alpha_1$ to $\alpha_4$.* Open sets are Borel. A set
almost containing each infinite row meets every row, so
condition 2 implies condition 1. $\blacksquare$

*Subspaces of Cantor space.* For $X\subseteq 2^{\mathbb N}$,
two more equivalent tests are available.

* Every family with clopen memberships has
  [$\alpha_{1.5}$](../properties/alpha-1-5.md).
* The compactified [Ψ-space](../families/psi-spaces/index.md)
  of the branches of $X$ has $\alpha_1$.

Condition 2 gives the first test by
[$\alpha_1\Rightarrow\alpha_{1.5}$](alpha-1-implies-alpha-1-5.md).
The branch family itself has clopen memberships, so the first
test gives $\alpha_{1.5}$ on its compactification by the
[Ψ-space test](compact-psi-alpha-correspondence.md).
The [branch bound criterion](alpha-branch-borel.md) identifies
this with both the second test and boundedness of all Borel
images in Baire space. The latter gives condition 2 as above.

*Measurable spaces.* On any measurable space, $\alpha_4$ for
all families with measurable memberships gives eventual bounds
for all measurable maps into Baire space by applying the same
diagonal argument directly to their superlevel sets. The maxima
above are measurable, so these bounds in turn give $\alpha_1$
for all such families.

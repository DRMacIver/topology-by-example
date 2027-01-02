---
name: 'Adjoining finite sets to a generalised tower changes the $\alpha$-properties of its branches'
kind: general
concerns:
  properties: [alpha-1-5, alpha-2, alpha-3, pseudonormal]
  operators: [one-point-compactification]
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.Alpha.Branch.generalized_tower_transition
---
## Statement

Let $X\subseteq\mathbb N^{\mathbb N}$ be an
[$\aleph_1$-generalised tower](alpha-interval-lower.md). Identify
subsets of $\mathbb N$ with their characteristic functions and put
$$
Y=\{x[\mathbb N]:x\in X\},\qquad L=\mathrm{Fin}\cup Y,
$$
where $\mathrm{Fin}$ consists of all finite subsets of $\mathbb N$.
For $T\subseteq 2^{\mathbb N}$ let $\Psi(T)$ be the
[Ψ-space of its branches](../families/psi-spaces/index.md) and
$K(T)$ its [one-point compactification](../operators/one-point-compactification.md).

The set $L$ has [indexed $\gamma$-selection](alpha-branch-tower-indexed.md).
The compacta and their punctures satisfy the following.

* $K(L)$ has [$\alpha_2$](../properties/alpha-2.md) and fails
  [$\alpha_{1.5}$](../properties/alpha-1-5.md).
  The space $\Psi(L)$ [fails pseudonormality](../properties/pseudonormal.md).
* $K(Y)$ has [$\alpha_3$](../properties/alpha-3.md) and fails
  $\alpha_2$. The space $\Psi(Y)$ is pseudonormal.

## Proof

*Selection on $L$.* The
[indexed selection theorem](alpha-branch-tower-indexed.md) applies
to $X$. The [continuous image theorem](alpha-branch-tower-images.md)
applied to the inclusion of $L$ in Cantor space gives $\alpha_2$
on $K(L)$.

*The branches of $Y$.* Every member of $Y$ is infinite. If $K(Y)$
had $\alpha_2$, the [missing-path test](alpha-branch-two.md)
would give a [$G_\delta$](../glossary/g-delta-and-f-sigma-sets.md)
containing $\mathrm{Fin}$ and disjoint from $Y$. Its complement
is a countable union of closed sets of infinite supports.
Since [Cantor space is compact](../spaces/cantor-set/index.md),
these are compact sets covering $Y$. As in the
[enumeration bound for branches](alpha-branch-relabelling.md),
the increasing enumeration is continuous on these supports.
For $m\ge 1$ the first $m$ entries are determined by the bits
through the $m$th occurrence of $1$. On each compact set every
coordinate has compact image in discrete $\mathbb N$, hence
finite image. Bounding each coordinate gives a [pointwise bound](compact-support-bounds.md).
A [common eventual bound](bounding-dominating-splitting-numbers.md)
for the countably many bounds would bound $X$, contradicting
[unboundedness of the tower](alpha-interval-unbounded.md).

The set $Y$ is a [$\lambda$-set](alpha-branch-tower-lambda.md).
The [branch criterion](psi-branches-pseudonormal.md) therefore
gives pseudonormality of $\Psi(Y)$, and the
[branch classification](alpha-branch-classification.md) gives
$\alpha_3$ on $K(Y)$.

*The effect of deleting $\mathrm{Fin}$.* The deletion takes
$L$ to $Y$ and destroys $\alpha_2$. By the
[deletion criterion](alpha-branch-deletions.md), $K(L)$ must
fail $\alpha_{1.5}$ and $\Psi(L)$ must fail pseudonormality.
$\blacksquare$

The deletion is realised by
[collapsing one convergent sequence](alpha-branch-tower-quotient.md).
The surviving set of labels
[fails $\gamma$-selection](alpha-branch-tower-failure.md), and
$K(Y)$ [fails the full transversal dichotomy](alpha-interval-full.md).

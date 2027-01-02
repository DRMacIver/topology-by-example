---
name: 'Meagre timing ideals detect $\alpha_2$ beyond analytic and coanalytic tests'
kind: general
concerns:
  properties: [alpha-2, alpha-3]
status: lean
lean: TopologyByExample.Alpha.Timing.Ultra.meagre_tests
---
## Statement

Identify subsets of $\mathbb N$ with points of Cantor space.
A family is *coanalytic* if its complement is
[analytic](analytic-preimage-baire-property.md).
For every [free ultrafilter](../glossary/filter-and-ultrafilter.md)
$q$ on $\mathbb N$ let $D_q$ be its
[dual ideal](alpha-tests-first-gap.md). The Fubini product
$D_q\otimes\mathrm{Fin}$ consists of the sets $A\subseteq\mathbb N^2$
with
$$
 \{i:\{j:(i,j)\in A\}\text{ is infinite}\}\in D_q.
$$
Use a fixed bijection to regard these families as subsets of
$\mathcal P(\mathbb N)$.

* Each is a proper ideal containing the finite sets. It is
  [meagre](../glossary/meagre-and-nowhere-dense.md) and neither
  analytic nor coanalytic.
* The [point-reply tests](alpha-tests-third-gap.md) of these ideals
  together detect [$\alpha_2$](../properties/alpha-2.md), meaning
  that any point passing them all has $\alpha_2$. The
  infinite-intersection tests of these ideals do as well.

## Proof

*The ideals are meagre.* Properness and inclusion of finite sets
follow from the corresponding properties of $D_q$. The infinite
sections of a union of two sets occur precisely where at least one
has an infinite section, and taking a subset can only remove such
sections. This gives the ideal laws.

Let $F_n=\{(i,n):i\le n\}$. For each
$k$, the sets containing at least one whole $F_n$ for $n\ge k$
form a dense open family. Indeed a finite prefix leaves some such
block untouched. A set in the intersection of these dense open
families has every section infinite, so lies outside
$D_q\otimes\mathrm{Fin}$.

*Detection.* In the [Katětov order](alpha-timing-katetov.md),
projection to the first coordinate witnesses
$D_q\le_K D_q\otimes\mathrm{Fin}$, since the set of infinite
sections of $E\times\mathbb N$ is $E$. Apply the
[sufficiency of covering the maximal ideals](alpha-tests-cofinal.md),
which holds in ZFC.

*The descriptive obstruction.* More generally, no analytic or
coanalytic proper ideal $J$ containing the finite sets can satisfy
$D_q\le_K J$. To see this, suppose $f$ witnesses the reduction.
Then
$$
 D_q=\{A:f^{-1}[A]\in J\}
$$
by maximality, since the right hand side is a proper ideal containing
$D_q$. The map $A\mapsto f^{-1}[A]$ is continuous in Cantor space.
Thus if $J$ is analytic or coanalytic, $D_q$ has the
[Baire property](analytic-preimage-baire-property.md), using
closure under complements in the coanalytic case.

Membership in $D_q$ is unchanged by finitely many bit flips.
Consequently if $D_q$ had the Baire property and were nonmeagre,
it would be comeagre in a basic cylinder and hence comeagre in
every cylinder of the same length by bit flips. So it would be
comeagre in Cantor space. But coordinatewise complementation
is a homeomorphism taking $D_q$ to its complement, ruling out
both meagreness and comeagreness. Indeed, Cantor space is not
meagre in itself, since any sequence of dense open sets admits
nested nonempty closed cylinders, one in each set, with nonempty
intersection by compactness. Applying the obstruction to the
reduction by projection finishes the proof. $\blacksquare$

## Comparison with definable tests

Under [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md)
there is an [$\alpha_3$](../properties/alpha-3.md) space failing
$\alpha_2$ that passes [all point-reply and infinite-intersection
tests for analytic or coanalytic timing ideals](alpha-tests-size.md).

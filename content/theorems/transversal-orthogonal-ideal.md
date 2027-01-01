---
name: 'The Borel Fréchet ideals with Borel orthogonal'
kind: general
concerns:
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.Alpha.Transversal.Separation.fromFin_iff_borel
references:
  - source: guevara-uzcategui-2018-orthogonal
    locator: 'Introduction, p. 3, and §§2–3, pp. 4–6'
    note: 'The classification question and the conventions for direct sums and isomorphisms.'
  - source: uzcategui-aylwin-2019-ideals
    locator: '§9.2, pp. 20–21, Question 9.19'
    note: 'The question asks for an example outside $\mathcal B$. The equivalence rules one out.'
---
## Statement

For a family $\mathcal I$ of subsets of $D$, its *orthogonal* is
$$
 \mathcal I^\perp
 =\{B\subseteq D:A\cap B\text{ is finite for every }A\in\mathcal I\}.
$$
An *ideal* on $D$ contains all finite subsets of $D$ and is closed
under taking subsets and finite unions. The whole power set is
allowed. A *Fréchet ideal* is an ideal satisfying
$\mathcal I^{\perp\perp}=\mathcal I$.

Write $\mathrm{Fin}(D)$ for the ideal of finite subsets of $D$.
The *direct sum* of ideals $\mathcal I_i$ on disjoint sets $D_i$
is the ideal on $D=\bigcup_iD_i$ given, for $A\subseteq D$, by
$$
 A\in\bigoplus_i\mathcal I_i
 \quad\Longleftrightarrow\quad
 A\cap D_i\in\mathcal I_i\text{ for every }i.
$$
Relabelling an ideal by a bijection means taking the images of
all its members under that bijection.

Let $\mathcal B$ be the smallest class containing
$\mathrm{Fin}(\mathbb N)$ and closed under orthogonals, relabelling
and direct sums over nonempty countable index sets. This includes
nonempty finite sums. For restrictions to smaller sets it is useful to have
a second class $\mathcal G$. It starts with $\mathrm{Fin}(D)$ for
every countable $D$, including finite sets, and allows the same
operations and the empty sum.

Let $D$ be countably infinite and $\mathcal I\subseteq 2^D$.
Identify subsets of $D$ with their characteristic functions,
giving $2^D$ the product topology and its
[Borel sets](../glossary/g-delta-and-f-sigma-sets.md). Then
$$
 \mathcal I\in\mathcal B
 \quad\Longleftrightarrow\quad
 \mathcal I^{\perp\perp}=\mathcal I
 \ \text{and both }\mathcal I\text{ and }\mathcal I^\perp
 \text{ are Borel in }2^D.
$$

## Proof

*What the double orthogonal tests.* Every orthogonal is an ideal,
since meeting a fixed set in finitely many points is preserved
under taking subsets and finite unions. Also
$\mathcal I\subseteq\mathcal I^{\perp\perp}$ by symmetry of
intersection. Equality means that for every $A\notin\mathcal I$
there is a $B\in\mathcal I^\perp$ with $A\cap B$ infinite.
Taking $A\cap B$ in place of $B$ makes the witness a subset of $A$.
In particular the equality alone gives the ideal axioms.

*From the construction to the Borel tests.* Every family in
$\mathcal B$ belongs to $\mathcal G$. The
[closure operations preserve the Fréchet property](transversal-generated-separation.md).
Moreover the [joint complexity bound](transversal-orthogonal-bounds.md)
applied to the coordinate tests on $2^D$ makes both families
$F_{\sigma\delta}$, hence Borel.

*From the tests to the construction.* Both families are
[analytic](../glossary/analytic-and-projective-sets.md), since
$2^D$ is a copy of [Cantor space](../spaces/cantor-set/index.md).
The [classification of analytic pairs](transversal-orthogonal-analytic.md)
gives $\mathcal I\in\mathcal G$. Its key step is that a Fréchet
ideal which is analytic and lies outside $\mathcal G$ has
[complete coanalytic orthogonal](transversal-orthogonal-dichotomy.md).
Such an orthogonal [cannot be analytic](transversal-orthogonal-complete.md).

Since $D$ is infinite,
[removing finite summands](transversal-orthogonal-normalisation.md)
puts $\mathcal I$ in $\mathcal B$. In fact both $\mathcal I$ and
$\mathcal I^\perp$ can be built starting with
$\mathrm{Fin}(\mathbb N)$ and using only sums indexed by
$\mathbb N$, orthogonals and bijections. $\blacksquare$

## A first sum

On $\mathbb N^2$, the sum of one copy of $\mathrm{Fin}(\mathbb N)$
per row consists of the sets finite in each row. Its orthogonal
consists of the sets supported on finitely many rows, by the
[formula for the orthogonal of a sum](transversal-orthogonal-sums.md).
The first family is
[$F_{\sigma\delta}$-complete](alpha-finite-row-codes.md), so the
joint bound already reaches its full strength at this example.

Membership in $\mathcal B$ also admits a
[characterisation by Borel selectors](transversal-orthogonal-selectors.md)
that choose the infinite witnesses in the proof.

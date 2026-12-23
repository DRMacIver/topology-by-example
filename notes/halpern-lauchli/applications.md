# Applications of parametrised Halpern–Läuchli

The [finite-product theorem](README.md) supplies simultaneous decisions
on a grid. There are two different uses of the set of levels. We can
choose it positive for a given ideal, and we can insert extra indices
to prescribe exactly where a colour succeeds. The distinction is
important even for the [one-tree conclusion](../../content/theorems/selective-ultrafilter-levels.md).

## Where to start

**A direct application to a space in the project.** Let $X$ be the project's
MADPsiSpace, or any Mrówka space of an infinite maximal almost disjoint
family. Given Borel functions $f_n$ from a finite product of Cantor spaces
to a compact metric space, one can find a perfect rectangle $P$ and a set
$A$ of indices such that $f_n$ converges uniformly on $P$ along **all** of
$A$, and the isolated points indexed by $A$ have at least $\mathfrak a$
distinct subsequential limits in $X$. Here $\mathfrak a$ is the least
size of an infinite maximal almost disjoint family. The same argument
works with a separable metric target whenever each pointwise sequence is
relatively sequentially compact. See [the proof by triples](psi-hits.md)
and [the uniform convergence theorem](../../lean/TopologyByExample/Theorems/ParameterizedHL/UniformLevels.lean).

**A function-space consequence.** Suppose $f_n(x)=F_x(n)$ for continuous
maps $F_x:X\to K$, with $K$ separable metric and $x\mapsto F_x(n)$
Borel for each $n$. We can get pointwise
convergence for **all** parameters and uniform convergence on a perfect
rectangle on the same set of indices. All the $F_x$ are individually
constant on a common closed discrete set of at least $\mathfrak a$
added points. The [category argument](all-parameters.md) gives agreement
for any family with analytic codes on the isolated points. In $C_p(X)$
every such family is nowhere dense, even though the project's space has
a closed discrete family of continuum size whose codes form a Cantor set.
See [AnalyticPsi.lean](../../lean/TopologyByExample/Theorems/ParameterizedHL/AnalyticPsi.lean) and [CpMADPsi.lean](../../lean/TopologyByExample/Theorems/ParameterizedHL/CpMADPsi.lean).

**A way of using the original quantifiers.** The [prescription lemma](prescribed-hits.md)
lets us prescribe exactly which levels succeed on a large set by inserting
extra indices into the input. The same colour and perfect product work
for every prescription. This turns the infinitely many hits in the product
theorem into a set of hits that can be required to have topological
properties of its own.

## Control of the level set

Suppose $I$ is an ideal on $\omega$ containing all finite sets, and write
$I^+$ for its positive sets. Assume each decreasing sequence $R_n\in I^+$
has a positive diagonal, meaning some $A\in I^+$ with
$$
 A\subseteq R_0,\qquad x<y\text{ in }A\implies y\in R_{x+1}.
$$
Fix a positive reservoir $S$, a positive finite dimension $d$ and a nonempty
finite set of colours $D$. Given arbitrary
$g(k,t,\cdot):(2^k)^d\to D$ for $t\subseteq k$, there are
$A\subseteq S$ in $I^+$, nonempty perfect sets $P_j\subseteq2^\omega$ and
a single $e\in D$ such that for every infinite $B\subseteq A$,
$$
 \{k\in B:\ \forall u\in\prod_{j=1}^d(P_j\upharpoonright k),
               g(k,B\cap k,u)=e\}
 \quad\text{is infinite.}
$$

**Checked in [PositiveLevels.lean](../../lean/TopologyByExample/Theorems/ParameterizedHL/PositiveLevels.lean).** The key is to
choose the limit operation *before* the ranks are constructed. Fix a free
ultrafilter $U$ containing $S$ and avoiding $I$. On the product of the
level coordinate and the coordinates for predecessor ranks, extend the
product of $U$ with the filter of upper tails to an ultrafilter. Use the
simultaneous limit lemma of the product theorem with this ultrafilter.

At any state of the original fusion, the set of levels allowing a legal
step now lies in $U$. Indeed the common refinement can be found with its
level in any specified member of $U$. Fix one next state for each legal
choice. At bound $n$, only finitely many states are reachable using
increasing levels below $n$. Intersect their allowed sets of next levels
with $S$ to obtain $R_n\in U$. Any infinite diagonal through these sets is
a legal run. The same initial colour works for all such runs, although the
perfect sets may differ. A positive diagonal exists by hypothesis.

Two useful distinctions follow.

* If $g$ ignores the history then all but finitely many levels in $A$
  are successful. Otherwise take $B$ to be the infinite set of failures.
* With histories, the set of hits need not be positive. For instance let
  $I$ be dual to a selective ultrafilter, and colour by $|t|$ modulo two.
  Removing the first point of $A$ reverses the colours on the common tail.
  The two sets of hits of a fixed colour cannot both lie in the ultrafilter.

## Places to use it

**Compact traces.** For a sequence $x_n$ in a $k$-Menger space let $I$
consist of the indices whose images lie in a single compact set. The
project's compact-trace diagonal theorem has precisely the required
hypothesis. Whenever the range on $S$ is contained in no compact set, the
same can be required of $A$. No definability of the compact traces is
needed. See [TraceLevels.lean](../../lean/TopologyByExample/Theorems/ParameterizedHL/TraceLevels.lean). If the space is
Hausdorff and each point lies in a compact $G_\delta$ set, one can
arrange that $A$ meets **each** compact set in only finitely many
terms. This follows from [a compact escape lemma](compact-escape.md),
which also gives the project's compact bounds property and, for the
Markov game, hemicompactness.

**Selective ultrafilters.** A free ultrafilter $U$ is selective exactly
when the one-tree two-colour theorem always admits $A\in U$. For the
reverse direction, given $f:\omega\to\omega$, colour a history by whether
its first two points have equal $f$-values. Every pair of points of $A$
can start an infinite subset. The common colour therefore makes $f$
constant or injective on $A$. Both directions are in
[TraceLevels.lean](../../lean/TopologyByExample/Theorems/ParameterizedHL/TraceLevels.lean).

**Almost disjoint families.** The diagonal hypothesis holds for the ideal
generated by **any** almost disjoint family, by [MadLevels.lean](../../lean/TopologyByExample/Theorems/ParameterizedHL/MadLevels.lean).
For an infinite maximal family, positivity of $A$ says exactly that
the isolated points indexed by $A$ have no compact bound in the associated
Mrówka space. Using the prescription lemma, one input $B$ can be chosen
whose actual set of hits is positive. At least $\mathfrak a$ distinct
members then meet those hits infinitely. See [the common fibre note](psi-hits.md)
and [PsiHits.lean](../../lean/TopologyByExample/Theorems/ParameterizedHL/PsiHits.lean).

## Two further directions

* [Borel subsequences](borel-subsequences.md) gives an informal proof for
  Borel functions into a compact metric space with access to the
  **whole** infinite parameter. One can select
  indices using only the prefix seen so far and obtain uniform convergence
  over both the parameter and a perfect product. For values in $[0,1]$ the
  direction of monotonicity can be made the same everywhere. This is the
  direction that uses the full product strength even for one input tree.
  For a sequence independent of the infinite-set parameter, Section 5
  keeps **all** indices of a positive set. The uniform convergence part
  of that special case has a separate Lean proof.
* [Ideals and the catalogue](ideal-applications.md) explains the Lean
  proofs for TBE-OP-1320, TBE-OP-1764 and TBE-OP-2613, and the general CH
  representation of ideals as joins. The first answer concerns the
  stated Borel test. [TBE-OP-11739](../../lean/TopologyByExample/OpenProblems/IdealPreservation.lean)
  asks for genuine preservation. The two join counterexamples under CH
  use the same atomless factors. A perfect-set consequence of the product
  theorem supplies their non-splitting property.

## Guide to the proofs

* The [core proof](../../content/theorems/parametrised-halpern-lauchli.md)
  leads back through positive levels, the two ordinal labels, simultaneous
  decisions and the grid lemma.
* The [Baire version](../../content/theorems/halpern-lauchli-baire-levels.md)
  gives [homogeneity for triples](../../content/theorems/halpern-lauchli-baire-triples.md)
  and [uniform convergence](../../content/theorems/positive-uniform-convergence.md).
* The [Mrówka space application](../../content/theorems/psi-global-uniform.md)
  combines that proof with a category argument about analytic sets of codes.
  The [pointwise space](../../content/spaces/cp-mad-psi-space/index.md)
  uses the ordinary pointwise function space construction.
* The [compact escape argument](compact-escape.md) uses the diagonal step
  alone. It lets the [successful levels](../../content/theorems/halpern-lauchli-escaping-levels.md)
  escape every compact set.
* The main proofs live under
  [ParameterizedHL](../../lean/TopologyByExample/Theorems/ParameterizedHL)
  and [IdealForcing](../../lean/TopologyByExample/Theorems/IdealForcing).
  The [catalogue deductions](../../lean/TopologyByExample/OpenProblems/Resolved/IdealApplications.lean) apply the latter
  results to the original statements.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.

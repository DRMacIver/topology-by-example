# Paths in locally connected perfectly normal compacta

**Literature review, 18 December 2026.** The question guiding this review
is whether forcing axioms can recover the path conclusions of the
Hahn–Mazurkiewicz theorem for locally connected perfectly normal compact
Hausdorff spaces. The [companion note](locally-connected-separating-fibres.md)
gives the mathematical deductions prompted by the review, with proofs
and counterexamples. Those deductions are informal.

## What the literature changes

1. There is a direct precedent for the CH counterexample to path
   connectedness. [Gruenhage (1990)](https://doi.org/10.1016/0166-8641(90)90106-C)
   states it in the abstract. [Nyikos, *Classic Problems III*, §4](https://people.math.sc.edu/nyikos/ClassicIII.pdf#page=6)
   poses both the failure of arcwise connectedness and the absence of
   arcs as Related Problem F. These are good search terms for the
   Volume 1 questions.
2. The Suslin-tree argument works under a precise extra hypothesis.
   The relevant countability is that of disjoint nondegenerate
   **subcontinua**. Perfect normality only gives countability for
   disjoint open sets and discrete subspaces. This distinction explains
   why the ordered proof fails for the circle resolutions.
3. [Kunen](https://arxiv.org/pdf/0808.2795) answered the original
   MA question negatively. The stronger consistency question survives
   that answer. I found no proof that PFA gives metrizability, local path
   connectedness, path connectedness for continua, or even an arc in
   every nondegenerate continuum in the class. This is a search finding,
   with the scope and access limits recorded below.
4. Two promising approaches meet at the metric projections. The basis
   literature asks for small fibres or uncountable subspaces of special
   types. The continuum literature asks which fibres separate.
   The companion argument rules out **individual exceptional points**
   as local separators at suitably chosen stages. For the path question
   the remaining issue is separation by an uncountable closed family of
   exceptional points.

### Which question would an answer settle?

Use *continuum* for a connected compact Hausdorff space and *arc* for
a copy of $[0,1]$. In a Hausdorff space a path joining distinct points
contains an arc joining them. Some continuum theorists allow arbitrary
compact connected ordered spaces as arcs. I call these *ordered arcs*
below. A nowhere-separable Suslin continuum is itself an ordered arc
and contains no ordinary arc. The distinction matters for transferring
a theorem in either direction.

For compact Hausdorff spaces, perfect normality is equivalent to hereditary
Lindelöfness (HL). Every open set in a perfectly normal compactum is
a countable union of compact sets. Conversely an open subspace of an HL
compactum admits a countable cover by open sets whose closures lie in
it, so it is $F_\sigma$. In particular singletons are $G_\delta$, giving
first countability by compactness. Throughout, LC means locally connected,
LPC means locally path connected, and HS means hereditarily separable.
SH is the Suslin hypothesis. MA and PFA denote Martin's axiom and the
Proper Forcing Axiom. PFA implies both OCA in the sense of §4 and
$\mathsf{MA}_{\aleph_1}$. In particular it implies SH.

The counts are from the [informal grouping of Volume 1](compact-locally-connected-frontier.md).
Each line gives what one *common model of the stated conclusion* would
exclude. This is logical leverage, with no change to any classification.

| Conclusion for LC perfectly normal compact Hausdorff spaces | Groups excluded | Profiles |
| --- | --- | ---: |
| Each nondegenerate continuum contains an ordinary arc | A | 2 |
| Every continuum is path connected | A, B | 4 |
| Every space is LPC | A, B, C | 9 |
| Every space is metrizable | A, B, C, D | 11 |

A connected LPC space is path connected. The converse would not suffice
for the third line. A cone on a bad LC continuum illustrates why a global
path may leave the neighbourhood of interest. For the last line one can
restrict to continua, since components of an LC compactum form a finite
clopen partition.

## 1. Rudin's question and its successors

The [1982 *Topology Proceedings* problem section, K.6, p. 385](https://topology.nipissingu.ca/tp/reprints/v07/tp07210s.pdf#page=6)
records Nyikos's attribution to M. E. Rudin and explicitly assumes
$\mathsf{MA}+\neg\mathsf{CH}$. [Gruenhage's 1990 survey, §2, especially
Question 2.3](https://staff.fnwi.uva.nl/j.vanmill/papers/papers1990/opit.pdf#page=92)
asks for the consistency of metrizability. The difference between a
specific axiom and existence of some model is essential here.

The motivation came from manifolds. Local Euclidean structure supplies
local metrizability. Paracompactness then gives metrizability. Lane's
paracompactness theorem under MA plus failure of CH extended to perfectly
normal locally compact LC spaces. The local metrization step was still
needed in this larger class. [Nyikos, §4 and Appendix 2](https://people.math.sc.edu/nyikos/ClassicIII.pdf#page=14)
explains the role of one-point compactifications of connected open sets
and the differences among Euclidean manifolds and the generalized
manifolds of Alexandroff and Wilder. The possibility of a *compact*
counterexample survives all paracompactness conclusions.

[Gruenhage and Moore, *Perfect compacta and basis problems in topology*](https://doi.org/10.1016/B978-044452208-5/50016-8),
*Open Problems in Topology II*, ch. 16, pp. 151–158, frame the problem
in terms of Woodin's $(*)$ and forcing axioms. I use the **published**
question numbers. The [earlier draft](https://webhome.auburn.edu/~gruengf/preprints/basis1119.pdf)
has different numbering after Question 4 and a different formulation of
the splitting-tree question. The chapter gives a research programme.
In particular, its questions with $(*)$ do not assert consequences of PFA.

Nyikos gives two useful warnings about reductions. His Theorems 8.1 and
8.3 turn any counterexample to metrizability into one failing monotone
normality and one failing rim-metrizability, using a product with the
interval. These are equivalences **of existence statements**. Theorem 8.4
identifies the monotonically normal special case with the existence of
a Suslin continuum. The product trick also introduces many paths, so it
cannot be used indiscriminately to study A.

## 2. What the constructions actually deliver

| Construction | Hypothesis in the cited result | What it tells us |
| --- | --- | --- |
| Nowhere-separable compact Suslin interval | Failure of SH | Every nonconstant path would cover a separable nondegenerate interval. This is a witness to A. |
| Filippov resolution by spheres | A Luzin set suffices. Kunen uses a weakly Luzin set | The standard direction map leaves enough paths for D. The example can coexist with MA and failure of CH. |
| Gruenhage's second example | CH | A perfectly normal LC continuum fails arcwise connectedness. Nyikos also reports rim-metrizability. This gives B and hence C. |
| Hart–Kunen LC Aronszajn compacta | Diamond | The splitting tree can be special. Their countably many exceptions per stage allow paths by the companion argument. |
| Hart–Kunen LC S-space | Diamond | Killing every nontrivial convergent sequence kills every arc and also prevents perfect normality here. |
| Banakh–Fedorchuk–Nikiel–Tuncali HS Suslinian example | Failure of SH | Every nondegenerate subcontinuum fails local connectedness, including the whole example. |

### Splitting points while retaining paths

Filippov's 1969 paper is *Perfectly normal bicompacta*, Soviet Math.
Dokl. 10, 1503–1507. The construction used here is the version in
[Kunen, §2, Lemma 2.3 and Theorem 2.5](https://arxiv.org/pdf/0808.2795#page=2).
Replace points of $E\subset(0,1)^n$ by their spheres of directions, with
nearby points seen from the centre in their ordinary radial directions.
For $n\geq2$ the projection is irreducible and monotone. Irreducibility
means that no proper closed subset maps onto the whole base.

For uncountable $E$ the four equivalent conditions in Kunen's theorem
are weak Luzinness of $E$, HS, HL and countable spread of the resolution.
Weak Luzinness requires that the directions of differences from *any*
uncountable subset be dense in the sphere. It is weaker than meeting
every nowhere dense set countably. For instance every line still meets
$E$ countably, because a line gives at most two directions.

**Path deduction.** Along a straight segment there are only countably
many split centres. At every interior centre insert a pause and move on
its sphere from the incoming direction to the outgoing one. Give the
pauses positive summable lengths, using the cumulative sum added to the
original parameter. During a pause all other direction coordinates are
fixed. Each coordinate is continuous at its own pause by the two
one-sided limits and is continuous elsewhere by the projection. Endpoint
directions can be adjusted on the endpoint spheres. Balls about unsplit
points and narrow convex sectors about split points give local versions,
using a radial segment and a path inside the cap in the latter case.
This explains why the untwisted examples belong on the LPC side.

[Kunen, Theorems 1.1 and 3.3](https://arxiv.org/pdf/0808.2795#page=4)
preserves an entire class of ground-model open relations on a separable
metric space. A good relation has no uncountable independent set. If a
proposed ccc forcing would spoil goodness, an auxiliary forcing preserves
the relations while making the offending forcing cease to be ccc. With
the bookkeeping for MA this preserves enough directions to retain the
example with continuum $\aleph_2$. This is a consistency counterexample
to K.6. It gives no counterexample to the path conclusions above. In
particular, preserving those relations does not itself check obstructions
for every path introduced by forcing.

### Killing paths

The abstract of [Gruenhage, *Two nonmetric locally connected continua*,
Topology Appl. 35 (1990), 209–216](https://www.sciencedirect.com/science/article/pii/016686419090106C)
distinguishes two constructions. The ZFC example removes CH from a
result of Mardešić on excluding proper nondegenerate LC subcontinua.
The perfectly normal example uses CH. Combining the two conclusions
would give a much stronger result than the abstract states.
[Nyikos, pp. 6–8](https://people.math.sc.edu/nyikos/ClassicIII.pdf#page=7)
identifies the second as an answer to F(a) under CH alone. I could not
check the construction in the body of Gruenhage's paper. In particular,
I cannot identify it with our twist or attribute any assertion about the
individual path components to it.

Our [twisted disk and sphere](twisted-disk.md) have a different level
of detail available. The [Lean development](../lean/TopologyByExample/Spaces/TwistedDisk.lean)
uses CH to assign a fresh centre to each projected path and to impose
countably many earlier closed-set tests at that centre. Oscillation
inside shrinking time windows defeats even a parametrisation that pauses
at the centre. The path components over the sphere are circles and
singletons. The [pseudo-arc variant](twisted-pseudo-arc.md) would also
kill the paths inside each fibre. It remains an informal argument. I
found no source establishing that precise CH-only strengthening in my
search. Jensen's compatibility of CH with SH is recorded in
[Devlin and Johnsbråten, *The Souslin Problem*, ch. 11](https://link.springer.com/book/10.1007/BFb0065979).
Thus the step from failure of LPC to a Suslin tree already fails for B.

[Hart and Kunen, *One Dimensional Locally Connected S-spaces*, Theorem 1.1](https://arxiv.org/pdf/0710.1085)
use a transfinite system of Menger curves with diamond guessing. Their
HS continuum has no nontrivial convergent sequence. They also describe
van Mill's earlier CH construction using Hilbert cubes. These are instructive
inverse-limit constructions, but a nondegenerate first-countable continuum
has a nontrivial convergent sequence at every point. A viable diagonalisation
has to kill selected continuous maps while permitting such sequences.

## 3. Why the Suslin argument succeeds in one class

A Suslinian continuum has no uncountable disjoint family of nondegenerate
subcontinua. [Daniel, Nikiel, Treybig, Tuncali and Tymchatyn,
*On Suslinian Continua* (2005)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/7137F5E13BC77F84594B9B4819450E60/S000843950000148Xa.pdf/on-suslinian-continua.pdf)
prove perfect normality (Theorem 1) and give a base with metrizable
zero-dimensional boundaries (Theorem 3). For LC examples Theorems 7–8
bound the weight by $\aleph_1$ and give metrizability under SH.

Their proof is particularly close to the attempted argument. Use
monotone metric projections and order their nontrivial fibres by reverse
inclusion. Once repetitions are removed, a long chain violates hereditary
Lindelöfness. An uncountable antichain gives disjoint nondegenerate
subcontinua. **This second step uses Suslinianity.** The circle fibres
of a Filippov example are already an uncountable disjoint family of
nondegenerate continua in an HL space.

[Banakh, Fedorchuk, Nikiel and Tuncali, *The Suslinian number and other
cardinal invariants of continua*, Theorems 1–4, Corollary 5 and Theorem 6](https://arxiv.org/pdf/0903.0813)
remove the LC hypothesis for the SH conclusion. A weight estimate for
light maps is the tool for passing through the monotone–light
factorisation. In the other direction they use a Suslin tree and atomic
maps to build an HS example under failure of SH. The example shows why
one cannot silently substitute separability for LC.

The following questions are worth keeping separate.

* Daniel et al., Problems 2–3, and Banakh et al., Problem 3, ask about
  metrizability or hereditary separability in the separable LC case.
  [Daniel and Tuncali (2012), pp. 52–53](https://riunet.upv.es/server/api/core/bitstreams/d57643ff-9910-40df-ae9a-5959fde6d183/content#page=2)
  explain the reduction involving ordered images and why dropping LC
  changes the question.
* Daniel et al., Problem 5, asks for joining points by **ordered arcs**
  (TBE-OP-2066). The companion argument gives ordinary paths in the
  separable case. It leaves the nonseparable case untouched.
* Their Problem 6 asks about rim-finiteness versus containing a
  nondegenerate metrizable continuum. Compare [Daniel et al., *Concerning
  Continua That Contain No Metric Subcontinua*, journal abstract](https://www.math.uh.edu/~hjm/Vol30-3.html).
  Excluding metric subcontinua is stronger than excluding arcs. A
  pseudo-arc is itself a metric continuum containing no arc.

There is also an ordered route. As explained in [Nyikos, §4 and
Theorem 8.4](https://people.math.sc.edu/nyikos/ClassicIII.pdf#page=15),
monotone normality characterises images of ordered compacta among
compacta, and in the LC connected case one can use an ordered continuum.
Under SH the countable cellularity condition then gives metrizability.
[Farhat, *The basis problem for subspaces of monotonically normal compacta*,
Theorems 1–2](https://arxiv.org/pdf/1202.4018) obtains basis results
using this representation. His second theorem concerns subspaces of
**zero-dimensional** monotonically normal compacta. A map with connected
fibres is called monotone. That property of a map places no such
monotone-normality hypothesis on its domain.

## 4. Open colourings, split spaces and the tree left over

### The exact obstruction

[Kunen, §4, Theorem 4.1 in the arXiv version](https://arxiv.org/pdf/0808.2795#page=7)
starts with a continuous map of a compactum onto a compact metric space.
Over each of uncountably many centres suppose there are three disjoint
open patches meeting its fibre, each pair of projected patches meeting
only in that centre. SOCA yields an uncountable discrete subspace. The
double arrow shows why reducing three to two would be false. Both the
circle twist and the pseudo-arc construction have the forbidden three
patches. Altering the radial function or the local model at a single
centre cannot remove this feature.

For terminology compare [Ongay-Valverde, *Ken's colorful questions*, §1](https://arxiv.org/pdf/2111.00632).
SOCA gives an uncountable homogeneous set in one colour or the other.
The full open graph dichotomy used by the project gives an uncountable
open-colour clique or a **countable cover** by independent sets. Some
authors write OGA for the latter, reserving OCA for other formulations.
The distinction also matters in [Hart and Kunen, *Arcs in the Plane*,
Theorem 1.2 and §§3–4](https://arxiv.org/pdf/0906.2753). PFA gives a
$C^1$ arc meeting an uncountable subset of Euclidean space uncountably
often. Weak Luzin sets defeat this under MA alone. Their Lemma 3.6
simultaneously makes countably many partitions behave continuously on
a suitable Cantor set after thinning. This is a useful model for making
many local choices coherent. An arc through projected centres would
still need a continuous choice of lifts.

The project's [Lean theorem](../lean/TopologyByExample/Theorems/OpenColouringFibres.lean)
uses full OCA. Given triples of closed patches with disjoint closures
and interiors meeting the designated fibres, countably many of their
projected pairwise overlaps cover the centres. For a monotone projection
$p:X\to Y$, this gives

$$
\{y:|p^{-1}(y)|>1\}
  =\bigcup_{n<\omega}\big(p[A_n]\cap p[B_n]\big),
\qquad A_n\cap B_n=\varnothing .
$$

Each overlap is closed. The [proof and the MA refinement](compact-locally-connected-frontier.md)
explain why one can detect some pair in every nontrivial fibre and why,
under both axioms, every nonmetrizable closed part of a candidate would
itself contain uncountably many disjoint nonmetrizable compacta. The
latter is informal. It points away from a Suslinian counterexample.

### Beyond splitting one point at a time

[Koszmider, *On the problem of compact totally disconnected reflection
of nonmetrizability*, Definition 2.1 and Theorems 3.2, 4.5 and 4.7](https://arxiv.org/pdf/1509.05282)
is especially relevant. He allows a different punctured-base map and
compact metric replacement at each centre. In ZFC he obtains a
nonmetrizable compactum all of whose totally disconnected closed
subspaces are metrizable. Allowing a continuous image of a closed
subspace is a stronger test. Failure of this stronger test is consistent
with MA plus failure of CH. Under OCA every nonmetrizable split compactum
in his class passes the test. For fibres of size at least three he invokes
Kunen, while two-point fibres give a direct zero-dimensional projection.

Here is why the stronger test bears directly on Rudin's question. Given
a closed $F\subset X$ in our class, include a zero test for $F$ in a
monotone metric projection. Then $F$ is a union of whole fibres. A map
from $F$ onto a totally disconnected compactum is constant on those
fibres and factors continuously through the compact metric image of
$F$. Its target must be metrizable. Equivalently every closed $F$ has
only countably many clopens, by taking all clopen characteristic functions
at once. Compare [Plebanek, *Musing on Kunen's compact L-space*, Theorem
3.4](https://arxiv.org/pdf/2012.01849#page=8) for this same factorisation
in another inverse system, and Mardešić's closed zero-dimensional
$G_\delta$ result in Daniel et al., Corollary 2. Thus either a general
positive reflection theorem or just the HL case would suffice.

[Avilés, Martínez-Cervantes and Plebanek, Example 7.6 and Corollary 7.7](https://arxiv.org/pdf/2104.06065#page=20)
place Filippov examples among weakly Radon–Nikodým compacta. This
limits what can be gained from that representation alone. The consistency
qualification in Koszmider's Theorem 4.5 is important when reading the
corollary.

### Aronszajn compacta

[Hart and Kunen, *Aronszajn Compacta*, §3 and Theorem 5.8](https://arxiv.org/pdf/0806.4499)
organise the exceptional fibres into **countable levels** on a club of
stages of a weight-$\aleph_1$ embedding. Lemma 3.6 describes how
second-countable subspaces of an HL example sit in the singleton loci.
Under diamond they can choose a special or a Suslin associated tree
independently of choosing connected LC examples of dimension one or
infinite dimension. Thus one cannot infer the antichain condition on
the associated tree just from HS, HL and LC. Choosing a special tree
inside a diamond model also does not give a model of SH.

The construction in the LC cases uses Menger curves or
Hilbert cubes. In these stages no point locally separates. A path in a
connected open subset can be perturbed to miss the countable exceptional
set, fixing singleton endpoints. The [companion proof](locally-connected-separating-fibres.md)
removes the need to know the particular stage geometry, using
separability instead. This is an inference about their examples. Their
Theorem 5.8 makes no claim about paths.

A tempting shortcut is blocked by a distinction in [Dow, Hart, van Mill
and Vermeer, *Closed copies of N in R to the power omega-one*, §4,
Proposition 4.2](https://arxiv.org/pdf/2307.07223#page=8).
Their MA argument rules out an $\omega_1$-cover of an uncountable HL
compactum by **closed** $G_\delta$ sets without a countable subcover.
The increasing Polish singleton loci need only be $G_\delta$. The
[Hausdorff-gap example](compact-locally-connected-frontier.md#consequences-for-a-candidate)
gives such a cover of the interval by zero-dimensional Polish subspaces
in ZFC.

## 5. Fremlin, the basis problem and the results since the surveys

A common aim is to find a map from every perfect compactum to a
metrizable space with fibres of cardinality at most two. Here *perfect*
means every closed set is $G_\delta$. Even a map with totally disconnected
fibres would settle the LC case. Refine it to a monotone metrizable
quotient by including its coordinates. The refined fibres are connected
subsets of totally disconnected sets, hence singletons. This gives an
embedding by compactness.

[Gruenhage, §2](https://staff.fnwi.uva.nl/j.vanmill/papers/papers1990/opit.pdf#page=91)
and [Gruenhage–Moore, ch. 16](https://doi.org/10.1016/B978-044452208-5/50016-8)
describe how the double arrow led to this formulation. The stronger
proposal that one fixed product of the double arrow and the interval
continuously map onto every perfect compactum was defeated by Watson
and Weiss. The two-to-one question survived. The 1990 survey attributes
to Fremlin a PFA result giving fibres of size at most two over a comeagre
set. The 2007 chapter states it under Martin's Maximum and cites
Fremlin's unpublished notes on that axiom. These statements are compatible.
I did not verify Fremlin's original proofs. For our LC case, the comeagre
singleton conclusion follows directly from OCA and separability by fixing
a countable dense set and using (2) of the companion note. Even a single
nowhere dense exceptional set can block all paths between prescribed
endpoints.

The three-element basis problem asks whether each uncountable first
countable regular space must contain one of three types, discrete,
ordinary real, or Sorgenfrey, with a fixed uncountable representative of
each type in the strongest formulation. The following two observations
explain the connection. The results are reported by Gruenhage and Moore.
Here are proofs adapted to the projections being used in this project.

1. For a nonmetrizable $X$ of weight $\aleph_1$ with the separating
   sequence of projections, choose $x_\alpha$ in a nontrivial fibre at
   stage $\alpha$. The resulting set is uncountable and every
   second-countable subspace of it is countable. Indeed if $S\subset X$
   is second countable, extend a countable relative base to open sets
   in $X$. Those sets and $\overline S$ are saturated at a common stage,
   by perfect normality, compactness and the countable coordinate
   dependence of each real function. Every fibre through $S$ lies in
   $\overline S$ and is a singleton. To see this, take a neighbourhood
   of a point of $S$ whose closure misses a proposed second point.
   A relative basic neighbourhood inside it comes from a saturated open
   set. The second point in $\overline S$ would lie in the closure of
   that relative basic neighbourhood. This also proves countability of
   the chosen indices for each such $S$, even for a singleton.
2. An uncountable Sorgenfrey subspace $S=\{s_t:t\in T\}$ in $X$ is
   impossible. Choose a monotone metric projection saturating
   $\overline S$ and ambient open sets inducing on $S$ the usual rational
   intervals in $T\subset\mathbb R$. The map $t\mapsto p(s_t)$ is
   continuous from the right. As a map on $T$ with its usual topology
   it has only countably many discontinuities. Indeed for each target
   basic open set its inverse differs from its relative ordinary interior
   by at most countably many left endpoints, witnessed by disjoint
   right intervals. Choose a usual continuity point $t$ approached from
   the left in $T$. The fibre over $p(s_t)$ includes a cluster point
   from the left, distinct from $s_t$ by regularity and the Sorgenfrey
   topology. Yet $s_t$ is isolated in that fibre. Take an ambient
   neighbourhood meeting $S$ only at parameters $\ge t$. Every fibre
   point there lies in the closure of these points restricted to
   arbitrarily small usual intervals about $t$, by saturation and
   density in $\overline S$. Those right-hand tails converge to $s_t$.
   This contradicts connectedness of the fibre.

Thus even a basis result restricted to the subspaces constructed in
item 1 would suffice under PFA. The distinction between a whole
compactum and its arbitrary uncountable subspaces is crucial.

### What the more recent basis results give

* Todorčević's theorem for Rosenthal compacta of countable spread gives
  a map of degree at most two to a metric space and a split interval
  inside a nonmetrizable example. See [his SETTOP slides, pp. 25–26](https://sites.dmi.uns.ac.rs/settop/2022/slides/SETTOP_slides_Todorcevic.pdf#page=25)
  and [Gruenhage–Moore's account](https://pi.math.cornell.edu/~justin/Ftp/basisprob.pdf#page=5).
  This proves the desired metrization for this subclass in ZFC.
  Representing a candidate by Baire-one functions on a Polish parameter
  space would already be a major step.
* [Peng and Todorčević, *Analysis of a topological basis problem*
  (2022)](https://doi.org/10.1007/s10474-022-01253-y) study inner and
  outer topologies under PFA. For the specific results here I used
  [Todorčević's account of the joint work, pp. 50–69](https://sites.dmi.uns.ac.rs/settop/2022/slides/SETTOP_slides_Todorcevic.pdf#page=50).
  For a countable family $\mathcal C$ of subsets of a space, the inner
  topology has neighbourhoods at $x\in O$ consisting of $x$ together
  with all members of $\mathcal C$ contained in $O$. In a regular space
  admitting such an HL inner topology they get a countable network or
  an uncountable Sorgenfrey subspace. For first-countable regular spaces
  failing both uncountable real and Sorgenfrey alternatives, every
  countably generated inner topology is $\sigma$-discrete. In particular
  any attempt to use countably many projected patches on the subspace
  in item 1 must confront this conclusion.
* For HL perfect preimages of metric spaces their slides give, under
  PFA, a map of degree at most two into a cube of weight $\aleph_1$.
  Any HL compactum meets the premise by mapping to a point. In the LC
  case refine the resulting coordinates to a monotone quotient of
  weight at most $\aleph_1$, using the component tests on all basic
  cylinders and iterating countably often. Its fibres are singletons.
  Thus this already gives Nyikos's weight bound, Related Problem E,
  under PFA. The [companion proof](locally-connected-separating-fibres.md)
  needs only OCA. A cube of weight $\aleph_1$ still permits an
  uncountable sequence of genuine refinements.
* [Peng and Wu, *Topological basis problem under determinacy*
  (2025)](https://doi.org/10.1112/jlms.70360) obtain finite bases under
  hypotheses including determinacy, in a framework without full choice.
  The abstract addresses regular topologies on the reals and related
  classes. Transferring the conclusion to a ZFC model with PFA would
  require a separate argument.

### Related questions in the local catalogue

These are directions of implication within a model. Consistency of
two individual assertions does not establish their joint consistency.

| Project entry | Connection |
| --- | --- |
| TBE-OP-1018, 0399, 1781 | The original MA implication, the consistency of metrizability, and the search for a ZFC example. Kunen addresses the first. |
| TBE-OP-0039, 3763, 0783 | Fremlin's degree-two conclusion, the metric-fibre weakening and the step from metric fibres to degree two. A circle or a pseudo-arc is metrizable and can still be a whole connected fibre. |
| TBE-OP-0065, 1332 | A basis theorem, or an uncountable Sorgenfrey subspace in every nonmetric perfect compactum, would obstruct our candidates. |
| TBE-OP-4520, 1779 | Uncountably many clopens in a closed subspace, or a nonmetric totally disconnected compact image of one, would contradict the factorisation in §4. See also Koszmider's Lemma 4.1. |
| TBE-OP-1346, 1347, 2638 | A thin splitting tree, functionally countable subspaces of countably tight compacta and hereditary functional countability belong to a common strategy. Countable exceptional levels force the chosen set in item 1 to have countable images at each stage. |
| TBE-OP-0207, 0210 | The product and convex compactum problems share the basis programme. The convex case already has paths by straight interpolation. Its difficulty is metrizability. |
| TBE-OP-2066 | Ordered arcs in Suslinian LC continua. Ordinary paths in the separable case suffice for this subcase. |

For the functional-countability connection, on a subspace $T$ of the
chosen set each continuous real function is determined by countably
many relative opens, hence by a countable stage. If exceptional levels
are countable, the projection of $T$ to that stage is countable, since
all but countably many chosen points lie over exceptional points there.
This works for every $T$. It explains precisely what is lost when
only an $F_\sigma$ bound on the levels is available.

## 6. What to take from path lifting and category arguments

**Exact lifting.** The classical Whyburn theorem discussed by
[Charatonik and Prajs, *On lifting properties for confluent mappings*](https://www.jstor.org/stable/4097964)
lifts dendrites homeomorphically through light open maps in the compact
metric setting, with a prescribed point. Light means totally disconnected
fibres. The monotone projections used here can have large connected
fibres and need not be open. An interval in the target need not lift
as parametrised. Even collapsing a cross-section of a square gives
a counterexample in the [companion note, §4](locally-connected-separating-fibres.md).

**Avoidance.** A closed $Z_1$-set is one that paths can be perturbed
slightly to miss. [Banakh, Cauty and Karassev, *On homotopical and
homological Zₙ-sets*, Theorem 3.2(6)](https://arxiv.org/pdf/1002.2802#page=7)
prove a useful sufficient homological condition by subdividing the
interval and joining nearby vertices. Our Peano stages need only the
elementary version with endpoints fixed. A closed nowhere dense subset
disjoint from the endpoints is avoidable by arbitrarily small
perturbations precisely when it never disconnects a connected open
subset. The argument works inside an open subspace, so it bears directly
on LPC. [Hart and Kunen, *One Dimensional Locally Connected S-spaces*,
Theorems 2.1–2.3](https://arxiv.org/pdf/0710.1085#page=3) use the same
local separation notion and quote Kline's countable closed-union
theorem. Baire category in the fixed-endpoint path space works even
when the union is only $F_\sigma$.

**Compatibility through limits.** Arbitrarily good path approximations
exist between any two metric stages. A compatible choice along
$\omega_1$ requires a further argument. For the basic set-theoretic
warning see [Bergman, *Some empty inverse limits*, Theorem 2](https://math.berkeley.edu/~gbergman/papers/unpub/emptylim.pdf#page=3).
It gives surjective maps with empty inverse limit even with countable
nonempty levels. Those sets lack the full structure of our path spaces.
The useful additional condition in the companion note is category
preservation in the sense of [Melleray, Definition 2.7](https://math.univ-lyon1.fr/~melleray/GenericExtensions.pdf#page=4).
A collapsed slit in a square shows why one cannot simply assume it.

## 7. Research priorities after the review

**First, test the path argument on closed separating sets.** Choose
two endpoints in a connected open $U$ of a hypothetical counterexample.
Under OCA and $\mathsf{MA}_{\aleph_1}$, a countable dense set, the endpoints
and $U$ can all be fixed before beginning. The [companion argument](locally-connected-separating-fibres.md)
then gives arbitrarily fine stages with the following properties.

* The exceptional points form a meagre $F_\sigma$ set. None is a local
  cut point.
* If the endpoints cannot be joined upstairs, there is a compact nowhere
  dense locally separating overlap in the metric image. It contains
  uncountably many exceptional points over which the same two disjoint
  patches occur.
* This persists after recording coordinates that separate any previously
  selected countable family of patch pairs. The overlap of each recorded
  pair disappears in the finer image, so a later obstruction must use
  other patches.

This replaces the search for isolated bad centres by a question about
a compact family of bad fibres. It would suffice to show that at some
such projection, over **each** exceptional point one can choose three
disjoint closed neighbourhoods of three fibre points with all three
pairwise overlaps non-locally-separating in the target open set. OCA
selects countably many of those overlaps, and one Baire argument gives
the path. In fact the end of §3 of the companion note gives a stronger
test. Failure requires uncountably many fibres, each containing an
infinite set of points for which **every pair** forces a separating
overlap however small we choose the two closed neighbourhoods. The map
$(r,s,t)\mapsto(r,s,|r|t)$ on a box produces this at a single stage,
even though adjoining $t$ removes it entirely. I would first try to
rule out its recurrence at every sufficiently refined stage.

**Second, study the forcing on projected paths.** The companion note
gives a precise sufficient condition for the chain condition using
stationarily many stages where every later path projection preserves
category. It proves that MA then supplies the path. This reduces the
earlier suggestion of forcing finite chains to a test one can try to
prove or break. A generic path can lose all its lifts across one
collapsed slit. The question is whether the same obstruction can occur
at club many stages of a perfectly normal LC inverse limit. If that test
fails, properness of a more selective forcing remains a separate issue.

**Third, pursue the basis problem on a specific subspace.** For all
eleven profiles, take the exceptional representatives of §5. Proving
that one countable family of subsets yields an inner topology which is
not $\sigma$-discrete there would contradict the Peng–Todorčević
alternative under PFA. This gives a precise target with a larger payoff
and fewer apparent tools. If the aim is a ZFC construction instead, it
must escape both the split-space obstruction and the reflection and
basis tests. Independent twists over a fixed metric base do not have
that flexibility.

### Scope and source checks

I searched the project literature index and problem catalogue, journal
and author sites, and arXiv including full-text searches. I followed
citations on perfect compacta, the basis problem, tree projections,
Suslinian continua, split compacta, lifting and local separation. Searches
included both spellings of Suslin, HL, perfect compactum, arcwise and
path connectedness, rim properties, and the names of the constructions.
This is a targeted review of the path and metrization problem. It is not
a systematic census of every paper on forcing axioms or continuum theory.

The theorem numbers above refer to the linked versions. In particular
Kunen's arXiv Theorem 4.1 appears as 4.3 in later citations. I used
Kunen's account of Filippov, the surveys for Fremlin and the manifold
history, the authors' slides for the detailed Peng–Todorčević results,
and the abstract and Nyikos for Gruenhage's 1990 examples. Another older
lead, [Burke and Davis (1981)](https://www.jstor.org/stable/2044177),
is cited by Gruenhage in his discussion of CH examples. I did not
verify its construction or find a path claim to use from it. The
absence of a located solution establishes neither openness nor priority.

This note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.

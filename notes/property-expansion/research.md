# Additional properties and cardinal functions

The starting checkout `bc1c08a36` had 313 properties. All 251 identifiers
from the pinned π-Base snapshot occurred in those records. The search
therefore started with hypotheses in the literature questions, with
notions already used inside proofs and with conditions that make a
construction preserve a property. A shared name alone cannot establish
that two definitions agree.

The [81 additions](properties.md) bring the total to 394 at
`f5b1a893e`. The 273 properties counted in the bounds are unchanged.
All 394 are available to deduction before projection. A theorem about an
uncounted property can therefore rule out an old assignment, and a space
studied for a new property can witness an old assignment.

Against `f5e71b497`, the catalogue gains 24 individual spaces,
six constructions and 2,212 theorems. These include 983 transfer
theorems, 653 implications and 576 other results. See the
[pair and triple calculations](coverage.md) for the coverage of
the enlarged vocabulary. The [proof index](modules.md) links to all
614 Lean modules added or changed.

## Where to start

* [Sixteen deductions on the earlier properties](examples.md) give
  concrete ways in which the extra properties [tighten the upper bound](coverage.md#effect-on-the-273-counted-properties).
* [Density and resolvability](parcels/density.md) lead to examples of
  submaximal and irresolvable spaces. The
  [homology calculation](../../content/theorems/submaximal-homology.md)
  uses finite subspaces to test torsion and higher homology.
* [Cover selection](parcels/selection.md), [compact images](parcels/compact-images.md)
  and [two kinds of compactness tests](parcels/compact-tests.md) relate
  real-valued functions, compact subsets and refinements of covers.
* [Weak compactness properties](parcels/compactness.md),
  [star selections](parcels/stars.md), [intersections of closures](parcels/closure-intersections.md)
  and [incidence spaces](parcels/incidence.md) give examples distinguishing
  the various requirements on closures of open sets.
* [Local countability](parcels/local.md) and [neighbourhood tests](parcels/neighbourhood-tests.md)
  connect the multiplicity of bases with cardinal bounds.
* The [rational product test](../../content/theorems/strong-frechet-iff-rational-product.md)
  gives strong Fréchet–Urysohn selection on
  [Moore's L-space](../../content/spaces/moore-zfc-l-space/strongly-frechet-urysohn.md).
  In the opposite direction, a nonsequential product rules it out for
  [the collapsed Bernstein set](../../content/spaces/collapsed-bernstein-set/strongly-frechet-urysohn.md).
  The [space of countable subsets of ω₁](../../content/spaces/countable-subsets-omega-one/p-space.md)
  is an uncountable P-space and fails countable compactness.
* [Covers of families](parcels/cover-degrees.md), [covering numbers](parcels/cardinals.md),
  [modified covers](parcels/modified-covers.md), [families of opens](parcels/open-families.md)
  and [diagonal arguments](parcels/diagonals.md) give the background to the
  cardinal functions. Each note links to the proofs and their hypotheses.
* [Cardinal bounds on the space profiles](parcels/cardinal-bridge.md)
  include the unfloored values for the triangle incidence space and the
  exact weight of the Cantor cube refined along its Σ-product.
* The [countable chain classification](../countable-chains/README.md)
  identifies the single property that can still split a profile. The
  [34-cube calculation](../full-cubes/maximality.md#additional-coordinates)
  rules out 75 of the 82 additional coordinates for each of the 72 cubes.

## Constructions

The [transfer table](properties.md#transfers) indexes the constructions
and map rules by property. Every addition occurs in rules for at least
two constructions. The table links to an example for each property.

Some questions compare two constructions. For nonempty $X$ and $Y$, the
product $X\times Y$ has each of the following properties exactly when
the sum $X\sqcup Y$ has it. The query engine uses both directions.

* [The Gerlits–Nagy γ property](../../content/theorems/gamma-space-product-iff-sum.md)
* [The Gerlits–Nagy δ property](../../content/theorems/delta-space-product-iff-sum.md)
* [The Hurewicz property in all finite powers](../../content/theorems/omega-hurewicz-product-iff-sum.md)
* [Powerful Lindelöfness](../../content/theorems/powerfully-lindelof-product-iff-sum.md)

The links in the second column give one transfer theorem for each
additional construction. The direction matters when recovering
information about the original space $X$.

| Construction on $X$ | Sample transfer |
| --- | --- |
| [Cocountable refinement](../../content/operators/cocountable-refinement.md) | [Lindelöfness is unchanged.](../../content/theorems/cocountable-refinement-lindelof.md) |
| [Discrete tail extension](../../content/operators/discrete-tail-extension.md) | [Local Lindelöfness of the extension implies local countability of $X$.](../../content/theorems/discrete-tail-extension-locally-lindelof.md) |
| [$G_\delta$ modification](../../content/operators/gdelta-modification.md) | [The modified space is a P-space.](../../content/theorems/gdelta-modification-p-space.md) |
| [Refined Stone–Čech product](../../content/operators/h-closed-envelope.md) | [If $X$ is Tychonoff and the product has countable type, then so does $X$.](../../content/theorems/h-closed-envelope-countable-type.md) |
| [Nowhere dense refinement](../../content/operators/nowhere-dense-refinement.md) | [Almost Lindelöfness is unchanged.](../../content/theorems/nowhere-dense-refinement-almost-lindelof.md) |
| [One-point Lindelöf extension](../../content/operators/one-point-lindelof-extension.md) | [First countability passes to $X$ and passes to the extension when $X$ is countable.](../../content/theorems/one-point-lindelof-extension-first-countable.md) |

## Queries

The query language now recognises 33 cardinal functions. It uses the actual
cardinality of the space and takes the maximum with $\aleph_0$ for every
other function. The finite classification in Volume 4 still uses the
original fifteen functions without this lower bound. The eighteen
additions appear below. The
[definitions and domain requirements](../../src/topology_by_example/cardinals.py)
also specify which properties express countability.

| Subject | Additional symbols |
| --- | --- |
| Separation | $\psi_c$, $\Delta$, $r\Delta$, $iw$ |
| Covering | $wL$, $aL$, $aHL$, $L_\delta$, $\omega L$, $kL$ |
| Compact subsets and networks | $\mathrm{covK}$, $\mathrm{cofK}$, $knw$ |
| Stars | $we$, $stL$ |
| Families of open sets | $o$, $ro$, $\mathrm{clop}$ |

Closed pseudocharacter uses the Hausdorff assumption. The diagonal degree
uses $T_1$, the regular diagonal degree uses the Urysohn condition and
i-weight uses functional Hausdorffness. The engine checks the domains
when it applies a bound to a space or to a factor of a construction.

Try these in Find & query. The [regression tests](../../tests/test_query_engine.py)
cover all six examples.

```text
forall(x, compact(x) & t2(x) -> w(x) = delta(x) & iw(x) = w(x))
forall(x, sigma-closed-discrete(x) -> e(x) = max(aleph0, |x|))
forall(x, L(gdelta-modification(x)) = Ldelta(x))
forall(x, y, p-space(x) & lindelof(y) -> L(x * y) <= L(x))
forall(x, submaximal(x) -> torsion-free-homology(x))
forall(x, y, ~empty(x) & ~empty(y) & gamma-space(x * y) -> gamma-space(x + y))
```

The notation distinguishes the [Gerlits–Nagy δ property](../../content/properties/delta-space.md)
from the [Δ-space condition](../../content/properties/delta-set-space.md).
Use `delta-space` and `delta-set-space` respectively in ASCII.

## Catalogue questions

* [Finite orientations](parcels/orientations.md) give an almost hereditarily
  Lindelöf Hausdorff space with closed pseudocharacter greater than the
  continuum. This [refutes TBE-OP-2548](../../lean/TopologyByExample/OpenProblems/Resolved/OrientationPseudocharacter.lean).
* A [refinement of the rationals](../../content/spaces/irresolvable-rationals/index.md)
  [refutes TBE-OP-2993](../../lean/TopologyByExample/OpenProblems/Resolved/SmallExtent.lean).
  Its dispersion character equals its extent. The published question
  requires a strict inequality. [TBE-OP-11743](../../lean/TopologyByExample/OpenProblems/StrictExtent.lean)
  records that formulation and the published positive answer. Formalising
  the published theorem remains a separate task.
* The [equivalence of TBE-OP-0993 and TBE-OP-0716](../../lean/TopologyByExample/OpenProblems/Resolved/MetricQSpaces.lean)
  identifies orderability and covering dimension at most zero for metrizable
  spaces in which every subset is a $G_\delta$. The common question remains
  open in the catalogue under TBE-OP-0716.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.

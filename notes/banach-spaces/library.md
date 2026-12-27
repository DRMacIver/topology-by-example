# Finding and applying the Banach space results

Start in [Theorems/Banach](../../lean/TopologyByExample/Theorems/Banach/).
An entry such as `General.Powers` below means the import
`TopologyByExample.Theorems.Banach.General.Powers`. The main namespace
is `TopologyByExample.Banach`. Function spaces on compacta use the
parallel [BanachCK](../../lean/TopologyByExample/Theorems/BanachCK/)
directory and namespace. Import the module for the needed conclusion
directly. None of these imports require the problem catalogue.

## Choosing a homeomorphism

The spaces are real. The Fréchet statements take a locally convex
topological vector space with `IsCompletelyMetrizableSpace`. The Banach
statements take `NormedAddCommGroup`, `NormedSpace ℝ` and `CompleteSpace`.
To compare different type universes use the lifted cardinal versions.
`Cardinals.density`, `Cardinals.weight` and `Cardinals.card` have a floor
of ℵ₀. In particular `card I` means max(ℵ₀, |I|).

| Import | Entry point | What it decides or constructs |
| --- | --- | --- |
| `Classification` | `homeomorph_of_density_eq`, `homeomorph_iff_density_eq` | For two infinite-dimensional Banach spaces, equal densities are necessary and sufficient. |
| `Classification` | `homogeneous_of_density_eq` | The homeomorphism can preserve norms and commute with all nonnegative scalars. |
| `Classification`, `Lift` | `banach_homeomorph_iff`, `banach_homeomorph_iff_lift` | Finite-dimensional spaces must both be finite-dimensional and have equal dimension. Includes the zero space. |
| `General.Classification` | `frechet_classification`, `frechet_homeomorph_iff_lift` | The same alternative for Fréchet spaces, of any density. |
| `General.Hilbert` | `frechet_homeomorph_hilbert`, `homogeneous_hilbert_model` | The model for an infinite-dimensional space of density κ is real ℓ² indexed by κ. |
| `AndersonKadec`, `FrechetSpace` | `homeomorph_realPower`, `frechet_homeomorph_realPower` | For a separable infinite-dimensional space, use the product of countably many lines. |
| `General.SquarePair` | `banach_closedBall_pair` | The closed ball of positive radius and its sphere correspond to E × E and E × {0}. |
| `Compression` | `between_interior_closure_homeomorph_realPower` | In the separable infinite-dimensional case, any Gδ between a convex body's interior and closure has the ambient homeomorphism type. |
| `CompactConvex`, `WeakCube`, `WeakHilbert` | `compactConvex_homeomorph_hilbertCube`, `WeakHilbert.ball_homeomorph_hilbertCube` | Keller's theorem and its applications to weak and weak-star compact convex sets. The weak Hilbert example uses `TopologyByExample.WeakHilbert`. |

The existence statements return `Nonempty (X ≃ₜ Y)`. Use the forward
implication of a classification to extract an invariant from a given
homeomorphism, or its reverse implication and `obtain ⟨e⟩` to use the
map. Norm preservation alone gives no assertion about distances between
two arbitrary inputs.

## Products, powers and maps

Here powers carry the **product topology**. A normed sum or a space
of bounded families has its own topology. For example, an
infinite-dimensional Banach space E is homeomorphic to its square,
cube, and countably infinite product. A positive finite power of a
finite-dimensional E has dimension the exponent times the dimension
of E. The empty product and any power of a zero space are singletons.

* `Products`, `BanachPowers` and `General.Products` give
  `banach_homeomorph_prod_iff`, `banach_homeomorph_power`,
  `frechet_homeomorph_power` and `frechet_near_fst_iff`. For E
  infinite-dimensional, E × F is homeomorphic to E exactly when
  d(F) ≤ d(E). This also characterises when the projection can be
  approximated by homeomorphisms with any prescribed open
  neighbourhood of the diagonal as error.
* `Power.Classification` and `General.Powers` give `banach_powers_iff`
  and `frechet_powers_iff`. For two infinite-dimensional products
  Eᴵ and Fᴶ one needs both d(E) = d(F) and
  max(ℵ₀, |I|) = max(ℵ₀, |J|). For infinite index sets and nonzero
  factors use `frechet_infinite_powers_iff` directly. The cardinal of
  the index set and the density of a single factor are separate tests.
* `General.PowerMaps` handles products of nonzero, possibly different
  Fréchet spaces Xᵢ mapping into an infinite-dimensional power Yᴶ.
  With κ = max(ℵ₀, |J|), all three tests below require |I| ≤ κ.
  `frechet_retractsFrom_power_iff` and
  `frechet_power_absorbs_pi_iff` require d(Xᵢ) ≤ d(Y) for every i.
  For an ordinary embedding, `frechet_embeds_pi_power_iff` requires
  only d(Xᵢ) ≤ max(κ, d(Y)). These conditions are sufficient too.
* `General.ProductModel` gives `homeomorph_pi_lp` for a countable
  sequence of infinite-dimensional Banach spaces with possibly
  different densities. The product is homeomorphic to their ℓᵖ sum
  for 1 ≤ p < ∞. `General.LevelProduct` and `General.Model` implement
  the passage from a Fréchet space to Banach completions and back.
* `General.DenseMap` gives `banach_near_of_denseRange` for dense
  continuous linear maps between infinite-dimensional Banach spaces
  of equal density. `Frechet.DenseMap` specialises to separable spaces.
* `General.Universal` gives `frechet_closed_embedding_iff` and
  `frechet_closed_approximation`. An infinite-dimensional Fréchet
  target admits a closed embedding of precisely the completely
  metrizable spaces of no larger density. Such embeddings approximate
  any prescribed continuous map.
* `General.Extension` gives `exists_frechet_extension` for maps and
  `frechet_extending_of_density` for homeomorphisms of compact sets
  in infinite-dimensional ambient spaces of the same density.
  `General.SmallExtension` gives `frechet_extending_of_lt` for
  arbitrary closed sets of strictly smaller density. The latter uses
  the quotient calculation and relative square in `General.SmallSpan`.
  `BartleGraves` and `SubspaceExtension` give continuous homogeneous
  sections and a norm-preserving way to split off a closed submodule.

## Sequence spaces and duality

* Use `Sequence.Mazur` for a radial change of exponent,
  `Sequence.C0` for `lpC0` and the induced ball, sphere, direction
  and support maps, and `Sequence.Cubes` for `lpComm`, `lpCube`
  and `lpSquare`. The coordinate maps work for arbitrary index sets
  and finite exponents in the Banach range.
* `Sequence.VariableDensity` computes the density of sums with
  varying coefficients. `Sequence.Supremum` computes the density of
  bounded families indexed by infinite I with fixed nonzero coefficient
  E as d(E) raised to |I|. `Sequence.Classification` and
  `Sequence.Models` compare the scalar spaces, including ℓ∞.
* `Sequence.SchurSum` proves the Schur property for ℓ¹ sums of Schur
  spaces. `Reflexivity.LpDual` and `Reflexivity.Lp` handle duality
  and reflexivity for 1 < p < ∞. `Reflexivity.UniformConvex` gives
  the uniform convexity criterion.
* In `Reflexivity.Smulian` the weak compactness and nested intersection
  tests are equivalent to surjectivity onto the bidual. For sequences
  use `Reflexivity.EberleinSmulian`. For weakly compact operators use
  `Reflexivity.DFJPFactor`. For weakly compactly generated spaces see
  `Reflexivity.Markushevich` and `SeparableQuotient`.

## Continuous functions

Use imports under `TopologyByExample.Theorems.BanachCK`. The spaces of
functions in this section have the supremum norm.

* `GeneralClassification` gives `continuousMap_real_homeomorph_iff`.
  For compact Hausdorff domains K and L the scalar spaces are homeomorphic
  for equal finite cardinalities, or for two infinite domains of equal
  weight. For scattered compacta use `homeomorph_iff_of_scattered`,
  which reduces the test to a bijection of the domains.
  `VectorClassification` handles nonempty domains and nonzero Banach
  coefficients. Its infinite-dimensional test compares max(w(K), d(E)).
* `LocalDensity`, `LocalClassification`, `OnePoint` and
  `BoundedClassification` give the corresponding tools for functions
  vanishing at infinity, one-point compactification and bounded real
  functions via Stone–Čech compactification.
* `BanachStone` classifies surjective linear isometries and
  `BanachMazur` treats universality for isometric linear embeddings.
  `VectorDual` identifies the dual for scattered K with the ℓ¹ sum
  of the coefficient duals. `Asplund` gives the scatteredness and
  coefficient criterion. `Quotient` supplies a quotient onto c₀ or
  ℓ² for infinite domains and nonzero coefficients.
* `LipschitzRank` gives bi-Lipschitz equivalences in finite
  Cantor–Bendixson rank. For linear comparisons check `Miljutin`,
  `Martin`, `PsiMartin`, `PowerObstruction` and `PsiPowerTypes`.
  The distinction matters for the almost disjoint family questions.

## Applications

For continuous selections start with `Selection.Michael`,
`Selection.Reflexive`, `Selection.Gdelta` or `Selection.Hyperplane`.
For groups see [the unitary representation proof](parcels/unitary.md),
`RandomSelection.Selection`, `RandomAction.Section` and `FreeGroup.Markov`.
The section of the Polish group quotient is a continuous map of spaces.
The group homomorphism in that result is the quotient projection.

See the [application index](research.md) for problem numbers, logical
strength and outstanding questions.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.

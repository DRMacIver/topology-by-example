/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt

/-!
# Recent Progress in General Topology II (Hušek and van Mill, 2002)

This module exhaustively formalizes the genuinely open pure-topology problems from
M. Hušek and J. van Mill (eds., 2002), *Recent Progress in General Topology II*
(North-Holland, Amsterdam), across all pure-topology chapters, excluding problems
already catalogued in earlier open-problem modules and problems resolved between 2002
and 2026:

* **Chapter 1** (Arhangel'skii): topological invariants in paratopological, semitopological,
  quasitopological, Mal'tsev, rectifiable, Moscow, `P`-T, `ℝ`-factorizable, minimal, and free
  topological groups, plus topological fields and convergence in groups.
* **Chapter 3** (Bennett--Lutzer): generalized ordered spaces, weak perfection, continuous
  separating families, and subspaces of `ω₁²`.
* **Chapter 7** (Godefroy): Radon--Nikodým compacta, Namioka property, Kadec norms, separate
  versus joint continuity, and descriptive complexity of Banach spaces in their biduals.
* **Chapter 8** (Gruenhage): connectifications, universal ultrametric spaces, `σ`-discrete ball
  bases, unique midset property, `Σ`- and `Σ#`-spaces, `C_p` and `C_k` generalized metric
  properties, `ω_μ`-stratifiable spaces, `Σ`-products of Lašnev spaces, metrizability number,
  symmetrizable spaces, MOBI, Michael's class `ℳ#`, and `σ`-discrete dense subsets.
* **Chapter 9** (Hindman--Strauss): joint continuity in `βG \ G`, minimal left ideals in
  `LUC`-compactifications, and continuous homomorphisms from `βℕ` into `ℕ*`.
* **Chapter 10** (Holá--Pelant): consonance of metrizable spaces with complete closed sets.
* **Chapter 12** (Künzi): transitive quasi-uniformities, quasi-metrizability, `p`-S-completeness,
  and non-Archimedean quasi-metrics.
* **Chapter 13** (Marciszewski): `u`-, `t`-, and `l*`-equivalence of function spaces, Borel
  classes of `C_p(X)` for countable `X`, non-meagre `P`-filters, continuous extenders, and
  condensations of `C_p(X)`.
* **Chapter 14** (Martin--Mislove--Reed): Scott domain models of complete metric and developable
  spaces, and measurements on maximal points.
* **Chapter 15** (Pol--Toruńczyk): weakly infinite-dimensional compacta, Property C, light maps,
  product dimension and unstable intersections, power-dimension sequences, Bing compacta,
  transfinite inductive dimensions, cosmic dimension gaps, and analyticity of kernels.
* **Chapter 16** (Repovš--Semenov): continuous selections into `G_δ` subsets of Banach spaces,
  Hilbert spaces, uniform convexity systems, weak selections and dimension, and open-map sections.
* **Chapter 17** (Shakhmatov): convergence properties (`α₁`--`α₄`, Ramsey, `QN`), Fréchet and
  sequential topological groups, products, and sequential orders.
* **Chapter 18** (Solecki): topological Vaught conjecture, Glimm--Effros dichotomies, CLI Polish
  groups, turbulence, `E₁`-dichotomy, essentially countable actions, polishable Borel subgroups,
  and composants of indecomposable continua.
* **Chapter 19** (Tkachenko): countably compact free abelian groups, strictly `o`-bounded groups,
  `ℝ`-factorizable and hereditarily `ℝ`-factorizable groups, stability, and completions.

Every open problem is stated purely definitionally as a Lean 4 `Prop` with explicit standing
assumptions, no unfinished proofs, and no custom axioms.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample TopologyByExample.SelectionPrinciples TopologyByExample.OpenProblems
open TopologyByExample.CardinalCharacteristics TopologyByExample.SetTheory
open scoped Cardinal

namespace TopologyByExample.OpenProblems.RecentProgress2

universe u v

/-! ### Section 0: Auxiliary Pure-Topology Predicates -/

/-- A topological space `X` is a *LOTS* (linearly ordered topological space) if its topology is
the order topology of some linear order on `X`. -/
abbrev IsLots (X : Type u) [t : TopologicalSpace X] : Prop :=
  ∃ lo : LinearOrder X, @OrderTopology X t lo.toPreorder

/-- A topological space `X` is *perfect* if every closed subset is a `G_δ` set. -/
abbrev IsPerfectTopSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ F : Set X, IsClosed F → IsGδ F

/-- A topological space `X` is *weakly perfect* if every closed subset contains a dense `G_δ`
subset (in its subspace topology), equivalently every closed set is the closure of a `G_δ`
subset of `X` contained in it. -/
abbrev IsWeaklyPerfectSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ F : Set X, IsClosed F → ∃ G : Set X, IsGδ G ∧ G ⊆ F ∧ F ⊆ closure G

/-- A Tychonoff space `X` is *Čech-complete* if it is a `G_δ` subset of its Stone--Čech
compactification. -/
abbrev IsCechComplete (X : Type u) [TopologicalSpace X] : Prop :=
  T35Space X ∧ IsGδ (range (stoneCechUnit : X → StoneCech X))

/-- A Tychonoff space `X` is a *paracompact `p`-space* (Arhangel'skii) if it admits a perfect
surjection onto a metrizable space. -/
abbrev IsParacompactArhangelskiiPSpace (X : Type u) [TopologicalSpace X] : Prop :=
  T35Space X ∧ ∃ (M : Type u) (_ : TopologicalSpace M) (f : X → M),
    MetrizableSpace M ∧ IsPerfectMap f ∧ Surjective f

/-- A Tychonoff space `X` is *retral* (Arhangel'skii--Choban) if it is a retract of its free
topological group (equivalently, a retract of some Hausdorff topological group containing it
as a closed subspace). -/
abbrev IsRetralSpace (X : Type u) [TopologicalSpace X] : Prop :=
  T35Space X ∧ ∃ (G : Type u) (_ : Group G) (_ : TopologicalSpace G) (e : X → G) (r : G → X),
    IsTopologicalGroup G ∧ T2Space G ∧ IsClosedEmbedding e ∧ Continuous r ∧
    ∀ x : X, r (e x) = x

/-- A topological space `X` is *submaximal* if every dense subset is open. -/
abbrev IsSubmaximalSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ D : Set X, Dense D → IsOpen D

/-- A Tychonoff space `X` is *Dieudonné-complete* if it admits a compatible complete uniformity. -/
abbrev IsDieudonneComplete (X : Type u) [t : TopologicalSpace X] : Prop :=
  T35Space X ∧ ∃ u : UniformSpace X, u.toTopologicalSpace = t ∧ @CompleteSpace X u

/-- A space `μX` together with an embedding `i : X → μX` is the *Dieudonné completion* of a
Tychonoff space `X` if `μX` is Dieudonné-complete, `i` is a dense embedding, and every continuous
map from `X` into a Dieudonné-complete space extends continuously along `i`. -/
abbrev IsDieudonneCompletion (X : Type u) [TopologicalSpace X] (μX : Type u)
    [TopologicalSpace μX] (i : X → μX) : Prop :=
  IsDieudonneComplete μX ∧ IsEmbedding i ∧ Dense (range i) ∧
  ∀ (Y : Type u) [TopologicalSpace Y] (f : X → Y),
    IsDieudonneComplete Y → Continuous f →
    ∃ g : μX → Y, Continuous g ∧ ∀ x : X, g (i x) = f x

/-- A topological group `R` with an embedding homomorphism `j : G →* R` is the *Raĭkov
completion* of a Hausdorff topological group `G` if `R` is Raĭkov-complete and `j` has dense
range. -/
abbrev IsRaikovCompletion (G : Type u) [Group G] [TopologicalSpace G] (R : Type u)
    [Group R] [TopologicalSpace R] (j : G →* R) : Prop :=
  IsRaikovCompleteGroup R ∧ IsEmbedding (j : G → R) ∧ Dense (range j)

/-- The *`G_δ`-closure* of a subset `A` of a topological space `X`: all points whose every `G_δ`
neighborhood meets `A`. -/
abbrev gDeltaClosure {X : Type u} [TopologicalSpace X] (A : Set X) : Set X :=
  {x : X | ∀ G : Set X, IsGδ G → x ∈ G → (G ∩ A).Nonempty}

/-- A Hausdorff topological group `G` is a *PT-group* (Arhangel'skii--Tkachenko) if every
continuous real-valued function on `G` extends continuously to the `G_δ`-closure of `G` in its
Raĭkov completion. -/
abbrev IsPTGroup (G : Type u) [Group G] [TopologicalSpace G] : Prop :=
  IsTopologicalGroup G ∧ T2Space G ∧
  ∀ (R : Type u) [Group R] [TopologicalSpace R] (j : G →* R),
    IsRaikovCompletion G R j →
    ∀ f : G → ℝ, Continuous f →
      ∃ g : gDeltaClosure (range j) → ℝ, Continuous g ∧
        ∀ x : G, g ⟨j x, fun _ _ h => ⟨j x, h, x, rfl⟩⟩ = f x

/-- A Hausdorff topological group `G` is *projectively Moscow* if for every neighborhood `U` of
the identity there is a closed invariant `G_δ` subgroup `H ⊆ U` such that the quotient space
`G / H` is Moscow. -/
abbrev IsProjectivelyMoscow (G : Type u) [Group G] [TopologicalSpace G] : Prop :=
  IsTopologicalGroup G ∧ T2Space G ∧
  ∀ U : Set G, IsOpen U → (1 : G) ∈ U →
    ∃ (Q : Type u) (_ : Group Q) (_ : TopologicalSpace Q) (π : G →* Q),
      IsTopologicalGroup Q ∧ T2Space Q ∧ IsMoscowSpace Q ∧
      Continuous π ∧ IsOpenMap π ∧ Surjective π ∧
      (∀ x : G, π x = 1 → x ∈ U) ∧ IsGδ {x : G | π x = 1}

/-- A space `X` has *countable `o`-tightness* (Tkachenko) if whenever `x ∈ closure (⋃₀ 𝒰)` for a
family `𝒰` of open sets, there is a countable subfamily `𝒱 ⊆ 𝒰` with `x ∈ closure (⋃₀ 𝒱)`. -/
abbrev HasCountableOTightness (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ∀ x ∈ closure (⋃₀ 𝒰),
    ∃ 𝒱 : Set (Set X), 𝒱 ⊆ 𝒰 ∧ 𝒱.Countable ∧ x ∈ closure (⋃₀ 𝒱)

/-- `(F, ι)` is the *Markov free topological group* on a Tychonoff space `X`: `F` is a Hausdorff
topological group generated algebraically by `range ι`, `ι` is an embedding, and every continuous
map `X → H` into a Hausdorff topological group extends to a continuous homomorphism `F →* H`. -/
abbrev IsFreeTopologicalGroup (X : Type u) [TopologicalSpace X] (F : Type u) [Group F]
    [TopologicalSpace F] (ι : X → F) : Prop :=
  T35Space X ∧ IsTopologicalGroup F ∧ T2Space F ∧ IsEmbedding ι ∧
  (∀ (H : Type u) [Group H] [TopologicalSpace H] (f : X → H),
    IsTopologicalGroup H → T2Space H → Continuous f →
    ∃! φ : F →* H, Continuous φ ∧ ∀ x : X, φ (ι x) = f x)

/-- `(A, ι)` is the *Graev/Markov free abelian topological group* on a Tychonoff space `X`. -/
abbrev IsFreeAbelianTopologicalGroup (X : Type u) [TopologicalSpace X] (A : Type u) [CommGroup A]
    [TopologicalSpace A] (ι : X → A) : Prop :=
  T35Space X ∧ IsTopologicalGroup A ∧ T2Space A ∧ IsEmbedding ι ∧
  (∀ (H : Type u) [CommGroup H] [TopologicalSpace H] (f : X → H),
    IsTopologicalGroup H → T2Space H → Continuous f →
    ∃! φ : A →* H, Continuous φ ∧ ∀ x : X, φ (ι x) = f x)

/-- An abstract commutative group `A` is the *free abelian group* on a set `S` (indexed via
`ι : S → A`) if every function `S → H` into any commutative group extends uniquely to a
homomorphism `A →* H`. -/
abbrev IsFreeAbelianGroupOn (S : Type u) (A : Type u) [CommGroup A] (ι : S → A) : Prop :=
  ∀ (H : Type u) [CommGroup H] (f : S → H), ∃! φ : A →* H, ∀ s : S, φ (ι s) = f s

/-- A *topological field* is a field equipped with a Hausdorff topology making addition, negation,
multiplication, and inversion on nonzero elements continuous. -/
abbrev IsTopologicalField (K : Type u) [Field K] [TopologicalSpace K] : Prop :=
  T2Space K ∧
  Continuous (fun p : K × K => p.1 + p.2) ∧
  Continuous (fun x : K => -x) ∧
  Continuous (fun p : K × K => p.1 * p.2) ∧
  ContinuousOn (fun x : K => x⁻¹) {x : K | x ≠ 0}

/-- A space `X` is *`ω`-bounded* if every countable subset has compact closure. -/
abbrev IsOmegaBounded (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ A : Set X, A.Countable → IsCompact (closure A)

/-- A space `X` has a *continuous separating family* (Bennett--Lutzer) if there is a family
`{U_x : x ∈ X}` of open sets with `x ∈ U_x`, `⋂_{x ∈ X} U_x` separating points (i.e., `y ≠ x →
y ∉ U_x ∨ x ∉ U_y`), and such that for every `x` and `y ∈ U_x` there exists an open neighborhood
`V` of `x` with `y ∈ U_z` for all `z ∈ V` (equivalently `{(x, y) | y ∈ U_x}` is open in `X × X`
and separates distinct points symmetrically, i.e., `X` has a continuous symmetric neighborhood
assignment separating points, matching Bennett--Lutzer's continuous weak separating family). -/
abbrev HasContinuousSeparatingFamily (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ U : X → Set X,
    (∀ x : X, IsOpen (U x) ∧ x ∈ U x) ∧
    (∀ x y : X, x ≠ y → y ∉ U x ∨ x ∉ U y) ∧
    IsOpen {p : X × X | p.2 ∈ U p.1}

/-- A LOTS `(Y, ≤)` is a *LOTS extension* of a GO-space `X` if `X` embeds densely into `Y`. -/
abbrev IsLotsExtension (X : Type u) [TopologicalSpace X] (Y : Type u) [TopologicalSpace Y] : Prop :=
  IsLots Y ∧ ∃ e : X → Y, IsEmbedding e ∧ Dense (range e)

/-- The weak* topology on the continuous dual `V →L[ℝ] ℝ` of a real normed space `V`. -/
noncomputable abbrev weakStarTop (V : Type u) [NormedAddCommGroup V] [NormedSpace ℝ V] :
    TopologicalSpace (V →L[ℝ] ℝ) :=
  ⨅ v : V, TopologicalSpace.induced (fun φ : V →L[ℝ] ℝ => φ v) inferInstance

/-- The weak topology on a real normed space `V`. -/
noncomputable abbrev weakTop (V : Type u) [NormedAddCommGroup V] [NormedSpace ℝ V] :
    TopologicalSpace V :=
  ⨅ φ : V →L[ℝ] ℝ, TopologicalSpace.induced (fun v : V => φ v) inferInstance

/-- A real Banach space `V` is *Asplund* if every separable closed linear subspace has a
norm-separable continuous dual. -/
abbrev IsAsplundBanach (V : Type u) [NormedAddCommGroup V] [NormedSpace ℝ V] : Prop :=
  CompleteSpace V ∧
  ∀ W : Submodule ℝ V, IsClosed (W : Set V) → SeparableSpace W → SeparableSpace (W →L[ℝ] ℝ)

/-- A compact Hausdorff space `K` is *Radon--Nikodým compact* if it embeds into the weak* dual
of some Asplund Banach space (Namioka--Stegall characterization). -/
abbrev IsRadonNikodymCompact (K : Type) [TopologicalSpace K] : Prop :=
  CompactSpace K ∧ T2Space K ∧
  ∃ (V : Type) (_ : NormedAddCommGroup V) (_ : NormedSpace ℝ V) (e : K → (V →L[ℝ] ℝ)),
    IsAsplundBanach V ∧ @IsEmbedding K (V →L[ℝ] ℝ) _ (weakStarTop V) e

/-- A compact Hausdorff space `K` has the *Namioka property* (is a Namioka compact) if for every
Baire space `B` and every separately continuous map `f : B × K → ℝ`, there exists a dense `G_δ`
subset `D ⊆ B` such that `f` is jointly continuous at every point of `D × K`. -/
abbrev HasNamiokaProperty (K : Type) [TopologicalSpace K] : Prop :=
  CompactSpace K ∧ T2Space K ∧
  ∀ (B : Type) [TopologicalSpace B] (f : B × K → ℝ),
    BaireSpace B →
    (∀ b : B, Continuous (fun k : K => f (b, k))) →
    (∀ k : K, Continuous (fun b : B => f (b, k))) →
    ∃ D : Set B, Dense D ∧ IsGδ D ∧ ∀ b ∈ D, ∀ k : K, ContinuousAt f (b, k)

/-- A Banach space `V` admits an equivalent *Kadec norm* if there is an equivalent norm `p` on `V`
whose unit sphere `{v | p v = 1}` has coincident norm and weak topologies. -/
abbrev HasKadecNorm (V : Type) [NormedAddCommGroup V] [NormedSpace ℝ V] : Prop :=
  ∃ p : V → ℝ,
    (∀ v : V, 0 ≤ p v) ∧ (∀ v : V, p v = 0 ↔ v = 0) ∧
    (∀ (c : ℝ) (v : V), p (c • v) = |c| * p v) ∧
    (∀ u v : V, p (u + v) ≤ p u + p v) ∧
    (∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ v : V, c * ‖v‖ ≤ p v ∧ p v ≤ C * ‖v‖) ∧
    @instTopologicalSpaceSubtype V (fun v => p v = 1) inferInstance =
      @instTopologicalSpaceSubtype V (fun v => p v = 1) (weakTop V)

/-- A subset `B` of a topological space `X` is *Borel* if it belongs to the smallest `σ`-algebra
containing all open sets. -/
abbrev IsBorelSet {X : Type u} [TopologicalSpace X] (B : Set X) : Prop :=
  ∀ 𝒮 : Set (Set X), (∀ U, IsOpen U → U ∈ 𝒮) → (∀ A ∈ 𝒮, Aᶜ ∈ 𝒮) →
    (∀ f : ℕ → Set X, (∀ n, f n ∈ 𝒮) → (⋃ n, f n) ∈ 𝒮) → B ∈ 𝒮

/-- A subset `A` of a topological space `X` is *`K_{σδ}`* if it is a countable intersection of
`σ`-compact subsets. -/
abbrev IsKSigmaDeltaSet {X : Type u} [TopologicalSpace X] (A : Set X) : Prop :=
  ∃ K : ℕ → ℕ → Set X, (∀ n m, IsCompact (K n m)) ∧ A = ⋂ n, ⋃ m, K n m

/-- A subset `A` of a topological space `X` is *`F_σ`* if it is a countable union of closed
subsets. -/
abbrev IsFSigmaSet {X : Type u} [TopologicalSpace X] (A : Set X) : Prop :=
  ∃ F : ℕ → Set X, (∀ n, IsClosed (F n)) ∧ A = ⋃ n, F n

/-- A subset `A` of a topological space `X` is *`F_{σδ}`* (i.e. `Π⁰₃`) if it is a countable
intersection of `F_σ` sets. -/
abbrev IsFSigmaDeltaSet {X : Type u} [TopologicalSpace X] (A : Set X) : Prop :=
  ∃ A' : ℕ → Set X, (∀ n, IsFSigmaSet (A' n)) ∧ A = ⋂ n, A' n

/-- A subset `A` of a topological space `X` is *analytic* (`Σ¹₁`) if it is empty or the
continuous image of Baire space `ℕ → ℕ`. -/
abbrev IsAnalyticSet {X : Type u} [TopologicalSpace X] (A : Set X) : Prop :=
  A = ∅ ∨ ∃ f : (ℕ → ℕ) → X, Continuous f ∧ range f = A

/-- A metric `m` on `X` is an *ultrametric* if `dist x z ≤ max (dist x y) (dist y z)` for all
`x, y, z`. -/
abbrev IsUltrametric {X : Type u} (m : MetricSpace X) : Prop :=
  ∀ x y z : X, @dist X m.toDist x z ≤ max (@dist X m.toDist x y) (@dist X m.toDist y z)

/-- A metrizable space `X` has the *unique midset property* (UMP) if it admits a compatible metric
for which every pair of distinct points has a unique equidistant point. -/
abbrev HasUniqueMidsetProperty (X : Type u) [t : TopologicalSpace X] : Prop :=
  ∃ m : MetricSpace X, m.toUniformSpace.toTopologicalSpace = t ∧
    ∀ x y : X, x ≠ y → ∃! z : X, @dist X m.toDist z x = @dist X m.toDist z y

/-- A regular `T₁` space `X` is a *Nagami `Σ`-space* if it has a cover `𝒞` by closed countably
compact subsets and a `σ`-locally finite family `ℱ` of closed subsets serving as a network for
`𝒞`. -/
abbrev IsNagamiSigmaSpace (X : Type u) [TopologicalSpace X] : Prop :=
  RegularSpace X ∧ T1Space X ∧
  ∃ (𝒞 : Set (Set X)) (ℱ : ℕ → Set (Set X)),
    (⋃₀ 𝒞 = univ) ∧ (∀ C ∈ 𝒞, IsClosed C ∧ CountablyCompactSpace C) ∧
    (∀ n, (∀ F ∈ ℱ n, IsClosed F) ∧ LocallyFinite (fun F : ℱ n => F.val)) ∧
    ∀ C ∈ 𝒞, ∀ U : Set X, IsOpen U → C ⊆ U → ∃ n, ∃ F ∈ ℱ n, C ⊆ F ∧ F ⊆ U

/-- A regular `T₁` space `X` is a *`Σ#`-space* (Nagami--Michael) if it satisfies the `Σ`-space
definition with `ℱ` a `σ`-closure-preserving family of closed subsets. -/
abbrev IsSigmaSharpSpace (X : Type u) [TopologicalSpace X] : Prop :=
  RegularSpace X ∧ T1Space X ∧
  ∃ (𝒞 : Set (Set X)) (ℱ : ℕ → Set (Set X)),
    (⋃₀ 𝒞 = univ) ∧ (∀ C ∈ 𝒞, IsClosed C ∧ CountablyCompactSpace C) ∧
    (∀ n, (∀ F ∈ ℱ n, IsClosed F) ∧ IsClosurePreserving (fun F : ℱ n => F.val)) ∧
    ∀ C ∈ 𝒞, ∀ U : Set X, IsOpen U → C ⊆ U → ∃ n, ∃ F ∈ ℱ n, C ⊆ F ∧ F ⊆ U

/-- A space `X` is *stratifiable over an infinite regular cardinal* represented by a well-ordered
type `κ` (Vaughan) if each open set `U` is monotonically represented as an increasing union of
open sets `U(α)` (`α : κ`) whose closures lie in `U`. -/
abbrev IsStratifiableOver (X : Type) [TopologicalSpace X] (κ : Type) [LinearOrder κ] : Prop :=
  ∃ G : Set X → κ → Set X,
    (∀ U : Set X, IsOpen U → ∀ α : κ, IsOpen (G U α) ∧ closure (G U α) ⊆ U) ∧
    (∀ U : Set X, IsOpen U → ∀ α β : κ, α ≤ β → G U α ⊆ G U β) ∧
    (∀ U : Set X, IsOpen U → U = ⋃ α : κ, G U α) ∧
    (∀ U V : Set X, IsOpen U → IsOpen V → U ⊆ V → ∀ α : κ, G U α ⊆ G V α)

/-- A space `X` is *ultraparacompact* if every open cover has a pairwise disjoint open
refinement. -/
abbrev IsUltraparacompact (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ 𝒱 : Set (Set X), (∀ V ∈ 𝒱, IsOpen V) ∧ ⋃₀ 𝒱 = univ ∧
      (∀ V ∈ 𝒱, ∃ U ∈ 𝒰, V ⊆ U) ∧ Pairwise (fun V₁ V₂ : 𝒱 => Disjoint V₁.val V₂.val)

/-- A space `X` is a *Lašnev space* if it is the closed continuous image of a metrizable space. -/
abbrev IsLasnevSpace (X : Type u) [TopologicalSpace X] : Prop :=
  T1Space X ∧ ∃ (M : Type u) (_ : TopologicalSpace M) (f : M → X),
    MetrizableSpace M ∧ Continuous f ∧ IsClosedMap f ∧ Surjective f

/-- The *sequential fan* `S(κ)` with `κ` spines: the quotient of `(κ × ℕ) ⊕ Unit` where a set
containing the apex `Sum.inr ()` is open iff on every spine `α` it contains all but finitely
many points `(α, n)`. -/
abbrev SeqFanType (κ : Type u) : Type u :=
  (κ × ℕ) ⊕ Unit

/-- The canonical sequential-fan topology on `SeqFanType κ`. -/
abbrev seqFanTop (κ : Type u) : TopologicalSpace (SeqFanType κ) :=
  { IsOpen := fun U =>
      Sum.inr () ∈ U → ∀ α : κ, ∃ N : ℕ, ∀ n ≥ N, Sum.inl (α, n) ∈ U
    isOpen_univ := fun _ _ => ⟨0, fun _ _ => trivial⟩
    isOpen_inter := fun _ _ hU hV h => fun α =>
      let ⟨N₁, hN₁⟩ := hU h.1 α
      let ⟨N₂, hN₂⟩ := hV h.2 α
      ⟨max N₁ N₂, fun n hn => ⟨hN₁ n (le_of_max_le_left hn), hN₂ n (le_of_max_le_right hn)⟩⟩
    isOpen_sUnion := fun _ h𝒮 ⟨U, hU, hmem⟩ α =>
      let ⟨N, hN⟩ := h𝒮 U hU hmem α
      ⟨N, fun n hn => ⟨U, hU, hN n hn⟩⟩ }

/-- The *metrizability number* `m(X)` (Ismail--Szymański): the least cardinal `κ` such that `X`
is a union of `κ`-many metrizable subspaces. -/
noncomputable abbrev metrizabilityNumber (X : Type) [TopologicalSpace X] : Cardinal.{0} :=
  sInf {κ : Cardinal.{0} | ∃ (ι : Type) (M : ι → Set X),
    #ι = κ ∧ (⋃ i, M i = univ) ∧ ∀ i, MetrizableSpace (M i)}

/-- A topological space `X` is *symmetrizable* if its topology is determined by a symmetric
`d : X × X → ℝ` with `d(x, y) ≥ 0`, `d(x, y) = d(y, x)`, and `d(x, y) = 0 ↔ x = y`. -/
abbrev IsSymmetrizableSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ d : X → X → ℝ,
    (∀ x y, 0 ≤ d x y) ∧ (∀ x y, d x y = d y x) ∧ (∀ x y, d x y = 0 ↔ x = y) ∧
    ∀ U : Set X, IsOpen U ↔ ∀ x ∈ U, ∃ ε : ℝ, 0 < ε ∧ {y : X | d x y < ε} ⊆ U

/-- A space `X` belongs to the *`n`-th generation of Arhangel'skii's class `MOBI`* if it is
obtained from a metrizable space by a chain of at most `n` open compact surjections. -/
abbrev InMobiGen : ℕ → ∀ (X : Type) [TopologicalSpace X], Prop
  | 0, X, _ => MetrizableSpace X
  | n + 1, X, _ =>
      InMobiGen n X ∨
      ∃ (Y : Type) (_ : TopologicalSpace Y) (f : Y → X),
        InMobiGen n Y ∧ Continuous f ∧ IsOpenMap f ∧ Surjective f ∧
        ∀ x : X, IsCompact (f ⁻¹' {x})

/-- A space `X` belongs to Arhangel'skii's class `MOBI` if it belongs to some finite
generation `InMobiGen n X`. -/
abbrev InMobiClass (X : Type) [TopologicalSpace X] : Prop :=
  ∃ n : ℕ, InMobiGen n X

/-- The right-topological semigroup multiplication on `Ultrafilter S` extending a semigroup
operation on a discrete semigroup `S`: `A ∈ p * q ↔ {x ∈ S | {y ∈ S | x * y ∈ A} ∈ q} ∈ p`. -/
abbrev ultrafilterMulSet {S : Type u} [Semigroup S] (p q : Ultrafilter S) : Set (Set S) :=
  {A : Set S | {x : S | {y : S | x * y ∈ A} ∈ q} ∈ p}

/-- `r` is the `βS` right-topological semigroup product of ultrafilters `p` and `q`. -/
abbrev IsUltrafilterProd {S : Type u} [Semigroup S] (p q r : Ultrafilter S) : Prop :=
  ∀ A : Set S, A ∈ r ↔ A ∈ ultrafilterMulSet p q

/-- `r` is the `βℕ` right-topological semigroup sum of ultrafilters `p` and `q` on `(ℕ, +)`. -/
abbrev IsUltrafilterNatAdd (p q r : Ultrafilter ℕ) : Prop :=
  ∀ A : Set ℕ, A ∈ r ↔ {m : ℕ | {n : ℕ | m + n ∈ A} ∈ q} ∈ p

/-- `(uG, ι, mul)` is the *`LUC`-compactification* of a Hausdorff topological group `G`: a compact
Hausdorff right-topological semigroup containing `G` densely via `ι` so that every left
translation by `ι g` is continuous and `uG` is universal for continuous maps from `G` into
compact right-topological semigroups with continuous left translations by the image of `G`. -/
abbrev IsLUCCompactification (G : Type) [Group G] [TopologicalSpace G] (uG : Type)
    [Semigroup uG] [TopologicalSpace uG] (ι : G → uG) : Prop :=
  CompactSpace uG ∧ T2Space uG ∧ Dense (range ι) ∧ Continuous ι ∧
  (∀ g h : G, ι (g * h) = ι g * ι h) ∧
  (∀ y : uG, Continuous (fun x : uG => x * y)) ∧
  (∀ g : G, Continuous (fun y : uG => ι g * y)) ∧
  ∀ (T : Type) [Semigroup T] [TopologicalSpace T] (f : G → T),
    CompactSpace T → T2Space T → Continuous f →
    (∀ g h : G, f (g * h) = f g * f h) →
    (∀ y : T, Continuous (fun x : T => x * y)) →
    (∀ g : G, Continuous (fun y : T => f g * y)) →
    ∃ φ : uG → T, Continuous φ ∧ (∀ x y : uG, φ (x * y) = φ x * φ y) ∧
      ∀ g : G, φ (ι g) = f g

/-- A topological space `X` is *consonant* (Dolecki--Greco--Lechicki) if every compact family of
open sets in the Scott topology on `𝒪(X)` is generated by compact subsets of `X`: equivalently,
whenever `ℋ` is a Scott-open family of open subsets of `X`, for every `U ∈ ℋ` there exists a
compact set `K ⊆ U` such that every open set `V ⊇ K` belongs to `ℋ`. -/
abbrev IsConsonantSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ ℋ : Set (Set X),
    (∀ U ∈ ℋ, IsOpen U) →
    (∀ U ∈ ℋ, ∀ V : Set X, IsOpen V → U ⊆ V → V ∈ ℋ) →
    (∀ 𝒟 : Set (Set X), (∀ U ∈ 𝒟, IsOpen U) → 𝒟.Nonempty →
      (∀ U ∈ 𝒟, ∀ V ∈ 𝒟, ∃ W ∈ 𝒟, U ⊆ W ∧ V ⊆ W) → ⋃₀ 𝒟 ∈ ℋ → (𝒟 ∩ ℋ).Nonempty) →
    ∀ U ∈ ℋ, ∃ K : Set X, IsCompact K ∧ K ⊆ U ∧ ∀ V : Set X, IsOpen V → K ⊆ V → V ∈ ℋ

/-- A filter `𝒰` on `X × X` is a *quasi-uniformity* on `X` if every entourage contains the
diagonal and admits a relational square root `V ∘ V ⊆ U`. -/
abbrev IsQuasiUniformity {X : Type u} (𝒰 : Filter (X × X)) : Prop :=
  (∀ U ∈ 𝒰, ∀ x : X, (x, x) ∈ U) ∧
  (∀ U ∈ 𝒰, ∃ V ∈ 𝒰, ∀ x y z : X, (x, y) ∈ V → (y, z) ∈ V → (x, z) ∈ U)

/-- The topology induced by a quasi-uniformity `𝒰` on `X`. -/
abbrev quasiUnifTop {X : Type u} (𝒰 : Filter (X × X)) : TopologicalSpace X :=
  { IsOpen := fun G => ∀ x ∈ G, ∃ U ∈ 𝒰, {y : X | (x, y) ∈ U} ⊆ G
    isOpen_univ := fun _ _ => ⟨univ, Filter.univ_mem, fun _ _ => trivial⟩
    isOpen_inter := fun _ _ hA hB x hx =>
      let ⟨U, hU, hUA⟩ := hA x hx.1
      let ⟨V, hV, hVB⟩ := hB x hx.2
      ⟨U ∩ V, Filter.inter_mem hU hV, fun _ hy => ⟨hUA hy.1, hVB hy.2⟩⟩
    isOpen_sUnion := fun _ h𝒮 x ⟨G, hG, hxG⟩ =>
      let ⟨U, hU, hUG⟩ := h𝒮 G hG x hxG
      ⟨U, hU, fun _ hy => ⟨G, hG, hUG hy⟩⟩ }

/-- A quasi-uniformity `𝒰` is *transitive* if it has a base of transitive entourages
(`V ∘ V ⊆ V`). -/
abbrev IsTransitiveQuasiUniformity {X : Type u} (𝒰 : Filter (X × X)) : Prop :=
  IsQuasiUniformity 𝒰 ∧
  ∀ U ∈ 𝒰, ∃ V ∈ 𝒰, V ⊆ U ∧ ∀ x y z : X, (x, y) ∈ V → (y, z) ∈ V → (x, z) ∈ V

/-- Two quasi-uniformities `𝒰` and `𝒱` on `X` induce the same *quasi-proximity* if for all
subsets `A, B ⊆ X`, `(∃ U ∈ 𝒰, (A ×ˢ B) ∩ U = ∅) ↔ (∃ V ∈ 𝒱, (A ×ˢ B) ∩ V = ∅)`. -/
abbrev SameQuasiProximity {X : Type u} (𝒰 𝒱 : Filter (X × X)) : Prop :=
  ∀ A B : Set X,
    (∃ U ∈ 𝒰, Disjoint (A ×ˢ B) U) ↔ (∃ V ∈ 𝒱, Disjoint (A ×ˢ B) V)

/-- A topological space `X` is *transitive* (Fletcher--Lindgren) if its fine quasi-uniformity is
transitive (equivalently, every compatible quasi-uniformity is refined by a compatible
transitive quasi-uniformity). -/
abbrev IsTransitiveSpace (X : Type u) [t : TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Filter (X × X), IsQuasiUniformity 𝒰 → quasiUnifTop 𝒰 = t →
    ∃ 𝒱 : Filter (X × X), IsTransitiveQuasiUniformity 𝒱 ∧ quasiUnifTop 𝒱 = t ∧ 𝒱 ≤ 𝒰

/-- A quasi-uniformity `𝒰` is *`p`-S-complete* (Pervin--Sieber / Künzi) if every `𝒰`-Cauchy
filter (i.e., a proper filter `ℱ` such that for all `U ∈ 𝒰` there is `x` with `{y | (x, y) ∈ U}
∈ ℱ`) has a cluster point in the induced topology. -/
abbrev IsPSComplete {X : Type u} (𝒰 : Filter (X × X)) : Prop :=
  IsQuasiUniformity 𝒰 ∧
  ∀ ℱ : Filter X, ℱ.NeBot →
    (∀ U ∈ 𝒰, ∃ x : X, {y : X | (x, y) ∈ U} ∈ ℱ) →
    ∃ x : X, @ClusterPt X (quasiUnifTop 𝒰) x ℱ

/-- A space `X` is *quasi-metrizable* if its topology is generated by a quasi-metric `d`. -/
abbrev IsQuasiMetrizable (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ d : X → X → ℝ,
    (∀ x y, 0 ≤ d x y) ∧ (∀ x y, d x y = 0 ↔ x = y) ∧
    (∀ x y z, d x z ≤ d x y + d y z) ∧
    ∀ U : Set X, IsOpen U ↔ ∀ x ∈ U, ∃ ε : ℝ, 0 < ε ∧ {y : X | d x y < ε} ⊆ U

/-- A space `X` is *non-Archimedeanly quasi-metrizable* if its topology is generated by a
quasi-metric satisfying the strong triangle inequality `d(x, z) ≤ max (d(x, y)) (d(y, z))`. -/
abbrev IsNonArchimedeanQuasiMetrizable (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ d : X → X → ℝ,
    (∀ x y, 0 ≤ d x y) ∧ (∀ x y, d x y = 0 ↔ x = y) ∧
    (∀ x y z, d x z ≤ max (d x y) (d y z)) ∧
    ∀ U : Set X, IsOpen U ↔ ∀ x ∈ U, ∃ ε : ℝ, 0 < ε ∧ {y : X | d x y < ε} ⊆ U

/-- A map `Φ : CpSpace X → CpSpace Y` is *uniformly continuous* with respect to the canonical
pointwise uniformities on `C_p(X)` and `C_p(Y)`. -/
abbrev IsCpUnifCont {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (Φ : CpSpace X → CpSpace Y) : Prop :=
  ∀ (G : Finset Y) (ε : ℝ), 0 < ε →
    ∃ (F : Finset X) (δ : ℝ), 0 < δ ∧
      ∀ f g : CpSpace X, (∀ x ∈ F, |f.val x - g.val x| < δ) →
        ∀ y ∈ G, |(Φ f).val y - (Φ g).val y| < ε

/-- Two Tychonoff spaces `X` and `Y` are *`u`-equivalent* if there is a uniform homeomorphism
between `C_p(X)` and `C_p(Y)`. -/
abbrev AreUEquivalent (X : Type u) [TopologicalSpace X] (Y : Type v) [TopologicalSpace Y] : Prop :=
  ∃ (Φ : CpSpace X ≃ CpSpace Y), IsCpUnifCont Φ ∧ IsCpUnifCont Φ.symm

/-- Two Tychonoff spaces `X` and `Y` are *`l*`-equivalent* (Marciszewski) if the linear spaces
`C_p*(X)` and `C_p*(Y)` of bounded continuous real-valued functions with the pointwise topology
are linearly homeomorphic. -/
abbrev AreLStarEquivalent (X : Type u) [TopologicalSpace X] (Y : Type v)
    [TopologicalSpace Y] : Prop :=
  let BX := {f : X → ℝ // Continuous f ∧ ∃ M : ℝ, ∀ x : X, |f x| ≤ M}
  let BY := {g : Y → ℝ // Continuous g ∧ ∃ M : ℝ, ∀ y : Y, |g y| ≤ M}
  ∃ e : BX ≃ₜ BY,
    (∀ f g h : BX, (∀ x : X, h.val x = f.val x + g.val x) →
      ∀ y : Y, (e h).val y = (e f).val y + (e g).val y) ∧
    (∀ (c : ℝ) (f h : BX), (∀ x : X, h.val x = c * f.val x) →
      ∀ y : Y, (e h).val y = c * (e f).val y)

/-- A free filter `ℱ` on `ℕ` is a *`P`-filter* if every countable subfamily of `ℱ` has a
pseudo-intersection in `ℱ`. -/
abbrev IsPFilterOnNat (ℱ : Filter ℕ) : Prop :=
  ℱ.NeBot ∧ (∀ n : ℕ, {k : ℕ | n ≤ k} ∈ ℱ) ∧
  ∀ A : ℕ → Set ℕ, (∀ n, A n ∈ ℱ) →
    ∃ B ∈ ℱ, ∀ n, (B \ A n).Finite

/-- The *Cantor-space characteristic-function embedding* identifying subsets of `ℕ` with elements
of `ℕ → Bool`, used to measure topological (meagre / analytic / Borel) complexity of filters on
`ℕ`. -/
abbrev filterAsSubspace (ℱ : Filter ℕ) : Set (ℕ → Bool) :=
  {χ : ℕ → Bool | {n : ℕ | χ n = true} ∈ ℱ}

/-- The *countable filter space* `N_ℱ` associated to a free filter `ℱ` on `ℕ`: `ℕ ∪ {∞}` where
points of `ℕ` are isolated and neighborhoods of `∞` are `{∞} ∪ A` for `A ∈ ℱ`. -/
abbrev filterSpaceTop (ℱ : Filter ℕ) : TopologicalSpace (Option ℕ) :=
  { IsOpen := fun U => none ∈ U → {n : ℕ | some n ∈ U} ∈ ℱ
    isOpen_univ := fun _ => Filter.univ_mem
    isOpen_inter := fun _ _ hU hV h => Filter.inter_mem (hU h.1) (hV h.2)
    isOpen_sUnion := fun _ h𝒮 ⟨U, hU, hmem⟩ =>
      Filter.mem_of_superset (h𝒮 U hU hmem) (fun _ hn => ⟨U, hU, hn⟩) }

/-- A topological space `X` is *Scott-domain representable* (Martin--Mislove--Reed) if it is
homeomorphic to the subspace of maximal elements of a Scott domain `(D, ≤)` with its Scott
topology. -/
abbrev IsScottDomainRepresentable (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ (D : Type u) (po : PartialOrder D),
    let isDir (S : Set D) : Prop :=
      S.Nonempty ∧ ∀ a ∈ S, ∀ b ∈ S, ∃ c ∈ S, po.le a c ∧ po.le b c
    let hasSup (S : Set D) (s : D) : Prop :=
      (∀ a ∈ S, po.le a s) ∧ ∀ u : D, (∀ a ∈ S, po.le a u) → po.le s u
    let isCompactEl (k : D) : Prop :=
      ∀ S : Set D, ∀ s : D, isDir S → hasSup S s → po.le k s → ∃ a ∈ S, po.le k a
    let tScott : TopologicalSpace D :=
      { IsOpen := fun U =>
          (∀ a ∈ U, ∀ b : D, po.le a b → b ∈ U) ∧
          ∀ S : Set D, ∀ s : D, isDir S → hasSup S s → s ∈ U → (S ∩ U).Nonempty
        isOpen_univ := ⟨fun _ _ _ _ => trivial, fun _ _ hS _ _ =>
          let ⟨a, ha⟩ := hS.1; ⟨a, ha, trivial⟩⟩
        isOpen_inter := fun _ _ hU hV =>
          ⟨fun a ha b hab => ⟨hU.1 a ha.1 b hab, hV.1 a ha.2 b hab⟩,
           fun S s hS hs hUV =>
            let ⟨a, haS, haU⟩ := hU.2 S s hS hs hUV.1
            let ⟨b, hbS, hbV⟩ := hV.2 S s hS hs hUV.2
            let ⟨c, hcS, hac, hbc⟩ := hS.2 a haS b hbS
            ⟨c, hcS, hU.1 a haU c hac, hV.1 b hbV c hbc⟩⟩
        isOpen_sUnion := fun _ h𝒮 =>
          ⟨fun a ⟨U, hU, haU⟩ b hab => ⟨U, hU, (h𝒮 U hU).1 a haU b hab⟩,
           fun S s hS hs ⟨U, hU, hsU⟩ =>
            let ⟨a, haS, haU⟩ := (h𝒮 U hU).2 S s hS hs hsU
            ⟨a, haS, U, hU, haU⟩⟩ }
    (∀ S : Set D, isDir S → ∃ s : D, hasSup S s) ∧
    (∀ S : Set D, (∃ u : D, ∀ a ∈ S, po.le a u) → ∃ s : D, hasSup S s) ∧
    (∀ d : D, isDir {k : D | isCompactEl k ∧ po.le k d} ∧
      hasSup {k : D | isCompactEl k ∧ po.le k d} d) ∧
    Nonempty (@Homeomorph X {d : D // ∀ e : D, po.le d e → e = d} _
      (@instTopologicalSpaceSubtype D _ tScott))

/-- A topological space `X` has *Haver's property C* (Addis--Gresham) if for every sequence `𝒰_n`
of open covers of `X` there is a sequence `𝒱_n` of pairwise disjoint open collections such that
each `𝒱_n` refines `𝒰_n` and `⋃_n ⋃₀ 𝒱_n = univ`. -/
abbrev HasPropertyC (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : ℕ → Set (Set X),
    (∀ n, (∀ U ∈ 𝒰 n, IsOpen U) ∧ ⋃₀ (𝒰 n) = univ) →
    ∃ 𝒱 : ℕ → Set (Set X),
      (∀ n, (∀ V ∈ 𝒱 n, IsOpen V) ∧
        (∀ V ∈ 𝒱 n, ∃ U ∈ 𝒰 n, V ⊆ U) ∧
        Pairwise (fun V₁ V₂ : 𝒱 n => Disjoint V₁.val V₂.val)) ∧
      (⋃ n, ⋃₀ (𝒱 n)) = univ

/-- Two compacta `X` and `Y` have *unstable intersection in `ℝ^n`* (Dranishnikov--Pol--Toruńczyk)
if every pair of continuous maps `f : X → Fin n → ℝ` and `g : Y → Fin n → ℝ` can be approximated
arbitrarily closely in the uniform norm by continuous maps with disjoint images. -/
abbrev HasUnstableIntersection (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y]
    (n : ℕ) : Prop :=
  ∀ (f : X → Fin n → ℝ) (g : Y → Fin n → ℝ), Continuous f → Continuous g →
    ∀ ε : ℝ, 0 < ε →
      ∃ (f' : X → Fin n → ℝ) (g' : Y → Fin n → ℝ),
        Continuous f' ∧ Continuous g' ∧
        (∀ x i, |f' x i - f x i| < ε) ∧ (∀ y i, |g' y i - g y i| < ε) ∧
        Disjoint (range f') (range g')

/-- *Transfinite small inductive dimension* `ind X ≤ α` (defined inductively on `α : Ordinal.{0}`
by setting `ind ∅ = -1` and `ind X ≤ α` if every point has arbitrarily small open neighborhoods
whose frontier has `ind < α`). -/
abbrev TransfiniteSmallIndLe (α : Ordinal.{0}) (X : Type) [TopologicalSpace X] : Prop :=
  ∀ P : Ordinal.{0} → ∀ (Y : Type) [TopologicalSpace Y], Prop,
    (∀ (β : Ordinal.{0}) (Y : Type) [TopologicalSpace Y],
      (IsEmpty Y ∨ ∀ (y : Y) (U : Set Y), IsOpen U → y ∈ U →
        ∃ V : Set Y, IsOpen V ∧ y ∈ V ∧ V ⊆ U ∧
          (frontier V = ∅ ∨ ∃ γ < β, P γ (frontier V))) → P β Y) →
    P α X

/-- *Transfinite large inductive dimension* `Ind X ≤ α` on `α : Ordinal.{0}`. -/
abbrev TransfiniteLargeIndLe (α : Ordinal.{0}) (X : Type) [TopologicalSpace X] : Prop :=
  ∀ P : Ordinal.{0} → ∀ (Y : Type) [TopologicalSpace Y], Prop,
    (∀ (β : Ordinal.{0}) (Y : Type) [TopologicalSpace Y],
      (IsEmpty Y ∨ ∀ (F U : Set Y), IsClosed F → IsOpen U → F ⊆ U →
        ∃ V : Set Y, IsOpen V ∧ F ⊆ V ∧ V ⊆ U ∧
          (frontier V = ∅ ∨ ∃ γ < β, P γ (frontier V))) → P β Y) →
    P α X

/-- A multivalued map `Φ : X → Set Y` is *lower semicontinuous* (l.s.c.) if
`{x | (Φ x ∩ U).Nonempty}` is open for every open `U ⊆ Y`. -/
abbrev IsLscMultimap {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (Φ : X → Set Y) : Prop :=
  ∀ U : Set Y, IsOpen U → IsOpen {x : X | (Φ x ∩ U).Nonempty}

/-- A subset `C` of a real vector space `V` is *convex* in the elementary affine sense. -/
abbrev IsRealConvex {V : Type u} [AddCommGroup V] [Module ℝ V] (C : Set V) : Prop :=
  ∀ x ∈ C, ∀ y ∈ C, ∀ t : ℝ, 0 ≤ t → t ≤ 1 → (1 - t) • x + t • y ∈ C

/-- A topological space `X` is an *`α₁`-space* (Arhangel'skii) if for every point `x` and every
countable family of sequences converging to `x`, there is a single sequence converging to `x`
that contains all but finitely many terms of each sequence. -/
abbrev IsAlpha1Space (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ (x : X) (s : ℕ → ℕ → X),
    (∀ n, Tendsto (s n) atTop (𝓝 x)) →
    ∃ t : ℕ → X, Tendsto t atTop (𝓝 x) ∧
      ∀ n, ∃ N : ℕ, ∀ k ≥ N, s n k ∈ range t

/-- A topological space `X` is an *`α_{1.5}`-space* (Shakhmatov / Nogura--Shakhmatov) if for
every `x` and every sequence of sequences converging to `x`, there is a sequence `t → x` whose
range meets infinitely many of the ranges `range (s n)` in an infinite set. -/
abbrev IsAlphaThreeHalvesSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ (x : X) (s : ℕ → ℕ → X),
    (∀ n, Tendsto (s n) atTop (𝓝 x)) →
    ∃ t : ℕ → X, Tendsto t atTop (𝓝 x) ∧
      {n : ℕ | ((range (s n)) ∩ range t).Infinite}.Infinite

/-- A topological space `X` is an *`α₂`-space* if for every `x` and every sequence of sequences
converging to `x`, there is a sequence `t → x` meeting every `range (s n)` infinitely often. -/
abbrev IsAlpha2Space (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ (x : X) (s : ℕ → ℕ → X),
    (∀ n, Tendsto (s n) atTop (𝓝 x)) →
    ∃ t : ℕ → X, Tendsto t atTop (𝓝 x) ∧
      ∀ n, ((range (s n)) ∩ range t).Infinite

/-- A topological space `X` is an *`α₄`-space* if for every `x` and every sequence of sequences
converging to `x`, there is a sequence `t → x` meeting infinitely many `range (s n)`. -/
abbrev IsAlpha4Space (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ (x : X) (s : ℕ → ℕ → X),
    (∀ n, Tendsto (s n) atTop (𝓝 x)) →
    ∃ t : ℕ → X, Tendsto t atTop (𝓝 x) ∧
      {n : ℕ | ((range (s n)) ∩ range t).Nonempty}.Infinite

/-- A topological space `X` has the *Ramsey property* (Scheepers / Shakhmatov) if for every `x`
and every countable family of sequences converging to `x` and every `2`-coloring of their terms,
there is a monochromatic sequence converging to `x` meeting infinitely many of them. -/
abbrev HasRamseyProperty (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ (x : X) (s : ℕ → ℕ → X) (c : ℕ × ℕ → Bool),
    (∀ n, Tendsto (s n) atTop (𝓝 x)) →
    ∃ (b : Bool) (t : ℕ → ℕ × ℕ),
      Tendsto (fun k => s (t k).1 (t k).2) atTop (𝓝 x) ∧
      (∀ k, c (t k) = b) ∧
      (range (fun k => (t k).1)).Infinite

/-- A space `X` is a *`QN`-space* (Bukovský--Recław--Repický) if every sequence of continuous
real-valued functions converging pointwise to `0` converges quasi-normally to `0`. -/
abbrev IsQNSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ f : ℕ → X → ℝ,
    (∀ n, Continuous (f n)) →
    (∀ x, Tendsto (fun n => f n x) atTop (𝓝 0)) →
    ∃ ε : ℕ → ℝ, (∀ n, 0 < ε n) ∧ Tendsto ε atTop (𝓝 0) ∧
      ∀ x : X, ∃ N : ℕ, ∀ n ≥ N, |f n x| ≤ ε n

/-- The transfinite *sequential closure* `seqClosureOrd α A` at ordinal `α : Ordinal.{0}`. -/
abbrev InSeqClosureOrd {X : Type} [TopologicalSpace X] (α : Ordinal.{0})
    (A : Set X) (x : X) : Prop :=
  ∀ P : Ordinal.{0} → Set X,
    (A ⊆ P 0) →
    (∀ β : Ordinal.{0}, ∀ y : X, (∃ s : ℕ → X, (∀ n, ∃ γ < β, s n ∈ P γ) ∧
      Tendsto s atTop (𝓝 y)) → y ∈ P β) →
    (∀ β γ : Ordinal.{0}, β ≤ γ → P β ⊆ P γ) →
    x ∈ P α

/-- A sequential space `X` has *sequential order at most `α`* (`α : Ordinal.{0}`). -/
abbrev HasSeqOrderLe (X : Type) [TopologicalSpace X] (α : Ordinal.{0}) : Prop :=
  ∀ A : Set X, ∀ x ∈ closure A, InSeqClosureOrd α A x

/-- A sequential space `X` has *exact sequential order `α`* (`α : Ordinal.{0}`). -/
abbrev HasExactSeqOrder (X : Type) [TopologicalSpace X] (α : Ordinal.{0}) : Prop :=
  HasSeqOrderLe X α ∧ ∀ β < α, ¬ HasSeqOrderLe X β

/-- A function `f : X → Y` is *Borel measurable* if preimages of open sets are Borel. -/
abbrev IsBorelMap {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) : Prop :=
  ∀ U : Set Y, IsOpen U → IsBorelSet (f ⁻¹' U)

/-- An equivalence relation `E` on `X` is *Borel reducible* to `F` on `Y` (`E ≤_B F`). -/
abbrev IsBorelReducible {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (E : X → X → Prop) (F : Y → Y → Prop) : Prop :=
  ∃ f : X → Y, IsBorelMap f ∧ ∀ x₁ x₂ : X, E x₁ x₂ ↔ F (f x₁) (f x₂)

/-- An equivalence relation `E` on a Polish space `X` is *smooth* if it is Borel reducible to
equality on `ℕ → Bool`. -/
abbrev IsSmoothEquiv {X : Type} [TopologicalSpace X] (E : X → X → Prop) : Prop :=
  IsBorelReducible E (fun a b : ℕ → Bool => a = b)

/-- The benchmark Vitali equivalence relation `E₀` on `ℕ → Bool` (eventual equality). -/
abbrev equivE0 (a b : ℕ → Bool) : Prop :=
  ∃ N : ℕ, ∀ n ≥ N, a n = b n

/-- The benchmark equivalence relation `E₁` on `ℕ → (ℕ → Bool)` (eventual equality of columns). -/
abbrev equivE1 (a b : ℕ → ℕ → Bool) : Prop :=
  ∃ N : ℕ, ∀ n ≥ N, a n = b n

/-- A continuous left action of a topological group `G` on a space `X`. -/
abbrev IsContinuousAction {G X : Type} [Group G] [TopologicalSpace G] [TopologicalSpace X]
    (act : G → X → X) : Prop :=
  Continuous (fun p : G × X => act p.1 p.2) ∧
  (∀ x : X, act 1 x = x) ∧
  (∀ g h : G, ∀ x : X, act (g * h) x = act g (act h x))

/-- The orbit equivalence relation of an action `act : G → X → X`. -/
abbrev orbitEquiv {G X : Type} (act : G → X → X) (x y : X) : Prop :=
  ∃ g : G, act g x = y

/-- A Polish group `G` is a *Glimm--Effros group* (Hjorth) if every continuous action of `G` on
a Polish space `X` that has a non-meagre dense orbit is transitive (has only one orbit). -/
abbrev IsGlimmEffrosGroup (G : Type) [Group G] [TopologicalSpace G] : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (act : G → X → X),
    PolishSpace X → IsContinuousAction act →
    (∃ x : X, Dense {y : X | orbitEquiv act x y} ∧ ¬ IsMeagre {y : X | orbitEquiv act x y}) →
    ∀ x y : X, orbitEquiv act x y

/-- A continuous action `act` of `G` on `X` satisfies the *Glimm--Effros dichotomy* if `orbitEquiv
act` is either smooth or admits a Borel reduction from `E₀`. -/
abbrev SatisfiesGlimmEffrosDichotomy {G X : Type} [TopologicalSpace X]
    (act : G → X → X) : Prop :=
  IsSmoothEquiv (orbitEquiv act) ∨ IsBorelReducible equivE0 (orbitEquiv act)

/-- A continuous action `act` of `G` on `X` satisfies the *strong Glimm--Effros dichotomy* if
`{(x, y) | orbitEquiv act x y}` is `G_δ` in `X × X` or `E₀` Borel reduces to `orbitEquiv act`.
-/
abbrev SatisfiesStrongGlimmEffrosDichotomy {G X : Type} [TopologicalSpace X]
    (act : G → X → X) : Prop :=
  IsGδ {p : X × X | orbitEquiv act p.1 p.2} ∨ IsBorelReducible equivE0 (orbitEquiv act)

/-- A Polish group `G` is *CLI* if it admits a compatible complete left-invariant metric. -/
abbrev IsCliPolishGroup (G : Type) [Group G] [t : TopologicalSpace G] : Prop :=
  IsTopologicalGroup G ∧ PolishSpace G ∧
  ∃ m : MetricSpace G, m.toUniformSpace.toTopologicalSpace = t ∧ @CompleteSpace G m.toUniformSpace ∧
    ∀ g x y : G, @dist G m.toDist (g * x) (g * y) = @dist G m.toDist x y

/-- A continuous action `act` of a Polish group `G` on a Polish space `X` is *turbulent* (Hjorth)
if every orbit is dense and meagre and every local orbit `𝒪(x, U, V)` is somewhere dense. -/
abbrev IsTurbulentAction {G X : Type} [Group G] [TopologicalSpace G] [TopologicalSpace X]
    (act : G → X → X) : Prop :=
  IsContinuousAction act ∧
  (∀ x : X, Dense {y : X | orbitEquiv act x y} ∧ IsMeagre {y : X | orbitEquiv act x y}) ∧
  ∀ (x : X) (U : Set X) (V : Set G),
    IsOpen U → x ∈ U → IsOpen V → (1 : G) ∈ V →
    let localOrbit : Set X :=
      {y : X | ∃ (n : ℕ) (xs : Fin (n + 1) → X) (gs : Fin n → G),
        xs 0 = x ∧ xs ⟨n, Nat.lt_succ_self n⟩ = y ∧
        (∀ i : Fin (n + 1), xs i ∈ U) ∧
        (∀ i : Fin n, gs i ∈ V ∧
          act (gs i) (xs ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩) =
            xs ⟨i.val + 1, Nat.succ_lt_succ i.isLt⟩)}
    (interior (closure localOrbit)).Nonempty

/-- The canonical pointwise-convergence Polish topology on `Equiv.Perm ℕ` (`S_∞`). -/
abbrev permNatTop : TopologicalSpace (Equiv.Perm ℕ) :=
  TopologicalSpace.induced (fun σ : Equiv.Perm ℕ => (σ : ℕ → ℕ)) Pi.topologicalSpace

/-- A Borel equivalence relation `E` on a Polish space `X` is *countable* if every equivalence
class is countable. -/
abbrev IsCountableBorelEquiv {X : Type} [TopologicalSpace X] (E : X → X → Prop) : Prop :=
  IsBorelSet {p : X × X | E p.1 p.2} ∧ Equivalence E ∧
  ∀ x : X, {y : X | E x y}.Countable

/-- A Borel subgroup `H` of a Polish group `G` is *polishable* if `H` admits a Polish group
topology generating the same Borel sets as the subspace topology from `G`. -/
abbrev IsPolishableSubgroup {G : Type} [Group G] [t : TopologicalSpace G] (H : Subgroup G) : Prop :=
  ∃ tH : TopologicalSpace H,
    @IsTopologicalGroup H tH _ ∧ @PolishSpace H tH ∧
    ∀ A : Set H, @IsBorelSet H tH A ↔ @IsBorelSet H (@instTopologicalSpaceSubtype G _ t) A

/-- Two points `x, y` of a continuum `K` lie in the same *composant* if they belong to a common
proper subcontinuum of `K`. -/
abbrev SameComposant {K : Type u} [TopologicalSpace K] (x y : K) : Prop :=
  ∃ C : Set K, IsClosed C ∧ IsConnected C ∧ C ≠ univ ∧ x ∈ C ∧ y ∈ C

/-- A Hausdorff topological group `G` is *strictly `o`-bounded* (Hernández / Tkachenko) if player
II has a winning strategy in the `o`-boundedness game: given any sequence of open neighborhoods
`U_n` of `1`, player II chooses finite sets `F_n` (depending only on `U_0, ..., U_n`) so that
`⋃_n (F_n * U_n) = univ`. -/
abbrev IsStrictlyOBoundedGroup (G : Type) [Group G] [TopologicalSpace G] : Prop :=
  IsTopologicalGroup G ∧ T2Space G ∧
  ∃ σ : (List (Set G)) → Finset G,
    ∀ U : ℕ → Set G, (∀ n, IsOpen (U n) ∧ (1 : G) ∈ U n) →
      ∀ g : G, ∃ n : ℕ, ∃ f ∈ σ (List.ofFn (fun i : Fin (n + 1) => U i.val)),
        ∃ u ∈ U n, g = f * u

/-- A space `X` is *pseudo-`ℵ₁`-compact* if every locally finite family of nonempty open subsets
is countable. -/
abbrev IsPseudoAlephOneCompact (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ (ι : Type u) (U : ι → Set X),
    (∀ i, IsOpen (U i) ∧ (U i).Nonempty) → LocallyFinite U → Countable ι

/-- A topological group `G` is *`τ`-stable* (Arhangel'skii / Tkachenko) if every continuous
homomorphic image `H` of `G` that admits a continuous bijection onto a space of weight `≤ τ`
itself has weight `≤ τ`. -/
abbrev IsTauStableGroup (G : Type) [Group G] [TopologicalSpace G] (τ : Cardinal.{0}) : Prop :=
  IsTopologicalGroup G ∧ T2Space G ∧
  ∀ (H : Type) [Group H] [TopologicalSpace H] (φ : G →* H)
    (Y : Type) [TopologicalSpace Y] (ψ : H → Y),
    IsTopologicalGroup H → T2Space H → Continuous φ → Surjective φ →
    T2Space Y → Continuous ψ → Bijective ψ → topWeight Y ≤ τ →
    topWeight H ≤ τ

/-- A topological group `G` is *hereditarily `ℝ`-factorizable* if every subgroup of `G` (with
the subspace topology) is `ℝ`-factorizable. -/
abbrev IsHereditarilyRFactorizable (G : Type u) [Group G] [TopologicalSpace G] : Prop :=
  IsTopologicalGroup G ∧ T2Space G ∧ ∀ H : Subgroup G, IsRFactorizableGroup H

/-- A cardinal `κ` is *Ulam non-measurable* (no free countably complete ultrafilter exists on a
set of cardinality `κ`). -/
abbrev IsUlamNonMeasurable (X : Type) : Prop :=
  ∀ U : Ultrafilter X, (∀ A : ℕ → Set X, (∀ n, A n ∈ U) → (⋂ n, A n) ∈ U) →
    ∃ x : X, U = pure x


/-! ## Section 1: Topological Invariants in Algebraic Environments (Ch. 1, Arhangel'skii) -/

/-- Arhangel'skii Problem 3.10(a) (p. 7): Is every regular first-countable paratopological group
subparacompact? -/
def ArhangelskiiFirstCountableParatopologicalSubparacompact : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → RegularSpace G → T1Space G → FirstCountableTopology G →
    IsSubparacompact G

/-- Arhangel'skii Problem 3.10(b) (p. 7): Is every regular first-countable semitopological group
subparacompact? -/
def ArhangelskiiFirstCountableSemitopologicalSubparacompact : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsSemitopologicalGroup G → RegularSpace G → T1Space G → FirstCountableTopology G →
    IsSubparacompact G

/-- Arhangel'skii Problem 3.11(a) (p. 8): Is every regular first-countable paratopological group
submetrizable? -/
def ArhangelskiiFirstCountableParatopologicalSubmetrizable : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → RegularSpace G → T1Space G → FirstCountableTopology G →
    SubmetrizableSpace G

/-- Arhangel'skii Problem 3.11(b) (p. 8): Is every regular first-countable semitopological group
submetrizable? -/
def ArhangelskiiFirstCountableSemitopologicalSubmetrizable : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsSemitopologicalGroup G → RegularSpace G → T1Space G → FirstCountableTopology G →
    SubmetrizableSpace G

/-- Arhangel'skii Problem 3.17 (p. 8): Let `G` be a regular bisequential paratopological group
whose square `G × G` is Lindelöf. Must `G` be second-countable (equivalently separable
metrizable)? -/
def ArhangelskiiBisequentialParatopologicalSquareLindelofSecondCountable : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → RegularSpace G → T1Space G →
    IsBisequentialSpace G → LindelofSpace (G × G) →
    SecondCountableTopology G

/-- Arhangel'skii Problem 3.18 (p. 8): Must every regular bisequential paratopological group with
a countable network be first-countable? -/
def ArhangelskiiRegularBisequentialParatopologicalCountableNetworkFirstCountable : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → RegularSpace G → T1Space G →
    IsBisequentialSpace G → HasCountableNetwork G →
    FirstCountableTopology G

/-- Arhangel'skii Problem 3.21 (p. 9): Must every compact `G_δ` subspace of a regular
paratopological group be dyadic? -/
def ArhangelskiiCompactGDeltaInParatopologicalGroupDyadic : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (K : Set G),
    IsParatopologicalGroup G → RegularSpace G → T1Space G →
    IsCompact K → IsGδ K → DyadicSpace K

/-- Arhangel'skii Problem 4.4 (p. 11): Is every compact Hausdorff Mal'tsev space a continuous
retract of some compact Hausdorff topological group? -/
def ArhangelskiiCompactMaltsevRetractOfCompactGroup : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    Nonempty X → CompactSpace X → T2Space X → IsMaltsevSpace X →
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (e : X → G) (r : G → X),
      IsTopologicalGroup G ∧ CompactSpace G ∧ T2Space G ∧
      IsEmbedding e ∧ Continuous r ∧ ∀ x : X, r (e x) = x

/-- Arhangel'skii Problem 4.5(a) (p. 11): Is every metrizable Mal'tsev space retral? -/
def ArhangelskiiMetrizableMaltsevIsRetral : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    Nonempty X → MetrizableSpace X → IsMaltsevSpace X → IsRetralSpace X

/-- Arhangel'skii Problem 4.5(b) (p. 11): Is every countable Tychonoff Mal'tsev space retral? -/
def ArhangelskiiCountableMaltsevIsRetral : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    Nonempty X → Countable X → T35Space X → IsMaltsevSpace X → IsRetralSpace X

/-- Arhangel'skii Problem 4.6 (p. 11): Is every Lindelöf `Σ`-space that admits a Mal'tsev
operation retral? -/
def ArhangelskiiMaltsevLindelofSigmaIsRetral : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    Nonempty X → IsLindelofSigmaSpace X → IsMaltsevSpace X → IsRetralSpace X

/-- Arhangel'skii Problem 4.24 (p. 14): Is every Tychonoff rectifiable space retral? -/
def ArhangelskiiTychonoffRectifiableIsRetral : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    Nonempty X → T35Space X → IsRectifiableSpace X → IsRetralSpace X

/-- Arhangel'skii Problem 5.14 (p. 16): Does every extremally disconnected Hausdorff
quasitopological group contain an open abelian subgroup (with elements of order `≤ 2` or
simply an open abelian subgroup)? -/
def ArhangelskiiExtremallyDisconnectedQuasitopologicalClopenAbelianSubgroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsQuasitopologicalGroup G → T2Space G → ExtremallyDisconnected G →
    ∃ H : Subgroup G, IsOpen (H : Set G) ∧ ∀ a ∈ H, ∀ b ∈ H, a * b = b * a

/-- Arhangel'skii Problem 5.16 (p. 16): Does there exist in ZFC a non-discrete Hausdorff
submaximal topological group? -/
def ArhangelskiiZfcNondiscreteSubmaximalGroup : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    IsTopologicalGroup G ∧ T2Space G ∧ ¬ DiscreteTopology G ∧ IsSubmaximalSpace G

/-- Protasov / Arhangel'skii Problem 5.38 (p. 21): Is the product of any two non-discrete
Hausdorff topological groups resolvable? -/
def ProtasovProductTwoNondiscreteGroupsResolvable : Prop :=
  ∀ (G H : Type) [Group G] [Group H] [TopologicalSpace G] [TopologicalSpace H],
    IsTopologicalGroup G → T2Space G → ¬ DiscreteTopology G →
    IsTopologicalGroup H → T2Space H → ¬ DiscreteTopology H →
    IsResolvableSpace (G × H)

/-- Arhangel'skii Problem 5.39 (p. 21): Must every regular extremally disconnected
paratopological group be a topological group? -/
def ArhangelskiiExtremallyDisconnectedRegularParatopologicalIsGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → RegularSpace G → T1Space G → ExtremallyDisconnected G →
    IsTopologicalGroup G

/-- Arhangel'skii Problem 5.40 (p. 21): Does there exist in ZFC a non-discrete regular
extremally disconnected paratopological group? -/
def ArhangelskiiZfcNondiscreteExtremallyDisconnectedRegularParatopological : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    IsParatopologicalGroup G ∧ RegularSpace G ∧ T1Space G ∧
    ¬ DiscreteTopology G ∧ ExtremallyDisconnected G

/-- Arhangel'skii Problem 6.5 (p. 24): For every Moscow Hausdorff topological group `G`, does
its Dieudonné completion coincide with the `G_δ`-closure of `G` in its Raĭkov completion? -/
def ArhangelskiiMoscowGroupDieudonneEqGDeltaClosureRaikov : Prop :=
  ∀ (G R : Type) [Group G] [Group R] [TopologicalSpace G] [TopologicalSpace R] (j : G →* R),
    IsTopologicalGroup G → T2Space G → IsMoscowSpace G →
    IsRaikovCompletion G R j →
    IsDieudonneCompletion G (gDeltaClosure (range j))
      (fun x : G => ⟨j x, fun _ _ h => ⟨j x, h, x, rfl⟩⟩)

/-- Arhangel'skii Problem 6.7 (p. 25): Is every `C`-embedded subgroup of a Moscow Hausdorff
topological group itself a Moscow space? -/
def ArhangelskiiCEmbeddedSubgroupMoscowGroupIsMoscow : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (H : Subgroup G),
    IsTopologicalGroup G → T2Space G → IsMoscowSpace G →
    IsCEmbedded (H : Set G) → IsMoscowSpace H

/-- Arhangel'skii Problem 6.8 (p. 25): Does every Hausdorff topological group embed as a
topological subgroup into some Moscow Hausdorff topological group? -/
def ArhangelskiiEveryGroupEmbedsInMoscowGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G →
    ∃ (H : Type) (_ : Group H) (_ : TopologicalSpace H) (φ : G →* H),
      IsTopologicalGroup H ∧ T2Space H ∧ IsMoscowSpace H ∧ IsEmbedding (φ : G → H)

/-- Arhangel'skii Problem 6.12 (p. 26): Is every Raĭkov-complete Hausdorff topological group
projectively Moscow? -/
def ArhangelskiiRaikovCompleteGroupProjectivelyMoscow : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsRaikovCompleteGroup G → IsProjectivelyMoscow G

/-- Tkachenko / Arhangel'skii Problem 6.13 (p. 27): Is every `ω`-narrow Hausdorff topological
group a `PT`-group? -/
def TkacenkoOmegaNarrowGroupIsPTGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → IsOmegaNarrowGroup G → IsPTGroup G

/-- Tkachenko / Arhangel'skii Problem 6.14 (p. 27): Is every Hausdorff topological group with
countable cellularity (ccc) `ℝ`-factorizable? -/
def TkacenkoCccGroupIsRFactorizable : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → topCellularity G ≤ ℵ₀ →
    IsRFactorizableGroup G

/-- Arhangel'skii Problem 6.18 (p. 28): If `{G_n : n ∈ ℕ}` is a countable family of `PT`-groups
whose product is a `PT`-group (or arbitrary countable product of `PT`-groups), does the
Dieudonné completion commute with the countable product? -/
def ArhangelskiiCountableProductPTGroupDieudonneCommutes : Prop :=
  ∀ (G μG : ℕ → Type) [∀ n, Group (G n)] [∀ n, TopologicalSpace (G n)]
    [∀ n, TopologicalSpace (μG n)] (i : ∀ n, G n → μG n),
    (∀ n, IsPTGroup (G n)) →
    (∀ n, IsDieudonneCompletion (G n) (μG n) (i n)) →
    IsDieudonneCompletion (∀ n, G n) (∀ n, μG n) (fun x n => i n (x n))

/-- Arhangel'skii Problem 6.21(a) (p. 30): If `G` is a countably tight Hausdorff topological
group, must `G × G` be a Moscow space? -/
def ArhangelskiiCountablyTightGroupSquareMoscow : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → CountablyTightSpace G →
    IsMoscowSpace (G × G)

/-- Arhangel'skii Problem 6.21(b) (p. 30): If `G` is a countably tight Hausdorff topological
group, must `G × G` be a `PT`-group? -/
def ArhangelskiiCountablyTightGroupSquarePT : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → CountablyTightSpace G →
    IsPTGroup (G × G)

/-- Arhangel'skii Problem 6.21(c) (p. 30): If `G` is a countably tight Hausdorff topological
group, must `G × G` have countable `o`-tightness? -/
def ArhangelskiiCountablyTightGroupSquareCountableOTightness : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → CountablyTightSpace G →
    HasCountableOTightness (G × G)

/-- Arhangel'skii Problem 6.22(a) (p. 30): If `G` is an extremally disconnected Hausdorff
topological group, must `G × G` be a Moscow space? -/
def ArhangelskiiExtremallyDisconnectedGroupSquareMoscow : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → ExtremallyDisconnected G →
    IsMoscowSpace (G × G)

/-- Arhangel'skii Problem 6.22(b) (p. 30): If `G` is an extremally disconnected Hausdorff
topological group, must `G × G` be a `PT`-group? -/
def ArhangelskiiExtremallyDisconnectedGroupSquarePT : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → ExtremallyDisconnected G →
    IsPTGroup (G × G)

/-- Arhangel'skii Problem 6.22(c) (p. 30): If `G` is an extremally disconnected Hausdorff
topological group, must `G × G` have countable `o`-tightness? -/
def ArhangelskiiExtremallyDisconnectedGroupSquareCountableOTightness : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → ExtremallyDisconnected G →
    HasCountableOTightness (G × G)

/-- Arhangel'skii Problem 6.23 (p. 30): If `G` is an extremally disconnected Hausdorff
topological group and `K` is a compact Hausdorff topological group, must `G × K` be a Moscow
space? -/
def ArhangelskiiExtremallyDisconnectedTimesCompactGroupMoscow : Prop :=
  ∀ (G K : Type) [Group G] [Group K] [TopologicalSpace G] [TopologicalSpace K],
    IsTopologicalGroup G → T2Space G → ExtremallyDisconnected G →
    IsTopologicalGroup K → CompactSpace K → T2Space K →
    IsMoscowSpace (G × K)

/-- Yashchenko / Arhangel'skii Problem 6.24 (p. 31): Does every Moscow Hausdorff topological
group have countable `o`-tightness? -/
def YashchenkoMoscowGroupCountableOTightness : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → IsMoscowSpace G →
    HasCountableOTightness G

/-- Arhangel'skii Problem 6.25 (p. 31): Does every dense subgroup of a Hausdorff topological
group of countable `o`-tightness also have countable `o`-tightness? -/
def ArhangelskiiDenseSubgroupCountableOTightnessGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (H : Subgroup G),
    IsTopologicalGroup G → T2Space G → HasCountableOTightness G →
    Dense (H : Set G) → HasCountableOTightness H

/-- Arhangel'skii Problem 7.22(a) (p. 35): Is the Markov free topological group `F(X)` of every
first-countable Tychonoff space `X` a Moscow space? -/
def ArhangelskiiFreeGroupFirstCountableIsMoscow : Prop :=
  ∀ (X F : Type) [TopologicalSpace X] [Group F] [TopologicalSpace F] (ι : X → F),
    FirstCountableTopology X → IsFreeTopologicalGroup X F ι → IsMoscowSpace F

/-- Arhangel'skii Problem 7.22(b) (p. 35): Is the free abelian topological group `A(X)` of every
first-countable Tychonoff space `X` a Moscow space? -/
def ArhangelskiiFreeAbelianGroupFirstCountableIsMoscow : Prop :=
  ∀ (X A : Type) [TopologicalSpace X] [CommGroup A] [TopologicalSpace A] (ι : X → A),
    FirstCountableTopology X → IsFreeAbelianTopologicalGroup X A ι → IsMoscowSpace A

/-- Arhangel'skii Problem 7.28 (p. 36): If `X` is a first-countable Tychonoff space, is `F(X)`
`C`-embedded in its Dieudonné completion (equivalently, is `F(X)` a `PT`-group or `C`-embedded
in `F(μX)`)? -/
def ArhangelskiiFreeGroupFirstCountableCEmbeddedInDieudonne : Prop :=
  ∀ (X F μF : Type) [TopologicalSpace X] [Group F] [TopologicalSpace F]
    [TopologicalSpace μF] (ι : X → F) (i : F → μF),
    FirstCountableTopology X → IsFreeTopologicalGroup X F ι →
    IsDieudonneCompletion F μF i → IsCEmbedded (range i)

/-- Arhangel'skii Problem 7.31(a) (p. 37): If `X` is a paracompact `p`-space, must its Markov
free topological group `F(X)` be paracompact? -/
def ArhangelskiiFreeGroupParacompactPSpaceParacompact : Prop :=
  ∀ (X F : Type) [TopologicalSpace X] [Group F] [TopologicalSpace F] (ι : X → F),
    IsParacompactArhangelskiiPSpace X → IsFreeTopologicalGroup X F ι → ParacompactSpace F

/-- Arhangel'skii Problem 7.31(b) (p. 37): If `X = M × K` is the product of a metrizable space
and a compact Hausdorff space, must its Markov free topological group `F(X)` be paracompact? -/
def ArhangelskiiFreeGroupMetrizableTimesCompactParacompact : Prop :=
  ∀ (M K F : Type) [TopologicalSpace M] [TopologicalSpace K] [Group F] [TopologicalSpace F]
    (ι : M × K → F),
    MetrizableSpace M → CompactSpace K → T2Space K →
    IsFreeTopologicalGroup (M × K) F ι → ParacompactSpace F

/-- Arhangel'skii Problem 10.4(b) (p. 42): Does every Tychonoff countably tight space embed as
a subspace into some countably tight Hausdorff topological group? -/
def ArhangelskiiCountablyTightEmbedsInCountablyTightGroup : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CountablyTightSpace X →
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (e : X → G),
      IsTopologicalGroup G ∧ T2Space G ∧ CountablyTightSpace G ∧ IsEmbedding e

/-- Arhangel'skii Problem 10.6(a) (p. 42): Is the product of any family of countably tight
Hausdorff topological groups a Moscow space? -/
def ArhangelskiiProductCountablyTightGroupsMoscow : Prop :=
  ∀ (ι : Type) (G : ι → Type) [∀ i, Group (G i)] [∀ i, TopologicalSpace (G i)],
    (∀ i, IsTopologicalGroup (G i) ∧ T2Space (G i) ∧ CountablyTightSpace (G i)) →
    IsMoscowSpace (∀ i, G i)

/-- Arhangel'skii Problem 10.6(b) (p. 42): Does the product of any family of countably tight
Hausdorff topological groups have countable `o`-tightness? -/
def ArhangelskiiProductCountablyTightGroupsCountableOTightness : Prop :=
  ∀ (ι : Type) (G : ι → Type) [∀ i, Group (G i)] [∀ i, TopologicalSpace (G i)],
    (∀ i, IsTopologicalGroup (G i) ∧ T2Space (G i) ∧ CountablyTightSpace (G i)) →
    HasCountableOTightness (∀ i, G i)

/-- Arhangel'skii Problem 10.7 (p. 42): If `G` is a Moscow Hausdorff topological group, must
`G × G` be a `PT`-group? -/
def ArhangelskiiMoscowGroupSquareIsPT : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → IsMoscowSpace G → IsPTGroup (G × G)

/-- Arhangel'skii Problem 10.8 (p. 42): If `G` is a `PT`-group, must `G × G` be a `PT`-group? -/
def ArhangelskiiPTGroupSquareIsPT : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsPTGroup G → IsPTGroup (G × G)

/-- Arhangel'skii--Hušek Problem 10.10 (p. 43): Must the Dieudonné completion of every
Hausdorff topological group be homogeneous? -/
def ArhangelskiiHusekDieudonneCompletionGroupHomogeneous : Prop :=
  ∀ (G μG : Type) [Group G] [TopologicalSpace G] [TopologicalSpace μG] (i : G → μG),
    IsTopologicalGroup G → T2Space G → IsDieudonneCompletion G μG i →
    IsHomogeneousSpace μG

/-- Arhangel'skii--Hušek Problem 10.11 (p. 43): Is the product of two pseudocompact Tychonoff
quasitopological groups necessarily pseudocompact? -/
def ArhangelskiiHusekProductPseudocompactQuasitopologicalGroups : Prop :=
  ∀ (G H : Type) [Group G] [Group H] [TopologicalSpace G] [TopologicalSpace H],
    IsQuasitopologicalGroup G → T35Space G → PseudocompactSpace G →
    IsQuasitopologicalGroup H → T35Space H → PseudocompactSpace H →
    PseudocompactSpace (G × H)

/-- Shakhmatov / Arhangel'skii Problem 10.12 (p. 43): Does there exist a topological field whose
underlying space is a Dowker space? -/
def ShakhmatovDowkerTopologicalField : Prop :=
  ∃ (K : Type) (_ : Field K) (_ : TopologicalSpace K),
    IsTopologicalField K ∧ IsDowkerSpace K

/-- Arhangel'skii Problem 10.14 (p. 43): Does there exist in ZFC a countable regular
Fréchet--Urysohn paratopological group that is not first-countable? -/
def ArhangelskiiZfcCountableRegularFrechetParatopologicalNonFirstCountable : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    Countable G ∧ IsParatopologicalGroup G ∧ RegularSpace G ∧ T1Space G ∧
    FrechetUrysohnSpace G ∧ ¬ FirstCountableTopology G

/-- Shakhmatov / Arhangel'skii Problem 10.15 (p. 43): Must every topological field with
countable cellularity (ccc) be separable? -/
def ShakhmatovCccTopologicalFieldSeparable : Prop :=
  ∀ (K : Type) [Field K] [TopologicalSpace K],
    IsTopologicalField K → topCellularity K ≤ ℵ₀ → SeparableSpace K

/-- Shakhmatov / Arhangel'skii Problem 10.17 (p. 44) & Shakhmatov Question 7.5 (p. 477): Must
every countably compact sequential Hausdorff topological group be Fréchet--Urysohn? -/
def ShakhmatovCountablyCompactSequentialGroupFrechet : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → CountablyCompactSpace G → SequentialSpace G →
    FrechetUrysohnSpace G

/-- Arhangel'skii Problem 10.18(a) (p. 44): Must every countably compact sequential Hausdorff
topological group be `ω`-monolithic? -/
def ArhangelskiiCountablyCompactSequentialGroupOmegaMonolithic : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → CountablyCompactSpace G → SequentialSpace G →
    IsMonolithicSpace G

/-- Arhangel'skii Problem 10.18(b) (p. 44): Must every countably compact sequential Hausdorff
topological group be `ω`-bounded? -/
def ArhangelskiiCountablyCompactSequentialGroupOmegaBounded : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → CountablyCompactSpace G → SequentialSpace G →
    IsOmegaBounded G

/-- Arhangel'skii Problem 10.19 (p. 44): Does there exist in ZFC a non-metrizable
Raĭkov-complete Fréchet--Urysohn Hausdorff topological group? -/
def ArhangelskiiZfcNonmetrizableRaikovCompleteFrechetGroup : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    IsRaikovCompleteGroup G ∧ FrechetUrysohnSpace G ∧ ¬ MetrizableSpace G

/-- Arhangel'skii Problem 10.20 (p. 44): Must every `ω`-monolithic Raĭkov-complete
Fréchet--Urysohn Hausdorff topological group be metrizable? -/
def ArhangelskiiOmegaMonolithicRaikovCompleteFrechetGroupMetrizable : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsRaikovCompleteGroup G → IsMonolithicSpace G → FrechetUrysohnSpace G →
    MetrizableSpace G

/-- Arhangel'skii Problem 10.21(a) (p. 44): Does every compact Hausdorff topological group
contain a `G_δ`-dense countably tight subspace? -/
def ArhangelskiiCompactGroupGDeltaDenseCountablyTight : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → CompactSpace G → T2Space G →
    ∃ Y : Set G, (∀ U : Set G, IsGδ U → U.Nonempty → (U ∩ Y).Nonempty) ∧
      CountablyTightSpace Y

/-- Arhangel'skii Problem 10.21(b) (p. 44): Does every compact Hausdorff topological group
contain a dense Fréchet--Urysohn subspace? -/
def ArhangelskiiCompactGroupDenseFrechetSubspace : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → CompactSpace G → T2Space G →
    ∃ Y : Set G, Dense Y ∧ FrechetUrysohnSpace Y

/-- Arhangel'skii Unnumbered Problem (p. 46): Does there exist a non-discrete minimal Hausdorff
topological `P`-group (i.e., a minimal Hausdorff topological group in which every `G_δ` set is
open)? -/
def ArhangelskiiMinimalPGroupExists : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    IsTopologicalGroup G ∧ T2Space G ∧ IsMinimalGroup G ∧
    IsPSpace G ∧ ¬ DiscreteTopology G

/-- Arhangel'skii Problem 10.26(a) (p. 46): Is every minimal Hausdorff topological group a
`PT`-group? -/
def ArhangelskiiMinimalGroupIsPT : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → IsMinimalGroup G → IsPTGroup G

/-- Arhangel'skii Problem 10.26(b) (p. 46): Is every minimal Hausdorff topological group a
Moscow space? -/
def ArhangelskiiMinimalGroupIsMoscow : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → IsMinimalGroup G → IsMoscowSpace G

/-! ## Section 2: Generalized Ordered Spaces (Ch. 3, Bennett--Lutzer) -/

/-- Bennett--Lutzer Question 3.4 (p. 88): Is every weakly perfect GO-space hereditarily weakly
perfect? -/
def BennettLutzerWeaklyPerfectGOHereditarilyWeaklyPerfect : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (Y : Set X),
    IsGOSpace X → IsWeaklyPerfectSpace X → IsWeaklyPerfectSpace Y

/-- Bennett--Lutzer Question 5.21 (p. 102): Does the Sorgenfrey line admit a LOTS extension
having a continuous separating family? -/
def BennettLutzerSorgenfreyLotsExtensionContinuousSeparatingFamily : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y),
    IsLotsExtension SorgenfreyLine Y ∧ HasContinuousSeparatingFamily Y

/-- Bennett--Lutzer Question 5.22 (p. 102): Does there exist in ZFC a non-metrizable perfect
LOTS with a continuous separating family? -/
def BennettLutzerZfcNonmetrizablePerfectLotsContinuousSeparatingFamily : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsLots X ∧ IsPerfectTopSpace X ∧ HasContinuousSeparatingFamily X ∧ ¬ MetrizableSpace X

/-- Bennett--Lutzer Question 5.23 (p. 102): Does there exist in ZFC a GO-space with a continuous
separating family that has no LOTS extension with a continuous separating family? -/
def BennettLutzerZfcGOWithContinuousSeparatingFamilyLostInExtension : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsGOSpace X ∧ HasContinuousSeparatingFamily X ∧
    ∀ (Y : Type) [TopologicalSpace Y], IsLotsExtension X Y → ¬ HasContinuousSeparatingFamily Y

/-- Kemoto--Smith--Szeptycki / Bennett--Lutzer (p. 108): Is every countably paracompact
subspace of `ω₁ × ω₁` normal? -/
def KemotoSmithSzeptyckiCountablyParacompactSubspaceOmega1SquareNormal : Prop :=
  letI : TopologicalSpace OrdinalCombinatorics.OmegaOne :=
    Preorder.topology OrdinalCombinatorics.OmegaOne
  ∀ Y : Set (OrdinalCombinatorics.OmegaOne × OrdinalCombinatorics.OmegaOne),
    CountablyParacompactSpace Y → NormalSpace Y

/-! ## Section 3: Banach Space Topology and Radon--Nikodým Compacta (Ch. 7, Godefroy) -/

/-- Godefroy (after Theorem 2.3, p. 182): If a compact Hausdorff space `K` is the union of two
closed Radon--Nikodým compact subspaces, must `K` itself be Radon--Nikodým compact? -/
def GodefroyUnionTwoRadonNikodymCompactaIsRadonNikodym : Prop :=
  ∀ (K : Type) [TopologicalSpace K] (A B : Set K),
    CompactSpace K → T2Space K → IsClosed A → IsClosed B → A ∪ B = univ →
    IsRadonNikodymCompact A → IsRadonNikodymCompact B →
    IsRadonNikodymCompact K

/-- Namioka--Pol / Godefroy (after Theorem 3.3, p. 185): Does there exist in ZFC a scattered
Namioka compact Hausdorff space `K` whose Banach space `C(K)` admits no equivalent Kadec norm?
-/
def NamiokaPolZfcScatteredNamiokaCompactNoKadecNorm : Prop :=
  ∃ (K : Type) (_ : TopologicalSpace K),
    CompactSpace K ∧ T2Space K ∧ ScatteredSpace K ∧ HasNamiokaProperty K ∧
    ∀ (V : Type) [NormedAddCommGroup V] [NormedSpace ℝ V] (Φ : C(K, ℝ) ≃ V),
      CompleteSpace V →
      (∀ f g h : C(K, ℝ), (∀ x, h x = f x + g x) → Φ h = Φ f + Φ g) →
      (∀ (c : ℝ) (f h : C(K, ℝ)), (∀ x, h x = c * f x) → Φ h = c • Φ f) →
      (∀ (f : C(K, ℝ)) (r : ℝ), 0 ≤ r → ((∀ x, |f x| ≤ r) ↔ ‖Φ f‖ ≤ r)) →
      ¬ HasKadecNorm V

/-- Godefroy Problem 3.4 (p. 185): Does there exist a Baire space `B`, a compact Hausdorff space
`K`, and a separately continuous function `f : B × K → ℝ` that has no point of joint continuity
in `B × K`? -/
def GodefroyBaireTimesCompactSeparatelyContinuousNoJointContinuity : Prop :=
  ∃ (B K : Type) (_ : TopologicalSpace B) (_ : TopologicalSpace K) (f : B × K → ℝ),
    BaireSpace B ∧ CompactSpace K ∧ T2Space K ∧
    (∀ b : B, Continuous (fun k : K => f (b, k))) ∧
    (∀ k : K, Continuous (fun b : B => f (b, k))) ∧
    ∀ p : B × K, ¬ ContinuousAt f p

/-- Talagrand / Godefroy (after Theorem 3.7, p. 188): Does there exist a real Banach space `V`
whose canonical image in its bidual `(V**, w*)` is a Borel subset yet is not a `K_{σδ}` subset?
-/
def TalagrandBanachBorelInBidualNotKSigmaDelta : Prop :=
  ∃ (V : Type) (_ : NormedAddCommGroup V) (_ : NormedSpace ℝ V),
    CompleteSpace V ∧
    let J : Set ((V →L[ℝ] ℝ) →L[ℝ] ℝ) := {Φ | ∃ v : V, ∀ φ : V →L[ℝ] ℝ, Φ φ = φ v}
    @IsBorelSet _ (weakStarTop (V →L[ℝ] ℝ)) J ∧
    ¬ @IsKSigmaDeltaSet _ (weakStarTop (V →L[ℝ] ℝ)) J

/-! ## Section 4: Metrizable Spaces and Generalizations (Ch. 8, Gruenhage) -/

/-- Gruenhage (Section 2, p. 204): Does every metrizable space with no nonempty compact open
subset admit a Tychonoff connectification (a connected Tychonoff space containing it densely)?
-/
def GruenhageMetrizableNoCompactOpenTychonoffConnectification : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    MetrizableSpace X → (∀ U : Set X, IsOpen U → U.Nonempty → ¬ IsCompact U) →
    ∃ (Y : Type) (_ : TopologicalSpace Y) (e : X → Y),
      T35Space Y ∧ ConnectedSpace Y ∧ IsEmbedding e ∧ Dense (range e)

/-- Vaughan / Gruenhage (Section 2, p. 205): In ZFC, for every cardinal `κ > c`, does there
exist an ultrametric space of weight `κ` that isometrically embeds every ultrametric space of
cardinality `κ`? -/
def VaughanZfcUniversalUltrametricSpaceMinimalWeight : Prop :=
  ∀ κ : Type, Cardinal.continuum.{0} < #κ →
    ∃ (U : Type) (mU : MetricSpace U),
      IsUltrametric mU ∧ @topWeight U mU.toUniformSpace.toTopologicalSpace = #κ ∧
      ∀ (X : Type) (mX : MetricSpace X), IsUltrametric mX → #X = #κ →
        ∃ e : X → U, ∀ x y : X, @dist U mU.toDist (e x) (e y) = @dist X mX.toDist x y

/-- Nagata / Gruenhage (Section 2, p. 205): Does every metrizable space admit a compatible
metric `d` such that `X` has a `σ`-discrete base consisting of open `d`-balls? -/
def NagataMetrizableSigmaDiscreteOpenBallBase : Prop :=
  ∀ (X : Type) [t : TopologicalSpace X], MetrizableSpace X →
    ∃ (m : MetricSpace X) (𝓑 : ℕ → Set (Set X)),
      m.toUniformSpace.toTopologicalSpace = t ∧
      (∀ n, IsDiscreteFamily (fun B : 𝓑 n => B.val)) ∧
      (∀ n, ∀ B ∈ 𝓑 n, ∃ (x : X) (r : ℝ), 0 < r ∧ B = {y : X | @dist X m.toDist x y < r}) ∧
      IsTopologicalBasis (⋃ n, 𝓑 n)

/-- Hattori--Ohta / Gruenhage (Section 2, p. 205): Must every separable metrizable space with
the unique midset property (UMP) embed into the real line `ℝ`? -/
def HattoriOhtaSeparableMetricUniqueMidsetEmbedsInReal : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    SeparableSpace X → MetrizableSpace X → HasUniqueMidsetProperty X →
    ∃ e : X → ℝ, IsEmbedding e

/-- Tamano / Gruenhage (Section 3, p. 206): Is a regular `T₁` space having a cover by closed
countably compact sets with a `σ`-discrete closed network for the cover necessarily a Nagami
`Σ`-space (i.e., with a `σ`-locally finite closed network)? -/
def TamanoSigmaSpaceSigmaDiscreteClosedNetworkEquivalence : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X →
    (∃ (𝒞 : Set (Set X)) (ℱ : ℕ → Set (Set X)),
      (⋃₀ 𝒞 = univ) ∧ (∀ C ∈ 𝒞, IsClosed C ∧ CountablyCompactSpace C) ∧
      (∀ n, (∀ F ∈ ℱ n, IsClosed F) ∧ IsDiscreteFamily (fun F : ℱ n => F.val)) ∧
      ∀ C ∈ 𝒞, ∀ U : Set X, IsOpen U → C ⊆ U → ∃ n, ∃ F ∈ ℱ n, C ⊆ F ∧ F ⊆ U) →
    IsNagamiSigmaSpace X

/-- Gruenhage (Section 3, p. 206): If `X` is a Tychonoff space such that `C_p(X)` is a
Lindelöf `Σ`-space and has `ω₁` as a caliber, must `X` be cosmic? -/
def GruenhageCpLindelofSigmaCaliberAlephOneImpliesCosmic : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → IsLindelofSigmaSpace (CpSpace X) →
    HasCaliber (CpSpace X) OrdinalCombinatorics.OmegaOne →
    IsCosmicSpace X

/-- Arhangel'skii / Gruenhage (Section 3, p. 206): If `X` is a Tychonoff space such that
`C_p(X)` is a `σ`-space, must both `X` and `C_p(X)` be cosmic? -/
def ArhangelskiiCpSigmaSpaceImpliesCosmic : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → IsSigmaSpace (CpSpace X) →
    IsCosmicSpace X ∧ IsCosmicSpace (CpSpace X)

/-- Gruenhage (Section 5, p. 209): Is the compact-open function space `C_k(ℚ)` over the
rationals stratifiable? -/
def GruenhageCkRationalsStratifiable : Prop :=
  IsStratifiableSpace C(ℚ, ℝ)

/-- Arhangel'skii / Gruenhage (Section 5, p. 209): Must the Markov free topological group `F(X)`
of every stratifiable space `X` be stratifiable? -/
def ArhangelskiiFreeGroupStratifiableIsStratifiable : Prop :=
  ∀ (X F : Type) [TopologicalSpace X] [Group F] [TopologicalSpace F] (ι : X → F),
    IsStratifiableSpace X → IsFreeTopologicalGroup X F ι → IsStratifiableSpace F

/-- Vaughan / Gruenhage (Section 6, p. 210): For an uncountable regular cardinal `κ` (e.g.
`ω_μ` with `μ > 0`), must every `T₁` space that is stratifiable over `κ` (and not over any
smaller cardinal, or in particular every `ω_μ`-stratifiable space) be ultraparacompact? -/
def VaughanOmegaMuStratifiableUltraparacompact : Prop :=
  ∀ (X κ : Type) [TopologicalSpace X] [LinearOrder κ],
    T1Space X → WellFounded (fun a b : κ => a < b) →
    ℵ₀ < #κ → (∀ S : Set κ, #S < #κ → ∃ u : κ, ∀ a ∈ S, a ≤ u) →
    IsStratifiableOver X κ → (¬ IsStratifiableSpace X) →
    IsUltraparacompact X

/-- Kodama / Gruenhage (Section 9, p. 215): Does there exist in ZFC a family of Lašnev spaces
whose `Σ`-product is not normal? -/
def GruenhageKodamaZfcNonNormalSigmaProductLasnevSpaces : Prop :=
  ∃ (ι : Type) (X : ι → Type) (_ : ∀ i, TopologicalSpace (X i)) (p : ∀ i, X i),
    (∀ i, IsLasnevSpace (X i)) ∧
    ¬ NormalSpace {x : ∀ i, X i // {i : ι | x i ≠ p i}.Countable}

/-- Koszmider / Gruenhage (Section 9, p. 215): Is the product `S(2^c)² × ω₁` non-normal in
ZFC? -/
def KoszmiderZfcSequentialFanTwoPowCSquareTimesOmegaOneNonNormal : Prop :=
  letI : TopologicalSpace (SeqFanType (Set ℝ)) := seqFanTop (Set ℝ)
  letI : TopologicalSpace OrdinalCombinatorics.OmegaOne :=
    Preorder.topology OrdinalCombinatorics.OmegaOne
  ¬ NormalSpace ((SeqFanType (Set ℝ) × SeqFanType (Set ℝ)) × OrdinalCombinatorics.OmegaOne)

/-- Ismail--Szymański / Gruenhage (Section 10, p. 216): Can a perfect surjection raise the
metrizability number of a compact Hausdorff space with `m(X) = ℵ₀`? -/
def IsmailSzymanskiPerfectMapRaisesCompactCountableMetrizabilityNumber : Prop :=
  ∃ (X Y : Type) (_ : TopologicalSpace X) (_ : TopologicalSpace Y) (f : X → Y),
    CompactSpace X ∧ T2Space X ∧ T2Space Y ∧
    IsPerfectMap f ∧ Surjective f ∧
    metrizabilityNumber X = ℵ₀ ∧ ℵ₀ < metrizabilityNumber Y

/-- Ismail--Szymański / Gruenhage (Section 10, p. 216): Can a perfect surjection raise an
infinite metrizability number of a locally compact Hausdorff space? -/
def IsmailSzymanskiPerfectMapRaisesLocallyCompactInfiniteMetrizabilityNumber : Prop :=
  ∃ (X Y : Type) (_ : TopologicalSpace X) (_ : TopologicalSpace Y) (f : X → Y),
    LocallyCompactSpace X ∧ T2Space X ∧ T2Space Y ∧
    IsPerfectMap f ∧ Surjective f ∧
    ℵ₀ ≤ metrizabilityNumber X ∧ metrizabilityNumber X < metrizabilityNumber Y

/-- van Douwen--Lutzer--Pelant--Reed / Gruenhage (Section 10, p. 216): Does every regular `T₁`
space with a point-countable base have metrizability number at most the continuum `c`? -/
def VanDouwenLutzerPelantReedPointCountableBaseMetrizabilityNumberLeC : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → HasPointCountableBase X →
    metrizabilityNumber X ≤ Cardinal.continuum.{0}

/-- Arhangel'skii / Gruenhage Problem 11.2 (p. 216): Are there no regular symmetrizable
`L`-spaces (equivalently, is every regular hereditarily Lindelöf symmetrizable space
separable)? -/
def ArhangelskiiConsistentNoSymmetrizableLSpace : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → IsSymmetrizableSpace X →
    (∀ Y : Set X, LindelofSpace Y) → SeparableSpace X

/-- Davis / Gruenhage Problem 11.3(a) (p. 217): Does there exist a symmetrizable Dowker space?
-/
def DavisSymmetrizableDowkerSpace : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), IsSymmetrizableSpace X ∧ IsDowkerSpace X

/-- Arhangel'skii / Gruenhage Problem 11.6(a) (p. 217): Is Arhangel'skii's class `MOBI`
preserved by perfect surjections onto Hausdorff spaces? -/
def ArhangelskiiMobiPreservedByPerfectMaps : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
    InMobiClass X → T2Space Y → IsPerfectMap f → Surjective f → InMobiClass Y

/-- Arhangel'skii / Gruenhage Problem 11.6(b) (p. 217): Does there exist a fixed finite `n` such
that every space in `MOBI` belongs to the `n`-th generation of `MOBI`? -/
def ArhangelskiiMobiFiniteGenerationBound : Prop :=
  ∃ n : ℕ, ∀ (X : Type) [TopologicalSpace X], InMobiClass X → InMobiGen n X

/-- Michael / Gruenhage Problem 11.7 (p. 218): Is every space in the smallest class `ℳ#`
containing all metrizable spaces and closed under closed subspaces, closed continuous images
(onto regular `T₁` spaces), perfect preimages, and countable products necessarily paracompact?
-/
def MichaelSmallestClosedClassMSharpParacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    (∀ 𝒞 : (∀ (Y : Type) [TopologicalSpace Y], Prop),
      (∀ (Y : Type) [TopologicalSpace Y], MetrizableSpace Y → 𝒞 Y) →
      (∀ (Y : Type) [TopologicalSpace Y] (F : Set Y), 𝒞 Y → IsClosed F → 𝒞 F) →
      (∀ (Y Z : Type) [TopologicalSpace Y] [TopologicalSpace Z] (f : Y → Z),
        𝒞 Y → RegularSpace Z → T1Space Z → Continuous f → IsClosedMap f → Surjective f → 𝒞 Z) →
      (∀ (Y Z : Type) [TopologicalSpace Y] [TopologicalSpace Z] (f : Y → Z),
        𝒞 Z → T2Space Y → IsPerfectMap f → Surjective f → 𝒞 Y) →
      (∀ (Y : ℕ → Type) [∀ n, TopologicalSpace (Y n)], (∀ n, 𝒞 (Y n)) → 𝒞 (∀ n, Y n)) →
      𝒞 X) →
    ParacompactSpace X

/-- Gruenhage (after Problem 11.7, p. 218): Is the product of two paracompact `Σ#`-spaces
necessarily paracompact? -/
def GruenhageProductTwoParacompactSigmaSharpSpacesParacompact : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    ParacompactSpace X → IsSigmaSharpSpace X →
    ParacompactSpace Y → IsSigmaSharpSpace Y →
    ParacompactSpace (X × Y)

/-- Reed / Gruenhage Problem 11.9 (p. 218): Does there exist in ZFC a regular perfect
first-countable space with no `σ`-discrete dense subset? -/
def ReedZfcRegularPerfectFirstCountableNoSigmaDiscreteDense : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧ T1Space X ∧ IsPerfectTopSpace X ∧ FirstCountableTopology X ∧
    ∀ D : ℕ → Set X, (∀ n, IsDiscrete (D n)) → ¬ Dense (⋃ n, D n)

/-! ## Section 5: Topological Semigroups and `βS` (Ch. 9, Hindman--Strauss) -/

/-- Hindman--Strauss (Section 3, p. 233): Does there exist in ZFC a discrete abelian group `G`
of Ulam non-measurable cardinality and a point `(p, q) ∈ G* × G*` at which the semigroup
operation `βG × βG → βG` is jointly continuous? -/
def HindmanStraussZfcJointContinuityPointBetaAbelianRemainder : Prop :=
  ∃ (G : Type) (_ : CommGroup G) (mul : Ultrafilter G → Ultrafilter G → Ultrafilter G),
    IsUlamNonMeasurable G ∧
    (∀ p q : Ultrafilter G, IsUltrafilterProd p q (mul p q)) ∧
    ∃ (p q : BetaDiscreteRemainder G),
      ContinuousAt (fun xy : Ultrafilter G × Ultrafilter G => mul xy.1 xy.2) (p.val, q.val)

/-- Hindman--Strauss (after Theorem 3.8, p. 235): Does there exist a Hausdorff topological
group `G` that is not precompact (not totally bounded) whose `LUC`-compactification `uG` has
precisely one minimal left ideal? -/
def HindmanStraussNonPrecompactGroupUniqueMinimalLeftIdealLUC : Prop :=
  ∃ (G uG : Type) (_ : Group G) (_ : TopologicalSpace G) (_ : Semigroup uG)
    (_ : TopologicalSpace uG) (ι : G → uG),
    IsTopologicalGroup G ∧ T2Space G ∧ ¬ IsPrecompactGroup G ∧
    IsLUCCompactification G uG ι ∧
    ∃! L : Set uG, L.Nonempty ∧ (∀ x : uG, ∀ y ∈ L, x * y ∈ L) ∧
      ∀ L' : Set uG, L'.Nonempty → (∀ x : uG, ∀ y ∈ L', x * y ∈ L') → L' ⊆ L → L' = L

/-- van Douwen--Strauss Conjecture (Section 4, pp. 236--237): There is no nontrivial continuous
semigroup homomorphism from `(βℕ, +)` into `(ℕ*, +)` (equivalently, every continuous
homomorphism `φ : βℕ → ℕ*` is constant). -/
def VanDouwenStraussNontrivialContinuousHomBetaNatToRemainder : Prop :=
  ∀ (add : Ultrafilter ℕ → Ultrafilter ℕ → Ultrafilter ℕ),
    (∀ p q : Ultrafilter ℕ, IsUltrafilterNatAdd p q (add p q)) →
    ∀ φ : Ultrafilter ℕ → BetaNatRemainder,
      Continuous φ →
      (∀ p q : Ultrafilter ℕ, (φ (add p q)).val = add (φ p).val (φ q).val) →
      ∀ p q : Ultrafilter ℕ, φ p = φ q

/-! ## Section 6: Hyperspaces and Consonance (Ch. 10, Holá--Pelant) -/

/-- Bouziad--Holá--Zsilinszky / Holá--Pelant (Section 3, p. 267): Does there exist in ZFC a
non-consonant metrizable space in which every separable closed subspace is completely
metrizable? -/
def BouziadHolaZsilinszkyZfcNonConsonantMetrizableSeparableClosedComplete : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    MetrizableSpace X ∧ ¬ IsConsonantSpace X ∧
    ∀ F : Set X, IsClosed F → SeparableSpace F → IsCompletelyMetrizableSpace F

/-! ## Section 7: Quasi-Uniform Spaces (Ch. 12, Künzi) -/

/-- Künzi Problem 2.6 (p. 318): If a quasi-proximity class contains at least two
quasi-uniformities, must it contain more than one non-transitive quasi-uniformity? -/
def KunziQuasiProximityClassManyNontransitiveQuasiUniformities : Prop :=
  ∀ (X : Type) (𝒰₁ 𝒰₂ : Filter (X × X)),
    IsQuasiUniformity 𝒰₁ → IsQuasiUniformity 𝒰₂ → 𝒰₁ ≠ 𝒰₂ → SameQuasiProximity 𝒰₁ 𝒰₂ →
    ∃ 𝒱₁ 𝒱₂ : Filter (X × X),
      IsQuasiUniformity 𝒱₁ ∧ IsQuasiUniformity 𝒱₂ ∧
      ¬ IsTransitiveQuasiUniformity 𝒱₁ ∧ ¬ IsTransitiveQuasiUniformity 𝒱₂ ∧
      𝒱₁ ≠ 𝒱₂ ∧ SameQuasiProximity 𝒰₁ 𝒱₁ ∧ SameQuasiProximity 𝒰₁ 𝒱₂

/-- Künzi Problem 2.13(a)(i) (p. 319): Is every quasi-metrizable Moore space transitive? -/
def KunziQuasiMetrizableMooreSpaceTransitive : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsMooreSpace X → IsQuasiMetrizable X → IsTransitiveSpace X

/-- Künzi Problem 2.13(a)(ii) (p. 319): Is every non-Archimedeanly quasi-metrizable space
transitive? -/
def KunziNonArchimedeanQuasiMetrizableSpaceTransitive : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsNonArchimedeanQuasiMetrizable X → IsTransitiveSpace X

/-- Künzi Problem 2.13(b) (p. 319): Does there exist in ZFC a non-transitive compact Hausdorff
space? -/
def KunziZfcNonTransitiveCompactHausdorffSpace : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧ T2Space X ∧ ¬ IsTransitiveSpace X

/-- Künzi Problem 4.2(a) (p. 327): Does there exist a regular `T₁` quasi-metrizable space whose
fine quasi-uniformity is not `p`-S-complete? -/
def KunziRegularQuasiMetrizableFineNotPSComplete : Prop :=
  ∃ (X : Type) (t : TopologicalSpace X) (ℱ : Filter (X × X)),
    @RegularSpace X t ∧ @T1Space X t ∧ @IsQuasiMetrizable X t ∧
    IsQuasiUniformity ℱ ∧ quasiUnifTop ℱ = t ∧
    (∀ 𝒰 : Filter (X × X), IsQuasiUniformity 𝒰 → quasiUnifTop 𝒰 = t → ℱ ≤ 𝒰) ∧
    ¬ IsPSComplete ℱ

/-- Künzi Problem 4.2(b) (p. 327): Is the fine quasi-uniformity of every Moore space
`p`-S-complete? -/
def KunziMooreSpaceFinePSComplete : Prop :=
  ∀ (X : Type) [t : TopologicalSpace X] (ℱ : Filter (X × X)),
    IsMooreSpace X →
    IsQuasiUniformity ℱ → quasiUnifTop ℱ = t →
    (∀ 𝒰 : Filter (X × X), IsQuasiUniformity 𝒰 → quasiUnifTop 𝒰 = t → ℱ ≤ 𝒰) →
    IsPSComplete ℱ

/-- Künzi Problem 5 (p. 328): Is every developable quasi-metrizable space non-Archimedeanly
quasi-metrizable? -/
def KunziDevelopableQuasiMetrizableIsNonArchimedean : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    (∃ G : ℕ → Set (Set X),
      (∀ n, (∀ U ∈ G n, IsOpen U) ∧ ⋃₀ (G n) = univ) ∧
      ∀ (x : X) (U : Set X), IsOpen U → x ∈ U → ∃ n, starPoint x (G n) ⊆ U) →
    IsQuasiMetrizable X → IsNonArchimedeanQuasiMetrizable X

/-! ## Section 8: Function Spaces `C_p(X)` (Ch. 13, Marciszewski) -/

/-- Marciszewski--Pelant Problem 2.18(a) (p. 351): If `X` and `Y` are `u`-equivalent Tychonoff
spaces and `X` is completely metrizable, must `Y` also be completely metrizable? -/
def MarciszewskiPelantUEquivPreservesCompleteMetrizability : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → AreUEquivalent X Y →
    IsCompletelyMetrizableSpace X → IsCompletelyMetrizableSpace Y

/-- Marciszewski--Pelant Problem 2.18(b) (p. 351): If `X` and `Y` are Tychonoff spaces, `X` is
completely metrizable, and there is a uniformly continuous surjection `C_p(X) → C_p(Y)`, must
`Y` be completely metrizable? -/
def MarciszewskiPelantUnifContSurjectionCpPreservesCompleteMetrizability : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (Φ : CpSpace X → CpSpace Y),
    T35Space X → T35Space Y → IsCompletelyMetrizableSpace X →
    IsCpUnifCont Φ → Surjective Φ →
    IsCompletelyMetrizableSpace Y

/-- Marciszewski Question 2.21 (p. 352): Is the property of being an absolute `F_{σδ}`-space
(i.e. `F_{σδ}` in every metrizable extension) preserved by `t`-equivalence among separable
metrizable spaces? -/
def MarciszewskiTEquivPreservesAbsoluteFSigmaDelta : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    SeparableSpace X → MetrizableSpace X → SeparableSpace Y → MetrizableSpace Y →
    AreTEquivalent X Y →
    (∀ (M : Type) [TopologicalSpace M] (e : X → M),
      MetrizableSpace M → IsEmbedding e → IsFSigmaDeltaSet (range e)) →
    ∀ (M : Type) [TopologicalSpace M] (e : Y → M),
      MetrizableSpace M → IsEmbedding e → IsFSigmaDeltaSet (range e)

/-- Marciszewski (after Theorem 2.22, p. 352): Is the property of being a scattered metrizable
space preserved by `u`-equivalence? -/
def MarciszewskiUEquivPreservesScatteredMetrizable : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → AreUEquivalent X Y →
    MetrizableSpace X → ScatteredSpace X →
    MetrizableSpace Y ∧ ScatteredSpace Y

/-- Marciszewski Question 3.5(a) (p. 356): Are there infinitely many pairwise non-homeomorphic
spaces `C_p(X)` for countable Tychonoff spaces `X` such that `C_p(X)` is an `F_{σδ}` subset of
`ℝ^X`? -/
def MarciszewskiInfinitelyManyNonhomeoCpCountableBorelClassM3 : Prop :=
  ∃ (X : ℕ → Type) (_ : ∀ n, TopologicalSpace (X n)),
    (∀ n, Countable (X n) ∧ T35Space (X n) ∧
      IsFSigmaDeltaSet {f : X n → ℝ | Continuous f}) ∧
    ∀ m n : ℕ, m ≠ n → IsEmpty (CpSpace (X m) ≃ₜ CpSpace (X n))

/-- Marciszewski Question 3.5(b) (p. 356): Are there continuum many pairwise non-homeomorphic
spaces `C_p(X)` for countable Tychonoff spaces `X` such that `C_p(X)` is analytic (`Σ¹₁`) and
non-coanalytic (`∉ Π¹₁`) in `ℝ^X`? -/
def MarciszewskiContinuumManyNonhomeoCpCountableAnalyticNonCoanalytic : Prop :=
  ∃ (X : ℝ → Type) (_ : ∀ r, TopologicalSpace (X r)),
    (∀ r, Countable (X r) ∧ T35Space (X r) ∧
      IsAnalyticSet {f : X r → ℝ | Continuous f} ∧
      ¬ IsAnalyticSet ({f : X r → ℝ | Continuous f}ᶜ)) ∧
    ∀ r s : ℝ, r ≠ s → IsEmpty (CpSpace (X r) ≃ₜ CpSpace (X s))

/-- Marciszewski (after Theorem 3.13, p. 358): Does there exist in ZFC a non-meagre `P`-filter
on `ℕ` (viewed as a subspace of `2^ℕ`)? -/
def MarciszewskiZfcNonMeagrePFilterOnNat : Prop :=
  ∃ ℱ : Filter ℕ, IsPFilterOnNat ℱ ∧ ¬ IsMeagre (filterAsSubspace ℱ)

/-- Marciszewski Problem 3.15(a) (p. 358): If two separable metrizable spaces are
`l*`-equivalent, must they be `l`-equivalent? -/
def MarciszewskiLStarEquivImpliesLEquivMetrizable : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    SeparableSpace X → MetrizableSpace X → SeparableSpace Y → MetrizableSpace Y →
    AreLStarEquivalent X Y → AreLEquivalent X Y

/-- Marciszewski Problem 3.15(b) (p. 358): If two countable Tychonoff spaces are
`l*`-equivalent, must they be `l`-equivalent? -/
def MarciszewskiLStarEquivImpliesLEquivCountable : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    Countable X → T35Space X → Countable Y → T35Space Y →
    AreLStarEquivalent X Y → AreLEquivalent X Y

/-- Arhangel'skii / Marciszewski Question 4.6 (p. 360): Does there exist a continuous extender
`E : C_p({0, 1}^{ω₁}) → C_p([0, 1]^{ω₁})` extending every continuous real-valued function on
the Cantor cube `{0, 1}^{ω₁}` to the Tychonoff cube `[0, 1]^{ω₁}`? -/
def ArhangelskiiContinuousExtenderCantorOmegaOneToTychonoffCube : Prop :=
  let ι : (OrdinalCombinatorics.OmegaOne → Bool) →
      (OrdinalCombinatorics.OmegaOne → Set.Icc (0 : ℝ) 1) :=
    fun x α => if x α then ⟨1, zero_le_one, le_refl 1⟩ else ⟨0, le_refl 0, zero_le_one⟩
  ∃ E : CpSpace (OrdinalCombinatorics.OmegaOne → Bool) →
      CpSpace (OrdinalCombinatorics.OmegaOne → Set.Icc (0 : ℝ) 1),
    Continuous E ∧ ∀ (f : CpSpace (OrdinalCombinatorics.OmegaOne → Bool))
      (x : OrdinalCombinatorics.OmegaOne → Bool), (E f).val (ι x) = f.val x

/-- Marciszewski Problem 4.9(b) (p. 360): For every free filter `ℱ` on `ℕ`, is the function
space `C_p(N_ℱ)` homeomorphic to its countable power `(C_p(N_ℱ))^ω`? -/
def MarciszewskiCpFilterSpaceHomeoCountablePower : Prop :=
  ∀ ℱ : Filter ℕ, ℱ.NeBot → (∀ n : ℕ, {k : ℕ | n ≤ k} ∈ ℱ) →
    letI : TopologicalSpace (Option ℕ) := filterSpaceTop ℱ
    Nonempty (CpSpace (Option ℕ) ≃ₜ (ℕ → CpSpace (Option ℕ)))

/-- Marciszewski (after Theorem 5.4, p. 363): Does there exist in ZFC a subset `X ⊆ ℝ` whose
function space `C_p(X)` admits no condensation (continuous bijection) onto any `σ`-compact
Hausdorff space? -/
def MarciszewskiZfcRealSubspaceCpNoSigmaCompactCondensation : Prop :=
  ∃ X : Set ℝ, ∀ (Y : Type) [TopologicalSpace Y] (f : CpSpace X → Y),
    T2Space Y → SigmaCompactSpace Y → Continuous f → ¬ Bijective f

/-- Burke--Pol / Marciszewski (after Theorem 5.6, p. 363): Does there exist in ZFC a compact
Hausdorff space `K` whose function space `C_p(K)` admits no condensation (continuous bijection)
onto any Lindelöf regular `T₁` space? -/
def BurkePolZfcCompactSpaceCpNoLindelofCondensation : Prop :=
  ∃ (K : Type) (_ : TopologicalSpace K),
    CompactSpace K ∧ T2Space K ∧
    ∀ (Y : Type) [TopologicalSpace Y] (f : CpSpace K → Y),
      RegularSpace Y → T1Space Y → LindelofSpace Y → Continuous f → ¬ Bijective f

/-! ## Section 9: Topology and Domain Theory (Ch. 14, Martin--Mislove--Reed) -/

/-- Martin--Mislove--Reed (Section 3, p. 385): Does every completely metrizable space admit a
Scott-domain model (i.e., is it homeomorphic to the maximal elements of some Scott domain)? -/
def MartinMisloveReedCompleteMetricHasScottDomainModel : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsCompletelyMetrizableSpace X → IsScottDomainRepresentable X

/-- Martin Conjecture (Section 3, p. 385): A regular `T₁` developable space (Moore space) is
Scott-domain representable if and only if it is Čech-complete. -/
def MartinDevelopableScottDomainIffCechComplete : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsMooreSpace X → (IsScottDomainRepresentable X ↔ IsCechComplete X)

/-- Martin--Reed (after Theorem 4.14, p. 390): Does there exist a Scott domain `(D, ≤)` whose
set of maximal elements `max(D)` is a `G_δ` subset in the Scott topology, yet admits no
measurement `μ : D → [0, ∞)` with kernel equal to `max(D)`? -/
def MartinReedScottDomainGDeltaMaximalNoMeasurement : Prop :=
  ∃ (D : Type) (po : PartialOrder D),
    let isDir (S : Set D) : Prop :=
      S.Nonempty ∧ ∀ a ∈ S, ∀ b ∈ S, ∃ c ∈ S, po.le a c ∧ po.le b c
    let hasSup (S : Set D) (s : D) : Prop :=
      (∀ a ∈ S, po.le a s) ∧ ∀ u : D, (∀ a ∈ S, po.le a u) → po.le s u
    let isCompactEl (k : D) : Prop :=
      ∀ S : Set D, ∀ s : D, isDir S → hasSup S s → po.le k s → ∃ a ∈ S, po.le k a
    let tScott : TopologicalSpace D :=
      { IsOpen := fun U =>
          (∀ a ∈ U, ∀ b : D, po.le a b → b ∈ U) ∧
          ∀ S : Set D, ∀ s : D, isDir S → hasSup S s → s ∈ U → (S ∩ U).Nonempty
        isOpen_univ := ⟨fun _ _ _ _ => trivial, fun _ _ hS _ _ =>
          let ⟨a, ha⟩ := hS.1; ⟨a, ha, trivial⟩⟩
        isOpen_inter := fun _ _ hU hV =>
          ⟨fun a ha b hab => ⟨hU.1 a ha.1 b hab, hV.1 a ha.2 b hab⟩,
           fun S s hS hs hUV =>
            let ⟨a, haS, haU⟩ := hU.2 S s hS hs hUV.1
            let ⟨b, hbS, hbV⟩ := hV.2 S s hS hs hUV.2
            let ⟨c, hcS, hac, hbc⟩ := hS.2 a haS b hbS
            ⟨c, hcS, hU.1 a haU c hac, hV.1 b hbV c hbc⟩⟩
        isOpen_sUnion := fun _ h𝒮 =>
          ⟨fun a ⟨U, hU, haU⟩ b hab => ⟨U, hU, (h𝒮 U hU).1 a haU b hab⟩,
           fun S s hS hs ⟨U, hU, hsU⟩ =>
            let ⟨a, haS, haU⟩ := (h𝒮 U hU).2 S s hS hs hsU
            ⟨a, haS, U, hU, haU⟩⟩ }
    let maxD : Set D := {d : D | ∀ e : D, po.le d e → e = d}
    (∀ S : Set D, isDir S → ∃ s : D, hasSup S s) ∧
    (∀ S : Set D, (∃ u : D, ∀ a ∈ S, po.le a u) → ∃ s : D, hasSup S s) ∧
    (∀ d : D, isDir {k : D | isCompactEl k ∧ po.le k d} ∧
      hasSup {k : D | isCompactEl k ∧ po.le k d} d) ∧
    @IsGδ D tScott maxD ∧
    ¬ ∃ μ : D → ℝ,
      (∀ d : D, 0 ≤ μ d) ∧
      (∀ a b : D, po.le a b → μ b ≤ μ a) ∧
      (∀ (S : Set D) (s : D), isDir S → hasSup S s →
        ∀ ε : ℝ, 0 < ε → ∃ a ∈ S, μ a < μ s + ε) ∧
      (∀ d : D, μ d = 0 ↔ d ∈ maxD) ∧
      (∀ d ∈ maxD, ∀ U : Set D, tScott.IsOpen U → d ∈ U →
        ∃ ε : ℝ, 0 < ε ∧ ∀ a : D, po.le a d → μ a < ε → a ∈ U)

/-! ## Section 10: Topics in Dimension Theory (Ch. 15, Pol--Toruńczyk) -/

/-- Pol--Toruńczyk (Section 3A, p. 398) & Repovš--Semenov (end of Section 1, p. 430): Does every
weakly infinite-dimensional compact metric space have Haver's property C? -/
def PolTorunczykWeaklyInfiniteDimCompactHasPropertyC : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → MetrizableSpace X → IsWeaklyInfiniteDimensional X →
    HasPropertyC X

/-- Pol--Toruńczyk Problem 3.1 (p. 398): Let `f : X → Y` be a continuous map between compact
metric spaces such that `Y` and all fibers `f⁻¹({y})` are weakly infinite-dimensional. Must `X`
be weakly infinite-dimensional? -/
def PolTorunczykWeaklyInfiniteDimFibersAndImageImpliesDomainWid : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
    CompactSpace X → MetrizableSpace X → CompactSpace Y → MetrizableSpace Y →
    Continuous f → IsWeaklyInfiniteDimensional Y →
    (∀ y : Y, IsWeaklyInfiniteDimensional (f ⁻¹' {y})) →
    IsWeaklyInfiniteDimensional X

/-- Pol--Toruńczyk (Section 3C, p. 399): For every continuous light map `f : X → Y` between
compact metric spaces (with no dimension hypothesis on `Y`), is the set of maps
`u : X → [0, 1]` for which every fiber image `u '' (f⁻¹({y}))` is zero-dimensional comeagre in
`C(X, [0, 1])`? -/
def PolTorunczykLightMapTypicalRealFunctionZeroDimFiberImages : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
    CompactSpace X → MetrizableSpace X → CompactSpace Y → MetrizableSpace Y →
    IsLightMap f →
    IsMeagre ({u : C(X, Set.Icc (0 : ℝ) 1) |
      ∀ y : Y, SmallInductiveDimLe 0 (u '' (f ⁻¹' {y}))}ᶜ)

/-- Pol Problem 3.7 (p. 399): Does there exist a compact metric space that is not
countable-dimensional yet all of whose subspaces are weakly infinite-dimensional? -/
def PolNonCountableDimCompactAllSubspacesWid : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧ MetrizableSpace X ∧
    ¬ IsCountableDimensional X ∧
    ∀ A : Set X, IsWeaklyInfiniteDimensional A

/-- Pol--Toruńczyk Problem 5.1 (p. 402): For compact metric spaces `X` and `Y` and `n ≥ 1`,
does `dim(X × Y) < n` hold if and only if all continuous maps `f : X → ℝ^n` and `g : Y → ℝ^n`
have unstable intersection? -/
def PolTorunczykProductDimLtNIffUnstableIntersection : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (n : ℕ),
    1 ≤ n → CompactSpace X → MetrizableSpace X → CompactSpace Y → MetrizableSpace Y →
    (CoveringDimLe (n - 1) (X × Y) ↔ HasUnstableIntersection X Y n)

/-- Dranishnikov / Pol--Toruńczyk (Section 5C, p. 403): For every compact metric space `X` and
every decomposition `X = A ∪ B`, must `dim X ≤ dim(A × B) + 1`? -/
def DranishnikovCompactUnionDimLeProductPlusOne : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (A B : Set X) (n : ℕ),
    CompactSpace X → MetrizableSpace X → A ∪ B = univ →
    CoveringDimLe n (A × B) → CoveringDimLe (n + 1) X

/-- Kulesza Conjecture / Pol--Toruńczyk (Section 6A, p. 403): For every nondecreasing
subadditive sequence `d : ℕ → ℕ` of positive integers (`d(m + n) ≤ d m + d n` for `m, n ≥ 1`),
does there exist a separable metrizable space `X` such that `dim(X^n) = d n` for every
`n ≥ 1`? -/
def KuleszaSubadditiveSequencePowerDimensionRealization : Prop :=
  ∀ d : ℕ → ℕ,
    (∀ n, 1 ≤ n → 1 ≤ d n) →
    (∀ n, 1 ≤ n → d n ≤ d (n + 1)) →
    (∀ m n, 1 ≤ m → 1 ≤ n → d (m + n) ≤ d m + d n) →
    ∃ (X : Type) (_ : TopologicalSpace X),
      SeparableSpace X ∧ MetrizableSpace X ∧
      ∀ n : ℕ, 1 ≤ n →
        CoveringDimLe (d n) (Fin n → X) ∧ ¬ CoveringDimLe (d n - 1) (Fin n → X)

/-- E. Pol / Pol--Toruńczyk (Section 7C, p. 406): For every `n : ℕ`, does there exist a
countable-dimensional hereditarily indecomposable metrizable continuum `X` whose set `B^∞(X)`
(the complement of the union of all nontrivial finite-dimensional subcontinua of `X`) has
covering dimension equal to `n`? -/
def PolHereditarilyIndecomposableCountableDimBingComplementDimN : Prop :=
  ∀ n : ℕ,
    ∃ (X : Type) (_ : TopologicalSpace X),
      IsMetricContinuum X ∧ IsHereditarilyIndecomposable X ∧ IsCountableDimensional X ∧
      let finDimSubcontinua : Set X :=
        {x : X | ∃ K : Set X, IsClosed K ∧ IsConnected K ∧ (∃ a ∈ K, ∃ b ∈ K, a ≠ b) ∧
          (∃ m : ℕ, CoveringDimLe m K) ∧ x ∈ K}
      let BInf : Set X := finDimSubcontinuaᶜ
      CoveringDimLe n BInf ∧ (n = 0 ∨ ¬ CoveringDimLe (n - 1) BInf)

/-- Pol--Toruńczyk (Section 10C, p. 408): For every countable ordinal `α < ω₁`, does there
exist a compact metric space `X` with `ind X = Ind X = α`? -/
def PolTorunczykCompactumEveryCountableOrdinalEqualTransfiniteInd : Prop :=
  ∀ α : Ordinal.{0}, α < (Cardinal.aleph 1).ord →
    ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧ MetrizableSpace X ∧
      TransfiniteSmallIndLe α X ∧ (∀ β < α, ¬ TransfiniteSmallIndLe β X) ∧
      TransfiniteLargeIndLe α X ∧ (∀ β < α, ¬ TransfiniteLargeIndLe β X)

/-- Delistathis--Watson / Pol--Toruńczyk (Section 11B, p. 409): Does there exist in ZFC a
cosmic (regular continuous image of a separable metrizable) space `X` with `dim X = 1` and
`ind X = Ind X = 2`? -/
def DelistathisWatsonZfcCosmicSpaceDimOneIndTwo : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsCosmicSpace X ∧
    CoveringDimLe 1 X ∧ ¬ CoveringDimLe 0 X ∧
    SmallInductiveDimLe 2 X ∧ ¬ SmallInductiveDimLe 1 X ∧
    LargeInductiveDimLe 2 X ∧ ¬ LargeInductiveDimLe 1 X

/-- Delistathis--Watson / Pol--Toruńczyk (Section 11B, p. 409): Does there exist a regular `T₁`
quotient image `X` of a separable metrizable space with `dim X ≠ Ind X`? -/
def DelistathisWatsonQuotientSeparableMetricDimNeqInd : Prop :=
  ∃ (M X : Type) (_ : TopologicalSpace M) (_ : TopologicalSpace X) (q : M → X),
    SeparableSpace M ∧ MetrizableSpace M ∧ RegularSpace X ∧ T1Space X ∧
    Topology.IsQuotientMap q ∧
    ∃ n : ℕ, CoveringDimLe n X ∧ ¬ LargeInductiveDimLe n X

/-- Jackson--Mauldin / Pol--Toruńczyk (Section 14F, p. 413): For every `n`-dimensional compact
subset `X ⊆ ℝ³` (`n ∈ {1, 2, 3}`), is its `n`-dimensional kernel `K(X)` (the union of all
`n`-dimensional Cantor manifolds contained in `X`) an analytic (`Σ¹₁`) subset of `X`? -/
def JacksonMauldinCompactInR3KernelAnalytic : Prop :=
  ∀ (X : Set (Fin 3 → ℝ)) (n : ℕ),
    1 ≤ n → IsCompact X → CoveringDimLe n X → ¬ CoveringDimLe (n - 1) X →
    let kernel : Set X :=
      {x : X | ∃ C : Set X, IsCompact C ∧ CoveringDimLe n C ∧ ¬ CoveringDimLe (n - 1) C ∧
        (∀ S : Set X, IsClosed S → S ⊆ C → (n ≤ 1 ∨ CoveringDimLe (n - 2) S) →
          (n = 1 → S = ∅) → IsConnected ((C \ S : Set X))) ∧ x ∈ C}
    IsAnalyticSet kernel

/-! ## Section 11: Continuous Selections of Multivalued Mappings (Ch. 16, Repovš--Semenov) -/

/-- Michael / Repovš--Semenov Problems 1.3 & 5.1 (pp. 427 & 452): Let `Y` be a `G_δ` subset of
a real Banach space `B`, and let `X` be a paracompact Hausdorff space. Must every l.s.c.
multivalued map `Φ : X → Set Y` with nonempty convex values closed in `Y` admit a continuous
selection? -/
def MichaelLscConvexClosedIntoGDeltaBanachHasSelection : Prop :=
  ∀ (X B : Type) [TopologicalSpace X] [NormedAddCommGroup B] [NormedSpace ℝ B]
    (Y : Set B) (Φ : X → Set Y),
    ParacompactSpace X → T2Space X → CompleteSpace B → IsGδ Y →
    IsLscMultimap Φ →
    (∀ x : X, (Φ x).Nonempty ∧ IsClosed (Φ x) ∧
      IsRealConvex (Subtype.val '' Φ x)) →
    ∃ f : X → Y, Continuous f ∧ ∀ x : X, f x ∈ Φ x

/-- Repovš--Semenov Problems 1.6 & 5.2 (pp. 430 & 452): Does the Michael `G_δ`-selection
property for all real Banach spaces characterize Haver's property C among paracompact
Hausdorff spaces? -/
def RepovsSemenovMichaelGDeltaSelectionCharacterizesPropertyC : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    ParacompactSpace X → T2Space X →
    (∀ (B : Type) [NormedAddCommGroup B] [NormedSpace ℝ B] (Y : Set B) (Φ : X → Set Y),
      CompleteSpace B → IsGδ Y → IsLscMultimap Φ →
      (∀ x : X, (Φ x).Nonempty ∧ IsClosed (Φ x) ∧ IsRealConvex (Subtype.val '' Φ x)) →
      ∃ f : X → Y, Continuous f ∧ ∀ x : X, f x ∈ Φ x) →
    HasPropertyC X

/-- Choban--Gutev--Nedev / Repovš--Semenov Problems 4.1 & 5.3 (pp. 444 & 452): Does every
l.s.c. closed- and convex-valued multivalued map from a collectionwise normal, countably
paracompact `T₁` space into a real Hilbert space admit a continuous selection? -/
def ChobanGutevNedevCwnCountablyParacompactHilbertSelection : Prop :=
  ∀ (X H : Type) [TopologicalSpace X] [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (Φ : X → Set H),
    T1Space X → IsCollectionwiseNormal X → CountablyParacompactSpace X →
    CompleteSpace H → IsLscMultimap Φ →
    (∀ x : X, (Φ x).Nonempty ∧ IsClosed (Φ x) ∧ IsRealConvex (Φ x)) →
    ∃ f : X → H, Continuous f ∧ ∀ x : X, f x ∈ Φ x

/-- van de Vel / Repovš--Semenov Problem 5.4 (p. 453): Does every l.s.c. compact- and
convex-valued multivalued map from a normal `T₁` space into a metric space equipped with a
uniform convex system admit a continuous selection? -/
def VanDeVelNormalUniformConvexSystemCompactSelection : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [MetricSpace Y] (𝒞 : Set (Set Y)) (Φ : X → Set Y),
    NormalSpace X → T1Space X →
    (∀ y : Y, {y} ∈ 𝒞) →
    (∀ 𝒜 : Set (Set Y), 𝒜.Nonempty → 𝒜 ⊆ 𝒞 → ⋂₀ 𝒜 ∈ 𝒞) →
    (∀ 𝒜 : Set (Set Y), 𝒜.Nonempty → 𝒜 ⊆ 𝒞 →
      (∀ A ∈ 𝒜, ∀ B ∈ 𝒜, A ⊆ B ∨ B ⊆ A) → ⋃₀ 𝒜 ∈ 𝒞) →
    (∀ C ∈ 𝒞, IsConnected C) →
    (∀ F : Finset Y, (∃ C ∈ 𝒞, (F : Set Y) ⊆ C) →
      IsCompact (⋂₀ {C ∈ 𝒞 | (F : Set Y) ⊆ C})) →
    (∀ ε : ℝ, 0 < ε → ∃ δ : ℝ, 0 < δ ∧ ∀ F G : Finset Y,
      (∃ C ∈ 𝒞, (F : Set Y) ⊆ C) → (∃ C ∈ 𝒞, (G : Set Y) ⊆ C) →
      (∀ a ∈ F, ∃ b ∈ G, dist a b < δ) → (∀ b ∈ G, ∃ a ∈ F, dist a b < δ) →
      let hF := ⋂₀ {C ∈ 𝒞 | (F : Set Y) ⊆ C}
      let hG := ⋂₀ {C ∈ 𝒞 | (G : Set Y) ⊆ C}
      (∀ x ∈ hF, ∃ y ∈ hG, dist x y < ε) ∧ (∀ y ∈ hG, ∃ x ∈ hF, dist x y < ε)) →
    IsLscMultimap Φ →
    (∀ x : X, (Φ x).Nonempty ∧ IsCompact (Φ x) ∧ Φ x ∈ 𝒞) →
    ∃ f : X → Y, Continuous f ∧ ∀ x : X, f x ∈ Φ x

/-- van de Vel / Repovš--Semenov Problem 5.5 (p. 453): Does every l.s.c. closed- and
convex-valued multivalued map from a paracompact Hausdorff space into a complete metric space
equipped with a uniform convex system admit a continuous selection? -/
def VanDeVelParacompactUniformConvexSystemClosedSelection : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [MetricSpace Y] (𝒞 : Set (Set Y)) (Φ : X → Set Y),
    ParacompactSpace X → T2Space X → CompleteSpace Y →
    (∀ y : Y, {y} ∈ 𝒞) →
    (∀ 𝒜 : Set (Set Y), 𝒜.Nonempty → 𝒜 ⊆ 𝒞 → ⋂₀ 𝒜 ∈ 𝒞) →
    (∀ 𝒜 : Set (Set Y), 𝒜.Nonempty → 𝒜 ⊆ 𝒞 →
      (∀ A ∈ 𝒜, ∀ B ∈ 𝒜, A ⊆ B ∨ B ⊆ A) → ⋃₀ 𝒜 ∈ 𝒞) →
    (∀ C ∈ 𝒞, IsConnected C) →
    (∀ F : Finset Y, (∃ C ∈ 𝒞, (F : Set Y) ⊆ C) →
      IsCompact (⋂₀ {C ∈ 𝒞 | (F : Set Y) ⊆ C})) →
    (∀ ε : ℝ, 0 < ε → ∃ δ : ℝ, 0 < δ ∧ ∀ F G : Finset Y,
      (∃ C ∈ 𝒞, (F : Set Y) ⊆ C) → (∃ C ∈ 𝒞, (G : Set Y) ⊆ C) →
      (∀ a ∈ F, ∃ b ∈ G, dist a b < δ) → (∀ b ∈ G, ∃ a ∈ F, dist a b < δ) →
      let hF := ⋂₀ {C ∈ 𝒞 | (F : Set Y) ⊆ C}
      let hG := ⋂₀ {C ∈ 𝒞 | (G : Set Y) ⊆ C}
      (∀ x ∈ hF, ∃ y ∈ hG, dist x y < ε) ∧ (∀ y ∈ hG, ∃ x ∈ hF, dist x y < ε)) →
    IsLscMultimap Φ →
    (∀ x : X, (Φ x).Nonempty ∧ IsClosed (Φ x) ∧ Φ x ∈ 𝒞) →
    ∃ f : X → Y, Continuous f ∧ ∀ x : X, f x ∈ Φ x

/-- Gutev--Nogura / Repovš--Semenov Problem 5.8 (p. 454): Does there exist a Hausdorff space
`X` admitting a continuous weak selection (`Sel₂(X) ≠ ∅`) with small inductive dimension
`ind X > 1`? -/
def GutevNoguraWeakSelectionSmallIndDimGtOne : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T2Space X ∧ HasWeakSelection X ∧ ¬ SmallInductiveDimLe 1 X

/-- Gutev--Nogura / Repovš--Semenov Problem 5.10 (p. 454): Does there exist a metrizable space
`X` with `ind X = 0` whose Vietoris hyperspace `ℱ(X)` of nonempty closed subsets admits a
continuous selector, yet `dim X ≠ 0` (i.e., `X` is not strongly zero-dimensional)? -/
def GutevNoguraZeroDimMetrizableVietorisSelectorNonStrongZeroDim : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (s : VietorisHyperspace X → X),
    MetrizableSpace X ∧ SmallInductiveDimLe 0 X ∧
    Continuous s ∧ (∀ F : VietorisHyperspace X, s F ∈ F.val) ∧
    ¬ CoveringDimLe 0 X

/-- Shchepin / Repovš--Semenov Problem 5.12 (p. 454): Does every continuous open surjection
from a locally connected metrizable continuum (Peano continuum) onto the unit interval `[0, 1]`
admit a continuous section? -/
def ShchepinOpenMapLocallyConnectedContinuumOntoArcHasSection : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (f : X → Set.Icc (0 : ℝ) 1),
    IsPeanoContinuum X → Continuous f → IsOpenMap f → Surjective f →
    ∃ s : Set.Icc (0 : ℝ) 1 → X, Continuous s ∧ ∀ t : Set.Icc (0 : ℝ) 1, f (s t) = t

/-! ## Section 12: Convergence with Algebraic Structure (Ch. 17, Shakhmatov) -/

/-- Shakhmatov (after Theorem 3.2(a), p. 468): Can every Tychonoff sequential space be realized
as a closed subspace of some sequential Hausdorff topological group? -/
def ShakhmatovSequentialSpaceClosedInSequentialGroup : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → SequentialSpace X →
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (e : X → G),
      IsTopologicalGroup G ∧ T2Space G ∧ SequentialSpace G ∧ IsClosedEmbedding e

/-- Shakhmatov (after Theorem 3.2(b), p. 468): Can every Tychonoff Fréchet--Urysohn space be
realized as a closed subspace of some sequential Hausdorff topological group? -/
def ShakhmatovFrechetSpaceClosedInSequentialGroup : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → FrechetUrysohnSpace X →
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (e : X → G),
      IsTopologicalGroup G ∧ T2Space G ∧ SequentialSpace G ∧ IsClosedEmbedding e

/-- Nyikos / Shakhmatov Question 3.3 (p. 468): Must every Hausdorff Fréchet--Urysohn
paratopological group be an `α₄`-space? -/
def NyikosFrechetParatopologicalGroupIsAlpha4 : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → T2Space G → FrechetUrysohnSpace G → IsAlpha4Space G

/-- Shakhmatov (after Theorem 3.7, p. 468): Are the properties `α_{1.5}` and `α₁` equivalent for
all (not necessarily Fréchet--Urysohn) Hausdorff topological groups? -/
def ShakhmatovAlphaThreeHalvesEquivAlphaOneForAllGroups : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → (IsAlphaThreeHalvesSpace G ↔ IsAlpha1Space G)

/-- Shakhmatov Question 3.15(i) (p. 470): Must every Hausdorff `α₂` topological group have the
Ramsey property? -/
def ShakhmatovAlpha2GroupHasRamseyProperty : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → IsAlpha2Space G → HasRamseyProperty G

/-- Shakhmatov Question 3.15(ii)(a) (p. 470): Must every Hausdorff topological group with the
Ramsey property be an `α₂`-space? -/
def ShakhmatovRamseyGroupIsAlpha2 : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → HasRamseyProperty G → IsAlpha2Space G

/-- Shakhmatov Question 3.15(ii)(b) (p. 470): Must every Fréchet--Urysohn Hausdorff topological
group with the Ramsey property be an `α₂`-space? -/
def ShakhmatovFrechetRamseyGroupIsAlpha2 : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → FrechetUrysohnSpace G → HasRamseyProperty G →
    IsAlpha2Space G

/-- Shakhmatov Questions 4.2 & 4.3(a) (p. 471): Must every countably compact Fréchet--Urysohn
Hausdorff topological group be an `α₁`-space? -/
def ShakhmatovCountablyCompactFrechetGroupIsAlpha1 : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → CountablyCompactSpace G → FrechetUrysohnSpace G →
    IsAlpha1Space G

/-- Shakhmatov Question 4.2(b) (p. 471): Must every pseudocompact `α₄` Hausdorff topological
group be an `α₁`-space? -/
def ShakhmatovPseudocompactAlpha4GroupIsAlpha1 : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → PseudocompactSpace G → IsAlpha4Space G →
    IsAlpha1Space G

/-- Shakhmatov Question 4.4 (p. 471): Must every precompact (totally bounded) `α₂` Hausdorff
topological group have the Ramsey property? -/
def ShakhmatovTotallyBoundedAlpha2GroupHasRamseyProperty : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → IsPrecompactGroup G → IsAlpha2Space G →
    HasRamseyProperty G

/-- Scheepers / Shakhmatov Question 5.7 (p. 473): Is a Tychonoff space `X` a `QN`-space if and
only if its function space `C_p(X)` is an `α₁`-space? -/
def ScheepersQNSpaceImpliesCpAlpha1 : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → (IsQNSpace X ↔ IsAlpha1Space (CpSpace X))

/-- Shakhmatov Question 5.9(i) (p. 473): For every Tychonoff space `X`, are the Ramsey property
and the `α₂`-property equivalent for `C_p(X)`? -/
def ShakhmatovCpRamseyEquivAlpha2 : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → (HasRamseyProperty (CpSpace X) ↔ IsAlpha2Space (CpSpace X))

/-- Shakhmatov Question 5.9(ii) (p. 473): For every Tychonoff space `X`, are the Ramsey
property and the `α_{1.5}`-property equivalent for `C_p(X)`? -/
def ShakhmatovCpRamseyEquivAlphaThreeHalves : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → (HasRamseyProperty (CpSpace X) ↔ IsAlphaThreeHalvesSpace (CpSpace X))

/-- Shakhmatov Question 6.7(ii) (p. 474): Does there exist in ZFC a Fréchet--Urysohn Hausdorff
topological group `G` whose square `G × G` has uncountable tightness? -/
def ShakhmatovZfcFrechetGroupSquareUncountableTightness : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    IsTopologicalGroup G ∧ T2Space G ∧ FrechetUrysohnSpace G ∧
    ¬ CountablyTightSpace (G × G)

/-- Shakhmatov Question 6.14 (p. 475): Does there exist in ZFC a Fréchet--Urysohn `α₁`
Hausdorff topological group `G` whose square `G × G` is not Fréchet--Urysohn? -/
def ShakhmatovZfcFrechetAlpha1GroupNonFrechetSquare : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    IsTopologicalGroup G ∧ T2Space G ∧ FrechetUrysohnSpace G ∧ IsAlpha1Space G ∧
    ¬ FrechetUrysohnSpace (G × G)

/-- Shakhmatov Question 7.4(i) (p. 477): Does there exist, for every countable ordinal
`α < ω₁` with `1 ≤ α`, a precompact (totally bounded) sequential Hausdorff topological group
of exact sequential order `α`? -/
def ShakhmatovTotallyBoundedGroupEveryCountableSequentialOrder : Prop :=
  ∀ α : Ordinal.{0}, 1 ≤ α → α < (Cardinal.aleph 1).ord →
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
      IsTopologicalGroup G ∧ T2Space G ∧ IsPrecompactGroup G ∧
      SequentialSpace G ∧ HasExactSeqOrder G α

/-- Shakhmatov Question 7.4(ii) (p. 477): Does there exist, for every countable ordinal
`α < ω₁` with `1 ≤ α`, a pseudocompact sequential Hausdorff topological group of exact
sequential order `α`? -/
def ShakhmatovPseudocompactGroupEveryCountableSequentialOrder : Prop :=
  ∀ α : Ordinal.{0}, 1 ≤ α → α < (Cardinal.aleph 1).ord →
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
      IsTopologicalGroup G ∧ T2Space G ∧ PseudocompactSpace G ∧
      SequentialSpace G ∧ HasExactSeqOrder G α

/-! ## Section 13: Descriptive Set Theory in Topology (Ch. 18, Solecki) -/

/-- Solecki (Section 2.1, pp. 491--492, Topological Vaught Conjecture): For every continuous
action of a Polish group `G` on a Polish space `X`, either `X` has at most countably many
orbits or equality on `2^ℕ` Borel reduces to the orbit equivalence relation `E_G^X`. -/
def SoleckiTopologicalVaughtConjecture : Prop :=
  ∀ (G X : Type) [Group G] [TopologicalSpace G] [TopologicalSpace X] (act : G → X → X),
    IsTopologicalGroup G → PolishSpace G → PolishSpace X → IsContinuousAction act →
    (∃ S : Set X, S.Countable ∧ ∀ x : X, ∃ s ∈ S, orbitEquiv act s x) ∨
    IsBorelReducible (fun a b : ℕ → Bool => a = b) (orbitEquiv act)

/-- Hjorth / Solecki Question 2.10 (p. 494): If every continuous action of a Polish group `G`
on a Polish space satisfies the strong Glimm--Effros dichotomy, must `G` be a Glimm--Effros
group? -/
def HjorthStrongGlimmEffrosImpliesGlimmEffrosGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → PolishSpace G →
    (∀ (X : Type) [TopologicalSpace X] (act : G → X → X),
      PolishSpace X → IsContinuousAction act → SatisfiesStrongGlimmEffrosDichotomy act) →
    IsGlimmEffrosGroup G

/-- Becker / Solecki Question 2.12 (p. 495): Does there exist a Polish group `G` without a
compatible complete left-invariant metric (non-CLI) all of whose continuous actions on Polish
spaces satisfy the Glimm--Effros dichotomy? -/
def BeckerNonCliPolishGroupSatisfyingGlimmEffros : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    IsTopologicalGroup G ∧ PolishSpace G ∧ ¬ IsCliPolishGroup G ∧
    ∀ (X : Type) [TopologicalSpace X] (act : G → X → X),
      PolishSpace X → IsContinuousAction act → SatisfiesGlimmEffrosDichotomy act

/-- Becker--Solecki Question 2.13 (p. 495): If a CLI Polish group `G` acts continuously on a
Polish space `X`, is it true that either `E₀ ≤_B E_G^X` or there is a finer Polish topology `τ`
on `X` consisting of `F_σ` sets of the original topology that keeps the action continuous and
makes `E_G^X` a `G_δ` subset of `(X, τ) × (X, τ)`? -/
def BeckerSoleckiCliGroupFSigmaRefinementDichotomy : Prop :=
  ∀ (G X : Type) [Group G] [TopologicalSpace G] [tX : TopologicalSpace X] (act : G → X → X),
    IsCliPolishGroup G → PolishSpace X → IsContinuousAction act →
    IsBorelReducible equivE0 (orbitEquiv act) ∨
    ∃ τ : TopologicalSpace X,
      @PolishSpace X τ ∧
      (∀ U : Set X, tX.IsOpen U → τ.IsOpen U) ∧
      (∀ U : Set X, τ.IsOpen U → @IsFSigmaSet X tX U) ∧
      @IsContinuousAction G X _ _ τ act ∧
      @IsGδ (X × X) (@instTopologicalSpaceProd X X τ τ)
        {p : X × X | orbitEquiv act p.1 p.2}

/-- Hjorth / Solecki Question 2.19 (p. 498): For every continuous action of a Polish group `G`
on a Polish space `X`, either on some `G`-invariant Borel subset `Y ⊆ X` there is a finer
Polish topology making the action turbulent, or `E_G^X` Borel reduces to the orbit equivalence
relation of some continuous action of `S_∞` on a Polish space. -/
def HjorthTurbulenceDichotomyAllPolishGroupActions : Prop :=
  ∀ (G X : Type) [Group G] [TopologicalSpace G] [tX : TopologicalSpace X] (act : G → X → X),
    IsTopologicalGroup G → PolishSpace G → PolishSpace X → IsContinuousAction act →
    (∃ (Y : Set X) (τ : TopologicalSpace Y),
      IsBorelSet Y ∧ (∀ g : G, ∀ y ∈ Y, act g y ∈ Y) ∧
      @PolishSpace Y τ ∧
      (∀ U : Set Y, (@instTopologicalSpaceSubtype X _ tX).IsOpen U → τ.IsOpen U) ∧
      ∃ actY : G → Y → Y, (∀ g : G, ∀ y : Y, (actY g y).val = act g y.val) ∧
        @IsTurbulentAction G Y _ _ τ actY) ∨
    (∃ (Z : Type) (_ : TopologicalSpace Z) (actS : Equiv.Perm ℕ → Z → Z),
      PolishSpace Z ∧
      @IsContinuousAction (Equiv.Perm ℕ) Z _ permNatTop _ actS ∧
      IsBorelReducible (orbitEquiv act) (orbitEquiv actS))

/-- Kechris--Louveau / Solecki Question 2.22(a) (p. 499): For every Borel equivalence relation
`E` on a Polish space `X`, either `E₁ ≤_B E` or `E` Borel reduces to the orbit equivalence
relation of some continuous action of a Polish group on a Polish space. -/
def KechrisLouveauE1DichotomyBorelEquivalenceRelations : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (E : X → X → Prop),
    PolishSpace X → Equivalence E → IsBorelSet {p : X × X | E p.1 p.2} →
    IsBorelReducible equivE1 E ∨
    ∃ (G Y : Type) (_ : Group G) (_ : TopologicalSpace G) (_ : TopologicalSpace Y)
      (act : G → Y → Y),
      IsTopologicalGroup G ∧ PolishSpace G ∧ PolishSpace Y ∧
      IsContinuousAction act ∧ IsBorelReducible E (orbitEquiv act)

/-- Kechris--Louveau / Solecki Question 2.22(b) (p. 499): For every analytic (`Σ¹₁`) equivalence
relation `E` on a Polish space `X`, either `E₁ ≤_B E` or `E` Borel reduces to the orbit
equivalence relation of some continuous action of a Polish group on a Polish space. -/
def KechrisLouveauE1DichotomyAnalyticEquivalenceRelations : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (E : X → X → Prop),
    PolishSpace X → Equivalence E → IsAnalyticSet {p : X × X | E p.1 p.2} →
    IsBorelReducible equivE1 E ∨
    ∃ (G Y : Type) (_ : Group G) (_ : TopologicalSpace G) (_ : TopologicalSpace Y)
      (act : G → Y → Y),
      IsTopologicalGroup G ∧ PolishSpace G ∧ PolishSpace Y ∧
      IsContinuousAction act ∧ IsBorelReducible E (orbitEquiv act)

/-- Kechris / Solecki Question 3.4 (p. 500): If every continuous action of a Polish group `G`
on a Polish space induces an orbit equivalence relation Borel reducible to a countable Borel
equivalence relation, must `G` be locally compact? -/
def KechrisEssentiallyCountableActionsImpliesLocallyCompact : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → PolishSpace G →
    (∀ (X : Type) [TopologicalSpace X] (act : G → X → X),
      PolishSpace X → IsContinuousAction act →
      ∃ (Y : Type) (_ : TopologicalSpace Y) (F : Y → Y → Prop),
        PolishSpace Y ∧ IsCountableBorelEquiv F ∧ IsBorelReducible (orbitEquiv act) F) →
    LocallyCompactSpace G

/-- Solecki Question 3.8 (p. 503): For every Borel subgroup `H` of a Polish group `G`, is `H`
polishable if and only if `E₁` does not Borel reduce to the left-coset equivalence relation
`E_{G/H}`? -/
def SoleckiBorelSubgroupPolishableIffNoE1Reduction : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (H : Subgroup G),
    IsTopologicalGroup G → PolishSpace G → IsBorelSet (H : Set G) →
    (IsPolishableSubgroup H ↔
      ¬ IsBorelReducible equivE1 (fun x y : G => x⁻¹ * y ∈ H))

/-- Solecki Question 4.8 (p. 508): For every metrizable indecomposable continuum `C`, does there
exist a comeagre composant-invariant Borel subset `U ⊆ C` on which the composant equivalence
relation `E_C` is Borel isomorphic (via a Baire-category-preserving Borel isomorphism) either
to `E₁` or to `E₀ × I_{2^ℕ}`? -/
def SoleckiIndecomposableContinuumGenericComposantDichotomy : Prop :=
  ∀ (C : Type) [TopologicalSpace C],
    IsMetricContinuum C → IsIndecomposableContinuum C →
    ∃ U : Set C, IsBorelSet U ∧ IsMeagre (Uᶜ) ∧
      (∀ x ∈ U, ∀ y : C, SameComposant x y → y ∈ U) ∧
      ((∃ Φ : U ≃ (ℕ → ℕ → Bool),
          IsBorelMap Φ ∧ IsBorelMap Φ.symm ∧
          (∀ A : Set U, IsMeagre A ↔ IsMeagre (Φ '' A)) ∧
          ∀ x y : U, SameComposant x.val y.val ↔ equivE1 (Φ x) (Φ y)) ∨
       (∃ Φ : U ≃ ((ℕ → Bool) × (ℕ → Bool)),
          IsBorelMap Φ ∧ IsBorelMap Φ.symm ∧
          (∀ A : Set U, IsMeagre A ↔ IsMeagre (Φ '' A)) ∧
          ∀ x y : U, SameComposant x.val y.val ↔ equivE0 (Φ x).1 (Φ y).1))

/-- Kuratowski / Solecki Question 4.9 (p. 509): Is every Borel composant-invariant subset of a
metrizable indecomposable continuum either meagre or comeagre? -/
def KuratowskiIndecomposableContinuumBorelComposantUnionBaire : Prop :=
  ∀ (C : Type) [TopologicalSpace C] (A : Set C),
    IsMetricContinuum C → IsIndecomposableContinuum C →
    IsBorelSet A → (∀ x ∈ A, ∀ y : C, SameComposant x y → y ∈ A) →
    IsMeagre A ∨ IsMeagre (Aᶜ)

/-! ## Section 14: Countably Compact, `o`-Bounded, and `ℝ`-Factorizable Groups
(Ch. 19, Tkachenko) -/

/-- Tkachenko (after Theorem 2.6, p. 522): Under Martin's Axiom, is every precompact Hausdorff
abelian group a continuous isomorphic image of a closed subgroup of a product of countably
compact Hausdorff abelian groups? -/
def TkachenkoMaPrecompactGroupImageClosedSubgroupProductCC : Prop :=
  MartinsAxiom →
  ∀ (G : Type) [CommGroup G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → IsPrecompactGroup G →
    ∃ (ι : Type) (K : ι → Type) (_ : ∀ i, CommGroup (K i)) (_ : ∀ i, TopologicalSpace (K i))
      (H : Subgroup (∀ i, K i)) (φ : H →* G),
      (∀ i, IsTopologicalGroup (K i) ∧ T2Space (K i) ∧ CountablyCompactSpace (K i)) ∧
      IsClosed (H : Set (∀ i, K i)) ∧ Continuous φ ∧ Bijective φ

/-- Tkachenko (Section 2.3(a), p. 522): Does there exist in ZFC a countably compact Hausdorff
group topology on the free abelian group of cardinality `c`? -/
def TkachenkoZfcFreeAbelianGroupCardCCountablyCompact : Prop :=
  ∃ (A : Type) (_ : CommGroup A) (_ : TopologicalSpace A) (ι : ℝ → A),
    IsFreeAbelianGroupOn ℝ A ι ∧ IsTopologicalGroup A ∧ T2Space A ∧ CountablyCompactSpace A

/-- Tkachenko (Section 2.3(b), p. 522): Does there exist in ZFC a countably compact Hausdorff
group topology on some free abelian group of cardinality strictly greater than `c`? -/
def TkachenkoZfcFreeAbelianGroupCardGtCCountablyCompact : Prop :=
  ∃ (S A : Type) (_ : CommGroup A) (_ : TopologicalSpace A) (ι : S → A),
    Cardinal.continuum.{0} < #S ∧ IsFreeAbelianGroupOn S A ι ∧
    IsTopologicalGroup A ∧ T2Space A ∧ CountablyCompactSpace A

/-- Tkachenko (after Theorem 3.5, p. 527): Is the product of two strictly `o`-bounded Hausdorff
topological groups necessarily strictly `o`-bounded? -/
def TkachenkoProductTwoStrictlyOBoundedGroupsStrictlyOBounded : Prop :=
  ∀ (G H : Type) [Group G] [Group H] [TopologicalSpace G] [TopologicalSpace H],
    IsStrictlyOBoundedGroup G → IsStrictlyOBoundedGroup H →
    IsStrictlyOBoundedGroup (G × H)

/-- Tkachenko Problem 4.3(A) (p. 529): Is every `ℝ`-factorizable Hausdorff topological group
pseudo-`ℵ₁`-compact? -/
def TkachenkoRFactorizableGroupPseudoOmegaOneCompact : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → IsRFactorizableGroup G →
    IsPseudoAlephOneCompact G

/-- Tkachenko Problem 4.3(B) (p. 529): Is every continuous homomorphic image of an
`ℝ`-factorizable Hausdorff topological group (onto a Hausdorff topological group) again
`ℝ`-factorizable? -/
def TkachenkoContinuousHomImageRFactorizableIsRFactorizable : Prop :=
  ∀ (G H : Type) [Group G] [Group H] [TopologicalSpace G] [TopologicalSpace H] (φ : G →* H),
    IsTopologicalGroup G → T2Space G → IsRFactorizableGroup G →
    IsTopologicalGroup H → T2Space H → Continuous φ → Surjective φ →
    IsRFactorizableGroup H

/-- Tkachenko Problems 4.3(C) & 4.23(a) (pp. 529 & 536): Is an arbitrary product of
`ℝ`-factorizable Hausdorff topological groups necessarily `ℝ`-factorizable? -/
def TkachenkoArbitraryProductRFactorizableGroupsRFactorizable : Prop :=
  ∀ (ι : Type) (G : ι → Type) [∀ i, Group (G i)] [∀ i, TopologicalSpace (G i)],
    (∀ i, IsTopologicalGroup (G i) ∧ T2Space (G i) ∧ IsRFactorizableGroup (G i)) →
    IsRFactorizableGroup (∀ i, G i)

/-- Tkachenko Problem 4.23(b) (p. 536): Is the product of two `ℝ`-factorizable Hausdorff
topological groups necessarily `ℝ`-factorizable? -/
def TkachenkoProductTwoRFactorizableGroupsRFactorizable : Prop :=
  ∀ (G H : Type) [Group G] [Group H] [TopologicalSpace G] [TopologicalSpace H],
    IsTopologicalGroup G → T2Space G → IsRFactorizableGroup G →
    IsTopologicalGroup H → T2Space H → IsRFactorizableGroup H →
    IsRFactorizableGroup (G × H)

/-- Tkachenko Problem 4.23(d) (p. 536): Is the product of two Lindelöf Hausdorff topological
groups necessarily `ℝ`-factorizable? -/
def TkachenkoProductTwoLindelofGroupsRFactorizable : Prop :=
  ∀ (G H : Type) [Group G] [Group H] [TopologicalSpace G] [TopologicalSpace H],
    IsTopologicalGroup G → T2Space G → LindelofSpace G →
    IsTopologicalGroup H → T2Space H → LindelofSpace H →
    IsRFactorizableGroup (G × H)

/-- Tkachenko Problem 4.23(e) (p. 536): Is the product of a Lindelöf Hausdorff topological
`P`-group and an `ℝ`-factorizable Hausdorff topological group necessarily `ℝ`-factorizable? -/
def TkachenkoProductLindelofPGroupAndRFactorizableIsRFactorizable : Prop :=
  ∀ (G H : Type) [Group G] [Group H] [TopologicalSpace G] [TopologicalSpace H],
    IsTopologicalGroup G → T2Space G → LindelofSpace G → IsPSpace G →
    IsTopologicalGroup H → T2Space H → IsRFactorizableGroup H →
    IsRFactorizableGroup (G × H)

/-- Tkachenko Problem 4.7 (p. 530): If a Hausdorff topological group `G` contains a dense
`ℝ`-factorizable subgroup `H`, must `G` itself be `ℝ`-factorizable? -/
def TkachenkoDenseRFactorizableSubgroupImpliesRFactorizable : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (H : Subgroup G),
    IsTopologicalGroup G → T2Space G → Dense (H : Set G) → IsRFactorizableGroup H →
    IsRFactorizableGroup G

/-- Tkachenko Problem 4.10(a) (p. 531): Must every `z`-embedded subgroup of a Lindelöf
Hausdorff topological group be pseudo-`ℵ₁`-compact? -/
def TkachenkoZEmbeddedSubgroupLindelofGroupPseudoOmegaOneCompact : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (H : Subgroup G),
    IsTopologicalGroup G → T2Space G → LindelofSpace G → IsZEmbedded (H : Set G) →
    IsPseudoAlephOneCompact H

/-- Tkachenko Problem 4.10(b) (p. 531): Must every `C*`-embedded subgroup of a Lindelöf
Hausdorff topological group be pseudo-`ℵ₁`-compact? -/
def TkachenkoCStarEmbeddedSubgroupLindelofGroupPseudoOmegaOneCompact : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (H : Subgroup G),
    IsTopologicalGroup G → T2Space G → LindelofSpace G → IsCStarEmbedded (H : Set G) →
    IsPseudoAlephOneCompact H

/-- Tkachenko Problem 4.14(a) (p. 532): Is every `ℵ₀`-stable Lindelöf Hausdorff topological
group `τ`-stable for every infinite cardinal `τ`? -/
def TkachenkoLindelofOmegaStableGroupIsStable : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → LindelofSpace G → IsTauStableGroup G ℵ₀ →
    ∀ τ : Cardinal.{0}, ℵ₀ ≤ τ → IsTauStableGroup G τ

/-- Tkachenko Problem 4.14(b) (p. 532): Is every Lindelöf Hausdorff topological `P`-group
`τ`-stable for every infinite cardinal `τ`? -/
def TkachenkoLindelofPGroupIsStable : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → LindelofSpace G → IsPSpace G →
    ∀ τ : Cardinal.{0}, ℵ₀ ≤ τ → IsTauStableGroup G τ

/-- Tkachenko Problem 4.14(c) (p. 532): Is every `ℝ`-factorizable Hausdorff topological
`P`-group `τ`-stable for every infinite cardinal `τ < ℵ_ω`? -/
def TkachenkoRFactorizablePGroupTauStableBelowAlephOmega : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → IsRFactorizableGroup G → IsPSpace G →
    ∀ τ : Cardinal.{0}, ℵ₀ ≤ τ → τ < Cardinal.aleph Ordinal.omega0 → IsTauStableGroup G τ

/-- Tkachenko Conjecture 4.17 (p. 533): Does every `ℝ`-factorizable Hausdorff topological
`P`-group embed as a topological subgroup into some Lindelöf Hausdorff topological `P`-group?
-/
def TkachenkoRFactorizablePGroupEmbedsInLindelofPGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → IsRFactorizableGroup G → IsPSpace G →
    ∃ (H : Type) (_ : Group H) (_ : TopologicalSpace H) (φ : G →* H),
      IsTopologicalGroup H ∧ T2Space H ∧ LindelofSpace H ∧ IsPSpace H ∧
      IsEmbedding (φ : G → H)

/-- Tkachenko (after Conjecture 4.17(a), p. 533): Does every `ω`-narrow (`ℵ₀`-bounded)
Hausdorff topological `P`-group embed as a topological subgroup into some `ℝ`-factorizable
Hausdorff topological `P`-group? -/
def TkachenkoOmegaNarrowPGroupEmbedsInRFactorizablePGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → IsOmegaNarrowGroup G → IsPSpace G →
    ∃ (H : Type) (_ : Group H) (_ : TopologicalSpace H) (φ : G →* H),
      IsTopologicalGroup H ∧ T2Space H ∧ IsRFactorizableGroup H ∧ IsPSpace H ∧
      IsEmbedding (φ : G → H)

/-- Tkachenko (after Conjecture 4.17(b)(i), p. 533): Is the product group `ℤ^{ω₁}` (where `ℤ`
has the discrete topology) hereditarily `ℝ`-factorizable? -/
def TkachenkoIntPowOmegaOneHereditarilyRFactorizable : Prop :=
  ∀ (Z : Type) [CommGroup Z] [TopologicalSpace Z],
    DiscreteTopology Z → (∃ e : ℤ ≃ Z, ∀ m n : ℤ, e (m + n) = e m * e n) →
    IsHereditarilyRFactorizable (OrdinalCombinatorics.OmegaOne → Z)

/-- Tkachenko (after Conjecture 4.17(b)(ii), p. 533): Is the product group `ℤ^c` (where `ℤ`
has the discrete topology) hereditarily `ℝ`-factorizable? -/
def TkachenkoIntPowContinuumHereditarilyRFactorizable : Prop :=
  ∀ (Z : Type) [CommGroup Z] [TopologicalSpace Z],
    DiscreteTopology Z → (∃ e : ℤ ≃ Z, ∀ m n : ℤ, e (m + n) = e m * e n) →
    IsHereditarilyRFactorizable (ℝ → Z)

/-- Tkachenko (after Conjecture 4.17(b)(iii), p. 533): Is every hereditarily `ℝ`-factorizable
Hausdorff topological group pseudo-`ℵ₁`-compact (or hereditarily pseudo-`ℵ₁`-compact)? -/
def TkachenkoHereditarilyRFactorizableGroupPseudoOmegaOneCompact : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsHereditarilyRFactorizable G → IsPseudoAlephOneCompact G

/-- Tkachenko (after Theorem 4.28(a), p. 538): Is the product of a Lindelöf Hausdorff
topological group and a precompact Hausdorff topological group necessarily `ℝ`-factorizable? -/
def TkachenkoProductLindelofAndPrecompactGroupRFactorizable : Prop :=
  ∀ (G H : Type) [Group G] [Group H] [TopologicalSpace G] [TopologicalSpace H],
    IsTopologicalGroup G → T2Space G → LindelofSpace G →
    IsTopologicalGroup H → T2Space H → IsPrecompactGroup H →
    IsRFactorizableGroup (G × H)

/-- Tkachenko (after Theorem 4.28(b), p. 538): Is the product of a Lindelöf Hausdorff
topological `P`-group and a pseudo-`ℵ₁`-compact Hausdorff topological group necessarily
`ℝ`-factorizable? -/
def TkachenkoProductLindelofPGroupAndPseudoOmegaOneCompactRFactorizable : Prop :=
  ∀ (G H : Type) [Group G] [Group H] [TopologicalSpace G] [TopologicalSpace H],
    IsTopologicalGroup G → T2Space G → LindelofSpace G → IsPSpace G →
    IsTopologicalGroup H → T2Space H → IsPseudoAlephOneCompact H →
    IsRFactorizableGroup (G × H)

/-- Tkachenko (after Theorem 4.32(a)(i), p. 539): Is the Raĭkov completion of every
`ℝ`-factorizable Hausdorff topological group again `ℝ`-factorizable? -/
def TkachenkoRaikovCompletionRFactorizableGroupRFactorizable : Prop :=
  ∀ (G R : Type) [Group G] [Group R] [TopologicalSpace G] [TopologicalSpace R] (j : G →* R),
    IsTopologicalGroup G → T2Space G → IsRFactorizableGroup G →
    IsRaikovCompletion G R j → IsRFactorizableGroup R

/-- Tkachenko (after Theorem 4.32(a)(ii), p. 539): Is the Raĭkov completion of every countable
Hausdorff topological group `ℝ`-factorizable? -/
def TkachenkoRaikovCompletionCountableGroupRFactorizable : Prop :=
  ∀ (G R : Type) [Group G] [Group R] [TopologicalSpace G] [TopologicalSpace R] (j : G →* R),
    IsTopologicalGroup G → T2Space G → Countable G →
    IsRaikovCompletion G R j → IsRFactorizableGroup R

/-- Tkachenko (after Theorem 4.32(b), p. 539): Is every separable Hausdorff topological group
`ℝ`-factorizable? -/
def TkachenkoSeparableGroupRFactorizable : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → SeparableSpace G → IsRFactorizableGroup G

end TopologyByExample.OpenProblems.RecentProgress2

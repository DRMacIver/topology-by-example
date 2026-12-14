/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Theorems.Metacompactness

/-!
# Open Problems from Tkachuk's *A `C_p`-Theory Problem Book*

This module exhaustively formalizes the genuinely open pure-topology problems from the dedicated
Open Problems chapters of V. V. Tkachuk, *A `C_p`-Theory Problem Book*, Volumes 1 (2011) and
2 (2014) (`tkachuk-2011-cp-theory-vol1` and `tkachuk-2014-cp-theory-vol2`) that are not already
present in earlier modules of `TopologyByExample.OpenProblems`.

Problems already formalized in earlier modules (such as Arhangel'skii's OPIT I problems and
Tkachuk's OPIT II metacompactness questions), open-ended characterization and research-program
prompts (Vol. 1 Sections 4.7 and 4.8), and problems settled between 2011 and 2026 (including
Feng--Gartside 2013 on closure-preserving local bases in `C_p(K)` and Krupski 2015 on
condensations of realcompact `C_p(X)` onto `σ`-compact spaces) are excluded.

Every auxiliary helper predicate is declared as a documented `abbrev`, so every `def` in this
module corresponds one-to-one with a curated open problem.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample TopologyByExample.SelectionPrinciples TopologyByExample.OpenProblems
open TopologyByExample.CardinalCharacteristics TopologyByExample.SetTheory
open scoped Cardinal

namespace TopologyByExample.OpenProblems.TkachukCpOpenProblems

universe u v

/-! ### Local Pure-Topology Helpers (`abbrev`) -/

/-- A Hausdorff real *topological vector space* (linear topological space over `ℝ`). -/
abbrev IsRealTvs (E : Type u) [AddCommGroup E] [Module ℝ E] [TopologicalSpace E] : Prop :=
  T2Space E ∧
  Continuous (fun p : E × E => p.fst + p.snd) ∧
  Continuous (fun x : E => -x) ∧
  Continuous (fun p : ℝ × E => p.fst • p.snd)

/-- A Tychonoff space `Z` is *Čech-complete* if it is a `G_δ` subset of its Stone--Čech
compactification. -/
abbrev IsCechComplete (Z : Type u) [TopologicalSpace Z] : Prop :=
  T35Space Z ∧ IsGδ (range (stoneCechUnit : Z → StoneCech Z))

/-- A space `Z` is *projectively complete* (Arhangel'skii) if every second-countable Tychonoff
open continuous image of `Z` is Čech-complete. -/
abbrev IsProjectivelyComplete (Z : Type u) [TopologicalSpace Z] : Prop :=
  ∀ (M : Type u) [TopologicalSpace M] (f : Z → M),
    T35Space M → SecondCountableTopology M → Continuous f → IsOpenMap f → Surjective f →
    IsCechComplete M

/-- A space `Z` is *projectively Baire* if every second-countable Tychonoff open continuous
image of `Z` is a Baire space. -/
abbrev IsProjectivelyBaire (Z : Type u) [TopologicalSpace Z] : Prop :=
  ∀ (M : Type u) [TopologicalSpace M] (f : Z → M),
    T35Space M → SecondCountableTopology M → Continuous f → IsOpenMap f → Surjective f →
    BaireSpace M

/-- A space `Z` is *pseudocomplete* (Oxtoby) if it admits a sequence of `π`-bases of nonempty
open sets such that every nested sequence `U n ∈ B n` with `closure (U (n + 1)) ⊆ U n` has
nonempty intersection. -/
abbrev IsPseudocomplete (Z : Type u) [TopologicalSpace Z] : Prop :=
  ∃ B : ℕ → Set (Set Z),
    (∀ n, (∀ U ∈ B n, IsOpen U ∧ U.Nonempty) ∧
      ∀ V : Set Z, IsOpen V → V.Nonempty → ∃ U ∈ B n, U ⊆ V) ∧
    ∀ U : ℕ → Set Z, (∀ n, U n ∈ B n) → (∀ n, closure (U (n + 1)) ⊆ U n) →
      (⋂ n, U n).Nonempty

/-- The space `C_p(X, [0, 1])` of continuous functions into `[0, 1]` with the pointwise
topology. -/
abbrev CpSpaceI (X : Type u) [TopologicalSpace X] : Type u :=
  {f : X → Set.Icc (0 : ℝ) 1 // Continuous f}

/-- The space `C_p(X, {0, 1})` of continuous `{0, 1}`-valued functions with the pointwise
topology. -/
abbrev CpSpaceBool (X : Type u) [TopologicalSpace X] : Type u :=
  {f : X → Bool // Continuous f}

/-- The dual space `L_p(X)` of continuous linear functionals on `C_p(X)` equipped with the
topology of pointwise convergence on `C_p(X)`. -/
abbrev LpSpace (X : Type u) [TopologicalSpace X] : Type u :=
  {φ : CpSpace (CpSpace X) //
    (∀ f g : CpSpace X,
      φ.val ⟨fun t => f.val t + g.val t, f.property.add g.property⟩ =
      φ.val f + φ.val g) ∧
    (∀ (c : ℝ) (f : CpSpace X),
      φ.val ⟨fun t => c * f.val t,
        (continuous_const : Continuous fun _ : X => c).mul f.property⟩ =
      c * φ.val f)}

/-- The restriction function space `C_p(Y | X) = {f|_Y : f ∈ C_p(X)}` inside `C_p(Y)`. -/
abbrev cpRestrictionSet {X : Type u} [TopologicalSpace X] (Y : Set X) : Set (CpSpace Y) :=
  range (fun f : CpSpace X =>
    (⟨fun y : Y => f.val y.val, f.property.comp continuous_subtypeVal⟩ : CpSpace Y))

/-- A sequence of spaces `F : ℕ → Type` realizes the iterated function spaces `C_{p,n}(X)` if
`F 0 ≃ₜ X` and `F (n + 1) ≃ₜ C_p(F n)` for every `n`. -/
abbrev IsCpIterChain (X : Type) [TopologicalSpace X]
    (F : ℕ → Type) [∀ n, TopologicalSpace (F n)] : Prop :=
  Nonempty (F 0 ≃ₜ X) ∧ ∀ n : ℕ, Nonempty (F (n + 1) ≃ₜ CpSpace (F n))

/-- A space `Z` has *countable functional tightness* (`t₀(Z) ≤ ω`, Arhangel'skii) if every
real-valued function on `Z` whose restriction to every countable subspace is continuous is
continuous on `Z`. -/
abbrev HasCountableFunctionalTightness (Z : Type u) [TopologicalSpace Z] : Prop :=
  ∀ f : Z → ℝ,
    (∀ A : Set Z, A.Countable → Continuous (fun a : A => f a.val)) →
    Continuous f

/-- A space `X` *condenses onto* `Y` if there exists a continuous bijection `X → Y`. -/
abbrev CondensesOnto (X : Type u) [TopologicalSpace X] (Y : Type v) [TopologicalSpace Y] :
    Prop :=
  ∃ f : X → Y, Continuous f ∧ Bijective f

/-- A space `X` has *countable `i`-weight* (`iw(X) ≤ ω`) if it condenses onto a second-countable
Tychonoff space. -/
abbrev HasCountableIWeight (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ (Y : Type u) (_ : TopologicalSpace Y),
    T35Space Y ∧ SecondCountableTopology Y ∧ CondensesOnto X Y

/-- A space `X` has a *uniform base* (Alexandroff) if it admits a basis `B` such that for every
`x ∈ X` and every open `O ∋ x`, only finitely many `U ∈ B` contain `x` and meet `Oᶜ`. -/
abbrev HasUniformBase (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ B : Set (Set X), IsTopologicalBasis B ∧
    ∀ (x : X) (O : Set X), IsOpen O → x ∈ O →
      {U ∈ B | x ∈ U ∧ (U ∩ Oᶜ).Nonempty}.Finite

/-- A space `Z` is *orthocompact* if every open cover has an open interior-preserving
refinement. -/
abbrev IsOrthocompact (Z : Type u) [TopologicalSpace Z] : Prop :=
  ∀ 𝒰 : Set (Set Z), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ 𝒱 : Set (Set Z), (∀ V ∈ 𝒱, IsOpen V ∧ ∃ U ∈ 𝒰, V ⊆ U) ∧ ⋃₀ 𝒱 = univ ∧
      ∀ 𝒲 ⊆ 𝒱, IsOpen (⋂₀ 𝒲)

/-- A space `Z` is *`σ`-metacompact* if every open cover has an open `σ`-point-finite
refinement. -/
abbrev IsSigmaMetacompact (Z : Type u) [TopologicalSpace Z] : Prop :=
  ∀ 𝒰 : Set (Set Z), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ 𝒱 : ℕ → Set (Set Z),
      (∀ n, (∀ V ∈ 𝒱 n, IsOpen V ∧ ∃ U ∈ 𝒰, V ⊆ U) ∧
        ∀ z : Z, {V ∈ 𝒱 n | z ∈ V}.Finite) ∧
      ⋃ n, ⋃₀ (𝒱 n) = univ

/-- A space `Z` is *submetacompact* (`θ`-refinable) if every open cover admits a sequence of
open refinements covering `Z` such that each point lies in finitely many sets of some layer. -/
abbrev IsSubmetacompact (Z : Type u) [TopologicalSpace Z] : Prop :=
  ∀ 𝒰 : Set (Set Z), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ 𝒱 : ℕ → Set (Set Z),
      (∀ n, (∀ V ∈ 𝒱 n, IsOpen V ∧ ∃ U ∈ 𝒰, V ⊆ U) ∧ ⋃₀ (𝒱 n) = univ) ∧
      ∀ z : Z, ∃ n : ℕ, {V ∈ 𝒱 n | z ∈ V}.Finite

/-- A space `Z` is *submeta-Lindelöf* (`δθ`-refinable) if every open cover admits a sequence of
open refinements covering `Z` such that each point lies in countably many sets of some layer. -/
abbrev IsSubmetaLindelof (Z : Type u) [TopologicalSpace Z] : Prop :=
  ∀ 𝒰 : Set (Set Z), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ 𝒱 : ℕ → Set (Set Z),
      (∀ n, (∀ V ∈ 𝒱 n, IsOpen V ∧ ∃ U ∈ 𝒰, V ⊆ U) ∧ ⋃₀ (𝒱 n) = univ) ∧
      ∀ z : Z, ∃ n : ℕ, {V ∈ 𝒱 n | z ∈ V}.Countable

/-- The bounded continuous real functions with the topology of pointwise convergence. -/
abbrev boundedCpSet (A : Type u) [TopologicalSpace A] : Set (CpSpace A) :=
  {f | ∃ M : ℝ, ∀ a, |f.val a| ≤ M}

/-- A continuous extension operator extends each bounded continuous function on `A` to `X`. -/
abbrev IsContinuousExtender {X : Type u} [TopologicalSpace X] {A : Set X}
    (φ : boundedCpSet A → CpSpace X) : Prop :=
  Continuous φ ∧ ∀ (f : boundedCpSet A) (a : A), (φ f).val a.val = f.val.val a

/-- A linear continuous extension operator respects addition and scalar multiplication. -/
abbrev IsLinearContinuousExtender {X : Type u} [TopologicalSpace X] {A : Set X}
    (φ : boundedCpSet A → CpSpace X) : Prop :=
  IsContinuousExtender φ ∧
  (∀ f g h : boundedCpSet A, (∀ a, h.val.val a = f.val.val a + g.val.val a) →
    ∀ x : X, (φ h).val x = (φ f).val x + (φ g).val x) ∧
  (∀ (c : ℝ) (f h : boundedCpSet A), (∀ a, h.val.val a = c * f.val.val a) →
    ∀ x : X, (φ h).val x = c * (φ f).val x)

/-- A family `𝒜 = ⋃ n, 𝒜 n` of subsets of `Z` is *weakly `σ`-point-finite* (Tkachuk) if for
every `z ∈ Z`, every member of `𝒜` belongs to some layer `𝒜 n` that is point-finite at `z`. -/
abbrev IsWeaklySigmaPointFinite {Z : Type u} (𝒜 : ℕ → Set (Set Z)) : Prop :=
  ∀ z : Z, ∀ U ∈ ⋃ n, 𝒜 n, ∃ n : ℕ, U ∈ 𝒜 n ∧ {V ∈ 𝒜 n | z ∈ V}.Finite

/-- A Tychonoff space `Y` is *analytic* (in the `C_p`-theory sense of Arhangel'skii--Calbrix)
if it is a continuous image of the space of irrationals `ℕ → ℕ`. -/
abbrev IsAnalyticSpace (Y : Type) [TopologicalSpace Y] : Prop :=
  T35Space Y ∧ ∃ f : (ℕ → ℕ) → Y, Continuous f ∧ Surjective f

/-- A Tychonoff space `X` is a *`K_{σδ}`-space* if it is a countable intersection of `σ`-compact
subsets of its Stone--Čech compactification. -/
abbrev IsKSigmaDeltaSpace (X : Type u) [TopologicalSpace X] : Prop :=
  T35Space X ∧ ∃ K : ℕ → ℕ → Set (StoneCech X),
    (∀ n m, IsCompact (K n m)) ∧
    range (stoneCechUnit : X → StoneCech X) = ⋂ n, ⋃ m, K n m

/-- A Tychonoff space `Y` is *`K`-analytic* if it is a continuous image of some
`K_{σδ}`-space. -/
abbrev IsKAnalyticSpace (Y : Type u) [TopologicalSpace Y] : Prop :=
  T35Space Y ∧ ∃ (Z : Type u) (_ : TopologicalSpace Z) (f : Z → Y),
    IsKSigmaDeltaSpace Z ∧ Continuous f ∧ Surjective f

/-- A space `X` is *`σ`-bounded* if it is a countable union of functionally bounded subsets. -/
abbrev IsSigmaBounded (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ B : ℕ → Set X, (⋃ n, B n = univ) ∧
    ∀ n, ∀ f : C(X, ℝ), ∃ M : ℝ, ∀ x ∈ B n, |f x| ≤ M

/-- A space `Z` is *Whyburn* (`AP`) if for every `A ⊆ Z` and `z ∈ closure A \ A`, there is
`B ⊆ A` with `closure B \ B = {z}`. -/
abbrev IsWhyburnSpace (Z : Type u) [TopologicalSpace Z] : Prop :=
  ∀ (A : Set Z) (z : Z), z ∈ closure A \ A → ∃ B ⊆ A, closure B \ B = {z}

/-- A space `Z` is *weakly Whyburn* (`WAP`) if for every non-closed `A ⊆ Z`, there exist
`B ⊆ A` and `z ∈ closure A \ A` with `closure B \ B = {z}`. -/
abbrev IsWeaklyWhyburnSpace (Z : Type u) [TopologicalSpace Z] : Prop :=
  ∀ A : Set Z, ¬ IsClosed A →
    ∃ (B : Set Z) (z : Z), B ⊆ A ∧ z ∈ closure A \ A ∧ closure B \ B = {z}

/-- A space `Z` is *discretely generated* if for every `A ⊆ Z` and `z ∈ closure A`, there is a
discrete subset `D ⊆ A` with `z ∈ closure D`. -/
abbrev IsDiscretelyGenerated (Z : Type u) [TopologicalSpace Z] : Prop :=
  ∀ (A : Set Z) (z : Z), z ∈ closure A → ∃ D ⊆ A, IsDiscrete D ∧ z ∈ closure D

/-- A subset `A ⊆ C_p(X)` is *uniformly dense* in `C_p(X)` if every `f ∈ C_p(X)` is the uniform
limit of a sequence in `A`. -/
abbrev IsUniformlyDenseInCp {X : Type u} [TopologicalSpace X] (A : Set (CpSpace X)) : Prop :=
  ∀ f : CpSpace X, ∃ s : ℕ → CpSpace X, (∀ n, s n ∈ A) ∧
    ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n ≥ N, ∀ x : X, |(s n).val x - f.val x| < ε

/-- A space `Z` is *`ω`-monolithic* if the closure of every countable subset has a countable
network. -/
abbrev IsOmegaMonolithic (Z : Type u) [TopologicalSpace Z] : Prop :=
  ∀ A : Set Z, A.Countable → HasCountableNetwork ↥(closure A)

/-- A space `X` is *`ω`-stable* (Arhangel'skii) if every continuous Tychonoff image of `X` with
countable `i`-weight has a countable network. -/
abbrev IsOmegaStable (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ (Y : Type u) [TopologicalSpace Y] (f : X → Y),
    T35Space Y → Continuous f → Surjective f → HasCountableIWeight Y → HasCountableNetwork Y

/-- A space `X` is a *linearly ordered topological space (LOTS)* if its topology is the order
topology of some linear order on `X`. -/
abbrev IsLots (X : Type u) [t : TopologicalSpace X] : Prop :=
  ∃ o : LinearOrder X, @OrderTopology X t o.toPreorder

/-! ### Vol. 1, Section 4.1: Local Properties -/

/-- Product of two Frechet-Urysohn C_p-spaces [tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem
4.1.1, p. 447; Type C (Consistency)]. If C_p(X) and C_p(Y) are both Frechet-Urysohn spaces for
Tychonoff spaces X and Y, is it consistent with ZFC that C_p(X) x C_p(Y) is always Frechet-Urysohn
(equivalently, that the disjoint union of two gamma-spaces is a gamma-space)? -/
def FrechetCpProductFrechet : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y →
    FrechetUrysohnSpace (CpSpace X) → FrechetUrysohnSpace (CpSpace Y) →
    FrechetUrysohnSpace (CpSpace X × CpSpace Y)

/-- Embedding countably tight spaces into countably tight topological vector spaces
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.1.2 (embedding), p. 447; Type A (ZFC)]. Does
every Tychonoff space of countable tightness embed topologically into some Hausdorff real
topological vector space of countable tightness? -/
def CountablyTightEmbedsInCountablyTightTvs : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CountablyTightSpace X →
    ∃ (E : Type) (_ : AddCommGroup E) (_ : Module ℝ E) (_ : TopologicalSpace E) (e : X → E),
      IsRealTvs E ∧ CountablyTightSpace E ∧ IsEmbedding e

/-- Closed embedding of countably tight spaces into countably tight topological vector spaces
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.1.2 (closed embedding), p. 447; Type A
(ZFC)]. Does every Tychonoff space of countable tightness embed as a closed subspace of some
Hausdorff real topological vector space of countable tightness? -/
def CountablyTightClosedEmbedsInCountablyTightTvs : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CountablyTightSpace X →
    ∃ (E : Type) (_ : AddCommGroup E) (_ : Module ℝ E) (_ : TopologicalSpace E) (e : X → E),
      IsRealTvs E ∧ CountablyTightSpace E ∧ IsClosedEmbedding e

/-! ### Vol. 1, Section 4.2: Discreteness of X and Completeness of C_p(X) -/

/-- Discreteness of X when C_p(X) is an open continuous image of R^kappa
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.2.1, p. 448; Type A (ZFC)]. If C_p(X) is an
open continuous image of a power R^kappa of the real line for some cardinal kappa, must the
Tychonoff space X be discrete? -/
def CpOpenImageOfRealPowerImpliesDiscrete : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (κ : Type),
    T35Space X →
    (∃ f : (κ → ℝ) → CpSpace X, Continuous f ∧ IsOpenMap f ∧ Surjective f) →
    DiscreteTopology X

/-- Discreteness of X when a dense subspace of C_p(X) is an open image of R^kappa
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.2.2, p. 448; Type A (ZFC)]. If a dense
subspace of C_p(X) is an open continuous image of R^kappa for some cardinal kappa, must X be
discrete? -/
def DenseCpOpenImageOfRealPowerImpliesDiscrete : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (κ : Type) (D : Set (CpSpace X)),
    T35Space X → Dense D →
    (∃ f : (κ → ℝ) → ↥D, Continuous f ∧ IsOpenMap f ∧ Surjective f) →
    DiscreteTopology X

/-- Discreteness of X when a dense subspace of C_p(X) is a closed image of R^kappa
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.2.3, p. 448; Type A (ZFC)]. If a dense
subspace of C_p(X) is a closed continuous image of R^kappa for some cardinal kappa, must X be
discrete? -/
def DenseCpClosedImageOfRealPowerImpliesDiscrete : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (κ : Type) (D : Set (CpSpace X)),
    T35Space X → Dense D →
    (∃ f : (κ → ℝ) → ↥D, Continuous f ∧ IsClosedMap f ∧ Surjective f) →
    DiscreteTopology X

/-- Discreteness of X when C_p(X) contains a dense copy of R^kappa [tkachuk-2011-cp-theory-vol1,
Vol. 1, Open Problem 4.2.4, p. 448; Type A (ZFC)]. If C_p(X) contains a dense subspace
homeomorphic to R^kappa for some cardinal kappa, must X be discrete? -/
def DenseCpHomeoRealPowerImpliesDiscrete : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (κ : Type) (D : Set (CpSpace X)),
    T35Space X → Dense D → Nonempty (↥D ≃ₜ (κ → ℝ)) →
    DiscreteTopology X

/-- Discreteness of X when C_p(X) maps perfectly onto R^kappa [tkachuk-2011-cp-theory-vol1, Vol.
1, Open Problem 4.2.5, p. 448; Type A (ZFC)]. If C_p(X) admits a perfect map onto R^kappa for some
cardinal kappa, must X be discrete? -/
def CpPerfectMapOntoRealPowerImpliesDiscrete : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (κ : Type),
    T35Space X →
    (∃ f : CpSpace X → (κ → ℝ), IsPerfectMap f) →
    DiscreteTopology X

/-- Coincidence of projective completeness and pseudocompleteness in C_p(X)
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.2.6, p. 448; Type A (ZFC)]. For every
Tychonoff space X, is C_p(X) projectively complete if and only if C_p(X) is pseudocomplete? -/
def CpProjectivelyCompleteIffPseudocomplete : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → (IsProjectivelyComplete (CpSpace X) ↔ IsPseudocomplete (CpSpace X))

/-- Finiteness of compacta with projectively complete C_p(X) [tkachuk-2011-cp-theory-vol1, Vol. 1,
Open Problem 4.2.7, p. 448; Type A (ZFC)]. If X is a compact Hausdorff space such that C_p(X) is
projectively complete, must X be finite? -/
def CompactCpProjectivelyCompleteImpliesFinite : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X →
    IsProjectivelyComplete (CpSpace X) → Finite X

/-- Baire property of projectively complete C_p(X) [tkachuk-2011-cp-theory-vol1, Vol. 1, Open
Problem 4.2.8, p. 449; Type A (ZFC)]. If C_p(X) is projectively complete for a Tychonoff space X,
must C_p(X) be a Baire space? -/
def CpProjectivelyCompleteImpliesBaire : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → IsProjectivelyComplete (CpSpace X) → BaireSpace (CpSpace X)

/-- Square stability of projective completeness for C_p(X) [tkachuk-2011-cp-theory-vol1, Vol. 1,
Open Problem 4.2.9, p. 449; Type A (ZFC)]. If C_p(X) is projectively complete, must C_p(X) x
C_p(X) also be projectively complete? -/
def CpProjectivelyCompleteSquareProjectivelyComplete : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → IsProjectivelyComplete (CpSpace X) →
    IsProjectivelyComplete (CpSpace X × CpSpace X)

/-- Pseudocompactness of pseudocomplete C_p(X, [0, 1]) [tkachuk-2011-cp-theory-vol1, Vol. 1, Open
Problem 4.2.10, p. 449; Type A (ZFC)]. If C_p(X, [0, 1]) is pseudocomplete for a Tychonoff space
X, must C_p(X, [0, 1]) be pseudocompact? -/
def CpUnitIntervalPseudocompleteImpliesPseudocompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → IsPseudocomplete (CpSpaceI X) → PseudocompactSpace (CpSpaceI X)

/-- Preservation of finiteness by homeomorphisms of C_p(C_p(C_p(X))) [tkachuk-2011-cp-theory-vol1,
Vol. 1, Open Problem 4.2.11 (homeomorphism), p. 449; Type A (ZFC)]. If X is a finite Tychonoff
space and C_p(C_p(C_p(X))) is homeomorphic to C_p(C_p(C_p(Y))), must the Tychonoff space Y be
finite? -/
def TripleCpHomeoFiniteImpliesFinite : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → Finite X →
    Nonempty (CpSpace (CpSpace (CpSpace X)) ≃ₜ CpSpace (CpSpace (CpSpace Y))) →
    Finite Y

/-- Preservation of finiteness by linear homeomorphisms of C_p(C_p(C_p(X)))
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.2.11 (linear homeomorphism), p. 449; Type A
(ZFC)]. If X is a finite Tychonoff space and C_p(C_p(C_p(X))) is linearly homeomorphic to
C_p(C_p(C_p(Y))), must the Tychonoff space Y be finite? -/
def TripleCpLinearHomeoFiniteImpliesFinite : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → Finite X →
    AreLEquivalent (CpSpace (CpSpace X)) (CpSpace (CpSpace Y)) →
    Finite Y

/-- Preservation of discreteness by homeomorphisms of C_p(C_p(X)) [tkachuk-2011-cp-theory-vol1,
Vol. 1, Open Problem 4.2.12, p. 449; Type A (ZFC)]. If C_p(C_p(X)) is homeomorphic to C_p(C_p(Y))
for Tychonoff spaces X and Y and Y is discrete, must X be discrete? -/
def DoubleCpHomeoDiscreteImpliesDiscrete : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → DiscreteTopology Y →
    Nonempty (CpSpace (CpSpace X) ≃ₜ CpSpace (CpSpace Y)) →
    DiscreteTopology X

/-! ### Vol. 1, Section 4.3: Dense Subspaces -/

/-- Existence of a dense zero-dimensional subspace in every C_p(X) [tkachuk-2011-cp-theory-vol1,
Vol. 1, Open Problem 4.3.1, p. 450; Type A (ZFC)]. Does every function space C_p(X) over a
Tychonoff space X contain a dense zero-dimensional subspace? -/
def CpHasDenseZeroDimensionalSubspace : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → ∃ D : Set (CpSpace X), Dense D ∧ ZeroDimensionalSpace ↥D

/-- Existence of a dense realcompact subspace in every C_p(X) [tkachuk-2011-cp-theory-vol1, Vol.
1, Open Problem 4.3.2, p. 450; Type A (ZFC)]. Does every function space C_p(X) over a Tychonoff
space X contain a dense realcompact subspace? -/
def CpHasDenseRealcompactSubspace : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → ∃ D : Set (CpSpace X), Dense D ∧ RealcompactSpace ↥D

/-- Existence of a dense subspace of countable pseudocharacter in every C_p(X)
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.3.3, p. 450; Type A (ZFC)]. Does every
function space C_p(X) over a Tychonoff space X contain a dense subspace of countable
pseudocharacter? -/
def CpHasDenseCountablePseudocharacterSubspace : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → ∃ D : Set (CpSpace X), Dense D ∧ topPseudocharacter ↥D ≤ ℵ₀

/-- Existence of a dense countably tight subspace in every C_p(X) [tkachuk-2011-cp-theory-vol1,
Vol. 1, Open Problem 4.3.4, p. 450; Type A (ZFC)]. Does every function space C_p(X) over a
Tychonoff space X contain a dense subspace of countable tightness? -/
def CpHasDenseCountablyTightSubspace : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → ∃ D : Set (CpSpace X), Dense D ∧ CountablyTightSpace ↥D

/-- Existence of a dense subspace of countable functional tightness in every C_p(X)
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.3.5, p. 450; Type A (ZFC)]. Does every
function space C_p(X) over a Tychonoff space X contain a dense subspace of countable functional
tightness? -/
def CpHasDenseCountableFunctionalTightnessSubspace : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → ∃ D : Set (CpSpace X), Dense D ∧ HasCountableFunctionalTightness ↥D

/-! ### Vol. 1, Section 4.4: The Lindelof Property in X and C_p(X) -/

/-- Embedding the Sorgenfrey line into a Lindelof C_p(X) [tkachuk-2011-cp-theory-vol1, Vol. 1,
Open Problem 4.4.1 (non-closed embedding), p. 451; Type A (ZFC)]. Does there exist a Tychonoff
space X such that C_p(X) is Lindelof and the Sorgenfrey line embeds as a (not necessarily closed)
subspace of C_p(X)? -/
def SorgenfreyLineEmbedsInLindelofCp : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (e : SorgenfreyLine → CpSpace X),
    T35Space X ∧ LindelofSpace (CpSpace X) ∧ IsEmbedding e

/-- Strongly discretely Lindelof C_p(X) implies Lindelof [tkachuk-2011-cp-theory-vol1, Vol. 1,
Open Problem 4.4.2, p. 451; Type A (ZFC)]. If the closure of every discrete subspace of C_p(X) is
Lindelof, must C_p(X) be Lindelof? -/
def CpDiscreteClosuresLindelofImpliesLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X →
    (∀ D : Set (CpSpace X), IsDiscrete D → LindelofSpace ↥(closure D)) →
    LindelofSpace (CpSpace X)

/-- Lindelofness of the Hewitt realcompactification when C_p(X) is Lindelof
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.4.3, p. 451; Type A (ZFC)]. If C_p(X) is
Lindelof for a Tychonoff space X, must the Hewitt realcompactification upsilon X of X be Lindelof?
-/
def CpLindelofImpliesHewittRealcompactificationLindelof : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (e : X → Y),
    T35Space X → LindelofSpace (CpSpace X) →
    T35Space Y → RealcompactSpace Y → IsEmbedding e → Dense (range e) →
    (∀ f : C(X, ℝ), ∃ g : C(Y, ℝ), ∀ x : X, g (e x) = f x) →
    LindelofSpace Y

/-- Lindelofness of dense normal subspaces of C_p(X) for compact X [tkachuk-2011-cp-theory-vol1,
Vol. 1, Open Problem 4.4.4, p. 451; Type A (ZFC)]. If X is a compact Hausdorff space and Y is a
dense normal subspace of C_p(X), must Y be Lindelof? -/
def CompactCpDenseNormalSubspaceLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (Y : Set (CpSpace X)),
    T35Space X → CompactSpace X → T2Space X →
    Dense Y → NormalSpace ↥Y → LindelofSpace ↥Y

/-- Lindelofness of C_p(X) when all its continuous Tychonoff images are realcompact
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.4.5, p. 451; Type A (ZFC)]. If every
continuous Tychonoff image of C_p(X) is realcompact (a Hewitt space), must C_p(X) be Lindelof? -/
def CpEveryContinuousImageRealcompactImpliesLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X →
    (∀ (Y : Type) [TopologicalSpace Y] (f : CpSpace X → Y),
      T35Space Y → Continuous f → Surjective f → RealcompactSpace Y) →
    LindelofSpace (CpSpace X)

/-- Metrizability of Tychonoff Moore spaces with Lindelof C_p(X) [tkachuk-2011-cp-theory-vol1,
Vol. 1, Open Problem 4.4.6 (general Moore space), p. 451; Type A (ZFC)]. If X is a Tychonoff Moore
space such that C_p(X) is Lindelof, must X be metrizable? -/
def MooreSpaceCpLindelofImpliesMetrizable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → IsMooreSpace X → LindelofSpace (CpSpace X) → MetrizableSpace X

/-- Metrizability of separable Tychonoff Moore spaces with Lindelof C_p(X)
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.4.6 (separable Moore space), p. 451; Type A
(ZFC)]. If X is a separable Tychonoff Moore space such that C_p(X) is Lindelof, must X be
metrizable? -/
def SeparableMooreSpaceCpLindelofImpliesMetrizable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → SeparableSpace X → IsMooreSpace X →
    LindelofSpace (CpSpace X) → MetrizableSpace X

/-- Metrizability of spaces with a uniform base and Lindelof C_p(X) [tkachuk-2011-cp-theory-vol1,
Vol. 1, Open Problem 4.4.7, pp. 451-452; Type A (ZFC)]. If a Tychonoff space X has a uniform base
(in the sense of Alexandroff) and C_p(X) is Lindelof, must X be metrizable? -/
def UniformBaseCpLindelofImpliesMetrizable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → HasUniformBase X → LindelofSpace (CpSpace X) → MetrizableSpace X

/-- Cardinality bound c for images of Lindelof C_p(X) of countable pseudocharacter
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.4.8, p. 452; Type A (ZFC)]. If C_p(X) is
Lindelof and Y is a continuous Tychonoff image of C_p(X) having countable pseudocharacter, must
|Y| <= c? -/
def CpLindelofContinuousImageCountablePseudocharCardLeC : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : CpSpace X → Y),
    T35Space X → LindelofSpace (CpSpace X) →
    T35Space Y → Continuous f → Surjective f → topPseudocharacter Y ≤ ℵ₀ →
    #Y ≤ Cardinal.continuum.{0}

/-- Condensation of C_p(X) onto a countably tight space for Lindelof X
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.4.9, p. 452; Type A (ZFC)]. If X is a
Lindelof Tychonoff space, does C_p(X) condense (map continuously and bijectively) onto some
Tychonoff space of countable tightness? -/
def LindelofCpCondensesOntoCountablyTight : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → LindelofSpace X →
    ∃ (Y : Type) (_ : TopologicalSpace Y),
      T35Space Y ∧ CountablyTightSpace Y ∧ CondensesOnto (CpSpace X) Y

/-- Embedding countably tight spaces into C_p(Y) for Lindelof Y [tkachuk-2011-cp-theory-vol1, Vol.
1, Open Problem 4.4.10 (non-closed embedding), p. 452; Type A (ZFC)]. Does every Tychonoff space X
of countable tightness embed topologically into C_p(Y) for some Lindelof Tychonoff space Y? -/
def CountablyTightEmbedsInCpOfLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CountablyTightSpace X →
    ∃ (Y : Type) (_ : TopologicalSpace Y) (e : X → CpSpace Y),
      T35Space Y ∧ LindelofSpace Y ∧ IsEmbedding e

/-- Condensation of C_p(X) onto a countably tight space for hereditarily Lindelof X
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.4.11, p. 452; Type A (ZFC)]. If X is a
hereditarily Lindelof Tychonoff space, does C_p(X) condense onto some Tychonoff space of countable
tightness? -/
def HereditarilyLindelofCpCondensesOntoCountablyTight : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → HereditarilyLindelofSpace X →
    ∃ (Y : Type) (_ : TopologicalSpace Y),
      T35Space Y ∧ CountablyTightSpace Y ∧ CondensesOnto (CpSpace X) Y

/-! ### Vol. 1, Section 4.5: Other Covering Properties -/

/-- Subparacompact C_p(X) implies Lindelof for compact X [tkachuk-2011-cp-theory-vol1, Vol. 1,
Open Problem 4.5.1 (compact case), p. 453; Type A (ZFC)]. For every compact Hausdorff space X, if
C_p(X) is subparacompact, must C_p(X) be Lindelof? -/
def CompactCpSubparacompactImpliesLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X →
    IsSubparacompact (CpSpace X) → LindelofSpace (CpSpace X)

/-- Square productivity of subparacompactness in C_p(X) [tkachuk-2011-cp-theory-vol1, Vol. 1, Open
Problem 4.5.2 (general case), p. 453; Type A (ZFC)]. If C_p(X) is subparacompact for a Tychonoff
space X, must C_p(X) x C_p(X) be subparacompact? -/
def CpSubparacompactSquareSubparacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → IsSubparacompact (CpSpace X) →
    IsSubparacompact (CpSpace X × CpSpace X)

/-- Square productivity of subparacompactness in C_p(X) for compact X
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.5.2 (compact case), p. 453; Type A (ZFC)]. If
X is compact Hausdorff and C_p(X) is subparacompact, must C_p(X) x C_p(X) be subparacompact? -/
def CompactCpSubparacompactSquareSubparacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X →
    IsSubparacompact (CpSpace X) → IsSubparacompact (CpSpace X × CpSpace X)

/-- Subparacompactness of C_p(X) x C_p(X) when C_p(X) is Lindelof [tkachuk-2011-cp-theory-vol1,
Vol. 1, Open Problem 4.5.3 (general case), p. 453; Type A (ZFC)]. If C_p(X) is Lindelof for a
Tychonoff space X, must C_p(X) x C_p(X) be subparacompact? -/
def CpLindelofSquareSubparacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → LindelofSpace (CpSpace X) →
    IsSubparacompact (CpSpace X × CpSpace X)

/-- Subparacompactness of C_p(X) x C_p(X) for compact X with Lindelof C_p(X)
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.5.3 (compact case), p. 453; Type A (ZFC)]. If
X is compact Hausdorff and C_p(X) is Lindelof, must C_p(X) x C_p(X) be subparacompact? -/
def CompactCpLindelofSquareSubparacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X →
    LindelofSpace (CpSpace X) → IsSubparacompact (CpSpace X × CpSpace X)

/-- Lindelofness of C_p(X) when all iterated C_{p,n}(X) are subparacompact
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.5.4 (general case), p. 453; Type A (ZFC)]. If
every iterated function space C_{p,n}(X) (n >= 1) is subparacompact, must C_p(X) be Lindelof? -/
def IteratedCpSubparacompactImpliesLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X →
    (∀ (F : ℕ → Type) [∀ n, TopologicalSpace (F n)],
      IsCpIterChain X F → ∀ n : ℕ, IsSubparacompact (F (n + 1))) →
    LindelofSpace (CpSpace X)

/-- Lindelofness of C_p(X) for compact X when all C_{p,n}(X) are subparacompact
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.5.4 (compact case), p. 453; Type A (ZFC)]. If
X is compact Hausdorff and every iterated function space C_{p,n}(X) (n >= 1) is subparacompact,
must C_p(X) be Lindelof? -/
def CompactIteratedCpSubparacompactImpliesLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X →
    (∀ (F : ℕ → Type) [∀ n, TopologicalSpace (F n)],
      IsCpIterChain X F → ∀ n : ℕ, IsSubparacompact (F (n + 1))) →
    LindelofSpace (CpSpace X)

/-- Lindelofness of hereditarily subparacompact C_p(X) [tkachuk-2011-cp-theory-vol1, Vol. 1, Open
Problem 4.5.5 (general, Lindelof), p. 453; Type A (ZFC)]. If C_p(X) is hereditarily
subparacompact, must C_p(X) be Lindelof? -/
def CpHereditarilySubparacompactImpliesLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → (∀ S : Set (CpSpace X), IsSubparacompact ↥S) →
    LindelofSpace (CpSpace X)

/-- Hereditary Lindelofness of hereditarily subparacompact C_p(X) [tkachuk-2011-cp-theory-vol1,
Vol. 1, Open Problem 4.5.5 (general, hereditarily Lindelof), p. 453; Type A (ZFC)]. If C_p(X) is
hereditarily subparacompact, must C_p(X) be hereditarily Lindelof? -/
def CpHereditarilySubparacompactImpliesHereditarilyLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → (∀ S : Set (CpSpace X), IsSubparacompact ↥S) →
    HereditarilyLindelofSpace (CpSpace X)

/-- Hereditary Lindelofness of hereditarily subparacompact C_p(X) for compact X
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.5.5 (compact case), p. 453; Type A (ZFC)]. If
X is compact Hausdorff and C_p(X) is hereditarily subparacompact, must C_p(X) be hereditarily
Lindelof? -/
def CompactCpHereditarilySubparacompactImpliesHereditarilyLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X →
    (∀ S : Set (CpSpace X), IsSubparacompact ↥S) →
    HereditarilyLindelofSpace (CpSpace X)

/-- Square stability of hereditary subparacompactness in C_p(X) [tkachuk-2011-cp-theory-vol1, Vol.
1, Open Problem 4.5.6 (general case), p. 453; Type A (ZFC)]. If C_p(X) is hereditarily
subparacompact, must C_p(X) x C_p(X) be hereditarily subparacompact? -/
def CpHereditarilySubparacompactSquareHereditarilySubparacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → (∀ S : Set (CpSpace X), IsSubparacompact ↥S) →
    ∀ T : Set (CpSpace X × CpSpace X), IsSubparacompact ↥T

/-- Square stability of hereditary subparacompactness in C_p(X) for compact X
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.5.6 (compact case), p. 453; Type A (ZFC)]. If
X is compact Hausdorff and C_p(X) is hereditarily subparacompact, must C_p(X) x C_p(X) be
hereditarily subparacompact? -/
def CompactCpHereditarilySubparacompactSquareHereditarilySubparacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X →
    (∀ S : Set (CpSpace X), IsSubparacompact ↥S) →
    ∀ T : Set (CpSpace X × CpSpace X), IsSubparacompact ↥T

/-- Hereditary Lindelofness of C_p(X) from iterated hereditary subparacompactness
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.5.7 (general case), p. 454; Type A (ZFC)]. If
every iterated function space C_{p,n}(X) (n >= 1) is hereditarily subparacompact, must C_p(X) be
hereditarily Lindelof? -/
def IteratedCpHereditarilySubparacompactImpliesHereditarilyLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X →
    (∀ (F : ℕ → Type) [∀ n, TopologicalSpace (F n)],
      IsCpIterChain X F → ∀ n : ℕ, ∀ S : Set (F (n + 1)), IsSubparacompact ↥S) →
    HereditarilyLindelofSpace (CpSpace X)

/-- Hereditary Lindelofness of C_p(X) for compact X from iterated hereditary subparacompactness
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.5.7 (compact case), p. 454; Type A (ZFC)]. If
X is compact Hausdorff and every C_{p,n}(X) (n >= 1) is hereditarily subparacompact, must C_p(X)
be hereditarily Lindelof? -/
def CompactIteratedCpHereditarilySubparacompactImpliesHereditarilyLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X →
    (∀ (F : ℕ → Type) [∀ n, TopologicalSpace (F n)],
      IsCpIterChain X F → ∀ n : ℕ, ∀ S : Set (F (n + 1)), IsSubparacompact ↥S) →
    HereditarilyLindelofSpace (CpSpace X)

/-- Subparacompactness of C_p(omega_1 + 1) [tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem
4.5.8, p. 454; Type A (ZFC)]. Is the pointwise function space C_p(omega_1 + 1) subparacompact? -/
def CpOmegaOnePlusOneSubparacompact : Prop :=
  IsSubparacompact (CpSpace (OnePoint OmegaOne))

/-- Orthocompactness implies metacompactness in C_p(X) [tkachuk-2011-cp-theory-vol1, Vol. 1, Open
Problem 4.5.9 (metacompact), p. 454; Type A (ZFC)]. If C_p(X) is orthocompact for a Tychonoff
space X, must C_p(X) be metacompact? -/
def CpOrthocompactImpliesMetacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → IsOrthocompact (CpSpace X) → MetacompactSpace (CpSpace X)

/-- Orthocompactness implies Lindelofness in C_p(X) [tkachuk-2011-cp-theory-vol1, Vol. 1, Open
Problem 4.5.9 (Lindelof), p. 454; Type A (ZFC)]. If C_p(X) is orthocompact for a Tychonoff space
X, must C_p(X) be Lindelof? -/
def CpOrthocompactImpliesLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → IsOrthocompact (CpSpace X) → LindelofSpace (CpSpace X)

/-- Hereditary orthocompactness implies Lindelofness in C_p(X) [tkachuk-2011-cp-theory-vol1, Vol.
1, Open Problem 4.5.9 (hereditarily orthocompact), p. 454; Type A (ZFC)]. If C_p(X) is
hereditarily orthocompact for a Tychonoff space X, must C_p(X) be Lindelof? -/
def CpHereditarilyOrthocompactImpliesLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → (∀ S : Set (CpSpace X), IsOrthocompact ↥S) →
    LindelofSpace (CpSpace X)

/-- Orthocompactness of C_p(X) for every compact Hausdorff space X [tkachuk-2011-cp-theory-vol1,
Vol. 1, Open Problem 4.5.10 (orthocompact), p. 454; Type A (ZFC)]. Is C_p(X) orthocompact for
every compact Hausdorff space X? -/
def CompactCpOrthocompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X → IsOrthocompact (CpSpace X)

/-- Hereditary orthocompactness of C_p(X) for every compact Hausdorff space X
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.5.10 (hereditarily orthocompact), p. 454;
Type A (ZFC)]. Is C_p(X) hereditarily orthocompact for every compact Hausdorff space X? -/
def CompactCpHereditarilyOrthocompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X →
    ∀ S : Set (CpSpace X), IsOrthocompact ↥S

/-- Square stability of orthocompactness in C_p(X) [tkachuk-2011-cp-theory-vol1, Vol. 1, Open
Problem 4.5.11 (orthocompact), p. 454; Type A (ZFC)]. If C_p(X) is orthocompact for a Tychonoff
space X, must C_p(X) x C_p(X) be orthocompact? -/
def CpOrthocompactSquareOrthocompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → IsOrthocompact (CpSpace X) →
    IsOrthocompact (CpSpace X × CpSpace X)

/-- Square stability of hereditary orthocompactness in C_p(X) [tkachuk-2011-cp-theory-vol1, Vol.
1, Open Problem 4.5.11 (hereditarily orthocompact), p. 454; Type A (ZFC)]. If C_p(X) is
hereditarily orthocompact, must C_p(X) x C_p(X) be hereditarily orthocompact? -/
def CpHereditarilyOrthocompactSquareHereditarilyOrthocompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → (∀ S : Set (CpSpace X), IsOrthocompact ↥S) →
    ∀ T : Set (CpSpace X × CpSpace X), IsOrthocompact ↥T

/-- Hereditary Lindelofness of hereditarily screenable C_p(X) [tkachuk-2011-cp-theory-vol1, Vol.
1, Open Problem 4.5.12, p. 454; Type A (ZFC)]. If C_p(X) is hereditarily screenable for a
Tychonoff space X, must C_p(X) be hereditarily Lindelof? -/
def CpHereditarilyScreenableImpliesHereditarilyLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → (∀ S : Set (CpSpace X), IsScreenable ↥S) →
    HereditarilyLindelofSpace (CpSpace X)

/-- Hereditary Lindelofness of hereditarily para-Lindelof C_p(X) [tkachuk-2011-cp-theory-vol1,
Vol. 1, Open Problem 4.5.13 (general case), p. 454; Type A (ZFC)]. If C_p(X) is hereditarily
para-Lindelof for a Tychonoff space X, must C_p(X) be hereditarily Lindelof? -/
def CpHereditarilyParaLindelofImpliesHereditarilyLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → (∀ S : Set (CpSpace X), IsParaLindelof ↥S) →
    HereditarilyLindelofSpace (CpSpace X)

/-- Hereditary Lindelofness of hereditarily para-Lindelof C_p(X) for compact X
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.5.13 (compact case), p. 454; Type A (ZFC)].
If X is compact Hausdorff and C_p(X) is hereditarily para-Lindelof, must C_p(X) be hereditarily
Lindelof? -/
def CompactCpHereditarilyParaLindelofImpliesHereditarilyLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X →
    (∀ S : Set (CpSpace X), IsParaLindelof ↥S) →
    HereditarilyLindelofSpace (CpSpace X)

/-- Square productivity of meta-Lindelofness in C_p(X) [tkachuk-2011-cp-theory-vol1, Vol. 1, Open
Problem 4.5.14 (meta-Lindelof, general), pp. 454-455; Type A (ZFC)]. If C_p(X) is meta-Lindelof
for a Tychonoff space X, must C_p(X) x C_p(X) be meta-Lindelof? -/
def CpMetaLindelofSquareMetaLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → IsMetaLindelof (CpSpace X) →
    IsMetaLindelof (CpSpace X × CpSpace X)

/-- Square productivity of meta-Lindelofness in C_p(X) for compact X [tkachuk-2011-cp-theory-vol1,
Vol. 1, Open Problem 4.5.14 (meta-Lindelof, compact), pp. 454-455; Type A (ZFC)]. If X is compact
Hausdorff and C_p(X) is meta-Lindelof, must C_p(X) x C_p(X) be meta-Lindelof? -/
def CompactCpMetaLindelofSquareMetaLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X →
    IsMetaLindelof (CpSpace X) → IsMetaLindelof (CpSpace X × CpSpace X)

/-- Meta-Lindelofness of C_p(X) x C_p(X) when C_p(X) is Lindelof [tkachuk-2011-cp-theory-vol1,
Vol. 1, Open Problem 4.5.14 (Lindelof, general), pp. 454-455; Type A (ZFC)]. If C_p(X) is Lindelof
for a Tychonoff space X, must C_p(X) x C_p(X) be meta-Lindelof? -/
def CpLindelofSquareMetaLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → LindelofSpace (CpSpace X) →
    IsMetaLindelof (CpSpace X × CpSpace X)

/-- Meta-Lindelofness of C_p(X) x C_p(X) for compact X with Lindelof C_p(X)
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.5.14 (Lindelof, compact), pp. 454-455; Type A
(ZFC)]. If X is compact Hausdorff and C_p(X) is Lindelof, must C_p(X) x C_p(X) be meta-Lindelof?
-/
def CompactCpLindelofSquareMetaLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X →
    LindelofSpace (CpSpace X) → IsMetaLindelof (CpSpace X × CpSpace X)

/-- Lindelofness of C_p(X) for compact X with all C_{p,n}(X) meta-Lindelof
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.5.15, p. 455; Type A (ZFC)]. If X is compact
Hausdorff and every iterated function space C_{p,n}(X) (n >= 1) is meta-Lindelof, must C_p(X) be
Lindelof? -/
def CompactIteratedCpMetaLindelofImpliesLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X →
    (∀ (F : ℕ → Type) [∀ n, TopologicalSpace (F n)],
      IsCpIterChain X F → ∀ n : ℕ, IsMetaLindelof (F (n + 1))) →
    LindelofSpace (CpSpace X)

/-- Submeta-Lindelofness implies meta-Lindelofness in C_p(X) [tkachuk-2011-cp-theory-vol1, Vol. 1,
Open Problem 4.5.16, p. 455; Type A (ZFC)]. If C_p(X) is submeta-Lindelof for a Tychonoff space X,
must C_p(X) be meta-Lindelof? -/
def CpSubmetaLindelofImpliesMetaLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → IsSubmetaLindelof (CpSpace X) → IsMetaLindelof (CpSpace X)

/-- Submeta-Lindelofness implies submetacompactness in C_p(X) [tkachuk-2011-cp-theory-vol1, Vol.
1, Open Problem 4.5.17 (non-hereditary), p. 455; Type A (ZFC)]. If C_p(X) is submeta-Lindelof for
a Tychonoff space X, must C_p(X) be submetacompact? -/
def CpSubmetaLindelofImpliesSubmetacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → IsSubmetaLindelof (CpSpace X) → IsSubmetacompact (CpSpace X)

/-- Hereditary submeta-Lindelofness implies hereditary submetacompactness in C_p(X)
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.5.17 (hereditary), p. 455; Type A (ZFC)]. If
C_p(X) is hereditarily submeta-Lindelof, must C_p(X) be hereditarily submetacompact? -/
def CpHereditarilySubmetaLindelofImpliesHereditarilySubmetacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → (∀ S : Set (CpSpace X), IsSubmetaLindelof ↥S) →
    ∀ S : Set (CpSpace X), IsSubmetacompact ↥S

/-- Normal metacompact C_p(X, {0, 1}) implies Lindelof for zero-dimensional compacta
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.5.19 (normal and metacompact), p. 455; Type A
(ZFC)]. If X is a zero-dimensional compact Hausdorff space and C_p(X, {0, 1}) is normal and
metacompact, must C_p(X, {0, 1}) be Lindelof? -/
def CompactZdCpBoolNormalMetacompactImpliesLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X → ZeroDimensionalSpace X →
    NormalSpace (CpSpaceBool X) → MetacompactSpace (CpSpaceBool X) →
    LindelofSpace (CpSpaceBool X)

/-- Metacompact C_p(X, {0, 1}) implies Lindelof for zero-dimensional compacta
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.5.19 (metacompact), p. 455; Type A (ZFC)]. If
X is a zero-dimensional compact Hausdorff space and C_p(X, {0, 1}) is metacompact, must C_p(X, {0,
1}) be Lindelof? -/
def CompactZdCpBoolMetacompactImpliesLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X → ZeroDimensionalSpace X →
    MetacompactSpace (CpSpaceBool X) → LindelofSpace (CpSpaceBool X)

/-- Subparacompact C_p(X, {0, 1}) implies Lindelof for zero-dimensional compacta
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.5.20, p. 455; Type A (ZFC)]. If X is a
zero-dimensional compact Hausdorff space and C_p(X, {0, 1}) is subparacompact, must C_p(X, {0, 1})
be Lindelof? -/
def CompactZdCpBoolSubparacompactImpliesLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X → ZeroDimensionalSpace X →
    IsSubparacompact (CpSpaceBool X) → LindelofSpace (CpSpaceBool X)

/-- Hereditarily metacompact C_p(X, {0, 1}) implies Lindelof for zero-dimensional compacta
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.5.21 (Lindelof), p. 455; Type A (ZFC)]. If X
is a zero-dimensional compact Hausdorff space and C_p(X, {0, 1}) is hereditarily metacompact, must
C_p(X, {0, 1}) be Lindelof? -/
def CompactZdCpBoolHereditarilyMetacompactImpliesLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X → ZeroDimensionalSpace X →
    (∀ S : Set (CpSpaceBool X), MetacompactSpace ↥S) →
    LindelofSpace (CpSpaceBool X)

/-- Hereditarily metacompact C_p(X, {0, 1}) implies hereditarily Lindelof for zero-dimensional
compacta [tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.5.21 (hereditarily Lindelof), p.
455; Type A (ZFC)]. If X is a zero-dimensional compact Hausdorff space and C_p(X, {0, 1}) is
hereditarily metacompact, must C_p(X, {0, 1}) be hereditarily Lindelof? -/
def CompactZdCpBoolHereditarilyMetacompactImpliesHereditarilyLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X → ZeroDimensionalSpace X →
    (∀ S : Set (CpSpaceBool X), MetacompactSpace ↥S) →
    HereditarilyLindelofSpace (CpSpaceBool X)

/-! ### Vol. 1, Section 4.6: Mappings Which Involve C_p-Spaces -/

/-- Discreteness of X when C_p(X) is an open image of a product of completely metrizable spaces
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.6.1 (completely metrizable), p. 456; Type A
(ZFC)]. If C_p(X) is an open continuous image of a product of completely metrizable spaces, must X
be discrete? -/
def CpOpenImageOfCompleteMetricProductImpliesDiscrete : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (T : Type) (M : T → Type)
      [∀ t, TopologicalSpace (M t)],
    T35Space X → (∀ t, IsCompletelyMetrizableSpace (M t)) →
    (∃ f : ((t : T) → M t) → CpSpace X, Continuous f ∧ IsOpenMap f ∧ Surjective f) →
    DiscreteTopology X

/-- Discreteness of X when C_p(X) is an open image of a product of Cech-complete spaces
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.6.1 (Cech-complete), p. 456; Type A (ZFC)].
If C_p(X) is an open continuous image of a product of Cech-complete Tychonoff spaces, must X be
discrete? -/
def CpOpenImageOfCechCompleteProductImpliesDiscrete : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (T : Type) (M : T → Type)
      [∀ t, TopologicalSpace (M t)],
    T35Space X → (∀ t, IsCechComplete (M t)) →
    (∃ f : ((t : T) → M t) → CpSpace X, Continuous f ∧ IsOpenMap f ∧ Surjective f) →
    DiscreteTopology X

/-- Discreteness of X when C_p(X) is an open image of a product of Polish spaces
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.6.2 (onto C_p(X)), p. 456; Type A (ZFC)]. If
C_p(X) is an open continuous image of a product of separable completely metrizable (Polish)
spaces, must X be discrete? -/
def CpOpenImageOfPolishProductImpliesDiscrete : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (T : Type) (M : T → Type)
      [∀ t, TopologicalSpace (M t)],
    T35Space X → (∀ t, PolishSpace (M t)) →
    (∃ f : ((t : T) → M t) → CpSpace X, Continuous f ∧ IsOpenMap f ∧ Surjective f) →
    DiscreteTopology X

/-- Discreteness of X when a dense subset of C_p(X) is an open image of a product of Polish spaces
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.6.2 (onto dense subset), p. 456; Type A
(ZFC)]. If a dense subspace of C_p(X) is an open continuous image of a product of Polish spaces,
must X be discrete? -/
def DenseCpOpenImageOfPolishProductImpliesDiscrete : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (T : Type) (M : T → Type)
      [∀ t, TopologicalSpace (M t)] (D : Set (CpSpace X)),
    T35Space X → Dense D → (∀ t, PolishSpace (M t)) →
    (∃ f : ((t : T) → M t) → ↥D, Continuous f ∧ IsOpenMap f ∧ Surjective f) →
    DiscreteTopology X

/-- Discreteness of X when a product of Polish spaces embeds densely into C_p(X)
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.6.3, p. 456; Type A (ZFC)]. If a product of
separable completely metrizable (Polish) spaces embeds as a dense subspace of C_p(X), must X be
discrete? -/
def DenseEmbeddingPolishProductInCpImpliesDiscrete : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (T : Type) (M : T → Type)
      [∀ t, TopologicalSpace (M t)],
    T35Space X → (∀ t, PolishSpace (M t)) →
    (∃ e : ((t : T) → M t) → CpSpace X, IsEmbedding e ∧ Dense (range e)) →
    DiscreteTopology X

/-- Representing every C_p(X) as an open continuous image of a product of metric spaces
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.6.4, p. 456; Type A (ZFC)]. Can every
function space C_p(X) over a Tychonoff space X be represented as an open continuous image of a
product of metrizable spaces? -/
def EveryCpOpenImageOfMetricProduct : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X →
    ∃ (T : Type) (M : T → Type) (_ : ∀ t, TopologicalSpace (M t))
      (f : ((t : T) → M t) → CpSpace X),
      (∀ t, MetrizableSpace (M t)) ∧ Continuous f ∧ IsOpenMap f ∧ Surjective f

/-- Metrizability of compact X when C_p(X) is an open image of a product of metric spaces
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.6.5, p. 456; Type A (ZFC)]. If X is a compact
Hausdorff space and C_p(X) is an open continuous image of a product of metrizable spaces, must X
be metrizable? -/
def CompactCpOpenImageOfMetricProductImpliesMetrizable : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (T : Type) (M : T → Type)
      [∀ t, TopologicalSpace (M t)],
    T35Space X → CompactSpace X → T2Space X → (∀ t, MetrizableSpace (M t)) →
    (∃ f : ((t : T) → M t) → CpSpace X, Continuous f ∧ IsOpenMap f ∧ Surjective f) →
    MetrizableSpace X

/-- Discreteness of X when C_p(X) maps perfectly onto a product of complete metric spaces
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.6.6 (general), p. 456; Type A (ZFC)]. If
C_p(X) admits a perfect map onto a product of completely metrizable spaces, must X be discrete? -/
def CpPerfectMapOntoCompleteMetricProductImpliesDiscrete : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (T : Type) (M : T → Type)
      [∀ t, TopologicalSpace (M t)],
    T35Space X → (∀ t, IsCompletelyMetrizableSpace (M t)) →
    (∃ f : CpSpace X → ((t : T) → M t), IsPerfectMap f) →
    DiscreteTopology X

/-- Discreteness of X when C_p(X) maps perfectly onto a product of Polish spaces
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.6.6 (separable), p. 456; Type A (ZFC)]. If
C_p(X) admits a perfect map onto a product of separable completely metrizable (Polish) spaces,
must X be discrete? -/
def CpPerfectMapOntoPolishProductImpliesDiscrete : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (T : Type) (M : T → Type)
      [∀ t, TopologicalSpace (M t)],
    T35Space X → (∀ t, PolishSpace (M t)) →
    (∃ f : CpSpace X → ((t : T) → M t), IsPerfectMap f) →
    DiscreteTopology X

/-- Preservation of countability by homeomorphisms of C_p(C_p(X)) [tkachuk-2011-cp-theory-vol1,
Vol. 1, Open Problem 4.6.7 (countable), p. 457; Type A (ZFC)]. If C_p(C_p(X)) is homeomorphic to
C_p(C_p(Y)) for Tychonoff spaces X and Y and Y is countable, must X be countable? -/
def DoubleCpHomeoPreservesCountability : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → Countable Y →
    Nonempty (CpSpace (CpSpace X) ≃ₜ CpSpace (CpSpace Y)) →
    Countable X

/-- Preservation of cardinality by homeomorphisms of C_p(C_p(X)) [tkachuk-2011-cp-theory-vol1,
Vol. 1, Open Problem 4.6.7 (cardinality kappa), p. 457; Type A (ZFC)]. If C_p(C_p(X)) is
homeomorphic to C_p(C_p(Y)) for Tychonoff spaces X and Y, must X and Y have the same cardinality?
-/
def DoubleCpHomeoPreservesCardinality : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y →
    Nonempty (CpSpace (CpSpace X) ≃ₜ CpSpace (CpSpace Y)) →
    #X = #Y

/-! ### Vol. 1, Section 4.9: Naive Questions -/

/-- Existence of a nonempty space mapping continuously onto its own C_p(X)
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.9.1, p. 461; Type A (ZFC)]. Does there exist
a nonempty Tychonoff space X admitting a continuous surjection from X onto C_p(X)? -/
def NonemptySpaceMapsOntoOwnCp : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (f : X → CpSpace X),
    T35Space X ∧ Nonempty X ∧ Continuous f ∧ Surjective f

/-- Existence of a nonempty space homeomorphic to its own C_p(X) [tkachuk-2011-cp-theory-vol1,
Vol. 1, Open Problem 4.9.2, p. 461; Type A (ZFC)]. Does there exist a nonempty Tychonoff space X
homeomorphic to C_p(X)? -/
def NonemptySpaceHomeoOwnCp : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T35Space X ∧ Nonempty X ∧ Nonempty (X ≃ₜ CpSpace X)

/-- Spaces with homeomorphic C_{p,17} but non-homeomorphic C_{p,16} [tkachuk-2011-cp-theory-vol1,
Vol. 1, Open Problem 4.9.3, p. 461; Type A (ZFC)]. Do there exist Tychonoff spaces X and Y such
that C_{p,17}(X) is homeomorphic to C_{p,17}(Y) while C_{p,16}(X) is not homeomorphic to
C_{p,16}(Y)? -/
def IteratedCp17HomeoNotCp16Homeo : Prop :=
  ∃ (X Y : Type) (_ : TopologicalSpace X) (_ : TopologicalSpace Y)
      (F G : ℕ → Type) (_ : ∀ n, TopologicalSpace (F n)) (_ : ∀ n, TopologicalSpace (G n)),
    T35Space X ∧ T35Space Y ∧ IsCpIterChain X F ∧ IsCpIterChain Y G ∧
    Nonempty (F 17 ≃ₜ G 17) ∧ ¬ Nonempty (F 16 ≃ₜ G 16)

/-- Space with C_{p,i}(X) Lindelof for 1 <= i <= 17 and non-Lindelof for i > 17
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.9.4, p. 461; Type A (ZFC)]. Does there exist
a Tychonoff space X such that C_{p,i}(X) is Lindelof for every 1 <= i <= 17 and fails to be
Lindelof for every i > 17? -/
def IteratedCpLindelofUpTo17ThenNot : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X)
      (F : ℕ → Type) (_ : ∀ n, TopologicalSpace (F n)),
    T35Space X ∧ IsCpIterChain X F ∧
    (∀ i : ℕ, 1 ≤ i → i ≤ 17 → LindelofSpace (F i)) ∧
    ∀ i : ℕ, 17 < i → ¬ LindelofSpace (F i)

/-- Homeomorphism of C_{p,2007}([0, 1]) and C_{p,2009}([0, 1]) [tkachuk-2011-cp-theory-vol1, Vol.
1, Open Problem 4.9.5, p. 461; Type A (ZFC)]. Is the 2007th iterated function space C_{p,2007}([0,
1]) homeomorphic to C_{p,2009}([0, 1])? -/
def IteratedCp2007IntervalHomeoCp2009Interval : Prop :=
  ∀ (F : ℕ → Type) [∀ n, TopologicalSpace (F n)],
    IsCpIterChain (Set.Icc (0 : ℝ) 1) F → Nonempty (F 2007 ≃ₜ F 2009)

/-! ### Vol. 1, Section 4.10: Raznoie (Unclassified Questions) -/

/-- Condensation of realcompact C_p(X) onto a Lindelof space [tkachuk-2011-cp-theory-vol1, Vol. 1,
Open Problem 4.10.1 (Lindelof case), p. 462; Type A (ZFC)]. If C_p(X) is realcompact for a
Tychonoff space X, can C_p(X) always be condensed (mapped continuously and bijectively) onto a
Lindelof Tychonoff space? -/
def CpRealcompactCondensesOntoLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → RealcompactSpace (CpSpace X) →
    ∃ (Y : Type) (_ : TopologicalSpace Y),
      T35Space Y ∧ LindelofSpace Y ∧ CondensesOnto (CpSpace X) Y

/-- Dense countably tight subspace in X when C_p(X) is realcompact [tkachuk-2011-cp-theory-vol1,
Vol. 1, Open Problem 4.10.2, p. 462; Type A (ZFC)]. If C_p(X) is realcompact for a Tychonoff space
X, must X contain a dense subspace of countable tightness? -/
def CpRealcompactImpliesDenseCountablyTightSubspace : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → RealcompactSpace (CpSpace X) →
    ∃ D : Set X, Dense D ∧ CountablyTightSpace ↥D

/-- Finiteness of pseudocompact spaces with continuous extenders from all countable subsets
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.10.3 (continuous extender), p. 462; Type A
(ZFC)]. If X is a pseudocompact Tychonoff space such that every countable subset A of X admits a
continuous extension operator phi : C*_p(A) -> C_p(X), must X be finite? -/
def PseudocompactCountableContinuousExtenderImpliesFinite : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → PseudocompactSpace X →
    (∀ A : Set X, A.Countable → ∃ φ : boundedCpSet A → CpSpace X, IsContinuousExtender φ) →
    Finite X

/-- Finiteness of pseudocompact spaces with linear continuous extenders from all countable subsets
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.10.3 (linear continuous extender), p. 462;
Type A (ZFC)]. If X is a pseudocompact Tychonoff space such that every countable subset A of X
admits a linear continuous extension operator phi : C*_p(A) -> C_p(X), must X be finite? -/
def PseudocompactCountableLinearExtenderImpliesFinite : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → PseudocompactSpace X →
    (∀ A : Set X, A.Countable → ∃ φ : boundedCpSet A → CpSpace X, IsLinearContinuousExtender φ) →
    Finite X

/-- Countable paracompactness of normal subspaces of C_p(X) for compact X
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.10.4, p. 462; Type A (ZFC)]. For every
compact Hausdorff space X, must every normal subspace of C_p(X) be countably paracompact (i.e.,
can C_p(K) contain a Dowker space)? -/
def CompactCpNormalSubspaceCountablyParacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (Y : Set (CpSpace X)),
    T35Space X → CompactSpace X → T2Space X →
    NormalSpace ↥Y → CountablyParacompactSpace ↥Y

/-- ZFC non-separable countably tight space whose subspaces have metrizable compacta in C_p
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.10.5, p. 462; Type A (ZFC)]. Does there exist
in ZFC a non-separable Tychonoff space X of countable tightness such that for every subspace Y of
X, every compact subspace of C_p(Y) is metrizable? -/
def ZfcNonseparableCountablyTightAllSubspaceCpCompactaMetrizable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T35Space X ∧ ¬ SeparableSpace X ∧ CountablyTightSpace X ∧
    ∀ (Y : Set X) (K : Set (CpSpace Y)), IsCompact K → MetrizableSpace ↥K

/-- Countability of weakly sigma-point-finite open families in C_p(beta D)
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.10.6 (beta D case), p. 462; Type A (ZFC)].
For every discrete space D, must every weakly sigma-point-finite family of nonempty open subsets
of C_p(beta D) be countable? -/
def CpStoneCechDiscreteWeaklySigmaPointFiniteOpenCountable : Prop :=
  ∀ (D : Type) (𝒜 : ℕ → Set (Set (CpSpace (Ultrafilter D)))),
    (∀ n, ∀ U ∈ 𝒜 n, IsOpen U ∧ U.Nonempty) →
    IsWeaklySigmaPointFinite 𝒜 → (⋃ n, 𝒜 n).Countable

/-- Countability of weakly sigma-point-finite open families in C_p(X) for ED compacta
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.10.6 (extremally disconnected compactum), p.
462; Type A (ZFC)]. For every extremally disconnected compact Hausdorff space X, must every weakly
sigma-point-finite family of nonempty open subsets of C_p(X) be countable? -/
def CpExtremallyDisconnectedCompactWeaklySigmaPointFiniteOpenCountable : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (𝒜 : ℕ → Set (Set (CpSpace X))),
    T35Space X → CompactSpace X → T2Space X → ExtremallyDisconnected X →
    (∀ n, ∀ U ∈ 𝒜 n, IsOpen U ∧ U.Nonempty) →
    IsWeaklySigmaPointFinite 𝒜 → (⋃ n, 𝒜 n).Countable

/-- Compactness of spaces t-equivalent to beta N [tkachuk-2011-cp-theory-vol1, Vol. 1, Open
Problem 4.10.7, p. 463; Type A (ZFC)]. If X is a Tychonoff space such that C_p(X) is homeomorphic
to C_p(beta N), must X be compact? -/
def CpHomeoCpBetaNatImpliesCompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → AreTEquivalent X (Ultrafilter ℕ) → CompactSpace X

/-- Condensation of C_p(beta N) onto a compact Hausdorff space [tkachuk-2011-cp-theory-vol1, Vol.
1, Open Problem 4.10.8, p. 463; Type A (ZFC)]. Does C_p(beta N) condense (map continuously and
bijectively) onto some compact Hausdorff space? -/
def CpBetaNatCondensesOntoCompact : Prop :=
  ∃ (K : Type) (_ : TopologicalSpace K),
    CompactSpace K ∧ T2Space K ∧ CondensesOnto (CpSpace (Ultrafilter ℕ)) K

/-- Condensation of C_p(beta N \ N) onto a sigma-compact space [tkachuk-2011-cp-theory-vol1, Vol.
1, Open Problem 4.10.9, p. 463; Type A (ZFC)]. Does C_p(beta N \ N) condense onto some
sigma-compact Tychonoff space? -/
def CpBetaNatRemainderCondensesOntoSigmaCompact : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y),
    T35Space Y ∧ SigmaCompactSpace Y ∧ CondensesOnto (CpSpace BetaNatRemainder) Y

/-- Dense countably tight subspace in C_p(C_p(beta N \ N)) [tkachuk-2011-cp-theory-vol1, Vol. 1,
Open Problem 4.10.10, p. 463; Type A (ZFC)]. Does C_p(C_p(beta N \ N)) contain a dense subspace of
countable tightness? -/
def CpCpBetaNatRemainderHasDenseCountablyTightSubspace : Prop :=
  ∃ D : Set (CpSpace (CpSpace BetaNatRemainder)),
    Dense D ∧ CountablyTightSpace ↥D

/-- Continuous extenders from countable subsets of the weak P-points of N*
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.10.11 (continuous extender), p. 463; Type A
(ZFC)]. Let W be the subspace of all weak P-points of N* = beta N \ N. Does every countable subset
A of W admit a continuous extension operator phi : C*_p(A) -> C_p(W)? -/
def WeakPPointsBetaNatRemainderCountableContinuousExtender : Prop :=
  let W : Set BetaNatRemainder := {x : BetaNatRemainder | IsWeakPPoint x}
  ∀ A : Set ↥W, A.Countable → ∃ φ : boundedCpSet A → CpSpace ↥W, IsContinuousExtender φ

/-- Linear continuous extenders from countable subsets of the weak P-points of N*
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.10.11 (linear continuous extender), p. 463;
Type A (ZFC)]. Let W be the subspace of all weak P-points of N* = beta N \ N. Does every countable
subset A of W admit a linear continuous extension operator phi : C*_p(A) -> C_p(W)? -/
def WeakPPointsBetaNatRemainderCountableLinearExtender : Prop :=
  let W : Set BetaNatRemainder := {x : BetaNatRemainder | IsWeakPPoint x}
  ∀ A : Set ↥W, A.Countable → ∃ φ : boundedCpSet A → CpSpace ↥W, IsLinearContinuousExtender φ

/-- Projective Baireness of C_p(beta N, {0, 1}) [tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem
4.10.12, p. 463; Type A (ZFC)]. Is the space C_p(beta N, {0, 1}) projectively Baire (i.e., does
every second-countable Tychonoff open continuous image of C_p(beta N, {0, 1}) have the Baire
property)? -/
def CpBetaNatBoolProjectivelyBaire : Prop :=
  IsProjectivelyBaire (CpSpaceBool (Ultrafilter ℕ))

/-- Existence of a dense Lindelof subspace in C_p(beta N) [tkachuk-2011-cp-theory-vol1, Vol. 1,
Open Problem 4.10.13 (Lindelof), p. 463; Type A (ZFC)]. Does C_p(beta N) contain a dense Lindelof
subspace? -/
def CpBetaNatHasDenseLindelofSubspace : Prop :=
  ∃ Y : Set (CpSpace (Ultrafilter ℕ)), Dense Y ∧ LindelofSpace ↥Y

/-- Existence of a dense hereditarily Lindelof subspace in C_p(beta N)
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.10.13 (hereditarily Lindelof), p. 463; Type A
(ZFC)]. Does C_p(beta N) contain a dense hereditarily Lindelof subspace? -/
def CpBetaNatHasDenseHereditarilyLindelofSubspace : Prop :=
  ∃ Y : Set (CpSpace (Ultrafilter ℕ)), Dense Y ∧ HereditarilyLindelofSpace ↥Y

/-- Existence of a point-separating Lindelof subspace in C_p(beta N) [tkachuk-2011-cp-theory-vol1,
Vol. 1, Open Problem 4.10.14 (Lindelof), p. 463; Type A (ZFC)]. Does C_p(beta N) contain a
Lindelof subspace that separates the points of beta N? -/
def CpBetaNatHasPointSeparatingLindelofSubspace : Prop :=
  ∃ Y : Set (CpSpace (Ultrafilter ℕ)),
    LindelofSpace ↥Y ∧ ∀ x y : Ultrafilter ℕ, x ≠ y → ∃ f ∈ Y, f.val x ≠ f.val y

/-- Existence of a point-separating hereditarily Lindelof subspace in C_p(beta N)
[tkachuk-2011-cp-theory-vol1, Vol. 1, Open Problem 4.10.14 (hereditarily Lindelof), p. 463; Type A
(ZFC)]. Does C_p(beta N) contain a hereditarily Lindelof subspace that separates the points of
beta N? -/
def CpBetaNatHasPointSeparatingHereditarilyLindelofSubspace : Prop :=
  ∃ Y : Set (CpSpace (Ultrafilter ℕ)),
    HereditarilyLindelofSpace ↥Y ∧
    ∀ x y : Ultrafilter ℕ, x ≠ y → ∃ f ∈ Y, f.val x ≠ f.val y

/-! ### Vol. 2, Section 4.1: Analyticity and Similar Properties -/

/-- Sigma-compactness of X when C_p(X) embeds into an analytic space [tkachuk-2014-cp-theory-vol2,
Vol. 2, Open Problem 4.1.1, p. 540; Type A (ZFC)]. If C_p(X) embeds topologically into an analytic
Tychonoff space (a continuous image of the irrationals N^N), must X be sigma-compact? -/
def CpEmbedsInAnalyticImpliesSigmaCompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X →
    (∃ (Y : Type) (_ : TopologicalSpace Y) (e : CpSpace X → Y),
      IsAnalyticSpace Y ∧ IsEmbedding e) →
    SigmaCompactSpace X

/-- Embedding C_p(P) of the irrationals into an analytic space [tkachuk-2014-cp-theory-vol2, Vol.
2, Open Problem 4.1.2, p. 540; Type A (ZFC)]. Does C_p(P), where P = N^N is the space of
irrationals, embed topologically into some analytic Tychonoff space? -/
def CpIrrationalsEmbedsInAnalytic : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y) (e : CpSpace (ℕ → ℕ) → Y),
    IsAnalyticSpace Y ∧ IsEmbedding e

/-- Embedding C_p(C_p(P)) into an analytic space [tkachuk-2014-cp-theory-vol2, Vol. 2, Open
Problem 4.1.3, p. 540; Type A (ZFC)]. Does the iterated function space C_p(C_p(P)) over the
irrationals P = N^N embed into some analytic Tychonoff space? -/
def CpCpIrrationalsEmbedsInAnalytic : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y) (e : CpSpace (CpSpace (ℕ → ℕ)) → Y),
    IsAnalyticSpace Y ∧ IsEmbedding e

/-- Sigma-boundedness of X when C_p(X) is K-analytic-framed in R^X [tkachuk-2014-cp-theory-vol2,
Vol. 2, Open Problem 4.1.4 (K-analytic), p. 540; Type A (ZFC)]. If there exists a K-analytic
subspace Y of R^X containing C_p(X), must X be sigma-bounded (a countable union of functionally
bounded subsets)? -/
def CpKAnalyticFramedImpliesSigmaBounded : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X →
    (∃ Y : Set (X → ℝ), {f : X → ℝ | Continuous f} ⊆ Y ∧ IsKAnalyticSpace ↥Y) →
    IsSigmaBounded X

/-- Sigma-boundedness of X when C_p(X) is K_{sigma delta}-framed in R^X
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.1.4 (K_{sigma delta}), p. 540; Type A (ZFC)].
If there exists a K_{sigma delta} subspace Y of R^X containing C_p(X), must X be sigma-bounded? -/
def CpKSigmaDeltaFramedImpliesSigmaBounded : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X →
    (∃ Y : Set (X → ℝ), {f : X → ℝ | Continuous f} ⊆ Y ∧ IsKSigmaDeltaSpace ↥Y) →
    IsSigmaBounded X

/-- Sigma-compactness of Lindelof X with K-analytic C_p(X) [tkachuk-2014-cp-theory-vol2, Vol. 2,
Open Problem 4.1.5, p. 541; Type A (ZFC)]. If X is a Lindelof Tychonoff space such that C_p(X) is
K-analytic, must X be sigma-compact? -/
def LindelofCpKAnalyticImpliesSigmaCompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → LindelofSpace X → IsKAnalyticSpace (CpSpace X) → SigmaCompactSpace X

/-- Sigma-compactness of Lindelof X when C_p(X) is K-analytic-framed in R^X
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.1.6, p. 541; Type A (ZFC)]. If X is a
Lindelof Tychonoff space and there exists a K-analytic subspace Y of R^X containing C_p(X), must X
be sigma-compact? -/
def LindelofCpKAnalyticFramedImpliesSigmaCompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → LindelofSpace X →
    (∃ Y : Set (X → ℝ), {f : X → ℝ | Continuous f} ⊆ Y ∧ IsKAnalyticSpace ↥Y) →
    SigmaCompactSpace X

/-- Sigma-compactness of X when C_p(X) is a K_{sigma delta}-space [tkachuk-2014-cp-theory-vol2,
Vol. 2, Open Problem 4.1.7, p. 541; Type A (ZFC)]. If C_p(X) is a K_{sigma delta}-space for a
Tychonoff space X, must X be sigma-compact? -/
def CpKSigmaDeltaImpliesSigmaCompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → IsKSigmaDeltaSpace (CpSpace X) → SigmaCompactSpace X

/-! ### Vol. 2, Section 4.2: Whyburn Property in Function Spaces -/

/-- Whyburn property of C_p(X) implies countable tightness [tkachuk-2014-cp-theory-vol2, Vol. 2,
Open Problem 4.2.1, p. 541; Type A (ZFC)]. If C_p(X) is a Whyburn (AP) space for a Tychonoff space
X, must C_p(X) have countable tightness? -/
def CpWhyburnImpliesCountablyTight : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → IsWhyburnSpace (CpSpace X) → CountablyTightSpace (CpSpace X)

/-- Finiteness of X when C_p(C_p(X)) is a Whyburn space [tkachuk-2014-cp-theory-vol2, Vol. 2, Open
Problem 4.2.2, p. 541; Type A (ZFC)]. If C_p(C_p(X)) is a Whyburn space for a Tychonoff space X,
must X be finite? -/
def CpCpWhyburnImpliesFinite : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → IsWhyburnSpace (CpSpace (CpSpace X)) → Finite X

/-- Weak Whyburn property of C_p(R^omega) [tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem
4.2.3, p. 541; Type A (ZFC)]. Is the pointwise function space C_p(R^omega) a weakly Whyburn (WAP)
space? -/
def CpRealOmegaWeaklyWhyburn : Prop :=
  IsWeaklyWhyburnSpace (CpSpace (ℕ → ℝ))

/-- Discrete generation of Whyburn C_p(X) [tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem
4.2.4, p. 541; Type A (ZFC)]. If C_p(X) is a Whyburn space for a Tychonoff space X, must C_p(X) be
discretely generated? -/
def CpWhyburnImpliesDiscretelyGenerated : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → IsWhyburnSpace (CpSpace X) → IsDiscretelyGenerated (CpSpace X)

/-- Finite powers of second-countable X are Hurewicz when C_p(X) is Whyburn
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.2.5, p. 542; Type A (ZFC)]. If X is a
second-countable Tychonoff space and C_p(X) is a Whyburn space, must all finite powers X^n be
Hurewicz spaces? -/
def SecondCountableCpWhyburnImpliesFinitePowersHurewicz : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → SecondCountableTopology X → IsWhyburnSpace (CpSpace X) →
    ∀ n : ℕ, IsMengerSpace (Fin n → X)

/-- Countable power stability of the Whyburn property in C_p(X) [tkachuk-2014-cp-theory-vol2, Vol.
2, Open Problem 4.2.6, p. 542; Type A (ZFC)]. If C_p(X) is a Whyburn space for a Tychonoff space
X, must the countable power (C_p(X))^omega also be a Whyburn space? -/
def CpWhyburnImpliesCountablePowerWhyburn : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → IsWhyburnSpace (CpSpace X) → IsWhyburnSpace (ℕ → CpSpace X)

/-! ### Vol. 2, Section 4.3: Uniformly Dense Subspaces -/

/-- Lindelofness of C_p(X) from a uniformly dense Lindelof subspace [tkachuk-2014-cp-theory-vol2,
Vol. 2, Open Problem 4.3.1, p. 542; Type A (ZFC)]. If C_p(X) contains a uniformly dense Lindelof
subspace, must C_p(X) be Lindelof in ZFC? -/
def CpUniformlyDenseLindelofImpliesLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (Y : Set (CpSpace X)),
    T35Space X → IsUniformlyDenseInCp Y → LindelofSpace ↥Y → LindelofSpace (CpSpace X)

/-- Normality of C_p(X) from a uniformly dense normal subspace [tkachuk-2014-cp-theory-vol2, Vol.
2, Open Problem 4.3.2, p. 542; Type A (ZFC)]. If C_p(X) contains a uniformly dense normal
subspace, must C_p(X) be normal in ZFC? -/
def CpUniformlyDenseNormalImpliesNormal : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (Y : Set (CpSpace X)),
    T35Space X → IsUniformlyDenseInCp Y → NormalSpace ↥Y → NormalSpace (CpSpace X)

/-- Perfect normality of C_p(X) from a uniformly dense perfectly normal subspace
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.3.3, p. 542; Type A (ZFC)]. If C_p(X)
contains a uniformly dense perfectly normal subspace, must C_p(X) be perfectly normal? -/
def CpUniformlyDensePerfectlyNormalImpliesPerfectlyNormal : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (Y : Set (CpSpace X)),
    T35Space X → IsUniformlyDenseInCp Y → PerfectlyNormalSpace ↥Y →
    PerfectlyNormalSpace (CpSpace X)

/-- Hereditary normality of C_p(X) from a uniformly dense hereditarily normal subspace
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.3.4, p. 543; Type A (ZFC)]. If C_p(X)
contains a uniformly dense hereditarily normal subspace, must C_p(X) be hereditarily normal? -/
def CpUniformlyDenseHereditarilyNormalImpliesHereditarilyNormal : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (Y : Set (CpSpace X)),
    T35Space X → IsUniformlyDenseInCp Y → CompletelyNormalSpace ↥Y →
    CompletelyNormalSpace (CpSpace X)

/-- Countable i-weight of C_p(X) from a uniformly dense subspace of countable i-weight
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.3.5, p. 543; Type A (ZFC)]. If C_p(X)
contains a uniformly dense subspace Y with countable i-weight iw(Y) <= omega, must C_p(X) have
countable i-weight? -/
def CpUniformlyDenseCountableIWeightImpliesCountableIWeight : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (Y : Set (CpSpace X)),
    T35Space X → IsUniformlyDenseInCp Y → HasCountableIWeight ↥Y →
    HasCountableIWeight (CpSpace X)

/-- Realcompactness of C_p(X) from a uniformly dense realcompact subspace
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.3.6, p. 543; Type A (ZFC)]. If C_p(X)
contains a uniformly dense realcompact subspace, must C_p(X) be realcompact? -/
def CpUniformlyDenseRealcompactImpliesRealcompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (Y : Set (CpSpace X)),
    T35Space X → IsUniformlyDenseInCp Y → RealcompactSpace ↥Y →
    RealcompactSpace (CpSpace X)

/-- Omega-monolithicity of C_p(X) from a uniformly dense omega-monolithic subspace
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.3.7, p. 543; Type A (ZFC)]. If C_p(X)
contains a uniformly dense omega-monolithic subspace, must C_p(X) be omega-monolithic? -/
def CpUniformlyDenseOmegaMonolithicImpliesOmegaMonolithic : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (Y : Set (CpSpace X)),
    T35Space X → IsUniformlyDenseInCp Y → IsOmegaMonolithic ↥Y →
    IsOmegaMonolithic (CpSpace X)

/-- Countable extent of C_p(X) from a uniformly dense subspace of countable extent
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.3.8, p. 543; Type A (ZFC)]. If C_p(X)
contains a uniformly dense subspace Y of countable extent e(Y) <= omega, must C_p(X) have
countable extent in ZFC? -/
def CpUniformlyDenseCountableExtentImpliesCountableExtent : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (Y : Set (CpSpace X)),
    T35Space X → IsUniformlyDenseInCp Y → topExtent ↥Y ≤ ℵ₀ →
    topExtent (CpSpace X) ≤ ℵ₀

/-- Pseudoradiality of C_p(X) from a uniformly dense pseudoradial subspace
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.3.9, p. 543; Type A (ZFC)]. If C_p(X)
contains a uniformly dense pseudoradial subspace, must C_p(X) be pseudoradial? -/
def CpUniformlyDensePseudoradialImpliesPseudoradial : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (Y : Set (CpSpace X)),
    T35Space X → IsUniformlyDenseInCp Y → IsPseudoradialSpace ↥Y →
    IsPseudoradialSpace (CpSpace X)

/-! ### Vol. 2, Section 4.4: Countable Spread and Similar Properties -/

/-- Square stability of perfect normality in C_p(X) [tkachuk-2014-cp-theory-vol2, Vol. 2, Open
Problem 4.4.1, p. 544; Type A (ZFC)]. If C_p(X) is perfectly normal for a Tychonoff space X, must
C_p(X) x C_p(X) be perfectly normal in ZFC? -/
def CpPerfectlyNormalSquarePerfectlyNormal : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → PerfectlyNormalSpace (CpSpace X) →
    PerfectlyNormalSpace (CpSpace X × CpSpace X)

/-- Square stability of closed-subspace separability in C_p(X) [tkachuk-2014-cp-theory-vol2, Vol.
2, Open Problem 4.4.2, p. 544; Type A (ZFC)]. If every closed subspace of C_p(X) is separable,
must every closed subspace of C_p(X) x C_p(X) be separable? -/
def CpClosedSubspacesSeparableSquare : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X →
    (∀ F : Set (CpSpace X), IsClosed F → SeparableSpace ↥F) →
    ∀ G : Set (CpSpace X × CpSpace X), IsClosed G → SeparableSpace ↥G

/-- Square stability of closed-subspace separability in C_p(X) for zero-dimensional X
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.4.3, p. 544; Type A (ZFC)]. If X is
zero-dimensional and every closed subspace of C_p(X) is separable, must every closed subspace of
C_p(X) x C_p(X) be separable? -/
def ZeroDimCpClosedSubspacesSeparableSquare : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → ZeroDimensionalSpace X →
    (∀ F : Set (CpSpace X), IsClosed F → SeparableSpace ↥F) →
    ∀ G : Set (CpSpace X × CpSpace X), IsClosed G → SeparableSpace ↥G

/-- Closed-subspace separability of (C_p(X))^omega from that of C_p(X)^2
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.4.4, p. 544; Type A (ZFC)]. If every closed
subspace of C_p(X) x C_p(X) is separable, must every closed subspace of (C_p(X))^omega be
separable? -/
def CpSquareClosedSeparableImpliesOmegaPowerClosedSeparable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X →
    (∀ G : Set (CpSpace X × CpSpace X), IsClosed G → SeparableSpace ↥G) →
    ∀ H : Set (ℕ → CpSpace X), IsClosed H → SeparableSpace ↥H

/-- Perfect normality of C_p(C_p(X)) from perfect normality of L_p(X)
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.4.5, p. 544; Type A (ZFC)]. If the dual space
L_p(X) is perfectly normal, must C_p(C_p(X)) be perfectly normal? -/
def LpPerfectlyNormalImpliesCpCpPerfectlyNormal : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → PerfectlyNormalSpace (LpSpace X) →
    PerfectlyNormalSpace (CpSpace (CpSpace X))

/-- Closed-subspace separability of C_p(X) from C_p(X, [0, 1]) [tkachuk-2014-cp-theory-vol2, Vol.
2, Open Problem 4.4.6, p. 544; Type A (ZFC)]. If every closed subspace of C_p(X, [0, 1]) is
separable, must every closed subspace of C_p(X) be separable? -/
def CpUnitIntervalClosedSeparableImpliesCpClosedSeparable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X →
    (∀ F : Set (CpSpaceI X), IsClosed F → SeparableSpace ↥F) →
    ∀ G : Set (CpSpace X), IsClosed G → SeparableSpace ↥G

/-- Heredity of closed-subspace separability of C_p(X) to arbitrary subspaces of X
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.4.7 (arbitrary subspace), p. 544; Type A
(ZFC)]. If every closed subspace of C_p(X) is separable and Y is any subspace of X, must every
closed subspace of C_p(Y) be separable in ZFC? -/
def CpClosedSeparableHereditaryToSubspaces : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (Y : Set X),
    T35Space X →
    (∀ F : Set (CpSpace X), IsClosed F → SeparableSpace ↥F) →
    ∀ G : Set (CpSpace Y), IsClosed G → SeparableSpace ↥G

/-- Heredity of closed-subspace separability of C_p(X) to closed subspaces of X
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.4.7 (closed subspace), p. 544; Type A (ZFC)].
If every closed subspace of C_p(X) is separable and Y is a closed subspace of X, must every closed
subspace of C_p(Y) be separable in ZFC? -/
def CpClosedSeparableHereditaryToClosedSubspaces : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (Y : Set X),
    T35Space X → IsClosed Y →
    (∀ F : Set (CpSpace X), IsClosed F → SeparableSpace ↥F) →
    ∀ G : Set (CpSpace Y), IsClosed G → SeparableSpace ↥G

/-- Closed-subspace separability of C_{p,3}(X) when C_{p,2}(X) is perfectly normal
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.4.8, p. 545; Type A (ZFC)]. If C_p(C_p(X)) is
perfectly normal, must every closed subspace of C_p(C_p(C_p(X))) be separable? -/
def CpCpPerfectlyNormalImpliesCpCpCpClosedSeparable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → PerfectlyNormalSpace (CpSpace (CpSpace X)) →
    ∀ F : Set (CpSpace (CpSpace (CpSpace X))), IsClosed F → SeparableSpace ↥F

/-- Perfect normality of L_p(X) when all closed subspaces of C_p(X) are separable
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.4.9, p. 545; Type A (ZFC)]. If every closed
subspace of C_p(X) is separable, must L_p(X) be perfectly normal? -/
def CpClosedSeparableImpliesLpPerfectlyNormal : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X →
    (∀ F : Set (CpSpace X), IsClosed F → SeparableSpace ↥F) →
    PerfectlyNormalSpace (LpSpace X)

/-- Closed-subspace separability of C_p(X) when L_p(X) is perfectly normal
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.4.10, p. 545; Type A (ZFC)]. If L_p(X) is
perfectly normal, must every closed subspace of C_p(X) be separable? -/
def LpPerfectlyNormalImpliesCpClosedSeparable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → PerfectlyNormalSpace (LpSpace X) →
    ∀ F : Set (CpSpace X), IsClosed F → SeparableSpace ↥F

/-- Hereditary separability of C_p(X) when all its closed subspaces are separable
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.4.11, p. 545; Type A (ZFC)]. If every closed
subspace of C_p(X) is separable, must C_p(X) be hereditarily separable in ZFC? -/
def CpClosedSeparableImpliesHereditarilySeparable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X →
    (∀ F : Set (CpSpace X), IsClosed F → SeparableSpace ↥F) →
    HereditarilySeparableSpace (CpSpace X)

/-- Closed-subspace separability of C_p(C_p(X)) when all closed subspaces of X^omega are separable
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.4.12, p. 545; Type A (ZFC)]. If every closed
subspace of X^omega is separable, must every closed subspace of C_p(C_p(X)) be separable in ZFC?
-/
def OmegaPowerClosedSeparableImpliesCpCpClosedSeparable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X →
    (∀ F : Set (ℕ → X), IsClosed F → SeparableSpace ↥F) →
    ∀ G : Set (CpSpace (CpSpace X)), IsClosed G → SeparableSpace ↥G

/-- Equality hL(C_p(X) x C_p(X)) = hL(C_p(X)) for all Tychonoff spaces
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.4.13, p. 545; Type A (ZFC)]. For every
nonempty Tychonoff space X, does the hereditary Lindelof degree satisfy hL(C_p(X) x C_p(X)) =
hL(C_p(X))? -/
def CpSquareHereditarilyLindelofDegreeEqual : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → Nonempty X →
    topHereditaryLindelof (CpSpace X × CpSpace X) = topHereditaryLindelof (CpSpace X)

/-- Equality s(C_p(X) x C_p(X)) = s(C_p(X)) for all Tychonoff spaces [tkachuk-2014-cp-theory-vol2,
Vol. 2, Open Problem 4.4.14, p. 545; Type A (ZFC)]. For every nonempty Tychonoff space X, does the
spread satisfy s(C_p(X) x C_p(X)) = s(C_p(X))? -/
def CpSquareSpreadEqual : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → Nonempty X →
    topSpread (CpSpace X × CpSpace X) = topSpread (CpSpace X)

/-- Separability of compact subspaces of C_p(X) for hereditarily Lindelof X
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.4.16 (separable), p. 546; Type A (ZFC)]. If X
is a hereditarily Lindelof Tychonoff space, must every compact subspace of C_p(X) be separable? -/
def HereditarilyLindelofCpCompactaSeparable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → HereditarilyLindelofSpace X →
    ∀ K : Set (CpSpace X), IsCompact K → SeparableSpace ↥K

/-- Hereditary separability of compact subspaces of C_p(X) for hereditarily Lindelof X
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.4.16 (hereditarily separable), p. 546; Type A
(ZFC)]. If X is a hereditarily Lindelof Tychonoff space, must every compact subspace of C_p(X) be
hereditarily separable? -/
def HereditarilyLindelofCpCompactaHereditarilySeparable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → HereditarilyLindelofSpace X →
    ∀ K : Set (CpSpace X), IsCompact K → HereditarilySeparableSpace ↥K

/-- Countable spread of compact subspaces of C_p(X) for hereditarily Lindelof X
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.4.16 (countable spread), p. 546; Type A
(ZFC)]. If X is a hereditarily Lindelof Tychonoff space, must every compact subspace of C_p(X)
have countable spread? -/
def HereditarilyLindelofCpCompactaCountableSpread : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → HereditarilyLindelofSpace X →
    ∀ K : Set (CpSpace X), IsCompact K → topSpread ↥K ≤ ℵ₀

/-- Separability of compact subspaces of C_p(X) for X of countable spread
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.4.17 (separable), p. 546; Type A (ZFC)]. If X
is a Tychonoff space of countable spread, must every compact subspace of C_p(X) be separable? -/
def CountableSpreadCpCompactaSeparable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → topSpread X ≤ ℵ₀ →
    ∀ K : Set (CpSpace X), IsCompact K → SeparableSpace ↥K

/-- Hereditary separability of compact subspaces of C_p(X) for X of countable spread
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.4.17 (hereditarily separable), p. 546; Type A
(ZFC)]. If X is a Tychonoff space of countable spread, must every compact subspace of C_p(X) be
hereditarily separable? -/
def CountableSpreadCpCompactaHereditarilySeparable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → topSpread X ≤ ℵ₀ →
    ∀ K : Set (CpSpace X), IsCompact K → HereditarilySeparableSpace ↥K

/-- Countable spread of compact subspaces of C_p(X) for X of countable spread
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.4.17 (countable spread), p. 546; Type A
(ZFC)]. If X is a Tychonoff space of countable spread, must every compact subspace of C_p(X) have
countable spread? -/
def CountableSpreadCpCompactaCountableSpread : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → topSpread X ≤ ℵ₀ →
    ∀ K : Set (CpSpace X), IsCompact K → topSpread ↥K ≤ ℵ₀

/-- Hereditary separability of separable compacta in C_p(X) for hereditarily Lindelof X
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.4.18, p. 546; Type A (ZFC)]. If X is a
hereditarily Lindelof Tychonoff space, must every separable compact subspace of C_p(X) be
hereditarily separable? -/
def HereditarilyLindelofCpSeparableCompactaHereditarilySeparable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → HereditarilyLindelofSpace X →
    ∀ K : Set (CpSpace X), IsCompact K → SeparableSpace ↥K →
    HereditarilySeparableSpace ↥K

/-- Lindelof frame between C_p(X) and R^X when all finite powers of X are hereditarily Lindelof
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.4.19, p. 546; Type A (ZFC)]. If all finite
powers X^n of a Tychonoff space X are hereditarily Lindelof, must there exist in ZFC a Lindelof
subspace Z of R^X containing C_p(X)? -/
def FinitePowersHereditarilyLindelofCpLindelofFramed : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → (∀ n : ℕ, HereditarilyLindelofSpace (Fin n → X)) →
    ∃ Z : Set (X → ℝ), {f : X → ℝ | Continuous f} ⊆ Z ∧ LindelofSpace ↥Z

/-- Condensation of C_p(X) onto a hereditarily separable space for hereditarily Lindelof X
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.4.20, p. 546; Type A (ZFC)]. If X is a
hereditarily Lindelof Tychonoff space, does C_p(X) condense onto some hereditarily separable
Tychonoff space? -/
def HereditarilyLindelofCpCondensesOntoHereditarilySeparable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → HereditarilyLindelofSpace X →
    ∃ (Y : Type) (_ : TopologicalSpace Y),
      T35Space Y ∧ HereditarilySeparableSpace Y ∧ CondensesOnto (CpSpace X) Y

/-- Equality of spread for C_p(Y) and the restriction space C_p(Y | X)
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.4.21, p. 546; Type A (ZFC)]. For every
Tychonoff space X and every subspace Y of X, does the spread of C_p(Y) equal the spread of the
restriction space C_p(Y | X) = {f|_Y : f in C_p(X)}? -/
def RestrictionCpSpreadEqualsFullCpSpread : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (Y : Set X),
    T35Space X → topSpread (CpSpace Y) = topSpread ↥(cpRestrictionSet Y)

/-- Under MA + not-CH, countable spread of C_p(X) implies C_p(X)^omega is HL and HS
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.4.22, p. 546; Type C (Consistency)]. Assuming
MA + not-CH, if C_p(X) has countable spread for a Tychonoff space X, must C_p(X)^omega be both
hereditarily Lindelof and hereditarily separable? The source asks this under MA + ¬CH; the statement
here drops that hypothesis, so a proof from it shows the statement consistent. -/
def MaNotChCpCountableSpreadImpliesOmegaPowerHlHs : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → topSpread (CpSpace X) ≤ ℵ₀ →
    HereditarilyLindelofSpace (ℕ → CpSpace X) ∧
    HereditarilySeparableSpace (ℕ → CpSpace X)

/-- Under MA + not-CH, countable spread of C_p(X) implies C_p(X)^omega is HL and HS
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.4.22, p. 546; Type B (Conditional)]. Assuming
MA + not-CH, if C_p(X) has countable spread for a Tychonoff space X, must C_p(X)^omega be both
hereditarily Lindelof and hereditarily separable? This is the question as the source poses it, under
MA + ¬CH; TBE-OP-1106 states the conclusion alone. It is a model question: a model of MA + ¬CH in
which the conclusion fails answers it. -/
def MaNotChCpCountableSpreadImpliesOmegaPowerHlHsConditional : Prop :=
  MartinsAxiom → Cardinal.continuum.{0} ≠ Cardinal.aleph 1 →
    MaNotChCpCountableSpreadImpliesOmegaPowerHlHs

/-- Under MA + not-CH, countable spread of C_p(X) implies countable tightness of X
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.4.23, p. 547; Type C (Consistency)]. Assuming
MA + not-CH, if C_p(X) has countable spread for a Tychonoff space X, must X have countable
tightness? The source asks this under MA + ¬CH; the statement here drops that hypothesis, so a proof
from it shows the statement consistent. -/
def MaNotChCpCountableSpreadImpliesCountablyTight : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → topSpread (CpSpace X) ≤ ℵ₀ → CountablyTightSpace X

/-- Under MA + not-CH, countable spread of C_p(X) implies countable tightness of X
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.4.23, p. 547; Type B (Conditional)]. Assuming
MA + not-CH, if C_p(X) has countable spread for a Tychonoff space X, must X have countable
tightness? This is the question as the source poses it, under MA + ¬CH; TBE-OP-1469 states the
conclusion alone. It is a model question: a model of MA + ¬CH in which the conclusion fails answers
it. -/
def MaNotChCpCountableSpreadImpliesCountablyTightConditional : Prop :=
  MartinsAxiom → Cardinal.continuum.{0} ≠ Cardinal.aleph 1 →
    MaNotChCpCountableSpreadImpliesCountablyTight

/-- Under MA + not-CH, countable spread of C_p(X) implies separability of X
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.4.24, p. 547; Type C (Consistency)]. Assuming
MA + not-CH, if C_p(X) has countable spread for a Tychonoff space X, must X be separable? The source
asks this under MA + ¬CH; the statement here drops that hypothesis, so a proof from it shows the
statement consistent. -/
def MaNotChCpCountableSpreadImpliesSeparable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → topSpread (CpSpace X) ≤ ℵ₀ → SeparableSpace X

/-- Under MA + not-CH, countable spread of C_p(X) implies separability of X
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.4.24, p. 547; Type B (Conditional)]. Assuming
MA + not-CH, if C_p(X) has countable spread for a Tychonoff space X, must X be separable? This is
the question as the source poses it, under MA + ¬CH; TBE-OP-1470 states the conclusion alone. It is
a model question: a model of MA + ¬CH in which the conclusion fails answers it. -/
def MaNotChCpCountableSpreadImpliesSeparableConditional : Prop :=
  MartinsAxiom → Cardinal.continuum.{0} ≠ Cardinal.aleph 1 →
    MaNotChCpCountableSpreadImpliesSeparable

/-! ### Vol. 2, Section 4.5: Metacompactness and Its Derivatives -/

/-- Realcompactness of metacompact C_p(X) for compact X [tkachuk-2014-cp-theory-vol2, Vol. 2, Open
Problem 4.5.2 (compact case), p. 547; Type A (ZFC)]. For every compact Hausdorff space X, if
C_p(X) is metacompact, must C_p(X) be realcompact? -/
def CompactCpMetacompactImpliesRealcompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X →
    MetacompactSpace (CpSpace X) → RealcompactSpace (CpSpace X)

/-- Lindelofness of C_p(X) for compact X when all C_{p,n}(X) are metacompact
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.5.7 (compact case), p. 548; Type A (ZFC)].
For every compact Hausdorff space X, if every iterated function space C_{p,n}(X) (n >= 1) is
metacompact, must C_p(X) be Lindelof? -/
def CompactIteratedCpMetacompactImpliesLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X →
    (∀ (F : ℕ → Type) [∀ n, TopologicalSpace (F n)],
      IsCpIterChain X F → ∀ n : ℕ, MetacompactSpace (F (n + 1))) →
    LindelofSpace (CpSpace X)

/-- Lindelofness of hereditarily metacompact C_p(X) [tkachuk-2014-cp-theory-vol2, Vol. 2, Open
Problem 4.5.8 (general, Lindelof), p. 548; Type A (ZFC)]. If C_p(X) is hereditarily metacompact,
must C_p(X) be Lindelof? -/
def CpHereditarilyMetacompactImpliesLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → (∀ S : Set (CpSpace X), MetacompactSpace ↥S) →
    LindelofSpace (CpSpace X)

/-- Hereditary Lindelofness of hereditarily metacompact C_p(X) [tkachuk-2014-cp-theory-vol2, Vol.
2, Open Problem 4.5.8 (general, hereditarily Lindelof), p. 548; Type A (ZFC)]. If C_p(X) is
hereditarily metacompact, must C_p(X) be hereditarily Lindelof? -/
def CpHereditarilyMetacompactImpliesHereditarilyLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → (∀ S : Set (CpSpace X), MetacompactSpace ↥S) →
    HereditarilyLindelofSpace (CpSpace X)

/-- Hereditary Lindelofness of hereditarily metacompact C_p(X) for compact X
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.5.8 (compact case), p. 548; Type A (ZFC)]. If
X is compact Hausdorff and C_p(X) is hereditarily metacompact, must C_p(X) be hereditarily
Lindelof? -/
def CompactCpHereditarilyMetacompactImpliesHereditarilyLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X →
    (∀ S : Set (CpSpace X), MetacompactSpace ↥S) →
    HereditarilyLindelofSpace (CpSpace X)

/-- Square stability of hereditary metacompactness in C_p(X) [tkachuk-2014-cp-theory-vol2, Vol. 2,
Open Problem 4.5.9 (general case), p. 548; Type A (ZFC)]. If C_p(X) is hereditarily metacompact,
must C_p(X) x C_p(X) be hereditarily metacompact? -/
def CpHereditarilyMetacompactSquareHereditarilyMetacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → (∀ S : Set (CpSpace X), MetacompactSpace ↥S) →
    ∀ T : Set (CpSpace X × CpSpace X), MetacompactSpace ↥T

/-- Square stability of hereditary metacompactness in C_p(X) for compact X
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.5.9 (compact case), p. 548; Type A (ZFC)]. If
X is compact Hausdorff and C_p(X) is hereditarily metacompact, must C_p(X) x C_p(X) be
hereditarily metacompact? -/
def CompactCpHereditarilyMetacompactSquareHereditarilyMetacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X →
    (∀ S : Set (CpSpace X), MetacompactSpace ↥S) →
    ∀ T : Set (CpSpace X × CpSpace X), MetacompactSpace ↥T

/-- Hereditary Lindelofness of C_p(X) from iterated hereditary metacompactness
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.5.10 (general case), p. 548; Type A (ZFC)].
If every iterated function space C_{p,n}(X) (n >= 1) is hereditarily metacompact, must C_p(X) be
hereditarily Lindelof? -/
def IteratedCpHereditarilyMetacompactImpliesHereditarilyLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X →
    (∀ (F : ℕ → Type) [∀ n, TopologicalSpace (F n)],
      IsCpIterChain X F → ∀ n : ℕ, ∀ S : Set (F (n + 1)), MetacompactSpace ↥S) →
    HereditarilyLindelofSpace (CpSpace X)

/-- Hereditary Lindelofness of C_p(X) for compact X from iterated hereditary metacompactness
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.5.10 (compact case), p. 548; Type A (ZFC)].
If X is compact Hausdorff and every C_{p,n}(X) (n >= 1) is hereditarily metacompact, must C_p(X)
be hereditarily Lindelof? -/
def CompactIteratedCpHereditarilyMetacompactImpliesHereditarilyLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X →
    (∀ (F : ℕ → Type) [∀ n, TopologicalSpace (F n)],
      IsCpIterChain X F → ∀ n : ℕ, ∀ S : Set (F (n + 1)), MetacompactSpace ↥S) →
    HereditarilyLindelofSpace (CpSpace X)

/-- Hereditary metacompactness of C_p(omega_1 + 1) [tkachuk-2014-cp-theory-vol2, Vol. 2, Open
Problem 4.5.11 (hereditary case), p. 548; Type A (ZFC)]. Is the pointwise function space
C_p(omega_1 + 1) hereditarily metacompact? -/
def CpOmegaOnePlusOneHereditarilyMetacompact : Prop :=
  ∀ S : Set (CpSpace (OnePoint OmegaOne)), MetacompactSpace ↥S

/-- Sigma-metacompactness implies metacompactness in C_p(X) [tkachuk-2014-cp-theory-vol2, Vol. 2,
Open Problem 4.5.12 (metacompact), p. 548; Type A (ZFC)]. If C_p(X) is sigma-metacompact for a
Tychonoff space X, must C_p(X) be metacompact? -/
def CpSigmaMetacompactImpliesMetacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → IsSigmaMetacompact (CpSpace X) → MetacompactSpace (CpSpace X)

/-- Sigma-metacompactness implies Lindelofness in C_p(X) [tkachuk-2014-cp-theory-vol2, Vol. 2,
Open Problem 4.5.12 (Lindelof), p. 548; Type A (ZFC)]. If C_p(X) is sigma-metacompact for a
Tychonoff space X, must C_p(X) be Lindelof? -/
def CpSigmaMetacompactImpliesLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → IsSigmaMetacompact (CpSpace X) → LindelofSpace (CpSpace X)

/-- Sigma-metacompactness implies Lindelofness in C_p(X) for compact X
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.5.12 (compact case), p. 548; Type A (ZFC)].
If X is compact Hausdorff and C_p(X) is sigma-metacompact, must C_p(X) be Lindelof? -/
def CompactCpSigmaMetacompactImpliesLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X →
    IsSigmaMetacompact (CpSpace X) → LindelofSpace (CpSpace X)

/-- Square productivity of sigma-metacompactness in C_p(X) [tkachuk-2014-cp-theory-vol2, Vol. 2,
Open Problem 4.5.13 (general case), p. 549; Type A (ZFC)]. If C_p(X) is sigma-metacompact, must
C_p(X) x C_p(X) be sigma-metacompact? -/
def CpSigmaMetacompactSquareSigmaMetacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → IsSigmaMetacompact (CpSpace X) →
    IsSigmaMetacompact (CpSpace X × CpSpace X)

/-- Square productivity of sigma-metacompactness in C_p(X) for compact X
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.5.13 (compact case), p. 549; Type A (ZFC)].
If X is compact Hausdorff and C_p(X) is sigma-metacompact, must C_p(X) x C_p(X) be
sigma-metacompact? -/
def CompactCpSigmaMetacompactSquareSigmaMetacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X →
    IsSigmaMetacompact (CpSpace X) → IsSigmaMetacompact (CpSpace X × CpSpace X)

/-- Sigma-metacompactness of C_p(X) x C_p(X) when C_p(X) is Lindelof [tkachuk-2014-cp-theory-vol2,
Vol. 2, Open Problem 4.5.14 (general case), p. 549; Type A (ZFC)]. If C_p(X) is Lindelof, must
C_p(X) x C_p(X) be sigma-metacompact? -/
def CpLindelofSquareSigmaMetacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → LindelofSpace (CpSpace X) →
    IsSigmaMetacompact (CpSpace X × CpSpace X)

/-- Sigma-metacompactness of C_p(X) x C_p(X) for compact X with Lindelof C_p(X)
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.5.14 (compact case), p. 549; Type A (ZFC)].
If X is compact Hausdorff and C_p(X) is Lindelof, must C_p(X) x C_p(X) be sigma-metacompact? -/
def CompactCpLindelofSquareSigmaMetacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X →
    LindelofSpace (CpSpace X) → IsSigmaMetacompact (CpSpace X × CpSpace X)

/-- Metrizability of Corson compacta with hereditarily sigma-metacompact C_p(X)
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.5.15 (Corson compact), p. 549; Type A (ZFC)].
If X is a Corson compact space and C_p(X) is hereditarily sigma-metacompact, must X be metrizable?
-/
def CorsonCompactCpHereditarilySigmaMetacompactImpliesMetrizable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CorsonCompactSpace X →
    (∀ S : Set (CpSpace X), IsSigmaMetacompact ↥S) → MetrizableSpace X

/-- Metrizability of Eberlein compacta with hereditarily sigma-metacompact C_p(X)
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.5.15 (Eberlein compact), p. 549; Type A
(ZFC)]. If X is an Eberlein compact space and C_p(X) is hereditarily sigma-metacompact, must X be
metrizable? -/
def EberleinCompactCpHereditarilySigmaMetacompactImpliesMetrizable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → EberleinCompactSpace X →
    (∀ S : Set (CpSpace X), IsSigmaMetacompact ↥S) → MetrizableSpace X

/-- Lindelofness of C_p(X) when all C_{p,n}(X) are sigma-metacompact [tkachuk-2014-cp-theory-vol2,
Vol. 2, Open Problem 4.5.16 (general case), p. 549; Type A (ZFC)]. If every iterated function
space C_{p,n}(X) (n >= 1) is sigma-metacompact, must C_p(X) be Lindelof? -/
def IteratedCpSigmaMetacompactImpliesLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X →
    (∀ (F : ℕ → Type) [∀ n, TopologicalSpace (F n)],
      IsCpIterChain X F → ∀ n : ℕ, IsSigmaMetacompact (F (n + 1))) →
    LindelofSpace (CpSpace X)

/-- Lindelofness of C_p(X) for compact X when all C_{p,n}(X) are sigma-metacompact
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.5.16 (compact case), p. 549; Type A (ZFC)].
If X is compact Hausdorff and every C_{p,n}(X) (n >= 1) is sigma-metacompact, must C_p(X) be
Lindelof? -/
def CompactIteratedCpSigmaMetacompactImpliesLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X →
    (∀ (F : ℕ → Type) [∀ n, TopologicalSpace (F n)],
      IsCpIterChain X F → ∀ n : ℕ, IsSigmaMetacompact (F (n + 1))) →
    LindelofSpace (CpSpace X)

/-- Hereditary Lindelofness of hereditarily sigma-metacompact C_p(X) [tkachuk-2014-cp-theory-vol2,
Vol. 2, Open Problem 4.5.17 (general case), p. 549; Type A (ZFC)]. If C_p(X) is hereditarily
sigma-metacompact, must C_p(X) be hereditarily Lindelof? -/
def CpHereditarilySigmaMetacompactImpliesHereditarilyLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → (∀ S : Set (CpSpace X), IsSigmaMetacompact ↥S) →
    HereditarilyLindelofSpace (CpSpace X)

/-- Hereditary Lindelofness of hereditarily sigma-metacompact C_p(X) for compact X
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.5.17 (compact case), p. 549; Type A (ZFC)].
If X is compact Hausdorff and C_p(X) is hereditarily sigma-metacompact, must C_p(X) be
hereditarily Lindelof? -/
def CompactCpHereditarilySigmaMetacompactImpliesHereditarilyLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X →
    (∀ S : Set (CpSpace X), IsSigmaMetacompact ↥S) →
    HereditarilyLindelofSpace (CpSpace X)

/-- Square stability of hereditary sigma-metacompactness in C_p(X) [tkachuk-2014-cp-theory-vol2,
Vol. 2, Open Problem 4.5.18 (general case), p. 549; Type A (ZFC)]. If C_p(X) is hereditarily
sigma-metacompact, must C_p(X) x C_p(X) be hereditarily sigma-metacompact? -/
def CpHereditarilySigmaMetacompactSquareHereditarilySigmaMetacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → (∀ S : Set (CpSpace X), IsSigmaMetacompact ↥S) →
    ∀ T : Set (CpSpace X × CpSpace X), IsSigmaMetacompact ↥T

/-- Square stability of hereditary sigma-metacompactness in C_p(X) for compact X
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.5.18 (compact case), p. 549; Type A (ZFC)].
If X is compact Hausdorff and C_p(X) is hereditarily sigma-metacompact, must C_p(X) x C_p(X) be
hereditarily sigma-metacompact? -/
def CompactCpHereditarilySigmaMetacompactSquareHereditarilySigmaMetacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X →
    (∀ S : Set (CpSpace X), IsSigmaMetacompact ↥S) →
    ∀ T : Set (CpSpace X × CpSpace X), IsSigmaMetacompact ↥T

/-- Hereditary Lindelofness of C_p(X) from iterated hereditary sigma-metacompactness
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.5.19 (general case), p. 549; Type A (ZFC)].
If every C_{p,n}(X) (n >= 1) is hereditarily sigma-metacompact, must C_p(X) be hereditarily
Lindelof? -/
def IteratedCpHereditarilySigmaMetacompactImpliesHereditarilyLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X →
    (∀ (F : ℕ → Type) [∀ n, TopologicalSpace (F n)],
      IsCpIterChain X F → ∀ n : ℕ, ∀ S : Set (F (n + 1)), IsSigmaMetacompact ↥S) →
    HereditarilyLindelofSpace (CpSpace X)

/-- Hereditary Lindelofness of C_p(X) for compact X from iterated hereditary sigma-metacompactness
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.5.19 (compact case), p. 549; Type A (ZFC)].
If X is compact Hausdorff and every C_{p,n}(X) (n >= 1) is hereditarily sigma-metacompact, must
C_p(X) be hereditarily Lindelof? -/
def CompactIteratedCpHereditarilySigmaMetacompactImpliesHereditarilyLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X →
    (∀ (F : ℕ → Type) [∀ n, TopologicalSpace (F n)],
      IsCpIterChain X F → ∀ n : ℕ, ∀ S : Set (F (n + 1)), IsSigmaMetacompact ↥S) →
    HereditarilyLindelofSpace (CpSpace X)

/-- Sigma-metacompactness of C_p(omega_1 + 1) [tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem
4.5.20 (non-hereditary), p. 549; Type A (ZFC)]. Is the pointwise function space C_p(omega_1 + 1)
sigma-metacompact? -/
def CpOmegaOnePlusOneSigmaMetacompact : Prop :=
  IsSigmaMetacompact (CpSpace (OnePoint OmegaOne))

/-- Hereditary sigma-metacompactness of C_p(omega_1 + 1) [tkachuk-2014-cp-theory-vol2, Vol. 2,
Open Problem 4.5.20 (hereditary), p. 549; Type A (ZFC)]. Is the pointwise function space
C_p(omega_1 + 1) hereditarily sigma-metacompact? -/
def CpOmegaOnePlusOneHereditarilySigmaMetacompact : Prop :=
  ∀ S : Set (CpSpace (OnePoint OmegaOne)), IsSigmaMetacompact ↥S

/-- Submetacompactness implies sigma-metacompactness in C_p(X) [tkachuk-2014-cp-theory-vol2, Vol.
2, Open Problem 4.5.21 (sigma-metacompact), p. 550; Type A (ZFC)]. If C_p(X) is submetacompact
(theta-refinable), must C_p(X) be sigma-metacompact? -/
def CpSubmetacompactImpliesSigmaMetacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → IsSubmetacompact (CpSpace X) → IsSigmaMetacompact (CpSpace X)

/-- Submetacompactness implies Lindelofness in C_p(X) [tkachuk-2014-cp-theory-vol2, Vol. 2, Open
Problem 4.5.21 (Lindelof), p. 550; Type A (ZFC)]. If C_p(X) is submetacompact for a Tychonoff
space X, must C_p(X) be Lindelof? -/
def CpSubmetacompactImpliesLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → IsSubmetacompact (CpSpace X) → LindelofSpace (CpSpace X)

/-- Submetacompactness implies Lindelofness in C_p(X) for compact X [tkachuk-2014-cp-theory-vol2,
Vol. 2, Open Problem 4.5.21 (compact case), p. 550; Type A (ZFC)]. If X is compact Hausdorff and
C_p(X) is submetacompact, must C_p(X) be Lindelof? -/
def CompactCpSubmetacompactImpliesLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X →
    IsSubmetacompact (CpSpace X) → LindelofSpace (CpSpace X)

/-- Square stability of submetacompactness in C_p(X) [tkachuk-2014-cp-theory-vol2, Vol. 2, Open
Problem 4.5.22 (general case), p. 550; Type A (ZFC)]. If C_p(X) is submetacompact, must C_p(X) x
C_p(X) be submetacompact? -/
def CpSubmetacompactSquareSubmetacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → IsSubmetacompact (CpSpace X) →
    IsSubmetacompact (CpSpace X × CpSpace X)

/-- Square stability of submetacompactness in C_p(X) for compact X [tkachuk-2014-cp-theory-vol2,
Vol. 2, Open Problem 4.5.22 (compact case), p. 550; Type A (ZFC)]. If X is compact Hausdorff and
C_p(X) is submetacompact, must C_p(X) x C_p(X) be submetacompact? -/
def CompactCpSubmetacompactSquareSubmetacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X →
    IsSubmetacompact (CpSpace X) → IsSubmetacompact (CpSpace X × CpSpace X)

/-- Submetacompactness of C_p(X) x C_p(X) when C_p(X) is Lindelof [tkachuk-2014-cp-theory-vol2,
Vol. 2, Open Problem 4.5.23 (general case), p. 550; Type A (ZFC)]. If C_p(X) is Lindelof, must
C_p(X) x C_p(X) be submetacompact? -/
def CpLindelofSquareSubmetacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → LindelofSpace (CpSpace X) →
    IsSubmetacompact (CpSpace X × CpSpace X)

/-- Submetacompactness of C_p(X) x C_p(X) for compact X with Lindelof C_p(X)
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.5.23 (compact case), p. 550; Type A (ZFC)].
If X is compact Hausdorff and C_p(X) is Lindelof, must C_p(X) x C_p(X) be submetacompact? -/
def CompactCpLindelofSquareSubmetacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X →
    LindelofSpace (CpSpace X) → IsSubmetacompact (CpSpace X × CpSpace X)

/-- Sigma-metacompactness of C_p(X) when all C_{p,n}(X) are submetacompact
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.5.24 (general case), p. 550; Type A (ZFC)].
If every C_{p,n}(X) (n >= 1) is submetacompact, must C_p(X) be sigma-metacompact? -/
def IteratedCpSubmetacompactImpliesSigmaMetacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X →
    (∀ (F : ℕ → Type) [∀ n, TopologicalSpace (F n)],
      IsCpIterChain X F → ∀ n : ℕ, IsSubmetacompact (F (n + 1))) →
    IsSigmaMetacompact (CpSpace X)

/-- Lindelofness of C_p(X) for compact X when all C_{p,n}(X) are submetacompact
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.5.24 (compact case), p. 550; Type A (ZFC)].
If X is compact Hausdorff and every C_{p,n}(X) (n >= 1) is submetacompact, must C_p(X) be
Lindelof? -/
def CompactIteratedCpSubmetacompactImpliesLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X →
    (∀ (F : ℕ → Type) [∀ n, TopologicalSpace (F n)],
      IsCpIterChain X F → ∀ n : ℕ, IsSubmetacompact (F (n + 1))) →
    LindelofSpace (CpSpace X)

/-- Hereditary Lindelofness of hereditarily submetacompact C_p(X) [tkachuk-2014-cp-theory-vol2,
Vol. 2, Open Problem 4.5.25 (general case), p. 550; Type A (ZFC)]. If C_p(X) is hereditarily
submetacompact, must C_p(X) be hereditarily Lindelof? -/
def CpHereditarilySubmetacompactImpliesHereditarilyLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → (∀ S : Set (CpSpace X), IsSubmetacompact ↥S) →
    HereditarilyLindelofSpace (CpSpace X)

/-- Hereditary Lindelofness of hereditarily submetacompact C_p(X) for compact X
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.5.25 (compact case), p. 550; Type A (ZFC)].
If X is compact Hausdorff and C_p(X) is hereditarily submetacompact, must C_p(X) be hereditarily
Lindelof? -/
def CompactCpHereditarilySubmetacompactImpliesHereditarilyLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X →
    (∀ S : Set (CpSpace X), IsSubmetacompact ↥S) →
    HereditarilyLindelofSpace (CpSpace X)

/-- Square stability of hereditary submetacompactness in C_p(X) [tkachuk-2014-cp-theory-vol2, Vol.
2, Open Problem 4.5.26 (general case), p. 550; Type A (ZFC)]. If C_p(X) is hereditarily
submetacompact, must C_p(X) x C_p(X) be hereditarily submetacompact? -/
def CpHereditarilySubmetacompactSquareHereditarilySubmetacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → (∀ S : Set (CpSpace X), IsSubmetacompact ↥S) →
    ∀ T : Set (CpSpace X × CpSpace X), IsSubmetacompact ↥T

/-- Square stability of hereditary submetacompactness in C_p(X) for compact X
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.5.26 (compact case), p. 550; Type A (ZFC)].
If X is compact Hausdorff and C_p(X) is hereditarily submetacompact, must C_p(X) x C_p(X) be
hereditarily submetacompact? -/
def CompactCpHereditarilySubmetacompactSquareHereditarilySubmetacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X →
    (∀ S : Set (CpSpace X), IsSubmetacompact ↥S) →
    ∀ T : Set (CpSpace X × CpSpace X), IsSubmetacompact ↥T

/-- Hereditary metacompactness of C_p(X) from iterated hereditary submetacompactness
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.5.27 (general case), p. 550; Type A (ZFC)].
If every C_{p,n}(X) (n >= 1) is hereditarily submetacompact, must C_p(X) be hereditarily
metacompact? -/
def IteratedCpHereditarilySubmetacompactImpliesHereditarilyMetacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X →
    (∀ (F : ℕ → Type) [∀ n, TopologicalSpace (F n)],
      IsCpIterChain X F → ∀ n : ℕ, ∀ S : Set (F (n + 1)), IsSubmetacompact ↥S) →
    ∀ S : Set (CpSpace X), MetacompactSpace ↥S

/-- Hereditary metacompactness of C_p(X) for compact X from iterated hereditary submetacompactness
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.5.27 (compact case), p. 550; Type A (ZFC)].
If X is compact Hausdorff and every C_{p,n}(X) (n >= 1) is hereditarily submetacompact, must
C_p(X) be hereditarily metacompact? -/
def CompactIteratedCpHereditarilySubmetacompactImpliesHereditarilyMetacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X →
    (∀ (F : ℕ → Type) [∀ n, TopologicalSpace (F n)],
      IsCpIterChain X F → ∀ n : ℕ, ∀ S : Set (F (n + 1)), IsSubmetacompact ↥S) →
    ∀ S : Set (CpSpace X), MetacompactSpace ↥S

/-- Submetacompactness of C_p(X) for every compact Hausdorff space X [tkachuk-2014-cp-theory-vol2,
Vol. 2, Open Problem 4.5.28, p. 551; Type A (ZFC)]. Is C_p(X) submetacompact for every compact
Hausdorff space X? -/
def CompactCpSubmetacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X → IsSubmetacompact (CpSpace X)

/-! ### Vol. 2, Section 4.6: Mappings Which Involve C_p-Spaces -/

/-- Metrizability of compact continuous images of C_p(K) for compact LOTS K
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.6.1, p. 551; Type A (ZFC)]. If K is a
linearly ordered compact Hausdorff space, must every compact Hausdorff continuous image of C_p(K)
be metrizable? -/
def CompactLotsCpCompactImageMetrizable : Prop :=
  ∀ (K L : Type) [TopologicalSpace K] [TopologicalSpace L] (f : CpSpace K → L),
    T35Space K → CompactSpace K → T2Space K → IsLots K →
    CompactSpace L → T2Space L → Continuous f → Surjective f →
    MetrizableSpace L

/-- Metrizability of compact continuous images of C_p(X) for Lindelof P-spaces X
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.6.2, p. 551; Type A (ZFC)]. If X is a
Lindelof Tychonoff P-space, must every compact Hausdorff continuous image of C_p(X) be metrizable?
-/
def LindelofPSpaceCpCompactImageMetrizable : Prop :=
  ∀ (X L : Type) [TopologicalSpace X] [TopologicalSpace L] (f : CpSpace X → L),
    T35Space X → LindelofSpace X → IsPSpace X →
    CompactSpace L → T2Space L → Continuous f → Surjective f →
    MetrizableSpace L

/-- Metrizability of compact continuous images of C_p(X) for hereditarily Lindelof X
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.6.3, p. 551; Type A (ZFC)]. If X is a
hereditarily Lindelof Tychonoff space, must every compact Hausdorff continuous image of C_p(X) be
metrizable in ZFC? -/
def HereditarilyLindelofCpCompactImageMetrizable : Prop :=
  ∀ (X L : Type) [TopologicalSpace X] [TopologicalSpace L] (f : CpSpace X → L),
    T35Space X → HereditarilyLindelofSpace X →
    CompactSpace L → T2Space L → Continuous f → Surjective f →
    MetrizableSpace L

/-- Cosmicity of continuous images of C_p(X) inside countably tight compacta
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.6.4 (cosmic), p. 551; Type A (ZFC)]. If K is
a compact Hausdorff space of countable tightness and phi : C_p(X) -> K is continuous, must the
image phi(C_p(X)) be cosmic? -/
def CpImageInCountablyTightCompactIsCosmic : Prop :=
  ∀ (X K : Type) [TopologicalSpace X] [TopologicalSpace K] (φ : CpSpace X → K),
    T35Space X → CompactSpace K → T2Space K → CountablyTightSpace K → Continuous φ →
    IsCosmicSpace ↥(range φ)

/-- Metrizability of continuous images of C_p(X) inside countably tight compacta
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.6.4 (metrizable), p. 551; Type A (ZFC)]. If K
is a compact Hausdorff space of countable tightness and phi : C_p(X) -> K is continuous, must the
image phi(C_p(X)) be metrizable? -/
def CpImageInCountablyTightCompactIsMetrizable : Prop :=
  ∀ (X K : Type) [TopologicalSpace X] [TopologicalSpace K] (φ : CpSpace X → K),
    T35Space X → CompactSpace K → T2Space K → CountablyTightSpace K → Continuous φ →
    MetrizableSpace ↥(range φ)

/-- Metrizability of continuous images of Lindelof C_p(X) inside countably tight compacta
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.6.5, p. 551; Type A (ZFC)]. If C_p(X) is
Lindelof, K is a compact Hausdorff space of countable tightness, and phi : C_p(X) -> K is
continuous, must phi(C_p(X)) be metrizable? -/
def LindelofCpImageInCountablyTightCompactIsMetrizable : Prop :=
  ∀ (X K : Type) [TopologicalSpace X] [TopologicalSpace K] (φ : CpSpace X → K),
    T35Space X → LindelofSpace (CpSpace X) →
    CompactSpace K → T2Space K → CountablyTightSpace K → Continuous φ →
    MetrizableSpace ↥(range φ)

/-- Metrizability of continuous images of C_p(X) for compact X inside countably tight compacta
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.6.6, p. 551; Type A (ZFC)]. If X and K are
compact Hausdorff spaces with t(K) <= omega and phi : C_p(X) -> K is continuous, must phi(C_p(X))
be metrizable? -/
def CompactCpImageInCountablyTightCompactIsMetrizable : Prop :=
  ∀ (X K : Type) [TopologicalSpace X] [TopologicalSpace K] (φ : CpSpace X → K),
    T35Space X → CompactSpace X → T2Space X →
    CompactSpace K → T2Space K → CountablyTightSpace K → Continuous φ →
    MetrizableSpace ↥(range φ)

/-- Cosmicity of continuous images of R^kappa inside countably tight compacta
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.6.7 (cosmic), p. 552; Type A (ZFC)]. For
every cardinal kappa, every compact Hausdorff space K of countable tightness, and every continuous
map phi : R^kappa -> K, must phi(R^kappa) be cosmic? -/
def RealPowerImageInCountablyTightCompactIsCosmic : Prop :=
  ∀ (κ : Type) (K : Type) [TopologicalSpace K] (φ : (κ → ℝ) → K),
    CompactSpace K → T2Space K → CountablyTightSpace K → Continuous φ →
    IsCosmicSpace ↥(range φ)

/-- Metrizability of continuous images of R^kappa inside countably tight compacta
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.6.7 (metrizable), p. 552; Type A (ZFC)]. For
every cardinal kappa, every compact Hausdorff space K of countable tightness, and every continuous
map phi : R^kappa -> K, must phi(R^kappa) be metrizable? -/
def RealPowerImageInCountablyTightCompactIsMetrizable : Prop :=
  ∀ (κ : Type) (K : Type) [TopologicalSpace K] (φ : (κ → ℝ) → K),
    CompactSpace K → T2Space K → CountablyTightSpace K → Continuous φ →
    MetrizableSpace ↥(range φ)

/-- Cosmicity of sigma-compact condensations of Lindelof C_p(X) [tkachuk-2014-cp-theory-vol2, Vol.
2, Open Problem 4.6.8, p. 552; Type A (ZFC)]. If C_p(X) is Lindelof and condenses onto a
sigma-compact Tychonoff space Y, must Y be cosmic? -/
def LindelofCpCondensationOntoSigmaCompactIsCosmic : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → LindelofSpace (CpSpace X) →
    T35Space Y → SigmaCompactSpace Y → CondensesOnto (CpSpace X) Y →
    IsCosmicSpace Y

/-- Cosmicity of sigma-compact continuous images of Lindelof Sigma C_p(X)
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.6.9, p. 552; Type A (ZFC)]. If C_p(X) is a
Lindelof Sigma-space and maps continuously onto a sigma-compact Tychonoff space Y, must Y be
cosmic? -/
def LindelofSigmaCpSurjectionOntoSigmaCompactIsCosmic : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (φ : CpSpace X → Y),
    T35Space X → IsLindelofSigmaSpace (CpSpace X) →
    T35Space Y → SigmaCompactSpace Y → Continuous φ → Surjective φ →
    IsCosmicSpace Y

/-- Countable network for sigma-compact continuous images of C_p(K) over perfect compacta
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.6.10, p. 552; Type A (ZFC)]. If K is a
perfectly normal compact Hausdorff space, must every sigma-compact Tychonoff continuous image of
C_p(K) have a countable network? -/
def PerfectlyNormalCompactCpSigmaCompactImageCountableNetwork : Prop :=
  ∀ (K Y : Type) [TopologicalSpace K] [TopologicalSpace Y] (φ : CpSpace K → Y),
    T35Space K → CompactSpace K → T2Space K → PerfectlyNormalSpace K →
    T35Space Y → SigmaCompactSpace Y → Continuous φ → Surjective φ →
    HasCountableNetwork Y

/-- Separability of X when C_p(X) condenses onto a space of countable pi-weight
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.6.11, p. 552; Type A (ZFC)]. If C_p(X)
condenses onto a Tychonoff space of countable pi-weight, must X be separable? -/
def CpCondensesOntoCountablePiWeightImpliesSeparable : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → topPiWeight Y ≤ ℵ₀ → CondensesOnto (CpSpace X) Y →
    SeparableSpace X

/-! ### Vol. 2, Section 4.7: Additivity of Topological Properties -/

/-- Finite additivity of the Whyburn property in C_p(X) [tkachuk-2014-cp-theory-vol2, Vol. 2, Open
Problem 4.7.1, p. 552; Type A (ZFC)]. If C_p(X) = A union B where A and B are Whyburn subspaces,
must C_p(X) be a Whyburn space? -/
def CpUnionTwoWhyburnIsWhyburn : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (A B : Set (CpSpace X)),
    T35Space X → A ∪ B = univ → IsWhyburnSpace ↥A → IsWhyburnSpace ↥B →
    IsWhyburnSpace (CpSpace X)

/-- Finite additivity of metacompactness in C_p(X) [tkachuk-2014-cp-theory-vol2, Vol. 2, Open
Problem 4.7.2 (general case), p. 553; Type A (ZFC)]. If C_p(X) = A union B where A and B are
metacompact subspaces, must C_p(X) be metacompact? -/
def CpUnionTwoMetacompactIsMetacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (A B : Set (CpSpace X)),
    T35Space X → A ∪ B = univ → MetacompactSpace ↥A → MetacompactSpace ↥B →
    MetacompactSpace (CpSpace X)

/-- Finite additivity of metacompactness in C_p(X) for compact X [tkachuk-2014-cp-theory-vol2,
Vol. 2, Open Problem 4.7.2 (compact case), p. 553; Type A (ZFC)]. If X is compact Hausdorff and
C_p(X) = A union B with A and B metacompact, must C_p(X) be metacompact? -/
def CompactCpUnionTwoMetacompactIsMetacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (A B : Set (CpSpace X)),
    T35Space X → CompactSpace X → T2Space X →
    A ∪ B = univ → MetacompactSpace ↥A → MetacompactSpace ↥B →
    MetacompactSpace (CpSpace X)

/-- Finite additivity of normality in C_p(X) [tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem
4.7.3 (general case), p. 553; Type A (ZFC)]. If C_p(X) = A union B where A and B are normal
subspaces, must C_p(X) be normal? -/
def CpUnionTwoNormalIsNormal : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (A B : Set (CpSpace X)),
    T35Space X → A ∪ B = univ → NormalSpace ↥A → NormalSpace ↥B →
    NormalSpace (CpSpace X)

/-- Finite additivity of normality in C_p(X) for compact X [tkachuk-2014-cp-theory-vol2, Vol. 2,
Open Problem 4.7.3 (compact case), p. 553; Type A (ZFC)]. If X is compact Hausdorff and C_p(X) = A
union B with A and B normal, must C_p(X) be normal? -/
def CompactCpUnionTwoNormalIsNormal : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (A B : Set (CpSpace X)),
    T35Space X → CompactSpace X → T2Space X →
    A ∪ B = univ → NormalSpace ↥A → NormalSpace ↥B →
    NormalSpace (CpSpace X)

/-- Finite additivity of perfect normality in C_p(X) [tkachuk-2014-cp-theory-vol2, Vol. 2, Open
Problem 4.7.4 (general case), p. 553; Type A (ZFC)]. If C_p(X) = A union B where A and B are
perfectly normal subspaces, must C_p(X) be perfectly normal? -/
def CpUnionTwoPerfectlyNormalIsPerfectlyNormal : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (A B : Set (CpSpace X)),
    T35Space X → A ∪ B = univ → PerfectlyNormalSpace ↥A → PerfectlyNormalSpace ↥B →
    PerfectlyNormalSpace (CpSpace X)

/-- Finite additivity of perfect normality in C_p(X) for compact X [tkachuk-2014-cp-theory-vol2,
Vol. 2, Open Problem 4.7.4 (compact case), p. 553; Type A (ZFC)]. If X is compact Hausdorff and
C_p(X) = A union B with A and B perfectly normal, must C_p(X) be perfectly normal? -/
def CompactCpUnionTwoPerfectlyNormalIsPerfectlyNormal : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (A B : Set (CpSpace X)),
    T35Space X → CompactSpace X → T2Space X →
    A ∪ B = univ → PerfectlyNormalSpace ↥A → PerfectlyNormalSpace ↥B →
    PerfectlyNormalSpace (CpSpace X)

/-- Perfect normality of C_p(X) covered by two hereditarily normal subspaces
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.7.5 (general case), p. 553; Type A (ZFC)]. If
C_p(X) = A union B where A and B are hereditarily normal subspaces, must C_p(X) be perfectly
normal? -/
def CpUnionTwoHereditarilyNormalIsPerfectlyNormal : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (A B : Set (CpSpace X)),
    T35Space X → A ∪ B = univ → CompletelyNormalSpace ↥A → CompletelyNormalSpace ↥B →
    PerfectlyNormalSpace (CpSpace X)

/-- Perfect normality of C_p(X) for compact X covered by two hereditarily normal subspaces
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.7.5 (compact case), p. 553; Type A (ZFC)]. If
X is compact Hausdorff and C_p(X) = A union B with A and B hereditarily normal, must C_p(X) be
perfectly normal? -/
def CompactCpUnionTwoHereditarilyNormalIsPerfectlyNormal : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (A B : Set (CpSpace X)),
    T35Space X → CompactSpace X → T2Space X →
    A ∪ B = univ → CompletelyNormalSpace ↥A → CompletelyNormalSpace ↥B →
    PerfectlyNormalSpace (CpSpace X)

/-- Normality of C_p(X) covered by two collectionwise normal subspaces
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.7.6 (general case), p. 553; Type A (ZFC)]. If
C_p(X) = A union B where A and B are collectionwise normal subspaces, must C_p(X) be normal? -/
def CpUnionTwoCwnIsNormal : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (A B : Set (CpSpace X)),
    T35Space X → A ∪ B = univ → IsCollectionwiseNormal ↥A → IsCollectionwiseNormal ↥B →
    NormalSpace (CpSpace X)

/-- Normality of C_p(X) for compact X covered by two collectionwise normal subspaces
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.7.6 (compact case), p. 553; Type A (ZFC)]. If
X is compact Hausdorff and C_p(X) = A union B with A and B collectionwise normal, must C_p(X) be
normal? -/
def CompactCpUnionTwoCwnIsNormal : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (A B : Set (CpSpace X)),
    T35Space X → CompactSpace X → T2Space X →
    A ∪ B = univ → IsCollectionwiseNormal ↥A → IsCollectionwiseNormal ↥B →
    NormalSpace (CpSpace X)

/-- Countable additivity of realcompactness in C_p(X) [tkachuk-2014-cp-theory-vol2, Vol. 2, Open
Problem 4.7.7, p. 553; Type A (ZFC)]. If C_p(X) is a countable union of realcompact subspaces,
must C_p(X) be realcompact? -/
def CpCountableUnionRealcompactIsRealcompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (Y : ℕ → Set (CpSpace X)),
    T35Space X → (⋃ n, Y n = univ) → (∀ n, RealcompactSpace ↥(Y n)) →
    RealcompactSpace (CpSpace X)

/-- Lindelofness of C_p(X) covered by countably many paracompact subspaces
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.7.8, p. 553; Type A (ZFC)]. If C_p(X) is a
countable union of paracompact subspaces, must C_p(X) be Lindelof? -/
def CpCountableUnionParacompactIsLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (Y : ℕ → Set (CpSpace X)),
    T35Space X → (⋃ n, Y n = univ) → (∀ n, ParacompactSpace ↥(Y n)) →
    LindelofSpace (CpSpace X)

/-- Countable additivity of omega-monolithicity in C_p(X) [tkachuk-2014-cp-theory-vol2, Vol. 2,
Open Problem 4.7.10, p. 554; Type A (ZFC)]. If C_p(X) is a countable union of omega-monolithic
subspaces, must C_p(X) be omega-monolithic? -/
def CpCountableUnionOmegaMonolithicIsOmegaMonolithic : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (Y : ℕ → Set (CpSpace X)),
    T35Space X → (⋃ n, Y n = univ) → (∀ n, IsOmegaMonolithic ↥(Y n)) →
    IsOmegaMonolithic (CpSpace X)

/-! ### Vol. 2, Section 4.8: Raznoie (Unclassified Questions) -/

/-- Consistency of w(X) = s(C_p(X)) for every infinite compact Hausdorff space X
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.8.1, p. 554; Type C (Consistency)]. Is it
consistent with ZFC that w(X) = s(C_p(X)) for every infinite compact Hausdorff space X? -/
def ConsistentCompactWeightEqualsCpSpread : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → Infinite X → CompactSpace X → T2Space X →
    topWeight X = topSpread (CpSpace X)

/-- Lindelofness of X x X for Lindelof omega-stable spaces X [tkachuk-2014-cp-theory-vol2, Vol. 2,
Open Problem 4.8.2 (square), p. 554; Type A (ZFC)]. If X is a Lindelof omega-stable Tychonoff
space, must X x X be Lindelof? -/
def LindelofOmegaStableSquareLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → LindelofSpace X → IsOmegaStable X → LindelofSpace (X × X)

/-- Lindelofness of all finite powers X^n for Lindelof omega-stable spaces X
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.8.2 (finite powers), p. 554; Type A (ZFC)].
If X is a Lindelof omega-stable Tychonoff space, must every finite power X^n be Lindelof? -/
def LindelofOmegaStableFinitePowersLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → LindelofSpace X → IsOmegaStable X →
    ∀ n : ℕ, LindelofSpace (Fin n → X)

/-- Countable tightness of compact subspaces of C_p(X) for Lindelof omega-stable X
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.8.3, p. 554; Type A (ZFC)]. If X is a
Lindelof omega-stable Tychonoff space and F is a compact subspace of C_p(X), must F have countable
tightness? -/
def LindelofOmegaStableCpCompactaCountablyTight : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → LindelofSpace X → IsOmegaStable X →
    ∀ F : Set (CpSpace X), IsCompact F → CountablyTightSpace ↥F

/-- ZFC separable compactum whose C_p(X) has a Lindelof subspace of uncountable netweight
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.8.4, p. 554; Type A (ZFC)]. Does there exist
in ZFC a separable compact Hausdorff space X such that C_p(X) contains a Lindelof subspace with no
countable network? -/
def ZfcCompactSeparableCpLindelofUncountableNetWeight : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (Y : Set (CpSpace X)),
    T35Space X ∧ CompactSpace X ∧ T2Space X ∧ SeparableSpace X ∧
    LindelofSpace ↥Y ∧ ¬ HasCountableNetwork ↥Y

/-- k-space C_p(X, {0, 1}) implies Frechet-Urysohn for zero-dimensional X
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.8.5 (k-space), p. 555; Type A (ZFC)]. If X is
a zero-dimensional Tychonoff space and C_p(X, {0, 1}) is a k-space, must C_p(X, {0, 1}) be
Frechet-Urysohn? -/
def ZeroDimCpBoolKSpaceImpliesFrechet : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → ZeroDimensionalSpace X → IsKSpace (CpSpaceBool X) →
    FrechetUrysohnSpace (CpSpaceBool X)

/-- Sequential C_p(X, {0, 1}) implies Frechet-Urysohn for zero-dimensional X
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.8.5 (sequential), p. 555; Type A (ZFC)]. If X
is a zero-dimensional Tychonoff space and C_p(X, {0, 1}) is a sequential space, must C_p(X, {0,
1}) be Frechet-Urysohn? -/
def ZeroDimCpBoolSequentialImpliesFrechet : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → ZeroDimensionalSpace X → SequentialSpace (CpSpaceBool X) →
    FrechetUrysohnSpace (CpSpaceBool X)

end TopologyByExample.OpenProblems.TkachukCpOpenProblems

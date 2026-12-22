/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle

/-!
# Open Problems in Topological Groups (Arhangel'skii--Tkachenko, Chapters 6--10)

This module exhaustively formalizes the genuinely open pure-topology problems from the
`Open Problems` subsections of Chapters 6--10 of A. V. Arhangel'skii and M. G. Tkachenko,
*Topological Groups and Related Structures* (Atlantis Press / World Scientific, 2008),
excluding entries already formalized in the core open-problem catalogue and problems resolved
between 2008 and 2026:

* **Chapter 6**: Moscow topological groups, `g`-tightness and `o`-tightness, Dieudonné
  completions (`PT`-groups, strong `PT`-groups, completion friendliness), pseudocompact and
  pointwise pseudocompact groups, `q`-spaces, and bounded / `C`-compact subsets.
* **Chapter 7**: Markov free topological groups `F(X)`, free abelian topological groups `A(X)`,
  free Tychonoff paratopological groups `FPG(X)`, group extension classes, direct limit property,
  paracompactness and stratifiability of free groups, completeness, and `M`-equivalence.
* **Chapter 8**: `ℝ`-factorizable, `m`-factorizable, `ℳ`-factorizable, and `ℝ₃`-factorizable
  groups, subgroups and homomorphic images, products, `P`-groups, projectively Moscow groups,
  Hartman--Mycielski groups, and zero-dimensionality / dimension coincidence.
* **Chapter 9**: Dense sequential and countably compact subgroups of compact groups, `C_p(G)` of
  countably compact groups, Bohr topologies `G#`, three-space properties for compact and
  pseudocompact subsets, and countably compact / `ω`-bounded group topologies.
* **Chapter 10**: Continuous actions of topological groups on topological spaces, Glasner's
  fixed-point problem for minimally almost periodic abelian groups, extension of actions to
  Dieudonné completions, Dugundji and dyadic compacta in orbit spaces and paratopological groups,
  and submetrizability / `i`-weight of orbit spaces.

Resolved problems (including Protasov--Comfort / Gabriyelyan 2014/2015 on minimally almost
periodic topologies, Reznichenko--Sipacheva 2013 on `F(S)` and separable `ℝ`-factorizable
groups, Sipacheva on products of `ℝ`-factorizable with second-countable / weakly Lindelöf /
Lindelöf `Σ`-groups, Tkachenko 2023 on countably cellular non-`ℝ`-factorizable groups, and the
2026 ZFC countably compact topology on the free abelian group of size `𝔠`) and already catalogued
or cross-chapter duplicate problems (Hewitt--Ross bounded torsion, single countably compact square,
binary products of countably compactable abelian groups, Pestov's syndetic difference-set problem,
Antonyan--Sanchis / Megrelishvili `V`-group problems, and Ch. 3--4 repeats 7.3.6, 9.8.2(a),
9.12.19) are excluded.

Every open problem is stated purely definitionally as a Lean 4 `Prop` with explicit standing
separation and algebraic assumptions, no unfinished placeholders, and no custom axioms.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample TopologyByExample.SelectionPrinciples TopologyByExample.OpenProblems
open TopologyByExample.CardinalCharacteristics TopologyByExample.SetTheory
open scoped Cardinal

namespace TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

universe u v

/-! ### Local Pure-Topology Predicates (Abbreviations) -/

/-- A space `X` has *countable `ω`-cellularity* (`cel_ω(X) ≤ ω`) if every family of `G_δ`-subsets
contains a countable subfamily whose union is dense in the union of the whole family. -/
abbrev HasCountableOmegaCellularity (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ ℱ : Set (Set X), (∀ S ∈ ℱ, IsGδ S) →
    ∃ 𝒞 ⊆ ℱ, 𝒞.Countable ∧ ⋃₀ ℱ ⊆ closure (⋃₀ 𝒞)

/-- A space `X` has *countable `o`-tightness* (`ot(X) ≤ ω`) if for every family `𝒰` of open sets
and `x ∈ closure (⋃₀ 𝒰)`, there is a countable subfamily `𝒱 ⊆ 𝒰` with `x ∈ closure (⋃₀ 𝒱)`. -/
abbrev HasCountableOTightness (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ (𝒰 : Set (Set X)) (x : X), (∀ U ∈ 𝒰, IsOpen U) → x ∈ closure (⋃₀ 𝒰) →
    ∃ 𝒱 ⊆ 𝒰, 𝒱.Countable ∧ x ∈ closure (⋃₀ 𝒱)

/-- An open set `U ⊆ X` is *regular open* if `U = interior (closure U)`. -/
abbrev IsRegularOpen {X : Type u} [TopologicalSpace X] (U : Set X) : Prop :=
  U = interior (closure U)

/-- A subset `A` of a group `G` is *`ω`-deep in `U`* if there is a `G_δ`-set `P` containing `1`
with `A * P ⊆ U`. -/
abbrev IsOmegaDeepIn {G : Type u} [Group G] [TopologicalSpace G] (A U : Set G) : Prop :=
  ∃ P : Set G, IsGδ P ∧ (1 : G) ∈ P ∧ ∀ a ∈ A, ∀ p ∈ P, a * p ∈ U

/-- A group `G` with topology has *countable `g`-tightness* (`t_g(G) ≤ ω`) if for every regular
open set `U` and `x ∈ closure U`, there is an `ω`-deep subset `A` of `U` with `x ∈ closure A`. -/
abbrev HasCountableGTightness (G : Type u) [Group G] [TopologicalSpace G] : Prop :=
  ∀ (U : Set G) (x : G), IsRegularOpen U → x ∈ closure U →
    ∃ A : Set G, IsOmegaDeepIn A U ∧ x ∈ closure A

/-- A space `X` is *`K`-separable* if it contains a dense `σ`-compact subspace. -/
abbrev IsKSeparableSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ S : Set X, Dense S ∧ SigmaCompactSpace S

/-- A subset `A ⊆ X` is *`G_δ`-dense* in `X` if every nonempty `G_δ`-subset of `X` meets `A`. -/
abbrev IsGDeltaDense {X : Type u} [TopologicalSpace X] (A : Set X) : Prop :=
  ∀ S : Set X, IsGδ S → S.Nonempty → (S ∩ A).Nonempty

/-- A topological space `X` is *Dieudonné complete* if its topology is generated by a complete
uniformity. -/
abbrev IsDieudonneCompleteSpace (X : Type u) [t : TopologicalSpace X] : Prop :=
  ∃ u : UniformSpace X, u.toTopologicalSpace = t ∧ @CompleteSpace X u

/-- A space `Y` with map `e : X → Y` is the *Dieudonné completion* `μX` of `X` (characterized by
Lemma 7.7.2: `Y` is Dieudonné complete and `e` is a dense `P`-embedding). -/
abbrev IsDieudonneCompletion (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y]
    (e : X → Y) : Prop :=
  T35Space Y ∧ IsDieudonneCompleteSpace Y ∧ IsEmbedding e ∧ Dense (range e) ∧
  ∀ d : X → X → ℝ,
    Continuous (fun p : X × X => d p.fst p.snd) →
    (∀ x, d x x = 0) → (∀ x y, d x y = d y x) → (∀ x y z, d x z ≤ d x y + d y z) →
    ∃ d' : Y → Y → ℝ,
      Continuous (fun p : Y × Y => d' p.fst p.snd) ∧
      (∀ y, d' y y = 0) ∧ (∀ y₁ y₂, d' y₁ y₂ = d' y₂ y₁) ∧
      (∀ y₁ y₂ y₃, d' y₁ y₃ ≤ d' y₁ y₂ + d' y₂ y₃) ∧
      ∀ x₁ x₂, d' (e x₁) (e x₂) = d x₁ x₂

/-- A Hausdorff topological group `G` is a *`PT`-group* if its Dieudonné completion `μG` admits a
Hausdorff topological group structure extending `G` as a dense topological subgroup. -/
abbrev IsPTGroup (G : Type) [Group G] [TopologicalSpace G] : Prop :=
  IsTopologicalGroup G ∧ T2Space G ∧
  ∃ (M : Type) (_ : Group M) (_ : TopologicalSpace M) (φ : G →* M),
    IsTopologicalGroup M ∧ T2Space M ∧ IsDieudonneCompletion G M φ

/-- A Hausdorff topological group `G` is a *strong `PT`-group* if it is `C`-embedded in every
Hausdorff topological group containing it as a `G_δ`-dense topological subgroup. -/
abbrev IsStrongPTGroup (G : Type) [Group G] [TopologicalSpace G] : Prop :=
  IsTopologicalGroup G ∧ T2Space G ∧
  ∀ (H : Type) [Group H] [TopologicalSpace H] (φ : G →* H),
    IsTopologicalGroup H → T2Space H → IsEmbedding (φ : G → H) →
    IsGDeltaDense (range φ) → IsCEmbedded (range φ)

/-- A Hausdorff topological group `G` is *completion friendly* if its Dieudonné completion `μG`
coincides with the `G_δ`-closure `ϱ_ω G` of `G` in its Raĭkov completion `ϱG`. -/
abbrev IsCompletionFriendly (G : Type) [Group G] [TopologicalSpace G] : Prop :=
  IsTopologicalGroup G ∧ T2Space G ∧
  ∀ (R : Type) [Group R] [TopologicalSpace R] (e : G →* R),
    IsRaikovCompleteGroup R → IsEmbedding (e : G → R) → Dense (range e) →
    let Rw : Set R := {x : R | ∀ S : Set R, IsGδ S → x ∈ S → (S ∩ range e).Nonempty}
    IsDieudonneCompletion G Rw
      (fun g => ⟨e g, fun _ _ hS => ⟨e g, hS, g, rfl⟩⟩)

/-- A space `X` is *pointwise pseudocompact* if every point has a sequence of open neighborhoods
`U_n` such that every sequence of nonempty open sets `V_n ⊆ U_n` has an accumulation point. -/
abbrev IsPointwisePseudocompact (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ x : X, ∃ U : ℕ → Set X, (∀ n, IsOpen (U n) ∧ x ∈ U n) ∧
    ∀ V : ℕ → Set X, (∀ n, IsOpen (V n) ∧ (V n).Nonempty ∧ V n ⊆ U n) →
      ∃ y : X, ∀ W : Set X, IsOpen W → y ∈ W → {n : ℕ | (W ∩ V n).Nonempty}.Infinite

/-- A space `X` is a *`q`-space* (Michael) if every point has a sequence of open neighborhoods
`U_n` such that every sequence `s n ∈ U n` has a cluster point in `X`. -/
abbrev IsQSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ x : X, ∃ U : ℕ → Set X, (∀ n, IsOpen (U n) ∧ x ∈ U n) ∧
    ∀ s : ℕ → X, (∀ n, s n ∈ U n) → ∃ y : X, MapClusterPt y atTop s

/-- A space `X` has *pointwise countable type* if every point lies in a compact set admitting a
countable neighborhood base in `X`. -/
abbrev IsPointwiseCountableType (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ x : X, ∃ (K : Set X) (U : ℕ → Set X),
    IsCompact K ∧ x ∈ K ∧ (∀ n, IsOpen (U n) ∧ K ⊆ U n) ∧
    ∀ W : Set X, IsOpen W → K ⊆ W → ∃ n, U n ⊆ W

/-- A subset `B ⊆ X` is *bounded in `X`* if every continuous `f : X → ℝ` is bounded on `B`. -/
abbrev IsBoundedSubset {X : Type u} [TopologicalSpace X] (B : Set X) : Prop :=
  ∀ f : C(X, ℝ), ∃ M : ℝ, ∀ x ∈ B, |f x| ≤ M

/-- A subset `A ⊆ X` is *`C`-compact in `X`* if `f '' A` is compact for every continuous
`f : X → ℝ`. -/
abbrev IsCCompactSubset {X : Type u} [TopologicalSpace X] (A : Set X) : Prop :=
  ∀ f : C(X, ℝ), IsCompact (f '' A)

/-- A space `X` is *`σ`-bounded* if it is a countable union of bounded subsets. -/
abbrev IsSigmaBoundedSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ B : ℕ → Set X, (∀ n, IsBoundedSubset (B n)) ∧ ⋃ n, B n = univ

/-- A space `X` is *pseudo-`ℵ₁`-compact* if every discrete family of nonempty open sets is
countable. -/
abbrev IsPseudoAlephOneCompact (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ (ι : Type u) (U : ι → Set X),
    (∀ i, IsOpen (U i) ∧ (U i).Nonempty) → IsDiscreteFamily U → Countable ι

/-- A topological group `G` is *`ω`-balanced* if every identity neighborhood `U` admits a
countable family of identity neighborhoods whose conjugates cover `U` for all `g : G`. -/
abbrev IsOmegaBalancedGroup (G : Type u) [Group G] [TopologicalSpace G] : Prop :=
  IsTopologicalGroup G ∧
  ∀ U : Set G, IsOpen U → (1 : G) ∈ U →
    ∃ V : ℕ → Set G, (∀ n, IsOpen (V n) ∧ (1 : G) ∈ V n) ∧
      ∀ g : G, ∃ n, ∀ x ∈ V n, g * x * g⁻¹ ∈ U

/-- Universal property of the Markov free topological group `F(X)` on a Tychonoff space `X`. -/
abbrev IsMarkovFreeTopGroup (X G : Type) [TopologicalSpace X] [Group G] [TopologicalSpace G]
    (ι : X → G) : Prop :=
  IsTopologicalGroup G ∧ T2Space G ∧ IsEmbedding ι ∧
  ∀ (H : Type) [Group H] [TopologicalSpace H],
    IsTopologicalGroup H → T2Space H → ∀ f : X → H, Continuous f →
      ∃! φ : G →* H, Continuous φ ∧ ∀ x : X, φ (ι x) = f x

/-- Universal property of the Markov free abelian topological group `A(X)` on `X`. -/
abbrev IsFreeAbelianTopGroup (X G : Type) [TopologicalSpace X] [CommGroup G] [TopologicalSpace G]
    (ι : X → G) : Prop :=
  IsTopologicalGroup G ∧ T2Space G ∧ IsEmbedding ι ∧
  ∀ (H : Type) [CommGroup H] [TopologicalSpace H],
    IsTopologicalGroup H → T2Space H → ∀ f : X → H, Continuous f →
      ∃! φ : G →* H, Continuous φ ∧ ∀ x : X, φ (ι x) = f x

/-- Universal property of the Markov free Boolean topological group `B(X) ≅ A(X)/2A(X)` on `X`. -/
abbrev IsFreeBooleanTopGroup (X G : Type) [TopologicalSpace X] [CommGroup G] [TopologicalSpace G]
    (ι : X → G) : Prop :=
  IsTopologicalGroup G ∧ T2Space G ∧ (∀ g : G, g * g = 1) ∧ IsEmbedding ι ∧
  ∀ (H : Type) [CommGroup H] [TopologicalSpace H],
    IsTopologicalGroup H → T2Space H → (∀ h : H, h * h = 1) → ∀ f : X → H, Continuous f →
      ∃! φ : G →* H, Continuous φ ∧ ∀ x : X, φ (ι x) = f x

/-- Universal property of the abstract free group `F_a(X)` on a set `X`. -/
abbrev IsAbstractFreeGroup (X G : Type) [Group G] (ι : X → G) : Prop :=
  ∀ (H : Type) [Group H] (f : X → H), ∃! φ : G →* H, ∀ x : X, φ (ι x) = f x

/-- Universal property of the abstract free abelian group `A_a(X)` on a set `X`. -/
abbrev IsAbstractFreeAbelianGroup (X G : Type) [CommGroup G] (ι : X → G) : Prop :=
  ∀ (H : Type) [CommGroup H] (f : X → H), ∃! φ : G →* H, ∀ x : X, φ (ι x) = f x

/-- Universal property of the free Tychonoff paratopological group `FPG(X)` on `X`. -/
abbrev IsFreeTychParatopGroup (X G : Type) [TopologicalSpace X] [Group G] [TopologicalSpace G]
    (ι : X → G) : Prop :=
  IsParatopologicalGroup G ∧ T35Space G ∧ IsEmbedding ι ∧
  ∀ (H : Type) [Group H] [TopologicalSpace H],
    IsParatopologicalGroup H → T35Space H → ∀ f : X → H, Continuous f →
      ∃! φ : G →* H, Continuous φ ∧ ∀ x : X, φ (ι x) = f x

/-- Words of length at most `n` in `G` generated by `ι : X → G`. -/
abbrev wordBall {X G : Type} [Group G] (ι : X → G) : ℕ → Set G
  | 0 => {1}
  | n + 1 => {g : G | ∃ a ∈ wordBall ι n, g = a ∨ ∃ x : X, g = a * ι x ∨ g = a * (ι x)⁻¹}

/-- Words of length at most `n` in `G` generated by `ι '' Y` for `Y ⊆ X`. -/
abbrev wordBallSub {X G : Type} [Group G] (ι : X → G) (Y : Set X) : ℕ → Set G
  | 0 => {1}
  | n + 1 => {g : G | ∃ a ∈ wordBallSub ι Y n, g = a ∨ ∃ x ∈ Y, g = a * ι x ∨ g = a * (ι x)⁻¹}

/-- A free group `(G, ι)` has the *direct limit property* if its topology is determined by the
subspaces `wordBall ι n` (`n : ℕ`). -/
abbrev HasDirectLimitProperty {X G : Type} [Group G] [TopologicalSpace G] (ι : X → G) : Prop :=
  ∀ F : Set G, (∀ n : ℕ, IsClosed ((Subtype.val : wordBall ι n → G) ⁻¹' F)) → IsClosed F

/-- Two Tychonoff spaces `X` and `Y` are *`M`-equivalent* if their Markov free topological groups
are topologically isomorphic. -/
abbrev AreMEquivalent (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : Prop :=
  ∀ (GX GY : Type) [Group GX] [Group GY] [TopologicalSpace GX] [TopologicalSpace GY]
    (ιX : X → GX) (ιY : Y → GY),
    IsMarkovFreeTopGroup X GX ιX → IsMarkovFreeTopGroup Y GY ιY →
    ∃ φ : GX ≃* GY, Continuous φ ∧ Continuous φ.symm

/-- A topological space `X` is a *`k_ω`-space* if it is determined by a countable cover of
compact subsets. -/
abbrev IsKOmegaSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ K : ℕ → Set X, (∀ n, IsCompact (K n)) ∧ (⋃ n, K n = univ) ∧
    ∀ F : Set X, (∀ n, IsClosed ((Subtype.val : K n → X) ⁻¹' F)) → IsClosed F

/-- A Tychonoff space `X` is a *`k_R`-space* if every real-valued function whose restriction to
every compact subset is continuous is continuous on `X`. -/
abbrev IsKRSpace (X : Type u) [TopologicalSpace X] : Prop :=
  T35Space X ∧ ∀ f : X → ℝ,
    (∀ K : Set X, IsCompact K → Continuous (fun x : K => f x.val)) → Continuous f

/-- A Tychonoff space `X` is a *paracompact `p`-space* if it admits a perfect map onto a
metrizable space. -/
abbrev IsParacompactPSpace (X : Type) [TopologicalSpace X] : Prop :=
  T35Space X ∧ ∃ (M : Type) (_ : TopologicalSpace M) (f : X → M),
    MetrizableSpace M ∧ IsPerfectMap f

/-- A space `X` is *`σ`-closed-metrizable* if it is a countable union of closed metrizable
subspaces. -/
abbrev IsSigmaClosedMetrizable (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ F : ℕ → Set X, (⋃ n, F n = univ) ∧ ∀ n, IsClosed (F n) ∧ MetrizableSpace (F n)

/-- A space `X` is *`σ`-discrete* if it is a countable union of discrete subspaces. -/
abbrev IsSigmaDiscreteSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ D : ℕ → Set X, (⋃ n, D n = univ) ∧ ∀ n, IsDiscrete (D n)

/-- A space `X` is *strongly `σ`-discrete* (`σ`-closed-discrete) if it is a countable union of
closed discrete subspaces. -/
abbrev IsStronglySigmaDiscreteSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ D : ℕ → Set X, (⋃ n, D n = univ) ∧ ∀ n, IsClosed (D n) ∧ IsDiscrete (D n)

/-- A space `X` has a *`σ`-discrete network* if it admits a network that is a countable union of
discrete families. -/
abbrev HasSigmaDiscreteNetwork (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ (ι : ℕ → Type u) (N : ∀ n, ι n → Set X),
    (∀ n, IsDiscreteFamily (N n)) ∧ IsNetwork (⋃ n, range (N n))

/-- `G` is a *topological group extension* of `E` by `H` (short exact sequence `1 → E → G → H → 1`
with `E ↪ G` a closed embedding and `G ↠ H` a continuous open surjective homomorphism). -/
abbrev IsTopologicalGroupExtension (E G H : Type) [Group E] [Group G] [Group H]
    [TopologicalSpace E] [TopologicalSpace G] [TopologicalSpace H] : Prop :=
  ∃ (i : E →* G) (p : G →* H),
    IsClosedEmbedding (i : E → G) ∧ Continuous p ∧ IsOpenMap p ∧ Surjective p ∧
    ∀ g : G, p g = 1 ↔ g ∈ range i

/-- Class `𝒞𝒩(2)`: Hausdorff topological groups obtained as extensions of a cosmic group by a
cosmic group. -/
abbrev IsInCN2 (G : Type) [Group G] [TopologicalSpace G] : Prop :=
  IsTopologicalGroup G ∧ T2Space G ∧
  ∃ (E H : Type) (_ : Group E) (_ : Group H) (_ : TopologicalSpace E) (_ : TopologicalSpace H),
    IsTopologicalGroup E ∧ T2Space E ∧ IsCosmicSpace E ∧
    IsTopologicalGroup H ∧ T2Space H ∧ IsCosmicSpace H ∧
    IsTopologicalGroupExtension E G H

/-- Smallest class `𝒞ℳ` of Hausdorff abelian topological groups containing all compact and all
metrizable abelian groups and closed under extensions, quotients, and closed subgroups. -/
abbrev IsInCMClass (G : Type) [CommGroup G] [TopologicalSpace G] : Prop :=
  ∀ 𝒞 : ∀ (H : Type) [CommGroup H] [TopologicalSpace H], Prop,
    (∀ (H : Type) [CommGroup H] [TopologicalSpace H],
      IsTopologicalGroup H → T2Space H → CompactSpace H → 𝒞 H) →
    (∀ (H : Type) [CommGroup H] [TopologicalSpace H],
      IsTopologicalGroup H → T2Space H → MetrizableSpace H → 𝒞 H) →
    (∀ (E K Q : Type) [CommGroup E] [CommGroup K] [CommGroup Q]
      [TopologicalSpace E] [TopologicalSpace K] [TopologicalSpace Q],
      IsTopologicalGroup E → T2Space E → IsTopologicalGroup K → T2Space K →
      IsTopologicalGroup Q → T2Space Q →
      𝒞 E → 𝒞 Q → IsTopologicalGroupExtension E K Q → 𝒞 K) →
    (∀ (K Q : Type) [CommGroup K] [CommGroup Q] [TopologicalSpace K] [TopologicalSpace Q]
      (q : K →* Q), IsTopologicalGroup K → T2Space K → IsTopologicalGroup Q → T2Space Q →
      Continuous q → IsOpenMap q → Surjective q → 𝒞 K → 𝒞 Q) →
    (∀ (K : Type) [CommGroup K] [TopologicalSpace K] (H : Subgroup K),
      IsTopologicalGroup K → T2Space K → IsClosed (H : Set K) → 𝒞 K → 𝒞 H) →
    𝒞 G

/-- Smallest class `𝒞𝒮ℳ` of Hausdorff abelian topological groups containing all compact and all
second-countable abelian groups and closed under extensions, quotients, and closed subgroups. -/
abbrev IsInCSMClass (G : Type) [CommGroup G] [TopologicalSpace G] : Prop :=
  ∀ 𝒞 : ∀ (H : Type) [CommGroup H] [TopologicalSpace H], Prop,
    (∀ (H : Type) [CommGroup H] [TopologicalSpace H],
      IsTopologicalGroup H → T2Space H → CompactSpace H → 𝒞 H) →
    (∀ (H : Type) [CommGroup H] [TopologicalSpace H],
      IsTopologicalGroup H → T2Space H → SecondCountableTopology H → 𝒞 H) →
    (∀ (E K Q : Type) [CommGroup E] [CommGroup K] [CommGroup Q]
      [TopologicalSpace E] [TopologicalSpace K] [TopologicalSpace Q],
      IsTopologicalGroup E → T2Space E → IsTopologicalGroup K → T2Space K →
      IsTopologicalGroup Q → T2Space Q →
      𝒞 E → 𝒞 Q → IsTopologicalGroupExtension E K Q → 𝒞 K) →
    (∀ (K Q : Type) [CommGroup K] [CommGroup Q] [TopologicalSpace K] [TopologicalSpace Q]
      (q : K →* Q), IsTopologicalGroup K → T2Space K → IsTopologicalGroup Q → T2Space Q →
      Continuous q → IsOpenMap q → Surjective q → 𝒞 K → 𝒞 Q) →
    (∀ (K : Type) [CommGroup K] [TopologicalSpace K] (H : Subgroup K),
      IsTopologicalGroup K → T2Space K → IsClosed (H : Set K) → 𝒞 K → 𝒞 H) →
    𝒞 G

/-- A topological group `G` is *factorizable over a class `P`* if every continuous `f : G → ℝ`
factors through a continuous homomorphism into a Hausdorff topological group satisfying `P`. -/
abbrev IsFactorizableOver
    (P : ∀ (H : Type) [TopologicalSpace H], Prop)
    (G : Type) [Group G] [TopologicalSpace G] : Prop :=
  ∀ f : G → ℝ, Continuous f →
    ∃ (H : Type) (_ : Group H) (_ : TopologicalSpace H) (π : G →* H) (g : H → ℝ),
      IsTopologicalGroup H ∧ T2Space H ∧ P H ∧
      Continuous π ∧ Surjective π ∧ Continuous g ∧ ∀ x : G, f x = g (π x)

/-- A topological group `G` is *`m`-factorizable* if every continuous map to a metrizable space
factors through a continuous homomorphism onto a second-countable Hausdorff group. -/
abbrev IsSmallMFactorizable (G : Type) [Group G] [TopologicalSpace G] : Prop :=
  ∀ (M : Type) [TopologicalSpace M] (f : G → M), MetrizableSpace M → Continuous f →
    ∃ (H : Type) (_ : Group H) (_ : TopologicalSpace H) (π : G →* H) (g : H → M),
      IsTopologicalGroup H ∧ T2Space H ∧ SecondCountableTopology H ∧
      Continuous π ∧ Surjective π ∧ Continuous g ∧ ∀ x : G, f x = g (π x)

/-- A paratopological group `G` is *`ℝ₃`-factorizable* if every continuous `f : G → ℝ` factors
through a continuous surjective homomorphism onto a regular `T₁` second-countable paratopological
group. -/
abbrev IsRThreeFactorizableParatop (G : Type) [Group G] [TopologicalSpace G] : Prop :=
  ∀ f : G → ℝ, Continuous f →
    ∃ (H : Type) (_ : Group H) (_ : TopologicalSpace H) (π : G →* H) (g : H → ℝ),
      IsParatopologicalGroup H ∧ RegularSpace H ∧ T1Space H ∧ SecondCountableTopology H ∧
      Continuous π ∧ Surjective π ∧ Continuous g ∧ ∀ x : G, f x = g (π x)

/-- A paratopological group `G` is *`ℝ₂`-factorizable* if every continuous `f : G → ℝ` factors
through a continuous surjective homomorphism onto a Hausdorff second-countable paratopological
group. -/
abbrev IsRTwoFactorizableParatop (G : Type) [Group G] [TopologicalSpace G] : Prop :=
  ∀ f : G → ℝ, Continuous f →
    ∃ (H : Type) (_ : Group H) (_ : TopologicalSpace H) (π : G →* H) (g : H → ℝ),
      IsParatopologicalGroup H ∧ T2Space H ∧ SecondCountableTopology H ∧
      Continuous π ∧ Surjective π ∧ Continuous g ∧ ∀ x : G, f x = g (π x)

/-- A paratopological group `G` is *`ℝ₁`-factorizable* if every continuous `f : G → ℝ` factors
through a continuous surjective homomorphism onto a `T₁` second-countable paratopological
group. -/
abbrev IsROneFactorizableParatop (G : Type) [Group G] [TopologicalSpace G] : Prop :=
  ∀ f : G → ℝ, Continuous f →
    ∃ (H : Type) (_ : Group H) (_ : TopologicalSpace H) (π : G →* H) (g : H → ℝ),
      IsParatopologicalGroup H ∧ T1Space H ∧ SecondCountableTopology H ∧
      Continuous π ∧ Surjective π ∧ Continuous g ∧ ∀ x : G, f x = g (π x)

/-- A Tychonoff paratopological group `G` is *Tychonoff `ℝ`-factorizable* if every continuous
`f : G → ℝ` factors through a continuous surjective homomorphism onto a Tychonoff
second-countable paratopological group. -/
abbrev IsTychRFactorizableParatop (G : Type) [Group G] [TopologicalSpace G] : Prop :=
  ∀ f : G → ℝ, Continuous f →
    ∃ (H : Type) (_ : Group H) (_ : TopologicalSpace H) (π : G →* H) (g : H → ℝ),
      IsParatopologicalGroup H ∧ T35Space H ∧ SecondCountableTopology H ∧
      Continuous π ∧ Surjective π ∧ Continuous g ∧ ∀ x : G, f x = g (π x)

/-- Step functions `[0, 1) → G` with finitely many half-open constancy intervals. -/
abbrev IsStepFuncTo {G : Type} (f : Set.Ico (0 : ℝ) 1 → G) : Prop :=
  ∃ (k : ℕ) (a : Fin (k + 1) → ℝ),
    a ⟨0, Nat.zero_lt_succ k⟩ = 0 ∧ a ⟨k, Nat.lt_succ_self k⟩ = 1 ∧ StrictMono a ∧
    ∀ i : Fin k, ∃ g : G, ∀ t : Set.Ico (0 : ℝ) 1,
      a ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩ ≤ t.val →
      t.val < a ⟨i.val + 1, Nat.succ_lt_succ i.isLt⟩ → f t = g

/-- Basic Hartman--Mycielski neighborhood condition: `{t ∈ [0, 1) | f t ∉ U}` can be covered by
finitely many open intervals of total length `< ε`. -/
abbrev InHMBaseNbhd {G : Type} (U : Set G) (ε : ℝ) (f : Set.Ico (0 : ℝ) 1 → G) : Prop :=
  ∃ (m : ℕ) (a b : Fin m → ℝ),
    (∀ i, a i ≤ b i) ∧
    (∀ t : Set.Ico (0 : ℝ) 1, f t ∉ U → ∃ i, a i < t.val ∧ t.val < b i) ∧
    Finset.univ.sum (fun i : Fin m => b i - a i) < ε

/-- `HM` is the *Hartman--Mycielski connected topological group* `G^•` of step functions
`[0, 1) → G` with pointwise multiplication and the topology of convergence in measure. -/
abbrev IsHartmanMycielskiGroup (G HM : Type) [Group G] [TopologicalSpace G]
    [Group HM] [TopologicalSpace HM] : Prop :=
  IsTopologicalGroup HM ∧ T2Space HM ∧
  ∃ e : HM → (Set.Ico (0 : ℝ) 1 → G),
    Injective e ∧ range e = {f | IsStepFuncTo f} ∧
    (∀ x y t, e (x * y) t = e x t * e y t) ∧
    ∀ W : Set HM, (1 : HM) ∈ W →
      (W ∈ 𝓝 (1 : HM) ↔
        ∃ (U : Set G) (ε : ℝ), IsOpen U ∧ (1 : G) ∈ U ∧ 0 < ε ∧
          ∀ x : HM, InHMBaseNbhd U ε (e x) → x ∈ W)

/-- A space `X` is *`ℵ₀`-monolithic* if the closure of every countable subset has a countable
network. -/
abbrev IsAlephZeroMonolithic (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ C : Set X, C.Countable → HasCountableNetwork (closure C)

/-- A space `X` is *`ω`-bounded* if every countable subset has compact closure. -/
abbrev IsOmegaBoundedSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ C : Set X, C.Countable → IsCompact (closure C)

/-- A space `X` is *left-separated* if it admits a well-ordering whose initial segments are
closed. -/
abbrev IsLeftSeparated (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ (_ : LinearOrder X) (_ : WellFoundedLT X), ∀ x : X, IsClosed {y : X | y < x}

/-- The *Bohr topology* `G#` on a multiplicative abelian group `G`. -/
noncomputable abbrev bohrTopology (G : Type u) [CommGroup G] : TopologicalSpace G :=
  ⨅ χ : G →* Circle, TopologicalSpace.induced (χ : G → Circle) inferInstance

/-- Normal subgroup predicate `N ◁ G`. -/
abbrev IsNormalSubgroup {G : Type} [Group G] (N : Subgroup G) : Prop :=
  ∀ g : G, ∀ x ∈ N, g * x * g⁻¹ ∈ N

/-- `q : G →* Q` exhibits `Q` as the Hausdorff topological quotient group `G / N`. -/
abbrev IsQuotientGroupMap {G Q : Type} [Group G] [Group Q]
    [TopologicalSpace G] [TopologicalSpace Q] (N : Subgroup G) (q : G →* Q) : Prop :=
  IsTopologicalGroup Q ∧ T2Space Q ∧ Continuous q ∧ IsOpenMap q ∧ Surjective q ∧
  ∀ g : G, q g = 1 ↔ g ∈ N

/-- A Hausdorff topological group `G` is *sequentially complete* if it is sequentially closed in
every Hausdorff topological group containing it as a topological subgroup. -/
abbrev IsSeqCompleteGroup (G : Type) [Group G] [TopologicalSpace G] : Prop :=
  IsTopologicalGroup G ∧ T2Space G ∧
  ∀ (H : Type) [Group H] [TopologicalSpace H] (φ : G →* H),
    IsTopologicalGroup H → T2Space H → IsEmbedding (φ : G → H) →
    ∀ (s : ℕ → G) (y : H), Tendsto (fun n => φ (s n)) atTop (𝓝 y) → y ∈ range φ

/-- `G` is algebraically isomorphic to the direct sum `⊕_{ι} ℤ/mℤ`. -/
abbrev IsCyclicDirectSum (ι : Type) (m : ℕ) (G : Type) [CommGroup G] : Prop :=
  ∃ φ : G →* (ι → Circle), Injective φ ∧
    range φ = {f : ι → Circle | (∀ i, f i ^ m = 1) ∧ {i : ι | f i ≠ 1}.Finite}

/-- A continuous left group action `act : G → X → X`. -/
abbrev IsGAction {G X : Type} [Group G] [TopologicalSpace G] [TopologicalSpace X]
    (act : G → X → X) : Prop :=
  Continuous (fun p : G × X => act p.fst p.snd) ∧
  (∀ x : X, act 1 x = x) ∧
  (∀ g h : G, ∀ x : X, act (g * h) x = act g (act h x))

/-- The homeomorphism space `Homeo(X)` with the birestricted compact-open topology. -/
abbrev HomeoGroup (X : Type u) [TopologicalSpace X] : Type u :=
  {p : C(X, X) × C(X, X) //
    (∀ x : X, p.fst (p.snd x) = x) ∧ (∀ x : X, p.snd (p.fst x) = x)}

/-- A compact Hausdorff space `X` is a *Dugundji compactum* if every continuous map from a closed
subset of a zero-dimensional compact Hausdorff space `Z` into `X` extends continuously to `Z`
(equivalently, `X` is an `AE(0)` compactum by Haydon's theorem). -/
abbrev IsDugundjiCompact (X : Type) [TopologicalSpace X] : Prop :=
  CompactSpace X ∧ T2Space X ∧
  (IsEmpty X ∨
    ∀ (Z : Type) [TopologicalSpace Z], CompactSpace Z → T2Space Z → CozeroCoveringDimLe 0 Z →
      ∀ (C : Set Z), IsClosed C → ∀ f : C → X, Continuous f →
        ∃ g : Z → X, Continuous g ∧ ∀ c : C, g c.val = f c)

/-- A space `X` has *countable `i`-weight* (`iw(X) ≤ ω`) if it admits a continuous bijection onto
a second-countable Tychonoff space. -/
abbrev HasCountableIWeight (X : Type) [TopologicalSpace X] : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y) (f : X → Y),
    T35Space Y ∧ SecondCountableTopology Y ∧ Continuous f ∧ Bijective f

/-! ### 1. Chapter 6: Moscow Spaces, Completions, and Bounded Subsets -/

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.3, Open Problem 6.3.1, p. 359: Product of two
compact homogeneous Moscow spaces. If X and Y are compact Hausdorff homogeneous Moscow spaces, must
their product X x Y also be a Moscow space? -/
def CompactHomogeneousMoscowProductMoscow : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    CompactSpace X → T2Space X → IsHomogeneousSpace X → IsMoscowSpace X →
    CompactSpace Y → T2Space Y → IsHomogeneousSpace Y → IsMoscowSpace Y →
    IsMoscowSpace (X × Y)

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.3, Open Problem 6.3.2, p. 359: Compact Hausdorff
spaces with countable omega-cellularity are Moscow. Must every compact Hausdorff space X with
countable omega-cellularity be a Moscow space? -/
def CompactCountableOmegaCellularityMoscow : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → HasCountableOmegaCellularity X → IsMoscowSpace X

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.4, Open Problem 6.4.1, p. 365: Every Moscow
topological group has countable g-tightness. Does every Hausdorff Moscow topological group G have
countable g-tightness (t_g(G) <= omega)? -/
def MoscowGroupCountableGTightness : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → IsMoscowSpace G → HasCountableGTightness G

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.4, Open Problem 6.4.2 (first part), p. 365:
Countable o-tightness of the square of a countably tight group. If G is a Hausdorff topological
group of countable tightness, must G x G have countable o-tightness? -/
def CountablyTightGroupSquareCountableOTightness : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → CountablyTightSpace G →
    HasCountableOTightness (G × G)

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.4, Open Problem 6.4.2 (second part), p. 365:
Countable g-tightness of the square of a countably tight group. If G is a Hausdorff topological
group of countable tightness, must G x G have countable g-tightness? -/
def CountablyTightGroupSquareCountableGTightness : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → CountablyTightSpace G →
    HasCountableGTightness (G × G)

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.4, Open Problem 6.4.3, p. 365: Square of a countably
tight topological group is Moscow. If G is a Hausdorff topological group of countable tightness,
must the product group G x G be a Moscow space? -/
def CountablyTightGroupSquareMoscow : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → CountablyTightSpace G → IsMoscowSpace (G × G)

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.4, Open Problem 6.4.4, p. 365: Square of an
extremally disconnected topological group is Moscow. If G is an extremally disconnected Hausdorff
topological group, must G x G be a Moscow space? -/
def ExtremallyDisconnectedGroupSquareMoscow : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → ExtremallyDisconnected G → IsMoscowSpace (G × G)

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.4, Open Problem 6.4.5, p. 365: Product of an
extremally disconnected group and a compact group is Moscow. If G is an extremally disconnected
Hausdorff topological group and B is a compact Hausdorff topological group, must G x B be a Moscow
space? -/
def ExtremallyDisconnectedTimesCompactGroupMoscow : Prop :=
  ∀ (G B : Type) [Group G] [Group B] [TopologicalSpace G] [TopologicalSpace B],
    IsTopologicalGroup G → T2Space G → ExtremallyDisconnected G →
    IsTopologicalGroup B → T2Space B → CompactSpace B →
    IsMoscowSpace (G × B)

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.4, Open Problem 6.4.7, p. 365: Product of
K-separable paratopological groups is Moscow. If each X_i (i in I) is a K-separable Tychonoff space
admitting a paratopological group structure, must the product space prod_{i in I} X_i be a Moscow
space? -/
def ProductKSeparableParatopologicalGroupsMoscow : Prop :=
  ∀ (ι : Type) (X : ι → Type) [∀ i, Group (X i)] [∀ i, TopologicalSpace (X i)],
    (∀ i, IsParatopologicalGroup (X i) ∧ T35Space (X i) ∧ IsKSeparableSpace (X i)) →
    IsMoscowSpace (∀ i, X i)

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.4, Open Problem 6.4.8 (first part), p. 365: Perfect
map to a metric space for paratopological groups with a compact countable-character set. If a
Tychonoff paratopological group G contains a nonempty compact subset with a countable neighborhood
base in G, must G admit a perfect mapping onto a metrizable space? -/
def ParatopologicalGroupCompactCountableCharPerfectToMetric : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → T35Space G →
    (∃ (K : Set G) (U : ℕ → Set G),
      IsCompact K ∧ K.Nonempty ∧ (∀ n, IsOpen (U n) ∧ K ⊆ U n) ∧
      ∀ W : Set G, IsOpen W → K ⊆ W → ∃ n, U n ⊆ W) →
    ∃ (M : Type) (_ : TopologicalSpace M) (f : G → M),
      MetrizableSpace M ∧ IsPerfectMap f

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.4, Open Problem 6.4.8 (second part), p. 365:
Paratopological groups with a compact countable-character set are Moscow. If a Tychonoff
paratopological group G contains a nonempty compact subset with a countable neighborhood base in G,
must G be a Moscow space? -/
def ParatopologicalGroupCompactCountableCharMoscow : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → T35Space G →
    (∃ (K : Set G) (U : ℕ → Set G),
      IsCompact K ∧ K.Nonempty ∧ (∀ n, IsOpen (U n) ∧ K ⊆ U n) ∧
      ∀ W : Set G, IsOpen W → K ⊆ W → ∃ n, U n ⊆ W) →
    IsMoscowSpace G

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.5, Open Problem 6.5.1, p. 374: Every Moscow
topological group is completion friendly in ZFC. Is every Hausdorff Moscow topological group
completion friendly in ZFC (that is, does its Dieudonné completion coincide with its
G_delta-closure inside its Raikov completion)? -/
def MoscowGroupCompletionFriendly : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → IsMoscowSpace G → IsCompletionFriendly G

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.5, Open Problem 6.5.2, p. 374: Product of a strong
PT-group and a compact group. Is the product of a Hausdorff strong PT-group and a compact Hausdorff
topological group always a strong PT-group (without assuming Ulam non-measurability)? -/
def StrongPTGroupTimesCompactGroupStrongPT : Prop :=
  ∀ (G B : Type) [Group G] [Group B] [TopologicalSpace G] [TopologicalSpace B],
    IsStrongPTGroup G → IsTopologicalGroup B → T2Space B → CompactSpace B →
    IsStrongPTGroup (G × B)

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.5, Open Problem 6.5.3, p. 374: Square of a countably
tight topological group is a strong PT-group. If G is a Hausdorff topological group of countable
tightness, must G x G be a strong PT-group? -/
def CountablyTightGroupSquareStrongPT : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → CountablyTightSpace G → IsStrongPTGroup (G × G)

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.5, Open Problem 6.5.4 (PT-group case), p. 374:
z-embedded subgroups of PT-groups are PT-groups. If H is a z-embedded subgroup of a Hausdorff
PT-group G, must H be a PT-group? -/
def ZEmbeddedSubgroupOfPTGroupIsPT : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (H : Subgroup G),
    IsPTGroup G → IsZEmbedded (H : Set G) → IsPTGroup H

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.5, Open Problem 6.5.4 (strong PT-group case), p.
374: z-embedded subgroups of strong PT-groups are strong PT-groups. If H is a z-embedded subgroup
of a Hausdorff strong PT-group G, must H be a strong PT-group? -/
def ZEmbeddedSubgroupOfStrongPTGroupIsStrongPT : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (H : Subgroup G),
    IsStrongPTGroup G → IsZEmbedded (H : Set G) → IsStrongPTGroup H

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.5, Open Problem 6.5.5 (first part), p. 374:
Dieudonné completion of a Tychonoff Moscow paratopological group. If G is a Tychonoff Moscow
paratopological group, does its Dieudonné completion mu G admit a paratopological group structure
containing G as a dense topological subgroup? -/
def TychonoffMoscowParatopologicalGroupDieudonneGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → T35Space G → IsMoscowSpace G →
    ∃ (M : Type) (_ : Group M) (_ : TopologicalSpace M) (φ : G →* M),
      IsParatopologicalGroup M ∧ T35Space M ∧ IsDieudonneCompletion G M φ

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.5, Open Problem 6.5.5 (second part), p. 374:
Dieudonné completion of a Tychonoff Moscow paratopological group of countable pseudocharacter. If G
is a Tychonoff Moscow paratopological group of countable pseudocharacter, does its Dieudonné
completion mu G admit a paratopological group structure containing G as a dense subgroup? -/
def TychonoffMoscowCountablePsiParatopologicalGroupDieudonneGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → T35Space G → IsMoscowSpace G →
    topPseudocharacter G ≤ ℵ₀ →
    ∃ (M : Type) (_ : Group M) (_ : TopologicalSpace M) (φ : G →* M),
      IsParatopologicalGroup M ∧ T35Space M ∧ IsDieudonneCompletion G M φ

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.6, Open Problem 6.6.3, p. 377: Topological groups
with Lindelöf Dieudonné completion are PT-groups. If G is a Hausdorff topological group whose
Dieudonné completion mu G is Lindelöf, must G be a PT-group? -/
def LindelofDieudonneCompletionImpliesPTGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G →
    (∀ (M : Type) [TopologicalSpace M] (e : G → M),
      IsDieudonneCompletion G M e → LindelofSpace M) →
    IsPTGroup G

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.6, Open Problem 6.6.5, p. 377: Countably compact
group algebraically generated by two metrizable subspaces. If a countably compact Hausdorff
topological group G is algebraically generated by two metrizable subspaces, must G be metrizable? -/
def CountablyCompactGroupGeneratedByTwoMetrizableIsMetrizable : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (A B : Set G),
    IsTopologicalGroup G → T2Space G → CountablyCompactSpace G →
    MetrizableSpace A → MetrizableSpace B →
    Subgroup.closure (A ∪ B) = ⊤ → MetrizableSpace G

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.6, Open Problem 6.6.7, p. 377: Two pseudocompact
countably tight groups with uncountable tightness product in ZFC. Do there exist in ZFC two
pseudocompact Hausdorff topological groups of countable tightness whose product has uncountable
tightness? -/
def TwoPseudocompactCountablyTightGroupsUncountableTightnessProduct : Prop :=
  ∃ (G H : Type) (_ : Group G) (_ : Group H)
    (_ : TopologicalSpace G) (_ : TopologicalSpace H),
    IsTopologicalGroup G ∧ T2Space G ∧ PseudocompactSpace G ∧ CountablyTightSpace G ∧
    IsTopologicalGroup H ∧ T2Space H ∧ PseudocompactSpace H ∧ CountablyTightSpace H ∧
    ¬ CountablyTightSpace (G × H)

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.6, Open Problem 6.6.8, p. 377: Two pseudocompact
Moscow quasitopological groups with non-pseudocompact product. Do there exist two Tychonoff
pseudocompact Moscow quasitopological groups G and H whose product G x H fails to be pseudocompact?
-/
def TwoPseudocompactMoscowQuasitopologicalGroupsNonPseudocompactProduct : Prop :=
  ∃ (G H : Type) (_ : Group G) (_ : Group H)
    (_ : TopologicalSpace G) (_ : TopologicalSpace H),
    IsQuasitopologicalGroup G ∧ T35Space G ∧ PseudocompactSpace G ∧ IsMoscowSpace G ∧
    IsQuasitopologicalGroup H ∧ T35Space H ∧ PseudocompactSpace H ∧ IsMoscowSpace H ∧
    ¬ PseudocompactSpace (G × H)

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.7, Open Problem 6.7.1, p. 384: Every omega-narrow
topological group is a PT-group. Is every omega-narrow Hausdorff topological group a PT-group
(i.e., does its Dieudonné completion admit a compatible topological group structure)? -/
def OmegaNarrowGroupIsPTGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsOmegaNarrowGroup G → T2Space G → IsPTGroup G

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.7, Open Problem 6.7.2, p. 384: Dieudonné completion
formula for countable products of completion friendly groups. If G = prod_{n in N} G_n is a
countable product of completion friendly Hausdorff topological groups and G is a PT-group, does mu
G = prod_{n in N} mu G_n hold? -/
def CountableProductCompletionFriendlyPTGroupDieudonneFormula : Prop :=
  ∀ (G : ℕ → Type) [∀ n, Group (G n)] [∀ n, TopologicalSpace (G n)],
    (∀ n, IsCompletionFriendly (G n)) → IsPTGroup (∀ n, G n) →
    ∀ (M : ℕ → Type) [∀ n, TopologicalSpace (M n)] (e : ∀ n, G n → M n),
      (∀ n, IsDieudonneCompletion (G n) (M n) (e n)) →
      IsDieudonneCompletion (∀ n, G n) (∀ n, M n) (fun f n => e n (f n))

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.7, Open Problem 6.7.3 (PT-group case), p. 384:
Groups commuting with Dieudonné completion over all PT-groups are locally compact. If G is a
Hausdorff topological group such that mu(G x H) = mu G x mu H holds for every Hausdorff PT-group H,
must G be locally compact? -/
def GroupCommutingDieudonneWithAllPTGroupsLocallyCompact : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G →
    (∀ (H : Type) [Group H] [TopologicalSpace H], IsPTGroup H →
      ∀ (MG MH : Type) [TopologicalSpace MG] [TopologicalSpace MH]
        (eG : G → MG) (eH : H → MH),
        IsDieudonneCompletion G MG eG → IsDieudonneCompletion H MH eH →
        IsDieudonneCompletion (G × H) (MG × MH) (fun p => (eG p.fst, eH p.snd))) →
    LocallyCompactSpace G

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.7, Open Problem 6.7.3 (strong PT-group case), p.
384: Groups commuting with Dieudonné completion over all strong PT-groups are locally compact. If G
is a Hausdorff topological group such that mu(G x H) = mu G x mu H holds for every Hausdorff strong
PT-group H, must G be locally compact? -/
def GroupCommutingDieudonneWithAllStrongPTGroupsLocallyCompact : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G →
    (∀ (H : Type) [Group H] [TopologicalSpace H], IsStrongPTGroup H →
      ∀ (MG MH : Type) [TopologicalSpace MG] [TopologicalSpace MH]
        (eG : G → MG) (eH : H → MH),
        IsDieudonneCompletion G MG eG → IsDieudonneCompletion H MH eH →
        IsDieudonneCompletion (G × H) (MG × MH) (fun p => (eG p.fst, eH p.snd))) →
    LocallyCompactSpace G

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.7, Open Problem 6.7.4, p. 384: Dieudonné
completeness of Tychonoff paratopological groups of countable pseudocharacter. Is every Tychonoff
paratopological group of countable pseudocharacter Dieudonné complete? -/
def TychonoffParatopologicalGroupCountablePsiDieudonneComplete : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → T35Space G → topPseudocharacter G ≤ ℵ₀ →
    IsDieudonneCompleteSpace G

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.7, Open Problem 6.7.5 (o-tightness case), p. 384:
Dieudonné completion formula for products of paratopological groups with countable o-tightness. If
G = prod_{i in I} G_i is a product of Tychonoff paratopological groups whose o-tightness is
countable, does mu G = prod_{i in I} mu G_i hold? -/
def ProductParatopologicalGroupsCountableOTightnessDieudonneFormula : Prop :=
  ∀ (ι : Type) (G : ι → Type) [∀ i, Group (G i)] [∀ i, TopologicalSpace (G i)],
    (∀ i, IsParatopologicalGroup (G i) ∧ T35Space (G i)) →
    HasCountableOTightness (∀ i, G i) →
    ∀ (M : ι → Type) [∀ i, TopologicalSpace (M i)] (e : ∀ i, G i → M i),
      (∀ i, IsDieudonneCompletion (G i) (M i) (e i)) →
      IsDieudonneCompletion (∀ i, G i) (∀ i, M i) (fun f i => e i (f i))

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.7, Open Problem 6.7.5 (cellularity case), p. 384:
Dieudonné completion formula for products of paratopological groups with countable cellularity. If
G = prod_{i in I} G_i is a product of Tychonoff paratopological groups whose cellularity is
countable, does mu G = prod_{i in I} mu G_i hold? -/
def ProductParatopologicalGroupsCountableCellularityDieudonneFormula : Prop :=
  ∀ (ι : Type) (G : ι → Type) [∀ i, Group (G i)] [∀ i, TopologicalSpace (G i)],
    (∀ i, IsParatopologicalGroup (G i) ∧ T35Space (G i)) →
    topCellularity (∀ i, G i) ≤ ℵ₀ →
    ∀ (M : ι → Type) [∀ i, TopologicalSpace (M i)] (e : ∀ i, G i → M i),
      (∀ i, IsDieudonneCompletion (G i) (M i) (e i)) →
      IsDieudonneCompletion (∀ i, G i) (∀ i, M i) (fun f i => e i (f i))

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.8, Open Problem 6.8.1, p. 388: Embedding every
topological group into a Moscow topological group. Can every Hausdorff topological group be
embedded as a topological subgroup of a Hausdorff Moscow topological group? -/
def EveryGroupEmbedsInMoscowGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G →
    ∃ (H : Type) (_ : Group H) (_ : TopologicalSpace H) (φ : G →* H),
      IsTopologicalGroup H ∧ T2Space H ∧ IsMoscowSpace H ∧ IsEmbedding (φ : G → H)

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.8, Open Problem 6.8.2, p. 388: Closed embedding of
every topological group into a Moscow topological group. Can every Hausdorff topological group be
embedded as a closed topological subgroup of a Hausdorff Moscow topological group? -/
def EveryGroupClosedEmbedsInMoscowGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G →
    ∃ (H : Type) (_ : Group H) (_ : TopologicalSpace H) (φ : G →* H),
      IsTopologicalGroup H ∧ T2Space H ∧ IsMoscowSpace H ∧ IsClosedEmbedding (φ : G → H)

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.8, Open Problem 6.8.4, p. 388: Quotient of a Moscow
group by a closed precompact subgroup is Moscow. If G is a Hausdorff Moscow topological group and H
is a closed precompact subgroup of G, must the left coset quotient space G/H be a Moscow space? -/
def MoscowGroupQuotientByClosedPrecompactSubgroupMoscow : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (H : Subgroup G),
    IsTopologicalGroup G → T2Space G → IsMoscowSpace G →
    IsClosed (H : Set G) → IsPrecompactGroup H →
    ∀ (Q : Type) [TopologicalSpace Q] (q : G → Q),
      Topology.IsQuotientMap q → (∀ x y : G, q x = q y ↔ x⁻¹ * y ∈ H) →
      IsMoscowSpace Q

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.9, Open Problem 6.9.1, p. 395: First-countable
Tychonoff paratopological groups are Dieudonné complete. Is every first-countable Tychonoff
paratopological group Dieudonné complete? -/
def FirstCountableTychonoffParatopologicalGroupDieudonneComplete : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → T35Space G → FirstCountableTopology G →
    IsDieudonneCompleteSpace G

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.9, Open Problem 6.9.2 (first part), p. 395:
Homogeneity of the Dieudonné completion of a pointwise pseudocompact paratopological group. If G is
a pointwise pseudocompact Tychonoff paratopological group, must its Dieudonné completion mu G be
homogeneous? -/
def PointwisePseudocompactParatopologicalGroupDieudonneHomogeneous : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → T35Space G → IsPointwisePseudocompact G →
    ∀ (M : Type) [TopologicalSpace M] (e : G → M),
      IsDieudonneCompletion G M e → IsHomogeneousSpace M

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.9, Open Problem 6.9.2 (second part), p. 395:
Homogeneity of the Dieudonné completion of a q-space paratopological group. If G is a Tychonoff
paratopological group that is a q-space, must its Dieudonné completion mu G be homogeneous? -/
def QSpaceParatopologicalGroupDieudonneHomogeneous : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → T35Space G → IsQSpace G →
    ∀ (M : Type) [TopologicalSpace M] (e : G → M),
      IsDieudonneCompletion G M e → IsHomogeneousSpace M

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.9, Open Problem 6.9.3 (first part), p. 395:
Pointwise pseudocompact paratopological groups are Moscow. Is every pointwise pseudocompact
Tychonoff paratopological group a Moscow space? -/
def PointwisePseudocompactParatopologicalGroupMoscow : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → T35Space G → IsPointwisePseudocompact G → IsMoscowSpace G

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.9, Open Problem 6.9.3 (second part), p. 395: q-space
paratopological groups are Moscow. Is every Tychonoff paratopological group that is a q-space a
Moscow space? -/
def QSpaceParatopologicalGroupMoscow : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → T35Space G → IsQSpace G → IsMoscowSpace G

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.9, Open Problem 6.9.3 (third part), p. 395:
Paratopological groups of pointwise countable type are Moscow. Is every Tychonoff paratopological
group of pointwise countable type a Moscow space? -/
def PointwiseCountableTypeParatopologicalGroupMoscow : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → T35Space G → IsPointwiseCountableType G → IsMoscowSpace G

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.9, Open Problem 6.9.4, p. 395: Product of two
q-space topological groups. If G and H are Hausdorff topological groups that are both q-spaces,
must their product G x H be a q-space? -/
def ProductOfTwoQSpaceGroupsIsQSpace : Prop :=
  ∀ (G H : Type) [Group G] [Group H] [TopologicalSpace G] [TopologicalSpace H],
    IsTopologicalGroup G → T2Space G → IsQSpace G →
    IsTopologicalGroup H → T2Space H → IsQSpace H →
    IsQSpace (G × H)

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.10, Open Problem 6.10.1 (bounded, arbitrary
product), p. 406: Arbitrary products of bounded sets in paratopological groups. If B_i is a bounded
subset of a Tychonoff paratopological group G_i for each i in I, must prod_{i in I} B_i be bounded
in prod_{i in I} G_i? -/
def ArbitraryProductBoundedSetsParatopologicalGroups : Prop :=
  ∀ (ι : Type) (G : ι → Type) [∀ i, Group (G i)] [∀ i, TopologicalSpace (G i)]
    (B : ∀ i, Set (G i)),
    (∀ i, IsParatopologicalGroup (G i) ∧ T35Space (G i) ∧ IsBoundedSubset (B i)) →
    IsBoundedSubset {f : ∀ i, G i | ∀ i, f i ∈ B i}

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.10, Open Problem 6.10.1 (bounded, binary product),
p. 406: Binary products of bounded sets in paratopological groups. If B_1 and B_2 are bounded
subsets of Tychonoff paratopological groups G_1 and G_2, must B_1 x B_2 be bounded in G_1 x G_2? -/
def BinaryProductBoundedSetsParatopologicalGroups : Prop :=
  ∀ (G₁ G₂ : Type) [Group G₁] [Group G₂] [TopologicalSpace G₁] [TopologicalSpace G₂]
    (B₁ : Set G₁) (B₂ : Set G₂),
    IsParatopologicalGroup G₁ → T35Space G₁ → IsBoundedSubset B₁ →
    IsParatopologicalGroup G₂ → T35Space G₂ → IsBoundedSubset B₂ →
    IsBoundedSubset (B₁ ×ˢ B₂)

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.10, Open Problem 6.10.1 (C-compact, arbitrary
product), p. 406: Arbitrary products of C-compact sets in paratopological groups. If B_i is a
C-compact subset of a Tychonoff paratopological group G_i for each i in I, must prod_{i in I} B_i
be C-compact in prod_{i in I} G_i? -/
def ArbitraryProductCCompactSetsParatopologicalGroups : Prop :=
  ∀ (ι : Type) (G : ι → Type) [∀ i, Group (G i)] [∀ i, TopologicalSpace (G i)]
    (B : ∀ i, Set (G i)),
    (∀ i, IsParatopologicalGroup (G i) ∧ T35Space (G i) ∧ IsCCompactSubset (B i)) →
    IsCCompactSubset {f : ∀ i, G i | ∀ i, f i ∈ B i}

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.10, Open Problem 6.10.1 (C-compact, binary product),
p. 406: Binary products of C-compact sets in paratopological groups. If B_1 and B_2 are C-compact
subsets of Tychonoff paratopological groups G_1 and G_2, must B_1 x B_2 be C-compact in G_1 x G_2?
-/
def BinaryProductCCompactSetsParatopologicalGroups : Prop :=
  ∀ (G₁ G₂ : Type) [Group G₁] [Group G₂] [TopologicalSpace G₁] [TopologicalSpace G₂]
    (B₁ : Set G₁) (B₂ : Set G₂),
    IsParatopologicalGroup G₁ → T35Space G₁ → IsCCompactSubset B₁ →
    IsParatopologicalGroup G₂ → T35Space G₂ → IsCCompactSubset B₂ →
    IsCCompactSubset (B₁ ×ˢ B₂)

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.10, Open Problem 6.10.2, p. 406: Inverse of a
bounded subset in a paratopological group. If B is a bounded subset of a Tychonoff paratopological
group G, must the set of inverses B^{-1} be bounded in G? -/
def InverseOfBoundedSetParatopologicalGroupBounded : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (B : Set G),
    IsParatopologicalGroup G → T35Space G → IsBoundedSubset B →
    IsBoundedSubset {g : G | g⁻¹ ∈ B}

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.10, Open Problem 6.10.5 (part a), p. 406:
C-compactness of A in the subgroup generated by A in a paratopological group. If A is a C-compact
subset of a Tychonoff paratopological group G, must A remain C-compact in the subgroup `⟨A⟩`
generated by A? -/
def CCompactInGeneratedSubgroupParatopologicalGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (A : Set G),
    IsParatopologicalGroup G → T35Space G → IsCCompactSubset A →
    let S : Set G := Subgroup.closure A
    IsCCompactSubset ((Subtype.val : S → G) ⁻¹' A)

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.10, Open Problem 6.10.5 (part b), p. 406:
C-compactness of A in A * A^{-1} * A in a paratopological group. If A is a C-compact subset of a
Tychonoff paratopological group G, must A remain C-compact in the subspace A A^{-1} A of G? -/
def CCompactInTripleProductParatopologicalGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (A : Set G),
    IsParatopologicalGroup G → T35Space G → IsCCompactSubset A →
    let T : Set G := {g : G | ∃ a ∈ A, ∃ b ∈ A, ∃ c ∈ A, g = a * b⁻¹ * c}
    IsCCompactSubset ((Subtype.val : T → G) ⁻¹' A)

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.10, Open Problem 6.10.5 (part c), p. 406: Every
C-compact subgroup of a paratopological group is pseudocompact. Must every C-compact subgroup of a
Tychonoff paratopological group be pseudocompact? -/
def CCompactSubgroupParatopologicalGroupPseudocompact : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (H : Subgroup G),
    IsParatopologicalGroup G → T35Space G → IsCCompactSubset (H : Set G) →
    PseudocompactSpace (H : Set G)

/-- Arhangel'skii--Tkachenko (2008), Ch. 6, §6.10, Open Problem 6.10.6, p. 406: Stone-Cech closure
of a bounded product of bounded subsets. If A and B are bounded subsets of Tychonoff spaces X and Y
such that A x B is bounded in X x Y, must the canonical map beta(X x Y) -> beta X x beta Y map
cl_{beta(X x Y)}(A x B) homeomorphically (equivalently injectively) onto cl_{beta X}(A) x cl_{beta
Y}(B)? -/
def StoneCechClosureProductBoundedSubsets : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (A : Set X) (B : Set Y),
    T35Space X → T35Space Y →
    IsBoundedSubset A → IsBoundedSubset B → IsBoundedSubset (A ×ˢ B) →
    ∀ π : StoneCech (X × Y) → StoneCech X × StoneCech Y,
      Continuous π →
      (∀ p : X × Y, π (stoneCechUnit p) = (stoneCechUnit p.fst, stoneCechUnit p.snd)) →
      InjOn π (closure (stoneCechUnit '' (A ×ˢ B)))

/-! ### 2. Chapter 7: Free Topological Groups and M-Equivalence -/

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.1, Open Problem 7.1.1 (abelian case), p. 423:
Lindelöf group topology on the free abelian group of the Sorgenfrey line. Does the abstract free
abelian group A_a(S) over the Sorgenfrey line S admit a Hausdorff Lindelöf topological group
topology in which S embeds as a closed subspace? -/
def FreeAbelianGroupSorgenfreyLindelofTopologyClosed : Prop :=
  ∀ (G : Type) [CommGroup G] (ι : SorgenfreyLine → G),
    IsAbstractFreeAbelianGroup SorgenfreyLine G ι →
    ∃ t : TopologicalSpace G,
      @IsTopologicalGroup G t _ ∧ @T2Space G t ∧ @LindelofSpace G t ∧
      @IsClosedEmbedding SorgenfreyLine G _ t ι

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.1, Open Problem 7.1.1 (non-abelian case), p. 423:
Lindelöf group topology on the free group of the Sorgenfrey line. Does the abstract free group
F_a(S) over the Sorgenfrey line S admit a Hausdorff Lindelöf topological group topology in which S
embeds as a closed subspace? -/
def FreeGroupSorgenfreyLindelofTopologyClosed : Prop :=
  ∀ (G : Type) [Group G] (ι : SorgenfreyLine → G),
    IsAbstractFreeGroup SorgenfreyLine G ι →
    ∃ t : TopologicalSpace G,
      @IsTopologicalGroup G t _ ∧ @T2Space G t ∧ @LindelofSpace G t ∧
      @IsClosedEmbedding SorgenfreyLine G _ t ι

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.1, Open Problem 7.1.2, p. 423: Normal group topology
on the free abelian group of a normal space. For every normal T1 space X, does the abstract free
abelian group A_a(X) admit a normal Hausdorff topological group topology in which X embeds as a
closed subspace? -/
def FreeAbelianGroupNormalSpaceNormalTopologyClosed : Prop :=
  ∀ (X G : Type) [TopologicalSpace X] [CommGroup G] (ι : X → G),
    NormalSpace X → T1Space X → IsAbstractFreeAbelianGroup X G ι →
    ∃ t : TopologicalSpace G,
      @IsTopologicalGroup G t _ ∧ @T2Space G t ∧ @NormalSpace G t ∧
      @IsClosedEmbedding X G _ t ι

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.1, Open Problem 7.1.3 (F(X) case), p. 423: Normality
of F(X) when every finite power of X is normal. If X is a Tychonoff space such that X^n is normal
for every natural number n, must the Markov free topological group F(X) be normal? -/
def AllFinitePowersNormalImpliesFreeGroupNormal : Prop :=
  ∀ (X G : Type) [TopologicalSpace X] [Group G] [TopologicalSpace G] (ι : X → G),
    T35Space X → (∀ n : ℕ, NormalSpace (Fin n → X)) →
    IsMarkovFreeTopGroup X G ι → NormalSpace G

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.1, Open Problem 7.1.3 (A(X) case), p. 423: Normality
of A(X) when every finite power of X is normal. If X is a Tychonoff space such that X^n is normal
for every natural number n, must the Markov free abelian topological group A(X) be normal? -/
def AllFinitePowersNormalImpliesFreeAbelianGroupNormal : Prop :=
  ∀ (X G : Type) [TopologicalSpace X] [CommGroup G] [TopologicalSpace G] (ι : X → G),
    T35Space X → (∀ n : ℕ, NormalSpace (Fin n → X)) →
    IsFreeAbelianTopGroup X G ι → NormalSpace G

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.1, Open Problem 7.1.4, p. 423: Paracompactness of
F(X) when every finite power of X is paracompact. If X is a Tychonoff space such that X^n is
paracompact for every natural number n, must the Markov free topological group F(X) be paracompact?
-/
def AllFinitePowersParacompactImpliesFreeGroupParacompact : Prop :=
  ∀ (X G : Type) [TopologicalSpace X] [Group G] [TopologicalSpace G] (ι : X → G),
    T35Space X → (∀ n : ℕ, ParacompactSpace (Fin n → X)) →
    IsMarkovFreeTopGroup X G ι → ParacompactSpace G

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.1, Open Problem 7.1.5 (first part), p. 423:
Sequential group topology on the free abelian group of a sequential space. For every sequential
Tychonoff space X, does the abstract free abelian group A_a(X) admit a Hausdorff sequential
topological group topology inducing the original topology on X? -/
def FreeAbelianGroupSequentialSpaceSequentialTopology : Prop :=
  ∀ (X G : Type) [TopologicalSpace X] [CommGroup G] (ι : X → G),
    T35Space X → SequentialSpace X → IsAbstractFreeAbelianGroup X G ι →
    ∃ t : TopologicalSpace G,
      @IsTopologicalGroup G t _ ∧ @T2Space G t ∧ @SequentialSpace G t ∧
      @IsEmbedding X G _ t ι

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.1, Open Problem 7.1.5 (second part), p. 423:
Sequential group topology on A_a(X) making X closed. For every sequential Tychonoff space X, does
the abstract free abelian group A_a(X) admit a Hausdorff sequential topological group topology in
which X embeds as a closed subspace? -/
def FreeAbelianGroupSequentialSpaceSequentialTopologyClosed : Prop :=
  ∀ (X G : Type) [TopologicalSpace X] [CommGroup G] (ι : X → G),
    T35Space X → SequentialSpace X → IsAbstractFreeAbelianGroup X G ι →
    ∃ t : TopologicalSpace G,
      @IsTopologicalGroup G t _ ∧ @T2Space G t ∧ @SequentialSpace G t ∧
      @IsClosedEmbedding X G _ t ι

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.1, Open Problem 7.1.6, p. 423: Non-discrete
Tychonoff space with extremally disconnected free Boolean group in ZFC. Does there exist in ZFC a
non-discrete Tychonoff space X whose free Boolean topological group A(X)/2A(X) is extremally
disconnected? -/
def FreeBooleanGroupExtremallyDisconnectedNonDiscreteZFC : Prop :=
  ∃ (X G : Type) (_ : TopologicalSpace X) (_ : CommGroup G) (_ : TopologicalSpace G)
    (ι : X → G),
    T35Space X ∧ ¬ DiscreteTopology X ∧
    IsFreeBooleanTopGroup X G ι ∧ ExtremallyDisconnected G

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.1, Open Problem 7.1.8 (normal case), p. 424:
Normality of F(X) implies countable paracompactness of X. If X is a Tychonoff space whose Markov
free topological group F(X) is normal, must X be countably paracompact? -/
def FreeGroupNormalImpliesBaseCountablyParacompact : Prop :=
  ∀ (X G : Type) [TopologicalSpace X] [Group G] [TopologicalSpace G] (ι : X → G),
    T35Space X → IsMarkovFreeTopGroup X G ι → NormalSpace G →
    CountablyParacompactSpace X

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.1, Open Problem 7.1.8 (collectionwise normal case),
p. 424: Collectionwise normality of F(X) implies countable paracompactness of X. If X is a
Tychonoff space whose Markov free topological group F(X) is collectionwise normal, must X be
countably paracompact? -/
def FreeGroupCollectionwiseNormalImpliesBaseCountablyParacompact : Prop :=
  ∀ (X G : Type) [TopologicalSpace X] [Group G] [TopologicalSpace G] (ι : X → G),
    T35Space X → IsMarkovFreeTopGroup X G ι → IsCollectionwiseNormal G →
    CountablyParacompactSpace X

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.1, Open Problem 7.1.9 (a), p. 424: Sequentiality of
F(X) x F(X) when F(X) is sequential. If X is a Tychonoff space and F(X) is sequential, must F(X) x
F(X) be sequential? -/
def FreeGroupSequentialSquareSequential : Prop :=
  ∀ (X G : Type) [TopologicalSpace X] [Group G] [TopologicalSpace G] (ι : X → G),
    T35Space X → IsMarkovFreeTopGroup X G ι → SequentialSpace G →
    SequentialSpace (G × G)

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.1, Open Problem 7.1.9 (b), p. 424: Countable
tightness of F(X) x F(X) when F(X) has countable tightness. If X is a Tychonoff space and F(X) has
countable tightness, must F(X) x F(X) have countable tightness? -/
def FreeGroupCountablyTightSquareCountablyTight : Prop :=
  ∀ (X G : Type) [TopologicalSpace X] [Group G] [TopologicalSpace G] (ι : X → G),
    T35Space X → IsMarkovFreeTopGroup X G ι → CountablyTightSpace G →
    CountablyTightSpace (G × G)

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.1, Open Problem 7.1.9 (c), p. 424: Countable
cellularity of F(X) x F(X) when F(X) has countable cellularity. If X is a Tychonoff space and F(X)
has countable cellularity, must F(X) x F(X) have countable cellularity? -/
def FreeGroupCountableCellularitySquareCountableCellularity : Prop :=
  ∀ (X G : Type) [TopologicalSpace X] [Group G] [TopologicalSpace G] (ι : X → G),
    T35Space X → IsMarkovFreeTopGroup X G ι → topCellularity G ≤ ℵ₀ →
    topCellularity (G × G) ≤ ℵ₀

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.1, Open Problem 7.1.9 (d), p. 424: Normality of F(X)
x F(X) when F(X) is normal. If X is a Tychonoff space and F(X) is normal, must F(X) x F(X) be
normal? -/
def FreeGroupNormalSquareNormal : Prop :=
  ∀ (X G : Type) [TopologicalSpace X] [Group G] [TopologicalSpace G] (ι : X → G),
    T35Space X → IsMarkovFreeTopGroup X G ι → NormalSpace G →
    NormalSpace (G × G)

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.1, Open Problem 7.1.9 (e), p. 424: Paracompactness
of F(X) x F(X) when F(X) is paracompact. If X is a Tychonoff space and F(X) is paracompact, must
F(X) x F(X) be paracompact? -/
def FreeGroupParacompactSquareParacompact : Prop :=
  ∀ (X G : Type) [TopologicalSpace X] [Group G] [TopologicalSpace G] (ι : X → G),
    T35Space X → IsMarkovFreeTopGroup X G ι → ParacompactSpace G →
    ParacompactSpace (G × G)

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.3, Open Problem 7.3.3, p. 446: Extension of a cosmic
group by a CN(2)-group outside CN(2). Does there exist a Hausdorff topological group G outside
CN(2) that is a topological group extension of a cosmic Hausdorff group E by a group H in CN(2)? -/
def CosmicExtensionOfCN2NotInCN2 : Prop :=
  ∃ (E G H : Type) (_ : Group E) (_ : Group G) (_ : Group H)
    (_ : TopologicalSpace E) (_ : TopologicalSpace G) (_ : TopologicalSpace H),
    IsTopologicalGroup E ∧ T2Space E ∧ IsCosmicSpace E ∧
    IsTopologicalGroup G ∧ T2Space G ∧ ¬ IsInCN2 G ∧
    IsInCN2 H ∧ IsTopologicalGroupExtension E G H

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.3, Open Problem 7.3.4, p. 446: Abelian topological
group outside the class CM generated by compact and metrizable groups. Does there exist a Hausdorff
abelian topological group that does not belong to the smallest class CM containing all compact and
metrizable abelian groups and closed under extensions, quotients, and closed subgroups? -/
def AbelianGroupOutsideCMClass : Prop :=
  ∃ (G : Type) (_ : CommGroup G) (_ : TopologicalSpace G),
    IsTopologicalGroup G ∧ T2Space G ∧ ¬ IsInCMClass G

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.3, Open Problem 7.3.5 (first part), p. 446:
Omega-narrow abelian group outside the class CSM generated by compact and second-countable groups.
Does there exist an omega-narrow Hausdorff abelian topological group outside the smallest class CSM
containing all compact and second-countable abelian groups and closed under extensions, quotients,
and closed subgroups? -/
def OmegaNarrowAbelianGroupOutsideCSMClass : Prop :=
  ∃ (G : Type) (_ : CommGroup G) (_ : TopologicalSpace G),
    IsOmegaNarrowGroup G ∧ T2Space G ∧ ¬ IsInCSMClass G

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.3, Open Problem 7.3.5 (second part), p. 446: Every
cosmic abelian topological group belongs to CSM. Does every cosmic Hausdorff abelian topological
group belong to the class CSM? -/
def CosmicAbelianGroupInCSMClass : Prop :=
  ∀ (G : Type) [CommGroup G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → IsCosmicSpace G → IsInCSMClass G

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.4, Open Problem 7.4.1, p. 452: Sigma-compact
non-k_omega space whose free group has the direct limit property in ZFC. Does there exist in ZFC a
sigma-compact Tychonoff space X that is not a k_omega-space, yet whose free topological group F(X)
has the direct limit property? -/
def SigmaCompactNonKOmegaFreeGroupDirectLimitZFC : Prop :=
  ∃ (X G : Type) (_ : TopologicalSpace X) (_ : Group G) (_ : TopologicalSpace G)
    (ι : X → G),
    T35Space X ∧ SigmaCompactSpace X ∧ ¬ IsKOmegaSpace X ∧
    IsMarkovFreeTopGroup X G ι ∧ HasDirectLimitProperty ι

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.4, Open Problem 7.4.2, p. 452: Cosmic non-k_omega
space whose free group has the direct limit property in ZFC. Does there exist in ZFC a cosmic
Tychonoff space X that is not a k_omega-space, yet whose free topological group F(X) has the direct
limit property? -/
def CosmicNonKOmegaFreeGroupDirectLimitZFC : Prop :=
  ∃ (X G : Type) (_ : TopologicalSpace X) (_ : Group G) (_ : TopologicalSpace G)
    (ι : X → G),
    T35Space X ∧ IsCosmicSpace X ∧ ¬ IsKOmegaSpace X ∧
    IsMarkovFreeTopGroup X G ι ∧ HasDirectLimitProperty ι

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.4, Open Problem 7.4.3 (first part), p. 453: Free
Tychonoff paratopological group of a compact Hausdorff space is k_omega. For every compact
Hausdorff space X, is the free Tychonoff paratopological group FPG(X) a k_omega-space (direct limit
of a countable family of compact spaces)? -/
def FreeParatopologicalGroupCompactIsKOmega : Prop :=
  ∀ (X G : Type) [TopologicalSpace X] [Group G] [TopologicalSpace G] (ι : X → G),
    CompactSpace X → T2Space X → IsFreeTychParatopGroup X G ι → IsKOmegaSpace G

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.4, Open Problem 7.4.3 (second part), p. 453: Free
Tychonoff paratopological group of a compact Hausdorff space is sigma-compact. For every compact
Hausdorff space X, is the free Tychonoff paratopological group FPG(X) sigma-compact? -/
def FreeParatopologicalGroupCompactIsSigmaCompact : Prop :=
  ∀ (X G : Type) [TopologicalSpace X] [Group G] [TopologicalSpace G] (ι : X → G),
    CompactSpace X → T2Space X → IsFreeTychParatopGroup X G ι → SigmaCompactSpace G

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.5, Open Problem 7.5.1, p. 455: Characterization of
bounded subsets in free Tychonoff paratopological groups. In the free Tychonoff paratopological
group FPG(X) over a Tychonoff space X, is a subset K bounded in FPG(X) if and only if there exist n
in N and a bounded subset Y of X such that K is contained in the ball of words of length <= n over
Y? -/
def FreeParatopologicalGroupBoundedCharacterization : Prop :=
  ∀ (X G : Type) [TopologicalSpace X] [Group G] [TopologicalSpace G] (ι : X → G)
    (K : Set G),
    T35Space X → IsFreeTychParatopGroup X G ι →
    (IsBoundedSubset K ↔ ∃ (n : ℕ) (Y : Set X), IsBoundedSubset Y ∧ K ⊆ wordBallSub ι Y n)

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.5, Open Problem 7.5.2, p. 456: Sigma-boundedness of
FPG(X) iff X is sigma-bounded. For every Tychonoff space X, is the free Tychonoff paratopological
group FPG(X) sigma-bounded if and only if X is sigma-bounded? -/
def FreeParatopologicalGroupSigmaBoundedIffBase : Prop :=
  ∀ (X G : Type) [TopologicalSpace X] [Group G] [TopologicalSpace G] (ι : X → G),
    T35Space X → IsFreeTychParatopGroup X G ι →
    (IsSigmaBoundedSpace G ↔ IsSigmaBoundedSpace X)

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.5, Open Problem 7.5.3, p. 456: Square of a subset
with countable continuous real images in a topological group. If X is a subset of a Hausdorff
topological group G such that f(X) is countable for every continuous real-valued function f on G,
must f(X * X) also be countable for every continuous f : G -> R? -/
def FunctionallyCountableSubsetSquareInGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (X : Set G),
    IsTopologicalGroup G → T2Space G →
    (∀ f : C(G, ℝ), (f '' X).Countable) →
    ∀ f : C(G, ℝ), (f '' {g : G | ∃ x ∈ X, ∃ y ∈ X, g = x * y}).Countable

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.6, Open Problem 7.6.1, p. 475: Finer
second-countable zero-dimensional group topology on every second-countable group. Does every
second-countable Hausdorff topological group G admit a finer second-countable zero-dimensional
Hausdorff topological group topology? -/
def SecondCountableGroupFinerZeroDimGroupTopology : Prop :=
  ∀ (G : Type) [Group G] [t : TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → SecondCountableTopology G →
    ∃ t' : TopologicalSpace G,
      t' ≤ t ∧ @IsTopologicalGroup G t' _ ∧ @T2Space G t' ∧
      @SecondCountableTopology G t' ∧ @ZeroDimensionalSpace G t'

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.6, Open Problem 7.6.2, p. 475: Metrizable space
whose free topological group has uncountable o-tightness. Does there exist a metrizable space X
whose Markov free topological group F(X) has uncountable o-tightness? -/
def MetrizableSpaceFreeGroupUncountableOTightness : Prop :=
  ∃ (X G : Type) (_ : TopologicalSpace X) (_ : Group G) (_ : TopologicalSpace G)
    (ι : X → G),
    MetrizableSpace X ∧ IsMarkovFreeTopGroup X G ι ∧ ¬ HasCountableOTightness G

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.6, Open Problem 7.6.3, p. 475: Paracompactness of
F(X) for locally compact paracompact spaces. If X is a locally compact paracompact Hausdorff space,
must its Markov free topological group F(X) be paracompact? -/
def LocallyCompactParacompactFreeGroupParacompact : Prop :=
  ∀ (X G : Type) [TopologicalSpace X] [Group G] [TopologicalSpace G] (ι : X → G),
    LocallyCompactSpace X → ParacompactSpace X → T2Space X →
    IsMarkovFreeTopGroup X G ι → ParacompactSpace G

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.6, Open Problem 7.6.4, p. 475: Paracompactness of
F(X) for paracompact p-spaces. If X is a paracompact p-space, must its Markov free topological
group F(X) be paracompact? -/
def ParacompactPSpaceFreeGroupParacompact : Prop :=
  ∀ (X G : Type) [TopologicalSpace X] [Group G] [TopologicalSpace G] (ι : X → G),
    IsParacompactPSpace X → IsMarkovFreeTopGroup X G ι → ParacompactSpace G

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.6, Open Problem 7.6.5, p. 475: Paracompactness of
F(X x Y) for metrizable X and compact Hausdorff Y. If X is a metrizable space and Y is a compact
Hausdorff space, must the Markov free topological group F(X x Y) be paracompact? -/
def MetricTimesCompactFreeGroupParacompact : Prop :=
  ∀ (X Y G : Type) [TopologicalSpace X] [TopologicalSpace Y]
    [Group G] [TopologicalSpace G] (ι : X × Y → G),
    MetrizableSpace X → CompactSpace Y → T2Space Y →
    IsMarkovFreeTopGroup (X × Y) G ι → ParacompactSpace G

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.6, Open Problem 7.6.7, p. 475: Space with
paracompact F(X) but non-paracompact A(X). Does there exist a Tychonoff space X such that F(X) is
paracompact while A(X) is not paracompact? -/
def FreeGroupParacompactFreeAbelianNotParacompact : Prop :=
  ∃ (X GF GA : Type) (_ : TopologicalSpace X)
    (_ : Group GF) (_ : TopologicalSpace GF) (_ : CommGroup GA) (_ : TopologicalSpace GA)
    (ιF : X → GF) (ιA : X → GA),
    T35Space X ∧ IsMarkovFreeTopGroup X GF ιF ∧ IsFreeAbelianTopGroup X GA ιA ∧
    ParacompactSpace GF ∧ ¬ ParacompactSpace GA

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.6, Open Problem 7.6.8, p. 475: Space with
paracompact A(X) but non-paracompact F(X). Does there exist a Tychonoff space X such that A(X) is
paracompact while F(X) is not paracompact? -/
def FreeAbelianParacompactFreeGroupNotParacompact : Prop :=
  ∃ (X GF GA : Type) (_ : TopologicalSpace X)
    (_ : Group GF) (_ : TopologicalSpace GF) (_ : CommGroup GA) (_ : TopologicalSpace GA)
    (ιF : X → GF) (ιA : X → GA),
    T35Space X ∧ IsMarkovFreeTopGroup X GF ιF ∧ IsFreeAbelianTopGroup X GA ιA ∧
    ParacompactSpace GA ∧ ¬ ParacompactSpace GF

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.6, Open Problem 7.6.9, p. 475: Free topological
group of a sigma-closed-metrizable space. If X is a Tychonoff sigma-closed-metrizable space, must
its free topological group F(X) be sigma-closed-metrizable? -/
def SigmaClosedMetrizableFreeGroupSigmaClosedMetrizable : Prop :=
  ∀ (X G : Type) [TopologicalSpace X] [Group G] [TopologicalSpace G] (ι : X → G),
    T35Space X → IsSigmaClosedMetrizable X → IsMarkovFreeTopGroup X G ι →
    IsSigmaClosedMetrizable G

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.6, Open Problem 7.6.10, p. 475; §7.9, Open Problem
7.9.2, p. 498: Free topological group of a first-countable Tychonoff space is Moscow. If X is a
first-countable Tychonoff space, must its Markov free topological group F(X) be a Moscow space? -/
def FirstCountableSpaceFreeGroupMoscow : Prop :=
  ∀ (X G : Type) [TopologicalSpace X] [Group G] [TopologicalSpace G] (ι : X → G),
    T35Space X → FirstCountableTopology X → IsMarkovFreeTopGroup X G ι → IsMoscowSpace G

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.6, Open Problem 7.6.11, p. 475: Free topological
group of a stratifiable space is stratifiable. If X is a stratifiable Tychonoff space, must its
Markov free topological group F(X) be stratifiable? -/
def StratifiableSpaceFreeGroupStratifiable : Prop :=
  ∀ (X G : Type) [TopologicalSpace X] [Group G] [TopologicalSpace G] (ι : X → G),
    T35Space X → IsStratifiableSpace X → IsMarkovFreeTopGroup X G ι →
    IsStratifiableSpace G

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.6, Open Problem 7.6.12, p. 475: Separability of
crowded sigma-closed-discrete spaces with countably tight F(X). If X is a Tychonoff
sigma-closed-discrete space without isolated points such that F(X) has countable tightness, must X
be separable? -/
def SigmaClosedDiscreteCrowdedCountablyTightFreeGroupSeparable : Prop :=
  ∀ (X G : Type) [TopologicalSpace X] [Group G] [TopologicalSpace G] (ι : X → G),
    T35Space X → IsStronglySigmaDiscreteSpace X → (∀ x : X, ¬ IsOpen ({x} : Set X)) →
    IsMarkovFreeTopGroup X G ι → CountablyTightSpace G → SeparableSpace X

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.6, Open Problem 7.6.13, p. 475: Cosmicity of normal
crowded sigma-closed-discrete spaces with countably tight F(X). If X is a normal T1
sigma-closed-discrete space without isolated points such that F(X) has countable tightness, must X
be cosmic? -/
def NormalSigmaClosedDiscreteCrowdedCountablyTightFreeGroupCosmic : Prop :=
  ∀ (X G : Type) [TopologicalSpace X] [Group G] [TopologicalSpace G] (ι : X → G),
    NormalSpace X → T1Space X → IsStronglySigmaDiscreteSpace X →
    (∀ x : X, ¬ IsOpen ({x} : Set X)) →
    IsMarkovFreeTopGroup X G ι → CountablyTightSpace G → IsCosmicSpace X

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.6, Open Problem 7.6.14, p. 475: Preservation of
sigma-discrete networks by free topological groups. If X is a Tychonoff space with a sigma-discrete
network, must its Markov free topological group F(X) also have a sigma-discrete network? -/
def SigmaDiscreteNetworkPreservedByFreeGroup : Prop :=
  ∀ (X G : Type) [TopologicalSpace X] [Group G] [TopologicalSpace G] (ι : X → G),
    T35Space X → HasSigmaDiscreteNetwork X → IsMarkovFreeTopGroup X G ι →
    HasSigmaDiscreteNetwork G

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.6, Open Problem 7.6.16, p. 475: Preservation of
sigma-discreteness by free topological groups. If X is a Tychonoff space that is a countable union
of discrete subspaces, must F(X) also be a countable union of discrete subspaces? -/
def SigmaDiscreteSpaceFreeGroupSigmaDiscrete : Prop :=
  ∀ (X G : Type) [TopologicalSpace X] [Group G] [TopologicalSpace G] (ι : X → G),
    T35Space X → IsSigmaDiscreteSpace X → IsMarkovFreeTopGroup X G ι →
    IsSigmaDiscreteSpace G

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.6, Open Problem 7.6.18, p. 475: Local compactness of
paracompact p-spaces whose free abelian group is a k-space. If X is a paracompact p-space such that
its free abelian topological group A(X) is a k-space, must X be locally compact? -/
def ParacompactPSpaceFreeAbelianKSpaceLocallyCompact : Prop :=
  ∀ (X G : Type) [TopologicalSpace X] [CommGroup G] [TopologicalSpace G] (ι : X → G),
    IsParacompactPSpace X → IsFreeAbelianTopGroup X G ι → IsKSpace G →
    LocallyCompactSpace X

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.9, Open Problem 7.9.1, p. 498: Free topological
group of a pseudo-aleph_1-compact space is a PT-group. If X is a pseudo-aleph_1-compact Tychonoff
space, must its Markov free topological group F(X) be a PT-group? -/
def PseudoAlephOneCompactFreeGroupPTGroup : Prop :=
  ∀ (X G : Type) [TopologicalSpace X] [Group G] [TopologicalSpace G] (ι : X → G),
    T35Space X → IsPseudoAlephOneCompact X → IsMarkovFreeTopGroup X G ι → IsPTGroup G

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.9, Open Problem 7.9.2 (abelian case), p. 498: Free
abelian topological group of a first-countable Tychonoff space is Moscow. If X is a first-countable
Tychonoff space, must its Markov free abelian topological group A(X) be a Moscow space? -/
def FirstCountableSpaceFreeAbelianGroupMoscow : Prop :=
  ∀ (X G : Type) [TopologicalSpace X] [CommGroup G] [TopologicalSpace G] (ι : X → G),
    T35Space X → FirstCountableTopology X → IsFreeAbelianTopGroup X G ι → IsMoscowSpace G

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.9, Open Problem 7.9.3 (F(X) case), p. 498: Free
topological group of a first-countable Tychonoff space is a PT-group. If X is a first-countable
Tychonoff space, must its Markov free topological group F(X) be a PT-group? -/
def FirstCountableSpaceFreeGroupPTGroup : Prop :=
  ∀ (X G : Type) [TopologicalSpace X] [Group G] [TopologicalSpace G] (ι : X → G),
    T35Space X → FirstCountableTopology X → IsMarkovFreeTopGroup X G ι → IsPTGroup G

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.9, Open Problem 7.9.3 (A(X) case), p. 498: Free
abelian topological group of a first-countable Tychonoff space is a PT-group. If X is a
first-countable Tychonoff space, must its Markov free abelian topological group A(X) be a PT-group?
-/
def FirstCountableSpaceFreeAbelianGroupPTGroup : Prop :=
  ∀ (X G : Type) [TopologicalSpace X] [CommGroup G] [TopologicalSpace G] (ι : X → G),
    T35Space X → FirstCountableTopology X → IsFreeAbelianTopGroup X G ι → IsPTGroup G

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.9, Open Problem 7.9.4 (first-countable case), p.
498: C-embedding of F(X) in F(mu X) for first-countable Tychonoff spaces. If X is a first-countable
Tychonoff space, must F(X) be C-embedded in F(mu X) under the canonical embedding? -/
def FirstCountableSpaceFreeGroupCEmbeddedInFreeDieudonne : Prop :=
  ∀ (X MX FX FMX : Type) [TopologicalSpace X] [TopologicalSpace MX]
    [Group FX] [TopologicalSpace FX] [Group FMX] [TopologicalSpace FMX]
    (e : X → MX) (ιX : X → FX) (ιMX : MX → FMX) (φ : FX →* FMX),
    T35Space X → FirstCountableTopology X → IsDieudonneCompletion X MX e →
    IsMarkovFreeTopGroup X FX ιX → IsMarkovFreeTopGroup MX FMX ιMX →
    Continuous φ → (∀ x : X, φ (ιX x) = ιMX (e x)) → IsCEmbedded (range φ)

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.9, Open Problem 7.9.6 (Tychonoff case), p. 499:
Closedness of FPG(X) in Tychonoff paratopological supergroups for Dieudonné complete X. If X is a
Dieudonné complete space and FPG(X) embeds as a topological subgroup H of a Tychonoff
paratopological group G, must H be closed in G? -/
def FreeParatopologicalGroupDieudonneCompleteClosedInTychonoff : Prop :=
  ∀ (X FP G : Type) [TopologicalSpace X] [Group FP] [TopologicalSpace FP]
    [Group G] [TopologicalSpace G] (ι : X → FP) (φ : FP →* G),
    T35Space X → IsDieudonneCompleteSpace X → IsFreeTychParatopGroup X FP ι →
    IsParatopologicalGroup G → T35Space G → IsEmbedding (φ : FP → G) →
    IsClosed (range φ)

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.9, Open Problem 7.9.6 (Hausdorff case), p. 499:
Closedness of FPG(X) in Hausdorff paratopological supergroups for Dieudonné complete X. If X is a
Dieudonné complete space and FPG(X) embeds as a topological subgroup H of a Hausdorff
paratopological group G, must H be closed in G? -/
def FreeParatopologicalGroupDieudonneCompleteClosedInHausdorff : Prop :=
  ∀ (X FP G : Type) [TopologicalSpace X] [Group FP] [TopologicalSpace FP]
    [Group G] [TopologicalSpace G] (ι : X → FP) (φ : FP →* G),
    T35Space X → IsDieudonneCompleteSpace X → IsFreeTychParatopGroup X FP ι →
    IsParatopologicalGroup G → T2Space G → IsEmbedding (φ : FP → G) →
    IsClosed (range φ)

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.10, Open Problem 7.10.1, p. 511: Invariance of
countable compactness under M-equivalence. If X and Y are M-equivalent Tychonoff spaces and X is
countably compact, must Y be countably compact? -/
def MEquivalencePreservesCountableCompactness : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → AreMEquivalent X Y →
    CountablyCompactSpace X → CountablyCompactSpace Y

/-- Arhangel'skii--Tkachenko (2008), Ch. 7, §7.10, Open Problem 7.10.4, p. 511: Uncountable
Tychonoff space whose free abelian group is a continuous image of the Sorgenfrey line. Does there
exist an uncountable Tychonoff space X whose free abelian topological group A(X) is a continuous
image of the Sorgenfrey line? -/
def UncountableSpaceFreeAbelianImageOfSorgenfrey : Prop :=
  ∃ (X G : Type) (_ : TopologicalSpace X) (_ : CommGroup G) (_ : TopologicalSpace G)
    (ι : X → G) (f : SorgenfreyLine → G),
    T35Space X ∧ ¬ Countable X ∧ IsFreeAbelianTopGroup X G ι ∧
    Continuous f ∧ Surjective f

/-! ### 3. Chapter 8: R-Factorizable Topological Groups and Dimension -/

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.1, Open Problem 8.1.2, p. 526: Every paracompact
R-factorizable topological group is Lindelöf. Must every paracompact R-factorizable Hausdorff
topological group be Lindelöf? -/
def ParacompactRFactorizableGroupLindelof : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → ParacompactSpace G → IsRFactorizableGroup G →
    LindelofSpace G

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.1, Open Problem 8.1.3, p. 526: Every topological
group with countable omega-cellularity is R-factorizable in ZFC. Is every Hausdorff topological
group G with countable omega-cellularity (cel_omega(G) <= omega) R-factorizable in ZFC? -/
def CountableOmegaCellularityGroupRFactorizableZFC : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → HasCountableOmegaCellularity G →
    IsRFactorizableGroup G

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.1, Open Problem 8.1.4, p. 526: Topological groups
with caliber aleph_1 are R-factorizable. If G is a Hausdorff topological group for which aleph_1 is
a caliber, must G be R-factorizable? -/
def CaliberAlephOneGroupRFactorizable : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → HasCaliber G OrdinalCombinatorics.OmegaOne →
    IsRFactorizableGroup G

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.1, Open Problem 8.1.5 (general case), p. 526:
R-factorizable group of countable extent that is not Lindelöf in ZFC. Does there exist in ZFC an
R-factorizable Hausdorff topological group of countable extent that fails to be Lindelöf? -/
def RFactorizableCountableExtentNonLindelofZFC : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    IsTopologicalGroup G ∧ T2Space G ∧ IsRFactorizableGroup G ∧
    topExtent G ≤ ℵ₀ ∧ ¬ LindelofSpace G

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.1, Open Problem 8.1.5 (normal case), p. 526: Normal
R-factorizable group of countable extent that is not Lindelöf in ZFC. Does there exist in ZFC a
normal R-factorizable Hausdorff topological group of countable extent that fails to be Lindelöf? -/
def NormalRFactorizableCountableExtentNonLindelofZFC : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    IsTopologicalGroup G ∧ T2Space G ∧ NormalSpace G ∧ IsRFactorizableGroup G ∧
    topExtent G ≤ ℵ₀ ∧ ¬ LindelofSpace G

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.1, Open Problem 8.1.6 (general case), p. 526: Every
topological group of countable extent is R-factorizable. Is every Hausdorff topological group of
countable extent R-factorizable? -/
def CountableExtentGroupRFactorizable : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → topExtent G ≤ ℵ₀ → IsRFactorizableGroup G

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.1, Open Problem 8.1.6 (normal case), p. 526: Every
normal topological group of countable extent is R-factorizable. Is every normal Hausdorff
topological group of countable extent R-factorizable? -/
def NormalCountableExtentGroupRFactorizable : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → NormalSpace G → topExtent G ≤ ℵ₀ →
    IsRFactorizableGroup G

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.1, Open Problem 8.1.7, p. 526: R-factorizability of
A(X) implies R-factorizability of F(X). If X is a Tychonoff space whose free abelian topological
group A(X) is R-factorizable, must its Markov free topological group F(X) also be R-factorizable? -/
def FreeAbelianRFactorizableImpliesFreeGroupRFactorizable : Prop :=
  ∀ (X GF GA : Type) [TopologicalSpace X]
    [Group GF] [TopologicalSpace GF] [CommGroup GA] [TopologicalSpace GA]
    (ιF : X → GF) (ιA : X → GA),
    T35Space X → IsMarkovFreeTopGroup X GF ιF → IsFreeAbelianTopGroup X GA ιA →
    IsRFactorizableGroup GA → IsRFactorizableGroup GF

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.2, Open Problem 8.2.1 (a), p. 531: Countable
cellularity of hereditarily R-factorizable groups. If G is a Hausdorff topological group every
subgroup of which is R-factorizable, must G have countable cellularity? -/
def HereditarilyRFactorizableGroupCountableCellularity : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G →
    (∀ H : Subgroup G, IsRFactorizableGroup H) → topCellularity G ≤ ℵ₀

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.2, Open Problem 8.2.1 (b), p. 531:
Pseudo-aleph_1-compactness of hereditarily R-factorizable groups. If G is a Hausdorff topological
group every subgroup of which is R-factorizable, must G be pseudo-aleph_1-compact? -/
def HereditarilyRFactorizableGroupPseudoAlephOneCompact : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G →
    (∀ H : Subgroup G, IsRFactorizableGroup H) → IsPseudoAlephOneCompact G

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.2, Open Problem 8.2.1 (c), p. 531: Hereditarily
R-factorizable topological groups are Moscow. If G is a Hausdorff topological group every subgroup
of which is R-factorizable, must G be a Moscow space? -/
def HereditarilyRFactorizableGroupMoscow : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G →
    (∀ H : Subgroup G, IsRFactorizableGroup H) → IsMoscowSpace G

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.2, Open Problem 8.2.3, p. 532: Every subgroup of
C_p(X) for compact Hausdorff X is R-factorizable. If X is a compact Hausdorff space, must every
subgroup of the additive topological group C_p(X) be R-factorizable? -/
def CompactSpaceCpEverySubgroupRFactorizable : Prop :=
  ∀ (X G : Type) [TopologicalSpace X] [CommGroup G] [TopologicalSpace G],
    CompactSpace X → T2Space X → IsTopologicalGroup G → T2Space G →
    (∃ e : G ≃ₜ CpSpace X, ∀ a b : G, ∀ x : X,
      (e (a * b)).val x = (e a).val x + (e b).val x) →
    ∀ H : Subgroup G, IsRFactorizableGroup H

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.2, Open Problem 8.2.4, p. 532: First-countable
Hausdorff paratopological group with only constant continuous real functions. Does there exist a
nontrivial first-countable Hausdorff paratopological group on which every continuous real-valued
function is constant? -/
def FirstCountableHausdorffParatopologicalGroupConstantReals : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    Nontrivial G ∧ IsParatopologicalGroup G ∧ T2Space G ∧ FirstCountableTopology G ∧
    ∀ f : C(G, ℝ), ∀ x y : G, f x = f y

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.3, Open Problem 8.3.1, p. 535: Equivalence of
R-factorizability and C-embedding for G_delta-dense subgroups of paratopological groups. For every
G_delta-dense subgroup H of a Tychonoff R-factorizable paratopological group G, is H Tychonoff
R-factorizable if and only if H is C-embedded in G? -/
def GDeltaDenseSubgroupRFactorizableParatopologicalGroupCEmbedded : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (H : Subgroup G),
    IsParatopologicalGroup G → T35Space G → IsTychRFactorizableParatop G →
    IsGDeltaDense (H : Set G) →
    (IsTychRFactorizableParatop H ↔ IsCEmbedded (H : Set G))

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.3, Open Problem 8.3.2, p. 535: Realcompact
topological groups of countable extent embed as closed subgroups of products of second-countable
groups. Is every realcompact Hausdorff topological group of countable extent topologically
isomorphic to a closed subgroup of a product of second-countable Hausdorff topological groups? -/
def RealcompactCountableExtentGroupClosedInProductSecondCountable : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → IsRealcompactSpace G → topExtent G ≤ ℵ₀ →
    ∃ (ι : Type) (H : ι → Type) (_ : ∀ i, Group (H i)) (_ : ∀ i, TopologicalSpace (H i))
      (φ : G →* (∀ i, H i)),
      (∀ i, IsTopologicalGroup (H i) ∧ T2Space (H i) ∧ SecondCountableTopology (H i)) ∧
      IsClosedEmbedding (φ : G → ∀ i, H i)

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.4, Open Problem 8.4.1 (first part), p. 538:
Continuous homomorphic images of R-factorizable groups. If G is an R-factorizable Hausdorff
topological group and f : G -> H is a continuous surjective homomorphism onto a Hausdorff
topological group H, must H be R-factorizable? -/
def HomomorphicImageRFactorizableGroupRFactorizable : Prop :=
  ∀ (G H : Type) [Group G] [Group H] [TopologicalSpace G] [TopologicalSpace H]
    (f : G →* H),
    IsTopologicalGroup G → T2Space G → IsRFactorizableGroup G →
    IsTopologicalGroup H → T2Space H → Continuous f → Surjective f →
    IsRFactorizableGroup H

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.4, Open Problem 8.4.1 (second part), p. 538:
Continuous homomorphic images of hereditarily R-factorizable groups. If G is a Hausdorff
topological group every subgroup of which is R-factorizable and f : G -> H is a continuous
surjective homomorphism onto a Hausdorff group H, must H be R-factorizable? -/
def HomomorphicImageHereditarilyRFactorizableGroupRFactorizable : Prop :=
  ∀ (G H : Type) [Group G] [Group H] [TopologicalSpace G] [TopologicalSpace H]
    (f : G →* H),
    IsTopologicalGroup G → T2Space G → (∀ K : Subgroup G, IsRFactorizableGroup K) →
    IsTopologicalGroup H → T2Space H → Continuous f → Surjective f →
    IsRFactorizableGroup H

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.4, Open Problem 8.4.2, p. 538: Continuous surjection
from a subgroup of a Lindelöf Sigma-group onto Z^c. Does there exist a continuous surjection (not
necessarily a homomorphism) from a subgroup of a Hausdorff Lindelöf Sigma-group onto the product
space Z^c? -/
def SubgroupLindelofSigmaGroupMapsOntoIntPowContinuum : Prop :=
  letI : TopologicalSpace ℤ := ⊥
  ∃ (ι : Type) (G : Type) (_ : Group G) (_ : TopologicalSpace G) (H : Subgroup G)
    (f : H → (ι → ℤ)),
    #ι = 𝔠 ∧ IsTopologicalGroup G ∧ T2Space G ∧ IsLindelofSigmaSpace G ∧
    Continuous f ∧ Surjective f

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.4, Open Problem 8.4.3, p. 538: Continuous
homomorphic images of R-factorizable groups are PT-groups. If a Hausdorff topological group H is a
continuous homomorphic image of an R-factorizable Hausdorff topological group G, must H be a
PT-group? -/
def HomomorphicImageRFactorizableGroupPTGroup : Prop :=
  ∀ (G H : Type) [Group G] [Group H] [TopologicalSpace G] [TopologicalSpace H]
    (f : G →* H),
    IsTopologicalGroup G → T2Space G → IsRFactorizableGroup G →
    IsTopologicalGroup H → T2Space H → Continuous f → Surjective f →
    IsPTGroup H

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.4, Open Problem 8.4.4, p. 538: Quotient groups of
M-factorizable topological groups. Is every Hausdorff quotient group of an M-factorizable
topological group (factorizable over metrizable Hausdorff groups) again M-factorizable? -/
def QuotientOfBigMFactorizableGroupBigMFactorizable : Prop :=
  ∀ (G H : Type) [Group G] [Group H] [TopologicalSpace G] [TopologicalSpace H]
    (q : G →* H),
    IsTopologicalGroup G → T2Space G →
    IsFactorizableOver (fun (K : Type) [TopologicalSpace K] => MetrizableSpace K) G →
    IsTopologicalGroup H → T2Space H → Continuous q → IsOpenMap q → Surjective q →
    IsFactorizableOver (fun (K : Type) [TopologicalSpace K] => MetrizableSpace K) H

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.4, Open Problem 8.4.5 (i = 1), p. 538: T1 quotient
of an R_1-factorizable paratopological group. If H is a T1 quotient paratopological group of an
R_1-factorizable paratopological group G, must H be R_1-factorizable? -/
def QuotientROneFactorizableParatopologicalGroup : Prop :=
  ∀ (G H : Type) [Group G] [Group H] [TopologicalSpace G] [TopologicalSpace H]
    (q : G →* H),
    IsParatopologicalGroup G → IsROneFactorizableParatop G →
    IsParatopologicalGroup H → T1Space H → Continuous q → IsOpenMap q → Surjective q →
    IsROneFactorizableParatop H

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.4, Open Problem 8.4.5 (i = 2), p. 538: Hausdorff
quotient of an R_2-factorizable paratopological group. If H is a Hausdorff quotient paratopological
group of an R_2-factorizable paratopological group G, must H be R_2-factorizable? -/
def QuotientRTwoFactorizableParatopologicalGroup : Prop :=
  ∀ (G H : Type) [Group G] [Group H] [TopologicalSpace G] [TopologicalSpace H]
    (q : G →* H),
    IsParatopologicalGroup G → IsRTwoFactorizableParatop G →
    IsParatopologicalGroup H → T2Space H → Continuous q → IsOpenMap q → Surjective q →
    IsRTwoFactorizableParatop H

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.4, Open Problem 8.4.5 (i = 3), p. 538: Regular T1
quotient of an R_3-factorizable paratopological group. If H is a regular T1 quotient
paratopological group of an R_3-factorizable paratopological group G, must H be R_3-factorizable? -/
def QuotientRThreeFactorizableParatopologicalGroup : Prop :=
  ∀ (G H : Type) [Group G] [Group H] [TopologicalSpace G] [TopologicalSpace H]
    (q : G →* H),
    IsParatopologicalGroup G → IsRThreeFactorizableParatop G →
    IsParatopologicalGroup H → RegularSpace H → T1Space H →
    Continuous q → IsOpenMap q → Surjective q →
    IsRThreeFactorizableParatop H

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.4, Open Problem 8.4.6 (i = 3), p. 538: Continuous
homomorphic image of an R_3-factorizable paratopological group. If a regular T1 paratopological
group H is a continuous homomorphic image of an R_3-factorizable paratopological group G, must H be
R_3-factorizable? -/
def HomomorphicImageRThreeFactorizableParatopologicalGroup : Prop :=
  ∀ (G H : Type) [Group G] [Group H] [TopologicalSpace G] [TopologicalSpace H]
    (f : G →* H),
    IsParatopologicalGroup G → IsRThreeFactorizableParatop G →
    IsParatopologicalGroup H → RegularSpace H → T1Space H →
    Continuous f → Surjective f → IsRThreeFactorizableParatop H

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.5, Open Problem 8.5.1, p. 550: Every R-factorizable
topological group is pseudo-aleph_1-compact. Must every R-factorizable Hausdorff topological group
be pseudo-aleph_1-compact (equivalently, m-factorizable)? -/
def RFactorizableGroupPseudoAlephOneCompact : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → IsRFactorizableGroup G →
    IsPseudoAlephOneCompact G

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.5, Open Problem 8.5.3, p. 550: Product of two
countably cellular R-factorizable groups. Is the product of two R-factorizable Hausdorff
topological groups of countable cellularity always R-factorizable? -/
def ProductTwoCccRFactorizableGroupsRFactorizable : Prop :=
  ∀ (G H : Type) [Group G] [Group H] [TopologicalSpace G] [TopologicalSpace H],
    IsTopologicalGroup G → T2Space G → IsRFactorizableGroup G → topCellularity G ≤ ℵ₀ →
    IsTopologicalGroup H → T2Space H → IsRFactorizableGroup H → topCellularity H ≤ ℵ₀ →
    IsRFactorizableGroup (G × H)

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.5, Open Problem 8.5.5 (sigma-compact case), p. 550:
Product of an R-factorizable group with a sigma-compact group. Is the product of an R-factorizable
Hausdorff topological group with a sigma-compact Hausdorff topological group always R-factorizable?
-/
def ProductRFactorizableAndSigmaCompactGroupRFactorizable : Prop :=
  ∀ (G H : Type) [Group G] [Group H] [TopologicalSpace G] [TopologicalSpace H],
    IsTopologicalGroup G → T2Space G → IsRFactorizableGroup G →
    IsTopologicalGroup H → T2Space H → SigmaCompactSpace H →
    IsRFactorizableGroup (G × H)

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.5, Open Problem 8.5.5 (subgroup case), p. 550:
Product of an R-factorizable group with a subgroup of a sigma-compact group. Is the product of an
R-factorizable Hausdorff topological group with an arbitrary subgroup of a sigma-compact Hausdorff
topological group always R-factorizable? -/
def ProductRFactorizableAndSubgroupSigmaCompactRFactorizable : Prop :=
  ∀ (G K : Type) [Group G] [Group K] [TopologicalSpace G] [TopologicalSpace K]
    (H : Subgroup K),
    IsTopologicalGroup G → T2Space G → IsRFactorizableGroup G →
    IsTopologicalGroup K → T2Space K → SigmaCompactSpace K →
    IsRFactorizableGroup (G × H)

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.5, Open Problem 8.5.7, p. 550: Product of two
R-factorizable groups is a PT-group. Is the product of any two R-factorizable Hausdorff topological
groups always a PT-group? -/
def ProductTwoRFactorizableGroupsPTGroup : Prop :=
  ∀ (G H : Type) [Group G] [Group H] [TopologicalSpace G] [TopologicalSpace H],
    IsTopologicalGroup G → T2Space G → IsRFactorizableGroup G →
    IsTopologicalGroup H → T2Space H → IsRFactorizableGroup H →
    IsPTGroup (G × H)

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.5, Open Problem 8.5.8 (i = 3), p. 550: Product of an
R_3-factorizable paratopological group with a compact group. Is the product of a regular T1
R_3-factorizable paratopological group with a compact Hausdorff topological group always
R_3-factorizable? -/
def ProductRThreeFactorizableParatopologicalAndCompactGroup : Prop :=
  ∀ (G K : Type) [Group G] [Group K] [TopologicalSpace G] [TopologicalSpace K],
    IsParatopologicalGroup G → RegularSpace G → T1Space G → IsRThreeFactorizableParatop G →
    IsTopologicalGroup K → T2Space K → CompactSpace K →
    IsRThreeFactorizableParatop (G × K)

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.5, Open Problem 8.5.9 (i = 3), p. 550: Product of
two separable R_3-factorizable paratopological groups. Is the product of two separable regular T1
R_3-factorizable paratopological groups always R_3-factorizable? -/
def ProductTwoSeparableRThreeFactorizableParatopologicalGroups : Prop :=
  ∀ (G H : Type) [Group G] [Group H] [TopologicalSpace G] [TopologicalSpace H],
    IsParatopologicalGroup G → RegularSpace G → T1Space G → SeparableSpace G →
    IsRThreeFactorizableParatop G →
    IsParatopologicalGroup H → RegularSpace H → T1Space H → SeparableSpace H →
    IsRThreeFactorizableParatop H →
    IsRThreeFactorizableParatop (G × H)

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.5, Open Problem 8.5.10 (first part), p. 550:
Countable union of R-factorizable subgroups is R-factorizable. If a Hausdorff topological group G
is a countable union of R-factorizable subgroups, must G be R-factorizable? -/
def CountableUnionRFactorizableSubgroupsRFactorizable : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (H : ℕ → Subgroup G),
    IsTopologicalGroup G → T2Space G →
    (⋃ n, (H n : Set G)) = univ → (∀ n, IsRFactorizableGroup (H n)) →
    IsRFactorizableGroup G

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.5, Open Problem 8.5.10 (second part), p. 550:
Countable union of R-factorizable subgroups is a PT-group. If a Hausdorff topological group G is a
countable union of R-factorizable subgroups, must G be a PT-group? -/
def CountableUnionRFactorizableSubgroupsPTGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (H : ℕ → Subgroup G),
    IsTopologicalGroup G → T2Space G →
    (⋃ n, (H n : Set G)) = univ → (∀ n, IsRFactorizableGroup (H n)) →
    IsPTGroup G

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.6, Open Problem 8.6.1, p. 561: Two regular
pseudo-aleph_1-compact P-spaces with non-pseudo-aleph_1-compact product in ZFC. Do there exist in
ZFC two regular T1 pseudo-aleph_1-compact P-spaces whose product is not pseudo-aleph_1-compact? -/
def TwoRegularPseudoAlephOneCompactPSpacesNonPseudoProductZFC : Prop :=
  ∃ (X Y : Type) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
    RegularSpace X ∧ T1Space X ∧ IsPSpace X ∧ IsPseudoAlephOneCompact X ∧
    RegularSpace Y ∧ T1Space Y ∧ IsPSpace Y ∧ IsPseudoAlephOneCompact Y ∧
    ¬ IsPseudoAlephOneCompact (X × Y)

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.6, Open Problem 8.6.2, p. 561: Closed embedding of
every regular P-space into an R-factorizable P-group. Is every regular T1 P-space homeomorphic to a
closed subspace of an R-factorizable Hausdorff P-group? -/
def EveryRegularPSpaceClosedInRFactorizablePGroup : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → IsPSpace X →
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (e : X → G),
      IsTopologicalGroup G ∧ T2Space G ∧ IsPSpace G ∧ IsRFactorizableGroup G ∧
      IsClosedEmbedding e

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.6, Open Problem 8.6.4, p. 561: R-factorizable groups
whose countable subsets are closed are m-factorizable. If G is an R-factorizable Hausdorff
topological group in which every countable subset is closed, must G be m-factorizable? -/
def RFactorizableGroupCountableSubsetsClosedIsMFactorizable : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → IsRFactorizableGroup G →
    (∀ C : Set G, C.Countable → IsClosed C) → IsSmallMFactorizable G

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.6, Open Problem 8.6.5, p. 561: Homomorphic images of
R-factorizable groups with all countable subsets closed. If G is an R-factorizable Hausdorff
topological group in which every countable subset is closed and H is a continuous homomorphic image
of G, must H be R-factorizable? -/
def HomomorphicImageRFactorizableCountableClosedIsRFactorizable : Prop :=
  ∀ (G H : Type) [Group G] [Group H] [TopologicalSpace G] [TopologicalSpace H]
    (f : G →* H),
    IsTopologicalGroup G → T2Space G → IsRFactorizableGroup G →
    (∀ C : Set G, C.Countable → IsClosed C) →
    IsTopologicalGroup H → T2Space H → Continuous f → Surjective f →
    IsRFactorizableGroup H

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.6, Open Problem 8.6.6, p. 561: Products of
R-factorizable groups whose countable subsets are closed. If G = prod_{i in I} G_i is a product of
R-factorizable Hausdorff topological groups in each of which every countable subset is closed, must
G be R-factorizable? -/
def ProductRFactorizableGroupsCountableSubsetsClosedRFactorizable : Prop :=
  ∀ (ι : Type) (G : ι → Type) [∀ i, Group (G i)] [∀ i, TopologicalSpace (G i)],
    (∀ i, IsTopologicalGroup (G i) ∧ T2Space (G i) ∧ IsRFactorizableGroup (G i) ∧
      ∀ C : Set (G i), C.Countable → IsClosed C) →
    IsRFactorizableGroup (∀ i, G i)

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.6, Open Problem 8.6.7, p. 561: Continuous
(non-homomorphic) image of an R-factorizable group onto a P-group. If f : G -> H is a continuous
surjection (not necessarily a homomorphism) from an R-factorizable Hausdorff topological group G
onto a Hausdorff P-group H, must H be R-factorizable? -/
def ContinuousImageRFactorizableGroupOntoPGroupRFactorizable : Prop :=
  ∀ (G H : Type) [Group G] [Group H] [TopologicalSpace G] [TopologicalSpace H]
    (f : G → H),
    IsTopologicalGroup G → T2Space G → IsRFactorizableGroup G →
    IsTopologicalGroup H → T2Space H → IsPSpace H →
    Continuous f → Surjective f → IsRFactorizableGroup H

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.6, Open Problem 8.6.8, p. 561: Products of
pseudo-aleph_1-compact paratopological P-groups. Must every product of regular T1
pseudo-aleph_1-compact paratopological P-groups be pseudo-aleph_1-compact? -/
def ProductPseudoAlephOneCompactParatopologicalPGroups : Prop :=
  ∀ (ι : Type) (G : ι → Type) [∀ i, Group (G i)] [∀ i, TopologicalSpace (G i)],
    (∀ i, IsParatopologicalGroup (G i) ∧ RegularSpace (G i) ∧ T1Space (G i) ∧
      IsPSpace (G i) ∧ IsPseudoAlephOneCompact (G i)) →
    IsPseudoAlephOneCompact (∀ i, G i)

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.6, Open Problem 8.6.9 (first part), p. 561:
Embedding regular pseudo-aleph_1-compact paratopological P-groups into products of second-countable
ones. Is every regular T1 pseudo-aleph_1-compact paratopological P-group topologically isomorphic
to a subgroup of a product of second-countable T1 paratopological groups? -/
def RegularPseudoAlephOneCompactParatopologicalPGroupEmbedsProductSecondCountable : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → RegularSpace G → T1Space G →
    IsPSpace G → IsPseudoAlephOneCompact G →
    ∃ (ι : Type) (H : ι → Type) (_ : ∀ i, Group (H i)) (_ : ∀ i, TopologicalSpace (H i))
      (φ : G →* (∀ i, H i)),
      (∀ i, IsParatopologicalGroup (H i) ∧ T1Space (H i) ∧ SecondCountableTopology (H i)) ∧
      IsEmbedding (φ : G → ∀ i, H i)

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.6, Open Problem 8.6.9 (second part), p. 561: Regular
pseudo-aleph_1-compact paratopological P-groups are R_3-factorizable. Must every regular T1
pseudo-aleph_1-compact paratopological P-group be R_3-factorizable? -/
def RegularPseudoAlephOneCompactParatopologicalPGroupRThreeFactorizable : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → RegularSpace G → T1Space G →
    IsPSpace G → IsPseudoAlephOneCompact G → IsRThreeFactorizableParatop G

/-- Each continuous real-valued function factors through a continuous homomorphism to
a Hausdorff Moscow group. The homomorphism is unrestricted on its image. -/
abbrev IsProjectivelyMoscow (G : Type) [Group G] [TopologicalSpace G] : Prop :=
  ∀ f : G → ℝ, Continuous f →
    ∃ (H : Type) (_ : Group H) (_ : TopologicalSpace H) (π : G →* H) (g : H → ℝ),
      IsTopologicalGroup H ∧ T2Space H ∧ IsMoscowSpace H ∧
        Continuous π ∧ Continuous g ∧ ∀ x : G, f x = g (π x)

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.7, Open Problem 8.7.1, p. 565: Every strong PT-group
is projectively Moscow. Is every Hausdorff strong PT-group projectively Moscow (i.e., factorizable
over the class of Hausdorff Moscow topological groups)? -/
def StrongPTGroupProjectivelyMoscow : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsStrongPTGroup G →
    IsProjectivelyMoscow G

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.7, Open Problem 8.7.2, p. 565: Every Raikov-complete
topological group is projectively Moscow. Is every Raikov-complete Hausdorff topological group
projectively Moscow? -/
def RaikovCompleteGroupProjectivelyMoscow : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsRaikovCompleteGroup G →
    IsProjectivelyMoscow G

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.7, Open Problem 8.7.3, p. 565: Every Raikov-complete
abelian topological group is projectively Moscow. Is every Raikov-complete Hausdorff abelian
topological group projectively Moscow? -/
def RaikovCompleteAbelianGroupProjectivelyMoscow : Prop :=
  ∀ (G : Type) [CommGroup G] [TopologicalSpace G],
    IsRaikovCompleteGroup G →
    IsProjectivelyMoscow G

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.7, Open Problem 8.7.4, p. 565: Every abstract group
admitting an omega-narrow topology admits an R-factorizable topology. If an abstract group G admits
an omega-narrow Hausdorff topological group topology, must G also admit an R-factorizable Hausdorff
topological group topology? -/
def OmegaNarrowAdmittingGroupAdmitsRFactorizableTopology : Prop :=
  ∀ (G : Type) [Group G],
    (∃ t : TopologicalSpace G, @IsOmegaNarrowGroup G _ t ∧ @T2Space G t) →
    ∃ t' : TopologicalSpace G,
      @IsTopologicalGroup G t' _ ∧ @T2Space G t' ∧ @IsRFactorizableGroup G _ t'

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.7, Open Problem 8.7.5, p. 565: Omega-narrow groups
are factorizable over groups of weight at most c. Is every omega-narrow Hausdorff topological group
factorizable over the class of Hausdorff topological groups of weight at most 2^{aleph_0}? -/
def OmegaNarrowGroupFactorizableOverWeightAtMostContinuum : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsOmegaNarrowGroup G → T2Space G →
    IsFactorizableOver (fun (H : Type) [TopologicalSpace H] => topWeight H ≤ 𝔠) G

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.8, Open Problem 8.8.1, p. 569: Hartman-Mycielski
connected group of an R-factorizable group. If G is an R-factorizable Hausdorff topological group,
must its Hartman-Mycielski connected group G^bullet be R-factorizable? -/
def HartmanMycielskiOfRFactorizableGroupRFactorizable : Prop :=
  ∀ (G HM : Type) [Group G] [TopologicalSpace G] [Group HM] [TopologicalSpace HM],
    IsTopologicalGroup G → T2Space G → IsRFactorizableGroup G →
    IsHartmanMycielskiGroup G HM → IsRFactorizableGroup HM

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.8, Open Problem 8.8.2, p. 569: Shakhmatov's problem:
coincidence of dim, ind, and Ind for sigma-compact groups. Do the three classical dimension
functions dim (cozero covering dimension), ind, and Ind coincide for every sigma-compact Hausdorff
topological group? -/
def SigmaCompactGroupClassicalDimensionsCoincide : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → SigmaCompactSpace G →
    ∀ n : ℕ,
      (CozeroCoveringDimLe n G ↔ SmallInductiveDimLe n G) ∧
      (SmallInductiveDimLe n G ↔ LargeInductiveDimLe n G)

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.8, Open Problem 8.8.3, p. 569: Zero-dimensional
R_3-factorizable paratopological groups are strongly zero-dimensional. Is every zero-dimensional
(ind G = 0) Tychonoff R_3-factorizable paratopological group strongly zero-dimensional? -/
def ZeroDimRFactorizableParatopologicalGroupStronglyZeroDim : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → T35Space G → IsRThreeFactorizableParatop G →
    SmallInductiveDimLe 0 G → StronglyZeroDimensional G

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.8, Open Problem 8.8.4, p. 569: Zero-dimensional
topological groups of countable cellularity are strongly zero-dimensional. Is every
zero-dimensional (ind G = 0) Hausdorff topological group of countable cellularity strongly
zero-dimensional? -/
def ZeroDimCountableCellularityGroupStronglyZeroDim : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → topCellularity G ≤ ℵ₀ →
    SmallInductiveDimLe 0 G → StronglyZeroDimensional G

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.8, Open Problem 8.8.5, p. 569: Universal
R-factorizable topological group of weight aleph_1. Does there exist an R-factorizable Hausdorff
topological group G of weight aleph_1 containing a topologically isomorphic copy of every
R-factorizable Hausdorff topological group of weight aleph_1? -/
def UniversalRFactorizableGroupWeightAlephOne : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    IsTopologicalGroup G ∧ T2Space G ∧ IsRFactorizableGroup G ∧ topWeight G = ℵ₁ ∧
    ∀ (H : Type) [Group H] [TopologicalSpace H],
      IsTopologicalGroup H → T2Space H → IsRFactorizableGroup H → topWeight H = ℵ₁ →
      ∃ φ : H →* G, IsEmbedding (φ : H → G)

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.8, Open Problem 8.8.6 (sigma-discrete case), p. 569:
Every sigma-discrete topological group is strongly zero-dimensional. Is every sigma-discrete
Hausdorff topological group strongly zero-dimensional? -/
def SigmaDiscreteGroupStronglyZeroDim : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → IsSigmaDiscreteSpace G →
    StronglyZeroDimensional G

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.8, Open Problem 8.8.6 (strongly sigma-discrete
case), p. 569: Every strongly sigma-discrete topological group is strongly zero-dimensional. Is
every strongly sigma-discrete (sigma-closed-discrete) Hausdorff topological group strongly
zero-dimensional? -/
def StronglySigmaDiscreteGroupStronglyZeroDim : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → IsStronglySigmaDiscreteSpace G →
    StronglyZeroDimensional G

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.8, Open Problem 8.8.7, p. 569: Zero-dimensional
subgroup of a countable union of locally compact subgroups. If a Hausdorff topological group G is a
countable union of locally compact subgroups and H is a zero-dimensional (ind H = 0) subgroup of G,
must H be strongly zero-dimensional? -/
def ZeroDimSubgroupCountableUnionLocallyCompactSubgroupsStronglyZeroDim : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (L : ℕ → Subgroup G) (H : Subgroup G),
    IsTopologicalGroup G → T2Space G →
    (⋃ n, (L n : Set G)) = univ → (∀ n, LocallyCompactSpace (L n : Set G)) →
    SmallInductiveDimLe 0 (H : Set G) → StronglyZeroDimensional (H : Set G)

/-! ### 4. Chapter 9: Compactness, Countable Compactness, Bohr Topology, and Extensions -/

/-- Arhangel'skii--Tkachenko (2008), Ch. 9, §9.8, Open Problem 9.8.1, p. 633: Dense countably
compact sequential subgroup in every compact topological group. Does every compact Hausdorff
topological group contain a dense countably compact sequential subgroup? -/
def CompactGroupDenseCountablyCompactSequentialSubgroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → CompactSpace G →
    ∃ H : Subgroup G,
      Dense (H : Set G) ∧ CountablyCompactSpace (H : Set G) ∧ SequentialSpace (H : Set G)

/-- Arhangel'skii--Tkachenko (2008), Ch. 9, §9.8, Open Problem 9.8.2 (second part), p. 633: Dense
countably compact subgroup of countable tightness in every compact group. Does every compact
Hausdorff topological group contain a dense countably compact subgroup of countable tightness? -/
def CompactGroupDenseCountablyCompactCountablyTightSubgroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → CompactSpace G →
    ∃ H : Subgroup G,
      Dense (H : Set G) ∧ CountablyCompactSpace (H : Set G) ∧
      CountablyTightSpace (H : Set G)

/-- Arhangel'skii--Tkachenko (2008), Ch. 9, §9.8, Open Problem 9.8.3, p. 633: Metrizability of
compact continuous images of countably compact sequential groups. If Y is a compact Hausdorff space
that is a continuous image of a countably compact sequential Hausdorff topological group G, must Y
be metrizable? -/
def CompactImageCountablyCompactSequentialGroupMetrizable : Prop :=
  ∀ (G Y : Type) [Group G] [TopologicalSpace G] [TopologicalSpace Y] (f : G → Y),
    IsTopologicalGroup G → T2Space G → CountablyCompactSpace G → SequentialSpace G →
    CompactSpace Y → T2Space Y → Continuous f → Surjective f → MetrizableSpace Y

/-- Arhangel'skii--Tkachenko (2008), Ch. 9, §9.8, Open Problem 9.8.4 (countably compact case), p.
633: Metrizability of compact continuous images of countably compact countably tight groups. If X
is a compact Hausdorff space that is a continuous image of a countably compact Hausdorff
topological group of countable tightness, must X be metrizable? -/
def CompactImageCountablyCompactCountablyTightGroupMetrizable : Prop :=
  ∀ (G X : Type) [Group G] [TopologicalSpace G] [TopologicalSpace X] (f : G → X),
    IsTopologicalGroup G → T2Space G → CountablyCompactSpace G → CountablyTightSpace G →
    CompactSpace X → T2Space X → Continuous f → Surjective f → MetrizableSpace X

/-- Arhangel'skii--Tkachenko (2008), Ch. 9, §9.8, Open Problem 9.8.4 (pseudocompact case), p. 633:
Metrizability of compact continuous images of pseudocompact countably tight groups. If X is a
compact Hausdorff space that is a continuous image of a pseudocompact Hausdorff topological group
of countable tightness, must X be metrizable? -/
def CompactImagePseudocompactCountablyTightGroupMetrizable : Prop :=
  ∀ (G X : Type) [Group G] [TopologicalSpace G] [TopologicalSpace X] (f : G → X),
    IsTopologicalGroup G → T2Space G → PseudocompactSpace G → CountablyTightSpace G →
    CompactSpace X → T2Space X → Continuous f → Surjective f → MetrizableSpace X

/-- Arhangel'skii--Tkachenko (2008), Ch. 9, §9.8, Open Problem 9.8.5 (normal case), p. 633:
Aleph_0-monolithicity of countably compact groups with normal C_p(G). If G is a countably compact
Hausdorff topological group such that C_p(G) is normal, must G be aleph_0-monolithic? -/
def CountablyCompactGroupNormalCpAlephZeroMonolithic : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → CountablyCompactSpace G →
    NormalSpace (CpSpace G) → IsAlephZeroMonolithic G

/-- Arhangel'skii--Tkachenko (2008), Ch. 9, §9.8, Open Problem 9.8.5 (Lindelöf case), p. 633:
Aleph_0-monolithicity of countably compact groups with Lindelöf C_p(G). If G is a countably compact
Hausdorff topological group such that C_p(G) is Lindelöf, must G be aleph_0-monolithic? -/
def CountablyCompactGroupLindelofCpAlephZeroMonolithic : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → CountablyCompactSpace G →
    LindelofSpace (CpSpace G) → IsAlephZeroMonolithic G

/-- Arhangel'skii--Tkachenko (2008), Ch. 9, §9.8, Open Problem 9.8.6 (normal case), p. 633:
Metrizability of separable countably compact groups with normal C_p(G). If G is a separable
countably compact Hausdorff topological group such that C_p(G) is normal, must G be metrizable? -/
def SeparableCountablyCompactGroupNormalCpMetrizable : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → SeparableSpace G → CountablyCompactSpace G →
    NormalSpace (CpSpace G) → MetrizableSpace G

/-- Arhangel'skii--Tkachenko (2008), Ch. 9, §9.8, Open Problem 9.8.6 (Lindelöf case), p. 633:
Metrizability of separable countably compact groups with Lindelöf C_p(G). If G is a separable
countably compact Hausdorff topological group such that C_p(G) is Lindelöf, must G be metrizable? -/
def SeparableCountablyCompactGroupLindelofCpMetrizable : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → SeparableSpace G → CountablyCompactSpace G →
    LindelofSpace (CpSpace G) → MetrizableSpace G

/-- Arhangel'skii--Tkachenko (2008), Ch. 9, §9.8, Open Problem 9.8.7 (normal case), p. 633:
Normality of C_p(G) for countably compact groups of countable tightness. If G is a countably
compact Hausdorff topological group of countable tightness, must C_p(G) be normal? -/
def CountablyCompactCountablyTightGroupCpNormal : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → CountablyCompactSpace G → CountablyTightSpace G →
    NormalSpace (CpSpace G)

/-- Arhangel'skii--Tkachenko (2008), Ch. 9, §9.8, Open Problem 9.8.7 (Lindelöf case), p. 633:
Lindelöfness of C_p(G) for countably compact groups of countable tightness. If G is a countably
compact Hausdorff topological group of countable tightness, must C_p(G) be Lindelöf? -/
def CountablyCompactCountablyTightGroupCpLindelof : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → CountablyCompactSpace G → CountablyTightSpace G →
    LindelofSpace (CpSpace G)

/-- Arhangel'skii--Tkachenko (2008), Ch. 9, §9.8, Open Problem 9.8.8 (normal case), p. 633:
Normality of C_p(G) for hereditarily separable countably compact groups. If G is a hereditarily
separable countably compact Hausdorff topological group, must C_p(G) be normal? -/
def HereditarilySeparableCountablyCompactGroupCpNormal : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → HereditarilySeparableSpace G →
    CountablyCompactSpace G → NormalSpace (CpSpace G)

/-- Arhangel'skii--Tkachenko (2008), Ch. 9, §9.8, Open Problem 9.8.8 (Lindelöf case), p. 633:
Lindelöfness of C_p(G) for hereditarily separable countably compact groups. If G is a hereditarily
separable countably compact Hausdorff topological group, must C_p(G) be Lindelöf? -/
def HereditarilySeparableCountablyCompactGroupCpLindelof : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → HereditarilySeparableSpace G →
    CountablyCompactSpace G → LindelofSpace (CpSpace G)

/-- Arhangel'skii--Tkachenko (2008), Ch. 9, §9.8, Open Problem 9.8.9 (normal case), p. 633:
Normality of C_p(G) for omega-bounded groups of countable tightness. If G is an omega-bounded
Hausdorff topological group of countable tightness, must C_p(G) be normal? -/
def OmegaBoundedCountablyTightGroupCpNormal : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → IsOmegaBoundedSpace G → CountablyTightSpace G →
    NormalSpace (CpSpace G)

/-- Arhangel'skii--Tkachenko (2008), Ch. 9, §9.8, Open Problem 9.8.9 (Lindelöf case), p. 633:
Lindelöfness of C_p(G) for omega-bounded groups of countable tightness. If G is an omega-bounded
Hausdorff topological group of countable tightness, must C_p(G) be Lindelöf? -/
def OmegaBoundedCountablyTightGroupCpLindelof : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → IsOmegaBoundedSpace G → CountablyTightSpace G →
    LindelofSpace (CpSpace G)

/-- Arhangel'skii--Tkachenko (2008), Ch. 9, §9.9, Open Problem 9.9.2, p. 662: Subparacompactness of
the Bohr topology G# forces G countable. If G is an abelian group such that G# (the Bohr topology
on G) is subparacompact, must G be countable? -/
def BohrSubparacompactImpliesCountable : Prop :=
  ∀ (G : Type) [CommGroup G],
    letI : TopologicalSpace G := bohrTopology G
    IsSubparacompact G → Countable G

/-- Arhangel'skii--Tkachenko (2008), Ch. 9, §9.9, Open Problem 9.9.3, p. 662: Every compact
continuous image of G# is dyadic. If G is an abelian group and F is a compact Hausdorff space
admitting a continuous surjection from G#, must F be a dyadic compactum? -/
def CompactContinuousImageOfBohrAbelianDyadic : Prop :=
  ∀ (G : Type) [CommGroup G] (F : Type) [TopologicalSpace F] (f : G → F),
    letI : TopologicalSpace G := bohrTopology G
    CompactSpace F → T2Space F → Continuous f → Surjective f → DyadicSpace F

/-- Arhangel'skii--Tkachenko (2008), Ch. 9, §9.9, Open Problem 9.9.4, p. 662: Left-separatedness of
G# for every infinite abelian group. For every infinite abelian group G, is the Bohr space G#
left-separated? -/
def InfiniteAbelianBohrLeftSeparated : Prop :=
  ∀ (G : Type) [CommGroup G], Infinite G →
    letI : TopologicalSpace G := bohrTopology G
    IsLeftSeparated G

/-- Arhangel'skii--Tkachenko (2008), Ch. 9, §9.9, Open Problem 9.9.6, p. 662: Zero-dimensionality
of precompact abelian groups whose countable subgroups are homomorphic retracts. If G is a
precompact Hausdorff abelian topological group such that every countable subgroup of G is a retract
of G under a continuous homomorphism, must G be zero-dimensional? -/
def PrecompactAbelianCountableSubgroupsHomRetractsZeroDim : Prop :=
  ∀ (G : Type) [CommGroup G] [TopologicalSpace G],
    IsPrecompactGroup G → T2Space G →
    (∀ H : Subgroup G, (H : Set G).Countable →
      ∃ r : G →* H, Continuous r ∧ ∀ h : H, r h.val = h) →
    ZeroDimensionalSpace G

/-- Arhangel'skii--Tkachenko (2008), Ch. 9, §9.9, Open Problem 9.9.7, p. 663: Zero-dimensionality
of precompact torsion abelian groups whose finite subgroups are homomorphic retracts. If G is a
precompact Hausdorff torsion abelian topological group such that every finite subgroup of G is a
retract of G under a continuous homomorphism, must G be zero-dimensional? -/
def PrecompactTorsionAbelianFiniteSubgroupsHomRetractsZeroDim : Prop :=
  ∀ (G : Type) [CommGroup G] [TopologicalSpace G],
    IsPrecompactGroup G → T2Space G →
    (∀ g : G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) →
    (∀ H : Subgroup G, (H : Set G).Finite →
      ∃ r : G →* H, Continuous r ∧ ∀ h : H, r h.val = h) →
    ZeroDimensionalSpace G

/-- Arhangel'skii--Tkachenko (2008), Ch. 9, §9.10, Open Problem 9.10.1, p. 666: Three-space
property for having all compact subsets sequentially compact. If N is a closed normal subgroup of a
Hausdorff topological group G and all compact subsets of N and of G/N are sequentially compact,
must all compact subsets of G be sequentially compact? -/
def ThreeSpacePropertyCompactSubsetsSeqCompact : Prop :=
  ∀ (G Q : Type) [Group G] [Group Q] [TopologicalSpace G] [TopologicalSpace Q]
    (N : Subgroup G) (q : G →* Q),
    IsTopologicalGroup G → T2Space G → IsClosed (N : Set G) → IsNormalSubgroup N →
    IsQuotientGroupMap N q →
    (∀ K : Set (N : Set G), IsCompact K → SeqCompactSpace K) →
    (∀ K : Set Q, IsCompact K → SeqCompactSpace K) →
    ∀ K : Set G, IsCompact K → SeqCompactSpace K

/-- Arhangel'skii--Tkachenko (2008), Ch. 9, §9.10, Open Problem 9.10.2 (first part), p. 666:
Three-space property for having all compact subsets separable. If N is a closed normal subgroup of
a Hausdorff topological group G and all compact subsets of N and of G/N are separable, must all
compact subsets of G be separable? -/
def ThreeSpacePropertyCompactSubsetsSeparable : Prop :=
  ∀ (G Q : Type) [Group G] [Group Q] [TopologicalSpace G] [TopologicalSpace Q]
    (N : Subgroup G) (q : G →* Q),
    IsTopologicalGroup G → T2Space G → IsClosed (N : Set G) → IsNormalSubgroup N →
    IsQuotientGroupMap N q →
    (∀ K : Set (N : Set G), IsCompact K → SeparableSpace K) →
    (∀ K : Set Q, IsCompact K → SeparableSpace K) →
    ∀ K : Set G, IsCompact K → SeparableSpace K

/-- Arhangel'skii--Tkachenko (2008), Ch. 9, §9.10, Open Problem 9.10.2 (second part), p. 666:
Countable cellularity of compact subsets in extensions with separable compact subsets. If N is a
closed normal subgroup of a Hausdorff topological group G and all compact subsets of N and of G/N
are separable, must every compact subset of G have countable cellularity? -/
def ThreeSpacePropertyCompactSubsetsCountableCellularity : Prop :=
  ∀ (G Q : Type) [Group G] [Group Q] [TopologicalSpace G] [TopologicalSpace Q]
    (N : Subgroup G) (q : G →* Q),
    IsTopologicalGroup G → T2Space G → IsClosed (N : Set G) → IsNormalSubgroup N →
    IsQuotientGroupMap N q →
    (∀ K : Set (N : Set G), IsCompact K → SeparableSpace K) →
    (∀ K : Set Q, IsCompact K → SeparableSpace K) →
    ∀ K : Set G, IsCompact K → topCellularity K ≤ ℵ₀

/-- Arhangel'skii--Tkachenko (2008), Ch. 9, §9.10, Open Problem 9.10.3, p. 666: Three-space
property for having all compact subsets Fréchet-Urysohn. If N is a closed normal subgroup of a
Hausdorff topological group G and all compact subsets of N and of G/N are Fréchet-Urysohn, must all
compact subsets of G be Fréchet-Urysohn? -/
def ThreeSpacePropertyCompactSubsetsFrechetUrysohn : Prop :=
  ∀ (G Q : Type) [Group G] [Group Q] [TopologicalSpace G] [TopologicalSpace Q]
    (N : Subgroup G) (q : G →* Q),
    IsTopologicalGroup G → T2Space G → IsClosed (N : Set G) → IsNormalSubgroup N →
    IsQuotientGroupMap N q →
    (∀ K : Set (N : Set G), IsCompact K → FrechetUrysohnSpace K) →
    (∀ K : Set Q, IsCompact K → FrechetUrysohnSpace K) →
    ∀ K : Set G, IsCompact K → FrechetUrysohnSpace K

/-- Arhangel'skii--Tkachenko (2008), Ch. 9, §9.10, Open Problem 9.10.4 (non-metrizable part), p.
666: ZFC three-space failure for metrizability of pseudocompact subspaces. Does there exist in ZFC
a Hausdorff topological group G with a closed normal subgroup N such that all pseudocompact
subspaces of N and of G/N are metrizable, yet G contains a non-metrizable pseudocompact subspace? -/
def ThreeSpaceFailurePseudocompactMetrizableZFC : Prop :=
  ∃ (G Q : Type) (_ : Group G) (_ : Group Q) (_ : TopologicalSpace G) (_ : TopologicalSpace Q)
    (N : Subgroup G) (q : G →* Q),
    IsTopologicalGroup G ∧ T2Space G ∧ IsClosed (N : Set G) ∧ IsNormalSubgroup N ∧
    IsQuotientGroupMap N q ∧
    (∀ P : Set (N : Set G), PseudocompactSpace P → MetrizableSpace P) ∧
    (∀ P : Set Q, PseudocompactSpace P → MetrizableSpace P) ∧
    ∃ P : Set G, PseudocompactSpace P ∧ ¬ MetrizableSpace P

/-- Arhangel'skii--Tkachenko (2008), Ch. 9, §9.10, Open Problem 9.10.4 (non-closed part), p. 666:
ZFC three-space failure for closedness of pseudocompact subspaces from metrizable factors. Does
there exist in ZFC a Hausdorff topological group G with a closed normal subgroup N such that all
pseudocompact subspaces of N and of G/N are metrizable, yet G contains a non-closed pseudocompact
subspace? -/
def ThreeSpaceFailurePseudocompactClosedZFC : Prop :=
  ∃ (G Q : Type) (_ : Group G) (_ : Group Q) (_ : TopologicalSpace G) (_ : TopologicalSpace Q)
    (N : Subgroup G) (q : G →* Q),
    IsTopologicalGroup G ∧ T2Space G ∧ IsClosed (N : Set G) ∧ IsNormalSubgroup N ∧
    IsQuotientGroupMap N q ∧
    (∀ P : Set (N : Set G), PseudocompactSpace P → MetrizableSpace P) ∧
    (∀ P : Set Q, PseudocompactSpace P → MetrizableSpace P) ∧
    ∃ P : Set G, PseudocompactSpace P ∧ ¬ IsClosed P

/-- Arhangel'skii--Tkachenko (2008), Ch. 9, §9.11, Open Problem 9.11.2, p. 674: Embedding every
sequential Tychonoff space into a pseudocompact sequential group. Can every sequential Tychonoff
space be embedded into a pseudocompact sequential Hausdorff topological group? -/
def SequentialTychonoffEmbedsInPseudocompactSequentialGroup : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → SequentialSpace X →
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (e : X → G),
      IsTopologicalGroup G ∧ T2Space G ∧ PseudocompactSpace G ∧ SequentialSpace G ∧
      IsEmbedding e

/-- Arhangel'skii--Tkachenko (2008), Ch. 9, §9.11, Open Problem 9.11.3, p. 674: Product of two
sequential pseudocompact topological groups. Is the product of two sequential pseudocompact
Hausdorff topological groups always a sequential space? -/
def ProductTwoSequentialPseudocompactGroupsSequential : Prop :=
  ∀ (G H : Type) [Group G] [Group H] [TopologicalSpace G] [TopologicalSpace H],
    IsTopologicalGroup G → T2Space G → PseudocompactSpace G → SequentialSpace G →
    IsTopologicalGroup H → T2Space H → PseudocompactSpace H → SequentialSpace H →
    SequentialSpace (G × H)

/-- Arhangel'skii--Tkachenko (2008), Ch. 9, §9.11, Open Problem 9.11.4 (first part), p. 675: Proper
dense pseudocompact subgroup in every non-metrizable pseudocompact quasitopological abelian group.
Does every non-metrizable pseudocompact Tychonoff quasitopological abelian group contain a proper
dense pseudocompact subgroup? -/
def NonMetrizablePseudocompactQuasitopologicalAbelianProperDenseSubgroup : Prop :=
  ∀ (G : Type) [CommGroup G] [TopologicalSpace G],
    IsQuasitopologicalGroup G → T35Space G → PseudocompactSpace G → ¬ MetrizableSpace G →
    ∃ H : Subgroup G, (H : Set G) ≠ univ ∧ Dense (H : Set G) ∧ PseudocompactSpace (H : Set G)

/-- Arhangel'skii--Tkachenko (2008), Ch. 9, §9.11, Open Problem 9.11.4 (second part), p. 675:
Strictly finer pseudocompact quasitopological group topology on non-metrizable abelian ones. Does
every non-metrizable pseudocompact Tychonoff quasitopological abelian group admit a strictly finer
pseudocompact Tychonoff quasitopological group topology? -/
def NonMetrizablePseudocompactQuasitopologicalAbelianFinerTopology : Prop :=
  ∀ (G : Type) [CommGroup G] [t : TopologicalSpace G],
    IsQuasitopologicalGroup G → T35Space G → PseudocompactSpace G → ¬ MetrizableSpace G →
    ∃ t' : TopologicalSpace G,
      t' < t ∧ @IsQuasitopologicalGroup G _ t' ∧ @T35Space G t' ∧ @PseudocompactSpace G t'

/-- Arhangel'skii--Tkachenko (2008), Ch. 9, §9.12, Open Problem 9.12.1 (general case), p. 690:
Consistency of embedding precompact groups without convergent sequences into products of countably
compact groups. Is it consistent with ZFC that every precompact Hausdorff topological group without
nontrivial convergent sequences is topologically isomorphic to a closed subgroup of a product of
countably compact Hausdorff topological groups? -/
def PrecompactNoConvSeqClosedInProductCountablyCompact : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsPrecompactGroup G → T2Space G → ¬ HasNontrivialConvergentSequence G →
    ∃ (ι : Type) (H : ι → Type) (_ : ∀ i, Group (H i)) (_ : ∀ i, TopologicalSpace (H i))
      (φ : G →* (∀ i, H i)),
      (∀ i, IsTopologicalGroup (H i) ∧ T2Space (H i) ∧ CountablyCompactSpace (H i)) ∧
      IsClosedEmbedding (φ : G → ∀ i, H i)

/-- Arhangel'skii--Tkachenko (2008), Ch. 9, §9.12, Open Problem 9.12.1 (abelian case), p. 690:
Consistency of embedding precompact abelian groups without convergent sequences into products of
countably compact abelian groups. Is it consistent with ZFC that every precompact Hausdorff abelian
topological group without nontrivial convergent sequences is topologically isomorphic to a closed
subgroup of a product of countably compact Hausdorff abelian groups? -/
def PrecompactAbelianNoConvSeqClosedInProductCountablyCompact : Prop :=
  ∀ (G : Type) [CommGroup G] [TopologicalSpace G],
    IsPrecompactGroup G → T2Space G → ¬ HasNontrivialConvergentSequence G →
    ∃ (ι : Type) (H : ι → Type) (_ : ∀ i, CommGroup (H i)) (_ : ∀ i, TopologicalSpace (H i))
      (φ : G →* (∀ i, H i)),
      (∀ i, IsTopologicalGroup (H i) ∧ T2Space (H i) ∧ CountablyCompactSpace (H i)) ∧
      IsClosedEmbedding (φ : G → ∀ i, H i)

/-- Arhangel'skii--Tkachenko (2008), Ch. 9, §9.12, Open Problem 9.12.2, p. 691: Consistency of
characterizing closed subgroups of products of countably compact abelian groups by sequential
completeness. Is it consistent with ZFC that a precompact Hausdorff abelian topological group G is
topologically isomorphic to a closed subgroup of a product of countably compact Hausdorff abelian
groups if and only if G is sequentially complete? -/
def PrecompactAbelianSeqCompleteIffClosedInProductCountablyCompact : Prop :=
  ∀ (G : Type) [CommGroup G] [TopologicalSpace G],
    IsPrecompactGroup G → T2Space G →
    (IsSeqCompleteGroup G ↔
      ∃ (ι : Type) (H : ι → Type) (_ : ∀ i, CommGroup (H i)) (_ : ∀ i, TopologicalSpace (H i))
        (φ : G →* (∀ i, H i)),
        (∀ i, IsTopologicalGroup (H i) ∧ T2Space (H i) ∧ CountablyCompactSpace (H i)) ∧
        IsClosedEmbedding (φ : G → ∀ i, H i))

/-- Arhangel'skii--Tkachenko (2008), Ch. 9, §9.12, Open Problem 9.12.3, p. 691: Closed embedding of
every countably compact Tychonoff space into a countably compact group. Can every countably compact
Tychonoff space be embedded as a closed subspace of a countably compact Hausdorff topological
group? -/
def CountablyCompactTychonoffClosedInCountablyCompactGroup : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CountablyCompactSpace X →
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (e : X → G),
      IsTopologicalGroup G ∧ T2Space G ∧ CountablyCompactSpace G ∧ IsClosedEmbedding e

/-- Arhangel'skii--Tkachenko (2008), Ch. 9, §9.12, Open Problem 9.12.6, p. 691: Under MA,
omega-bounded group topology on Z(2)^(omega) + Z(4)^(c). Assuming Martin's Axiom, does the abelian
group Z(2)^(omega) + Z(4)^(c) admit an omega-bounded Hausdorff topological group topology? The
source asks this under MA; the statement here drops that hypothesis, so a proof from it shows the
statement consistent. -/
def MAImpliesZ2OmegaPlusZ4ContinuumOmegaBounded : Prop :=
  ∀ (ι G G₁ G₂ : Type) [CommGroup G] [CommGroup G₁] [CommGroup G₂],
    #ι = 𝔠 → IsCyclicDirectSum ℕ 2 G₁ → IsCyclicDirectSum ι 4 G₂ →
    Nonempty (G ≃* G₁ × G₂) →
    ∃ t : TopologicalSpace G,
      @IsTopologicalGroup G t _ ∧ @T2Space G t ∧ @IsOmegaBoundedSpace G t

/-- Arhangel'skii--Tkachenko (2008), Ch. 9, §9.12, Open Problem 9.12.12, p. 691: Countably compact
countably tight group topology on the free abelian group of size c in ZFC. Does the free abelian
group of cardinality c admit in ZFC a countably compact Hausdorff topological group topology of
countable tightness? -/
def FreeAbelianContinuumCountablyCompactCountablyTightZFC : Prop :=
  ∃ (I G : Type) (_ : CommGroup G) (_ : TopologicalSpace G) (ι : I → G),
    #I = 𝔠 ∧ IsAbstractFreeAbelianGroup I G ι ∧
    IsTopologicalGroup G ∧ T2Space G ∧ CountablyCompactSpace G ∧ CountablyTightSpace G

/-- Arhangel'skii--Tkachenko (2008), Ch. 9, §9.12, Open Problem 9.12.13, p. 691: Precompact
sequential Hausdorff group topology on every infinite abelian group. Does every infinite abelian
group admit a precompact sequential Hausdorff topological group topology? -/
def InfiniteAbelianGroupAdmitsPrecompactSequentialTopology : Prop :=
  ∀ (G : Type) [CommGroup G], Infinite G →
    ∃ t : TopologicalSpace G,
      @IsPrecompactGroup G _ t ∧ @T2Space G t ∧ @SequentialSpace G t

/-- Arhangel'skii--Tkachenko (2008), Ch. 9, §9.12, Open Problem 9.12.14, p. 691: Embedding every
abelian group into a countably compact group of countable tightness. Can every abstract abelian
group be embedded algebraically as a subgroup of a countably compact Hausdorff topological group of
countable tightness? -/
def EveryAbelianGroupSubgroupCountablyCompactCountablyTight : Prop :=
  ∀ (G : Type) [CommGroup G],
    ∃ (H : Type) (_ : Group H) (_ : TopologicalSpace H) (φ : G →* H),
      Injective φ ∧ IsTopologicalGroup H ∧ T2Space H ∧
      CountablyCompactSpace H ∧ CountablyTightSpace H

/-- Arhangel'skii--Tkachenko (2008), Ch. 9, §9.12, Open Problem 9.12.15, p. 691: Omega-bounded
topological group of cardinality c and weight strictly above c in ZFC. Does there exist in ZFC an
omega-bounded Hausdorff topological group G with |G| = c and w(G) > c? -/
def OmegaBoundedGroupCardContinuumWeightGtContinuumZFC : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    IsTopologicalGroup G ∧ T2Space G ∧ IsOmegaBoundedSpace G ∧
    #G = 𝔠 ∧ 𝔠 < topWeight G

/-- Arhangel'skii--Tkachenko (2008), Ch. 9, §9.12, Open Problem 9.12.17, p. 691: Square of a
countably compactable abelian group is countably compactable. If an abelian group G admits a
countably compact Hausdorff topological group topology, must the direct square G x G also admit a
countably compact Hausdorff topological group topology? -/
def CountablyCompactableAbelianGroupSquareCountablyCompactable : Prop :=
  ∀ (G : Type) [CommGroup G],
    (∃ t : TopologicalSpace G,
      @IsTopologicalGroup G t _ ∧ @T2Space G t ∧ @CountablyCompactSpace G t) →
    ∃ t₂ : TopologicalSpace (G × G),
      @IsTopologicalGroup (G × G) t₂ _ ∧ @T2Space (G × G) t₂ ∧
      @CountablyCompactSpace (G × G) t₂

/-- Arhangel'skii--Tkachenko (2008), Ch. 9, §9.12, Open Problem 9.12.20 (sequential case), p. 691:
Every separable countably compact sequential topological group is metrizable. Is every separable
countably compact sequential Hausdorff topological group metrizable? -/
def SeparableCountablyCompactSequentialGroupMetrizable : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → SeparableSpace G → CountablyCompactSpace G →
    SequentialSpace G → MetrizableSpace G

/-- Arhangel'skii--Tkachenko (2008), Ch. 9, §9.12, Open Problem 9.12.20 (Fréchet-Urysohn case), p.
691: Every separable countably compact Fréchet-Urysohn topological group is metrizable. Is every
separable countably compact Fréchet-Urysohn Hausdorff topological group metrizable? -/
def SeparableCountablyCompactFrechetUrysohnGroupMetrizable : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → SeparableSpace G → CountablyCompactSpace G →
    FrechetUrysohnSpace G → MetrizableSpace G

/-! ### 5. Chapter 10: Continuous Actions of Topological Groups on Spaces -/

/-- Arhangel'skii--Tkachenko (2008), Ch. 10, §10.2, Open Problem 10.2.1, p. 715: Glasner's problem:
minimally almost periodic abelian groups are extremely amenable. If G is a Hausdorff abelian
topological group admitting no nontrivial continuous characters into the circle group T, must every
continuous action of G on a nonempty compact Hausdorff space X have a fixed point? -/
def GlasnerMinimallyAlmostPeriodicAbelianFixedPoint : Prop :=
  ∀ (G : Type) [CommGroup G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G →
    (∀ χ : G →* Circle, Continuous χ → ∀ g : G, χ g = 1) →
    ∀ (X : Type) [TopologicalSpace X] (act : G → X → X),
      Nonempty X → CompactSpace X → T2Space X → IsGAction act →
      ∃ a : X, ∀ g : G, act g a = a

/-- Arhangel'skii--Tkachenko (2008), Ch. 10, §10.2, Open Problem 10.2.3 (k_R-space case), p. 715:
Extension of a Moscow group action on a Dieudonné complete k_R-space to mu G. If a Hausdorff Moscow
topological group G acts continuously on a Dieudonné complete k_R-space X, does the action extend
continuously to an action of the Dieudonné completion mu G on X? -/
def MoscowGroupActionDieudonneKRSpaceExtendsToDieudonne : Prop :=
  ∀ (G X : Type) [Group G] [TopologicalSpace G] [TopologicalSpace X] (act : G → X → X),
    IsTopologicalGroup G → T2Space G → IsMoscowSpace G →
    IsDieudonneCompleteSpace X → IsKRSpace X → IsGAction act →
    ∀ (MG : Type) [Group MG] [TopologicalSpace MG] (φ : G →* MG),
      IsTopologicalGroup MG → T2Space MG → IsDieudonneCompletion G MG φ →
      ∃ actM : MG → X → X, IsGAction actM ∧ ∀ g x, actM (φ g) x = act g x

/-- Arhangel'skii--Tkachenko (2008), Ch. 10, §10.2, Open Problem 10.2.3 (locally pseudocompact
case), p. 715: Extension of a Moscow group action on a Dieudonné complete locally pseudocompact
space to mu G. If a Hausdorff Moscow topological group G acts continuously on a Dieudonné complete
locally pseudocompact space X, does the action extend continuously to an action of mu G on X? -/
def MoscowGroupActionDieudonneLocallyPseudocompactExtendsToDieudonne : Prop :=
  ∀ (G X : Type) [Group G] [TopologicalSpace G] [TopologicalSpace X] (act : G → X → X),
    IsTopologicalGroup G → T2Space G → IsMoscowSpace G →
    IsDieudonneCompleteSpace X → T35Space X →
    (∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ PseudocompactSpace (closure U)) →
    IsGAction act →
    ∀ (MG : Type) [Group MG] [TopologicalSpace MG] (φ : G →* MG),
      IsTopologicalGroup MG → T2Space MG → IsDieudonneCompletion G MG φ →
      ∃ actM : MG → X → X, IsGAction actM ∧ ∀ g x, actM (φ g) x = act g x

/-- Arhangel'skii--Tkachenko (2008), Ch. 10, §10.3, Open Problem 10.3.1, p. 722: Compact Hausdorff
space with continuous transitive action of Homeo(I^tau) is dyadic. If tau > omega and the
homeomorphism group Homeo(I^tau) with the compact-open topology acts continuously and transitively
on a compact Hausdorff space X, must X be dyadic? -/
def HomeoTychonoffCubeTransitiveActionCompactDyadic : Prop :=
  ∀ (ι G X : Type) [Group G] [TopologicalSpace G] [TopologicalSpace X] (act : G → X → X),
    ℵ₀ < #ι → IsTopologicalGroup G →
    (∃ e : G ≃ₜ HomeoGroup (ι → Set.Icc (0 : ℝ) 1),
      (∀ x, (e 1).val.fst x = x) ∧
      ∀ a b x, (e (a * b)).val.fst x = (e a).val.fst ((e b).val.fst x)) →
    CompactSpace X → T2Space X → IsGAction act →
    (∀ x y : X, ∃ g : G, act g x = y) → DyadicSpace X

/-- Arhangel'skii--Tkachenko (2008), Ch. 10, §10.3, Open Problem 10.3.2, p. 722:
Second-countability of a compact G-space with second-countable G and X/G. If a second-countable
Hausdorff topological group G acts continuously on a compact Hausdorff space X such that the orbit
space X/G is Hausdorff and second-countable, must X have a countable base? -/
def SecondCountableGroupActionCompactSecondCountableOrbitSpace : Prop :=
  ∀ (G X Q : Type) [Group G] [TopologicalSpace G] [TopologicalSpace X] [TopologicalSpace Q]
    (act : G → X → X) (q : X → Q),
    IsTopologicalGroup G → T2Space G → SecondCountableTopology G →
    CompactSpace X → T2Space X → IsGAction act →
    Topology.IsQuotientMap q → (∀ x y : X, q x = q y ↔ ∃ g : G, act g x = y) →
    T2Space Q → SecondCountableTopology Q → SecondCountableTopology X

/-- Arhangel'skii--Tkachenko (2008), Ch. 10, §10.3, Open Problem 10.3.2, p. 722, with a `T₁`
orbit space: Second-countability of a compact G-space with second-countable G and `T₁`
second-countable X/G. If a second-countable Hausdorff topological group G acts continuously on a
compact Hausdorff space X such that the orbit space X/G is `T₁` and second-countable, must X have
a countable base? This is the book's question under its convention that all spaces are `T₁`;
`SecondCountableGroupActionCompactSecondCountableOrbitSpace` asks it for a Hausdorff orbit space. -/
def SecondCountableGroupActionCompactT1SecondCountableOrbitSpace : Prop :=
  ∀ (G X Q : Type) [Group G] [TopologicalSpace G] [TopologicalSpace X] [TopologicalSpace Q]
    (act : G → X → X) (q : X → Q),
    IsTopologicalGroup G → T2Space G → SecondCountableTopology G →
    CompactSpace X → T2Space X → IsGAction act →
    Topology.IsQuotientMap q → (∀ x y : X, q x = q y ↔ ∃ g : G, act g x = y) →
    T1Space Q → SecondCountableTopology Q → SecondCountableTopology X

/-- Arhangel'skii--Tkachenko (2008), Ch. 10, §10.3, Open Problem 10.3.3 (Dugundji case), p. 722:
Dugundji compactness of a compact G-space for omega-narrow G and second-countable X/G. If an
omega-narrow Hausdorff topological group G acts continuously on a compact Hausdorff space X such
that the orbit space X/G is `T₁` and second-countable, must X be a Dugundji compactum? -/
def OmegaNarrowGroupActionCompactSecondCountableOrbitsDugundji : Prop :=
  ∀ (G X Q : Type) [Group G] [TopologicalSpace G] [TopologicalSpace X] [TopologicalSpace Q]
    (act : G → X → X) (q : X → Q),
    IsOmegaNarrowGroup G → T2Space G → CompactSpace X → T2Space X → IsGAction act →
    Topology.IsQuotientMap q → (∀ x y : X, q x = q y ↔ ∃ g : G, act g x = y) →
    T1Space Q → SecondCountableTopology Q → IsDugundjiCompact X

/-- Arhangel'skii--Tkachenko (2008), Ch. 10, §10.3, Open Problem 10.3.3 (dyadic case), p. 722:
Dyadicity of a compact G-space for omega-narrow G and second-countable X/G. If an omega-narrow
Hausdorff topological group G acts continuously on a compact Hausdorff space X such that the orbit
space X/G is `T₁` and second-countable, must X be a dyadic compactum? -/
def OmegaNarrowGroupActionCompactSecondCountableOrbitsDyadic : Prop :=
  ∀ (G X Q : Type) [Group G] [TopologicalSpace G] [TopologicalSpace X] [TopologicalSpace Q]
    (act : G → X → X) (q : X → Q),
    IsOmegaNarrowGroup G → T2Space G → CompactSpace X → T2Space X → IsGAction act →
    Topology.IsQuotientMap q → (∀ x y : X, q x = q y ↔ ∃ g : G, act g x = y) →
    T1Space Q → SecondCountableTopology Q → DyadicSpace X

/-- Arhangel'skii--Tkachenko (2008), Ch. 10, §10.3, Open Problem 10.3.4 (Tychonoff Dugundji case),
p. 722: Compact G_delta-subsets of Tychonoff paratopological groups are Dugundji. Is every compact
G_delta-subset of a Tychonoff paratopological group a Dugundji compactum? -/
def CompactGDeltaInTychonoffParatopologicalGroupDugundji : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (K : Set G),
    IsParatopologicalGroup G → T35Space G → IsCompact K → K.Nonempty → IsGδ K →
    IsDugundjiCompact K

/-- Arhangel'skii--Tkachenko (2008), Ch. 10, §10.3, Open Problem 10.3.4 (Tychonoff dyadic case), p.
722: Compact G_delta-subsets of Tychonoff paratopological groups are dyadic. Is every compact
G_delta-subset of a Tychonoff paratopological group a dyadic compactum? -/
def CompactGDeltaInTychonoffParatopologicalGroupDyadic : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (K : Set G),
    IsParatopologicalGroup G → T35Space G → IsCompact K → K.Nonempty → IsGδ K →
    DyadicSpace K

/-- Arhangel'skii--Tkachenko (2008), Ch. 10, §10.3, Open Problem 10.3.4 (Hausdorff dyadic case), p.
722: Compact G_delta-subsets of Hausdorff paratopological groups are dyadic. Is every compact
G_delta-subset of a Hausdorff paratopological group a dyadic compactum? -/
def CompactGDeltaInHausdorffParatopologicalGroupDyadic : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (K : Set G),
    IsParatopologicalGroup G → T2Space G → IsCompact K → K.Nonempty → IsGδ K →
    DyadicSpace K

/-- Arhangel'skii--Tkachenko (2008), Ch. 10, §10.3, Open Problem 10.3.5, p. 722:
Second-countability of Lindelöf p-space quotients of countable tightness of omega-balanced groups.
If G is an omega-balanced Hausdorff topological group and H is a closed subgroup of G such that the
left coset space G/H is a Lindelöf p-space of countable tightness, must G/H be second-countable? -/
def OmegaBalancedGroupQuotientLindelofPSpaceCountablyTightSecondCountable : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (H : Subgroup G),
    IsOmegaBalancedGroup G → T2Space G → IsClosed (H : Set G) →
    ∀ (Q : Type) [TopologicalSpace Q] (q : G → Q),
      Topology.IsQuotientMap q → (∀ x y : G, q x = q y ↔ x⁻¹ * y ∈ H) →
      LindelofSpace Q → IsParacompactPSpace Q → CountablyTightSpace Q →
      SecondCountableTopology Q

/-- Arhangel'skii--Tkachenko (2008), Ch. 10, §10.4, Open Problem 10.4.1, p. 732: Submetrizability
lifted across actions of compact metrizable groups. If a compact metrizable topological group G
acts continuously on a Tychonoff space X such that the orbit space X/G is submetrizable, must X be
submetrizable? -/
def CompactMetricGroupActionSubmetrizableOrbitSpace : Prop :=
  ∀ (G X Q : Type) [Group G] [TopologicalSpace G] [TopologicalSpace X] [TopologicalSpace Q]
    (act : G → X → X) (q : X → Q),
    IsTopologicalGroup G → T2Space G → CompactSpace G → MetrizableSpace G →
    T35Space X → IsGAction act →
    Topology.IsQuotientMap q → (∀ x y : X, q x = q y ↔ ∃ g : G, act g x = y) →
    SubmetrizableSpace Q → SubmetrizableSpace X

/-- Arhangel'skii--Tkachenko (2008), Ch. 10, §10.4, Open Problem 10.4.2, p. 732: Countable i-weight
lifted across actions of compact metrizable groups. If a compact metrizable topological group G
acts continuously on a Tychonoff space X such that iw(X/G) <= omega, must iw(X) <= omega? -/
def CompactMetricGroupActionCountableIWeightOrbitSpace : Prop :=
  ∀ (G X Q : Type) [Group G] [TopologicalSpace G] [TopologicalSpace X] [TopologicalSpace Q]
    (act : G → X → X) (q : X → Q),
    IsTopologicalGroup G → T2Space G → CompactSpace G → MetrizableSpace G →
    T35Space X → IsGAction act →
    Topology.IsQuotientMap q → (∀ x y : X, q x = q y ↔ ∃ g : G, act g x = y) →
    HasCountableIWeight Q → HasCountableIWeight X

/-- Arhangel'skii--Tkachenko (2008), Ch. 10, §10.4, Open Problem 10.4.3, p. 732: Dugundji
compactness lifted across compact group actions. If a compact Hausdorff topological group G acts
continuously on a compact Hausdorff space X such that the orbit space X/G is a Dugundji compactum,
must X be a Dugundji compactum? -/
def CompactGroupActionCompactDugundjiOrbitSpace : Prop :=
  ∀ (G X Q : Type) [Group G] [TopologicalSpace G] [TopologicalSpace X] [TopologicalSpace Q]
    (act : G → X → X) (q : X → Q),
    IsTopologicalGroup G → T2Space G → CompactSpace G →
    CompactSpace X → T2Space X → IsGAction act →
    Topology.IsQuotientMap q → (∀ x y : X, q x = q y ↔ ∃ g : G, act g x = y) →
    IsDugundjiCompact Q → IsDugundjiCompact X

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.1, Open Problem 8.1.5 (separable general-case
follow-up to `TBE-OP-1141`), p. 526: Separable R-factorizable group of countable extent that is
not Lindelöf in ZFC. Does there exist in ZFC a separable R-factorizable Hausdorff topological group
of countable extent that fails to be Lindelöf? -/
def SeparableRFactorizableCountableExtentNonLindelofZFC : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    IsTopologicalGroup G ∧ T2Space G ∧ TopologicalSpace.SeparableSpace G ∧
    IsRFactorizableGroup G ∧ topExtent G ≤ ℵ₀ ∧ ¬ LindelofSpace G

/-- Arhangel'skii--Tkachenko (2008), Ch. 8, §8.1, Open Problem 8.1.5 (normal separable follow-up to
`TBE-OP-1522`), p. 526: Normal separable R-factorizable group of countable extent that is not
Lindelöf in ZFC. Does there exist in ZFC a normal separable R-factorizable Hausdorff topological
group of countable extent that fails to be Lindelöf? -/
def NormalSeparableRFactorizableCountableExtentNonLindelofZFC : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    IsTopologicalGroup G ∧ T2Space G ∧ NormalSpace G ∧ TopologicalSpace.SeparableSpace G ∧
    IsRFactorizableGroup G ∧ topExtent G ≤ ℵ₀ ∧ ¬ LindelofSpace G

end TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

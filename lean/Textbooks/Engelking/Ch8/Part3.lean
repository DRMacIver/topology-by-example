/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Engelking.Glossary.Ch8
import Engelking.Ch1.Part1
import Engelking.Ch2.Part3
import Engelking.Ch3.Part2
import Engelking.Ch3.Part5
import Engelking.Ch3.Part6
import Engelking.Ch4.Part2
import Engelking.Ch4.Part3
import Engelking.Ch5.Part1
import Engelking.Ch8.Part1
import Engelking.Ch8.Part2

/-!
# `Engelking.Ch8.Part3` (part 3 of 3)

This module consolidates 44 items of the library, each in its own section, in dependency order:

* `Engelking.Ch8.S8_1.I8_1_D_remark_lemma`
* `Engelking.Ch8.S8_2.I8_2_1`
* `Engelking.Ch8.S8_2.I8_2_10`
* `Engelking.Ch8.S8_2.I8_2_11`
* `Engelking.Ch8.S8_2.I8_2_3`
* `Engelking.Ch8.S8_2.I8_2_4`
* `Engelking.Ch8.S8_2.I8_2_D_theorem_3_4_15_remark`
* `Engelking.Ch8.S8_3.I8_3_2`
* `Engelking.Ch8.S8_3.I8_3_12`
* `Engelking.Ch8.S8_3.I8_3_14`
* `Engelking.Ch8.S8_3.I8_3_16`
* `Engelking.Ch8.S8_3.I8_3_17`
* `Engelking.Ch8.S8_3.I8_3_18`
* `Engelking.Ch8.S8_3.I8_3_19`
* `Engelking.Ch8.S8_3.I8_3_19_restriction_isomorphism`
* `Engelking.Ch8.S8_3.I8_3_3`
* `Engelking.Ch8.S8_3.I8_3_8`
* `Engelking.Ch8.S8_4.I8_4_11`
* `Engelking.Ch8.S8_4.I8_4_8`
* `Engelking.Ch8.S8_4.I8_4_12`
* `Engelking.Ch8.S8_4.I8_4_13`
* `Engelking.Ch8.S8_4.I8_4_14`
* `Engelking.Ch8.S8_4.I8_4_3`
* `Engelking.Ch8.S8_4.I8_4_6`
* `Engelking.Ch8.S8_4.I8_4_9`
* `Engelking.Ch8.S8_4.I8_4_D_P5prime`
* `Engelking.Ch8.S8_4.I8_4_D_SI1`
* `Engelking.Ch8.S8_4.I8_4_D_SI2`
* `Engelking.Ch8.S8_4.I8_4_D_SI3`
* `Engelking.Ch8.S8_4.I8_4_D_SI4`
* `Engelking.Ch8.S8_4.I8_4_D_SI4_general`
* `Engelking.Ch8.S8_4.I8_4_D_SI6`
* `Engelking.Ch8.S8_4.I8_4_D_SI7`
* `Engelking.Ch8.S8_4.I8_4_D_eq9`
* `Engelking.Ch8.S8_4.I8_4_D_prop1`
* `Engelking.Ch8.S8_4.I8_4_D_prop2`
* `Engelking.Ch8.S8_4.I8_4_D_prop3`
* `Engelking.Ch8.S8_4.I8_4_D_proximal_iso_homeomorphism`
* `Engelking.Ch8.S8_4.I8_4_D_proximally_continuous_composition`
* `Engelking.Ch8.S8_4.I8_4_D_proximally_continuous_continuous`
* `Engelking.Ch8.S8_4.I8_4_D_regular`
* `Engelking.Ch8.S8_4.I8_4_D_topological_invariant_proximal`
* `Engelking.Ch8.S8_4.I8_4_D_totally_bounded_induced`
* `Engelking.Ch8.S8_4.I8_4_D_uniform_proximal`

The items collected here come from the raw import described in `lean/Textbooks/Engelking/manifest.yaml`. This
file was assembled by `tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

section I8_1_D_remark_lemma

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.1.D.remark-lemma. Taking the general forms of 8.1.21 and 8.1.18 as hypotheses,
the metrizability conclusion of Lemma 4.4.6 holds for a countable family of bounded continuous
pseudometrics that separates points from non-empty closed sets. The conclusion is that the explicit
weighted sum `∑ᵢ 2⁻ⁱ ρᵢ` is a metric on `X` inducing the topology of `X`. The hypothesis h18_base
takes all three claims of 8.1.18 (base, uniform pseudometrics, and the uniformity), and h18_space
is its space claim. -/
theorem isMetrizable_of_countable_continuous_pseudometrics_of_8_1_21_and_8_1_18
    (h21 : ∀ (Y : Type u) (U : Set (Set (Y × Y))), IsUniformity U →
      (IsMetrizableUniformity U ↔ uniformityWeight U ≤ Cardinal.aleph0.{u}))
    (h18_base : ∀ (Y : Type u) (P : Set (Y → Y → ℝ)), IsUniformPseudometricFamily P →
      (∀ ρ ∈ P, IsPseudometric ρ) →
      IsUniformity (uniformityOfPseudometrics P) ∧
        IsBaseForUniformity (uniformityOfPseudometrics P)
          {V | IsDiagEntourage V ∧ ∃ ρ ∈ P, ∃ i : ℕ, 1 ≤ i ∧ V = pseudoEntourage ρ i} ∧
        (∀ ρ ∈ P, IsUniformPseudometric (uniformityOfPseudometrics P) ρ))
    (h18_space : ∀ (Y : Type u) [TopologicalSpace Y] (P : Set (Y → Y → ℝ)),
      IsUniformPseudometricFamily P → (∀ ρ ∈ P, IsPseudometric ρ) →
      (∀ ρ ∈ P, Continuous (fun p : Y × Y => ρ p.1 p.2)) →
      (∀ (x : Y) (A : Set Y), A.Nonempty → IsClosed A → x ∉ A →
        ∃ ρ ∈ P, 0 < sInf ((fun a => ρ x a) '' A)) →
      IsUniformityOnSpace Y (uniformityOfPseudometrics P))
    {X : Type u} [TopologicalSpace X] [T0Space X] (ρ : ℕ+ → X → X → ℝ)
    (hpm : ∀ i, IsPseudometric (ρ i))
    (hbd : ∀ i, diam (ρ i) univ ≤ ENNReal.ofReal 1)
    (hcont : ∀ i, Continuous fun p : X × X => ρ i p.1 p.2)
    (hsep : ∀ (x : X) (A : Set X), A.Nonempty → IsClosed A → x ∉ A →
      ∃ i, 0 < distPtSet (ρ i) x A) :
    IsMetricOn (fun x y : X => ∑' i : ℕ+, (1 / 2 : ℝ) ^ (i : ℕ) * ρ i x y) := by
  have _h21 := h21; have _h18b := h18_base; have _h18s := h18_space
  have hfun : (fun x y : X => ∑' i : ℕ+, (1 / 2 : ℝ) ^ (i : ℕ) * ρ i x y) =
      seriesPseudometric ρ := by
    funext x y
    simp only [seriesPseudometric, one_div_pow]
  rw [hfun]
  exact isMetricOn_seriesPseudometric_of_countable_continuous_pseudometrics ρ hpm hbd hcont hsep

/-- Engelking 8.1.D.remark-lemma. Taking the general forms of 8.1.21 and 8.1.16 as hypotheses,
the characterization of metrizability in Corollary 5.4.10 holds: a topological space is
metrizable exactly when it is a `T₀`-space with a development whose successive members are
star refinements of each other. -/
theorem isMetrizable_iff_t0_and_exists_development_starRefinement_of_8_1_21_and_8_1_16
    (h21 : ∀ (Y : Type u) (U : Set (Set (Y × Y))), IsUniformity U →
      (IsMetrizableUniformity U ↔ uniformityWeight U ≤ Cardinal.aleph0.{u}))
    (h16_base : ∀ (Y : Type u) [Nonempty Y] (𝒞 : Set (Set (Set Y))), IsUniformCoverCollection 𝒞 →
      (∀ 𝒜 ∈ 𝒞, IsCoverSet 𝒜) → 𝒞.Nonempty →
      IsUniformity (uniformityOfCovers 𝒞) ∧
        IsBaseForUniformity (uniformityOfCovers 𝒞)
          {V | IsDiagEntourage V ∧ ∃ 𝒜 ∈ 𝒞, V = coverEntourage 𝒜} ∧
        𝒞 = uniformCovers (uniformityOfCovers 𝒞))
    (h16_space : ∀ (Y : Type u) [TopologicalSpace Y] (𝒞 : Set (Set (Set Y))),
      IsUniformCoverCollection 𝒞 → (∀ 𝒜 ∈ 𝒞, IsCoverSet 𝒜) → 𝒞.Nonempty →
      (∀ 𝒜 ∈ 𝒞, ∀ A ∈ 𝒜, IsOpen A) →
      (∀ (x : Y) (G : Set Y), IsNbhd x G → ∃ 𝒜 ∈ 𝒞, starOfPointSet 𝒜 x ⊆ G) →
      IsUniformityOnSpace Y (uniformityOfCovers 𝒞))
    (X : Type u) [TopologicalSpace X] :
    IsMetrizable X ↔
      (T0Space X ∧ ∃ W : ℕ → Set (Set X), IsDevelopment W ∧
        ∀ i : ℕ, IsStarRefinementSet (W (i + 1)) (W i)) := by
  have _h21 := h21; have _h16b := h16_base; have _h16s := h16_space
  exact isMetrizable_iff_t0_and_exists_development_starRefinement X

end Engelking

end I8_1_D_remark_lemma

section I8_2_1

open Set Topology
namespace Engelking

universe u v w

/-- Auxiliary: uniform continuity in Engelking's sense agrees with Mathlib's `UniformContinuous`, for
arbitrary universes (the bridge in the glossary is stated only for a common universe). -/
private theorem isUC_iff_uniformContinuous_aux {X : Type*} {Y : Type*} {U : Set (Set (X × X))}
    {V : Set (Set (Y × Y))} (hU : IsUniformity U) (hV : IsUniformity V) {f : X → Y} :
    IsUniformlyContinuous U V f ↔ @UniformContinuous X Y hU.uniformSpace hV.uniformSpace f := by
  rw [@uniformContinuous_def X Y hU.uniformSpace hV.uniformSpace, hU.uniformity_eq, hV.uniformity_eq]
  constructor
  · intro h r hr
    obtain ⟨W, hW, hWr⟩ := (hV.mem_filter_iff).1 hr
    obtain ⟨W', hW', hW'f⟩ := h W hW
    exact Filter.mem_of_superset ((hU.mem_filter_iff).2 ⟨W', hW', subset_rfl⟩)
      fun p hp => hWr (hW'f p.1 p.2 hp)
  · intro h W hW
    obtain ⟨W', hW', hW'f⟩ := (hU.mem_filter_iff).1 (h W ((hV.mem_filter_iff).2 ⟨W, hW, subset_rfl⟩))
    exact ⟨W', hW', fun x x' hx => hW'f hx⟩

/-- Engelking 8.2.1. A map from a uniform space into a Cartesian product of uniform spaces is uniformly
continuous for the product uniformity if and only if each of its coordinate maps is uniformly continuous. -/
theorem isUniformlyContinuous_pi_iff_forall_coordinates {X : Type u} {S : Type v} {Y : S → Type w}
    (U : Set (Set (X × X))) (hU : IsUniformity U)
    (V : ∀ s, Set (Set (Y s × Y s))) (hV : ∀ s, IsUniformity (V s))
    (f : X → ∀ s, Y s) :
    IsUniformlyContinuous U (productUniformity V) f ↔
      ∀ s, IsUniformlyContinuous U (V s) (fun x => f x s) := by
  -- The product uniformity has the same uniformity filter as Mathlib's `Pi` uniform structure,
  -- so the two uniform structures coincide and Mathlib's `uniformContinuous_pi` applies.
  have hP := isUniformity_productUniformity hV
  have hPU : @uniformity (∀ s, Y s) hP.uniformSpace =
      @uniformity (∀ s, Y s) (@Pi.uniformSpace S Y (fun s => (hV s).uniformSpace)) := by
    rw [hP.uniformity_eq]
    exact (uniformity_productUniformity_eq hV).symm
  have hEq : hP.uniformSpace = @Pi.uniformSpace S Y (fun s => (hV s).uniformSpace) :=
    UniformSpace.ext hPU
  rw [isUC_iff_uniformContinuous_aux hU hP, hEq]
  let _ : UniformSpace X := hU.uniformSpace
  let _ : ∀ s, UniformSpace (Y s) := fun s => (hV s).uniformSpace
  exact uniformContinuous_pi.trans
    (forall_congr' fun s => (isUC_iff_uniformContinuous_aux hU (hV s)).symm)

end Engelking

end I8_2_1

section I8_2_10

open Set Topology
namespace Engelking

universe u v

/-- Auxiliary: every point `y` of a uniform space whose topology is induced by `U` has, for each
entourage `V ∈ U`, an open neighbourhood `H` with `H × H ⊆ V`. -/
private theorem exists_nbhd_square_subset_8_2_10 {Y : Type*} [TopologicalSpace Y] {U : Set (Set (Y × Y))}
    (hU : IsUniformity U) (hind : InducedBy U (inferInstance : TopologicalSpace Y))
    (V : Set (Y × Y)) (hV : V ∈ U) (y : Y) :
    ∃ H : Set Y, IsNbhd y H ∧ ∀ a ∈ H, ∀ b ∈ H, (a, b) ∈ V := by
  obtain ⟨W, hW, hWV⟩ := hU.comp V hV
  have hWu : W ∈ @uniformity Y hU.uniformSpace := by
    rw [hU.uniformity_eq]
    exact (hU.mem_filter_iff).2 ⟨W, hW, subset_rfl⟩
  have hball := @SetRel.ball_mem_nhds Y hU.uniformSpace y W hWu
  obtain ⟨H, hHsub, hHo, hyH⟩ := @mem_nhds_iff Y hU.uniformSpace.toTopologicalSpace _ _ |>.1 hball
  refine ⟨H, ⟨(hind H).2 hHo, hyH⟩, fun a ha b hb => hWV ?_⟩
  have ha' : (a, y) ∈ W := hHsub ha
  have hb' : (b, y) ∈ W := hHsub hb
  exact ⟨y, ha', (isDiag_mem_swap_iff (hU.diag W hW) y b).1 hb'⟩

/-- Auxiliary (Engelking 8.2.8, proved here directly): an equicontinuous family with respect to a
uniformity `𝒰` inducing the topology of `Y` is evenly continuous. -/
private theorem isEvenlyContinuousFamily_of_equicontinuous_8_2_10 {X : Type*} [TopologicalSpace X]
    {Y : Type*} [TopologicalSpace Y] (U : Set (Set (Y × Y))) (hU : IsUniformity U)
    (hind : InducedBy U (inferInstance : TopologicalSpace Y)) (F : Set (X → Y))
    (hF : IsEquicontinuousWrt U F) : IsEvenlyContinuousFamily F := by
  intro x y H hH
  -- a ball `B(y, V) ⊆ H` coming from the induced topology
  obtain ⟨V, hV, hballH⟩ := (hind H).1 hH.1 y hH.2
  -- a triangle entourage `W` with `W ∘ W ⊆ V`
  obtain ⟨W, hW, hWV⟩ := hU.comp V hV
  obtain ⟨G, hG, hGW⟩ := hF x W hW
  -- an open neighbourhood `H'` of `y` whose pairs all lie in `W`
  obtain ⟨H', hH'nb, hH'sq⟩ := exists_nbhd_square_subset_8_2_10 hU hind W hW y
  refine ⟨G, H', hG, hH'nb, fun f hf hfx x' hx' => ?_⟩
  have h1 : (y, f x) ∈ W := hH'sq y hH'nb.2 (f x) hfx
  have h2 : (f x, f x') ∈ W := hGW f hf x' hx'
  exact hballH (hWV ⟨f x, h1, h2⟩)

/-- Engelking 8.2.10. Ascoli's theorem. Let `X` be a k-space, `Y` a Tychonoff space and `𝒰` a uniformity on `Y`.
A closed subset `F` of `Y^X = C(X, Y)`, with the compact-open topology, is compact if and only if `F` is
equicontinuous with respect to `𝒰` and, for every `x ∈ X`, the set of values `{f x : f ∈ F}` has compact closure. -/
theorem isCompact_iff_isEquicontinuous_and_pointwise_isCompact_closure {X : Type u} [TopologicalSpace X]
    (hX : IsKSpace X) {Y : Type v} [TopologicalSpace Y] (hY : IsTychonoff Y)
    (U : Set (Set (Y × Y))) (hU : IsUniformityOnSpace Y U)
    (F : Set C(X, Y)) (hF : @IsClosed C(X, Y) ContinuousMap.compactOpen F) :
    @IsCompact C(X, Y) ContinuousMap.compactOpen F ↔
      (IsEquicontinuousWrt U ((fun f : C(X, Y) => (f : X → Y)) '' F) ∧
        ∀ x : X, IsCompact (closure ((fun f : C(X, Y) => f x) '' F))) := by
  obtain ⟨hUu, hind⟩ := hU
  have hYreg : IsRegularSpace Y := by
    obtain ⟨h1, _⟩ := isTychonoff_iff.1 hY
    exact isRegularSpace_iff.2 ⟨h1, inferInstance⟩
  constructor
  · intro hc
    obtain ⟨hEv, hK⟩ :=
      (isCompact_iff_evenlyContinuous_and_compact_closure_image X Y hX hYreg F hF).1 hc
    refine ⟨?_, hK⟩
    refine isEquicontinuousWrt_of_isEvenlyContinuousFamily_of_isCompact_closure hY U hUu hind _ ?_ hEv ?_
    · rintro _ ⟨g, -, rfl⟩
      exact g.continuous
    · intro x
      rw [Set.image_image]
      exact hK x
  · rintro ⟨hEq, hK⟩
    have hEv := isEvenlyContinuousFamily_of_equicontinuous_8_2_10 U hUu hind _ hEq
    exact (isCompact_iff_evenlyContinuous_and_compact_closure_image X Y hX hYreg F hF).2 ⟨hEv, hK⟩

end Engelking

end I8_2_10

section I8_2_11

open Set Topology
namespace Engelking

universe u v

/-- Helper (the closure part of Engelking 3.4.17, with the two spaces allowed in different universes):
the closure of an evenly continuous family of maps into a regular space is evenly continuous. -/
private theorem evenlyContinuous_closure_aux {X : Type*} {Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (hY : IsRegularSpace Y) (F : Set (X → Y))
    (hF : IsEvenlyContinuous F) : IsEvenlyContinuous (closure F) := by
  have : RegularSpace Y := (isRegularSpace_iff.1 hY).2
  intro x0 y0 V hV
  -- a closed neighbourhood `t` of `y0` inside `V`
  obtain ⟨t, ht, htc, htV⟩ := exists_mem_nhds_isClosed_subset (hV.1.mem_nhds hV.2)
  have ht' : IsNbhd y0 (interior t) := ⟨isOpen_interior, mem_interior_iff_mem_nhds.2 ht⟩
  obtain ⟨U, W, hU, hW, hcond⟩ := hF x0 y0 (interior t) ht'
  have hS : IsClosed ({g : X → Y | g x0 ∉ W} ∪ ⋂ u ∈ U, (fun g : X → Y => g u) ⁻¹' t) := by
    refine IsClosed.union ?_ ?_
    · have hc : IsClosed ((fun g : X → Y => g x0) ⁻¹' Wᶜ) :=
        hW.1.isClosed_compl.preimage (continuous_apply x0)
      exact hc
    · exact isClosed_biInter fun u _ => htc.preimage (continuous_apply u)
  have hFS : F ⊆ {g : X → Y | g x0 ∉ W} ∪ ⋂ u ∈ U, (fun g : X → Y => g u) ⁻¹' t := by
    intro f hf
    by_cases h : f x0 ∈ W
    · right
      simp only [mem_iInter, mem_preimage]
      intro u hu
      exact interior_subset (hcond f hf h u hu)
    · left
      exact h
  refine ⟨U, W, hU, hW, fun f hf hfx u hu => ?_⟩
  rcases closure_minimal hFS hS hf with h | h
  · exact absurd hfx h
  · have hu' : f u ∈ t := mem_iInter₂.1 h u hu
    exact htV hu'

/-- Helper: the closure of an evenly continuous family into a regular space consists of continuous maps. -/
private theorem closure_subset_continuous_aux {X : Type*} {Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (hY : IsRegularSpace Y) (F : Set (X → Y))
    (hF : IsEvenlyContinuous F) : closure F ⊆ {f : X → Y | Continuous f} := by
  intro f hf
  exact (evenlyContinuous_closure_aux hY F hF).continuous hf

/-- Engelking 8.2.11. Compactness criterion for closed subsets of the function space `C(X, Y)` with the
compact-open topology, when `X` is a k-space and `Y` is a Tychonoff space with a uniformity `𝒰`.
A closed `F` is compact iff, for every compact `Z ⊆ X`, the restricted family `F|Z` is equicontinuous
(with respect to `𝒰`), and for every `x ∈ X` the set of values `{f x : f ∈ F}` has compact closure.
Equicontinuity of the restrictions is measured with the given uniformity `𝒰` on `Y`. -/
theorem isCompact_iff_restrict_isEquicontinuous_and_pointwise_isCompact_closure {X : Type u}
    [TopologicalSpace X] (hX : IsKSpace X) {Y : Type v} [TopologicalSpace Y] (hY : IsTychonoff Y)
    (U : Set (Set (Y × Y))) (hU : IsUniformityOnSpace Y U)
    (F : Set C(X, Y)) (hF : @IsClosed C(X, Y) ContinuousMap.compactOpen F) :
    @IsCompact C(X, Y) ContinuousMap.compactOpen F ↔
      ((∀ Z : Set X, IsCompact Z →
          IsEquicontinuousWrt U (restrictFamily ((fun f : C(X, Y) => (f : X → Y)) '' F) Z)) ∧
        ∀ x : X, IsCompact (closure ((fun f : C(X, Y) => f x) '' F))) := by
  have hYreg : IsRegularSpace Y := by
    obtain ⟨h1, h2⟩ := isTychonoff_iff.1 hY
    exact isRegularSpace_iff.2 ⟨h1, inferInstance⟩
  constructor
  · intro hc
    obtain ⟨hEC, hK⟩ :=
      (isCompact_iff_evenlyContinuous_and_compact_closure_image X Y hX hYreg F hF).1 hc
    refine ⟨fun Z _ => ?_, hK⟩
    -- the restricted family is evenly continuous (as in 3.4.21)
    have hEZ : IsEvenlyContinuous (restrictFamily ((fun f : C(X, Y) => (f : X → Y)) '' F) Z) := by
      intro x y V hV
      obtain ⟨U', W, hU', hW, h⟩ := hEC x.1 y V hV
      refine ⟨Subtype.val ⁻¹' U', W, ⟨hU'.1.preimage continuous_subtypeVal, hU'.2⟩, hW, ?_⟩
      rintro _ ⟨f, hf, rfl⟩ hfW u hu
      exact h f hf hfW u hu
    have hcompZ : ∀ z : Z, IsCompact (closure ((fun g : Z → Y => g z) ''
        restrictFamily ((fun f : C(X, Y) => (f : X → Y)) '' F) Z)) := by
      intro z
      have himg : (fun g : Z → Y => g z) ''
          restrictFamily ((fun f : C(X, Y) => (f : X → Y)) '' F) Z =
          (fun f : C(X, Y) => f z.1) '' F := by
        simp only [restrictFamily, Set.image_image]
      rw [himg]
      exact hK z.1
    exact isEquicontinuousWrt_of_isEvenlyContinuousFamily_of_isCompact_closure hY U hU.1 hU.2
      (restrictFamily ((fun f : C(X, Y) => (f : X → Y)) '' F) Z)
      (fun g hg => hEZ.continuous hg) hEZ hcompZ
  · rintro ⟨hA, hK⟩
    -- each restriction is evenly continuous, by 8.2.8 applied to the restricted maps
    have hA' : ∀ Z : Set X, IsCompact Z →
        IsEvenlyContinuous (restrictFamily ((fun f : C(X, Y) => (f : X → Y)) '' F) Z) := by
      intro Z hZ
      let Fz : Set C(Z, Y) := (fun f : C(X, Y) =>
        (⟨fun z : Z => f z, f.continuous.comp continuous_subtypeVal⟩ : C(Z, Y))) '' F
      have hE : (fun f : C(Z, Y) => (f : Z → Y)) '' Fz =
          restrictFamily ((fun f : C(X, Y) => (f : X → Y)) '' F) Z := by
        simp only [Fz, restrictFamily, Set.image_image]
        rfl
      have hI : IsEquicontinuousWrt U ((fun f : C(Z, Y) => (f : Z → Y)) '' Fz) := by
        rw [hE]
        exact hA Z hZ
      have hev := isEvenlyContinuousFamily_of_isEquicontinuousWrt hY U hU Fz hI
      rw [hE] at hev
      exact hev
    have hX2 : T2Space X := hX.1
    -- Restrictions of the values of `closure` to compact sets.
    have hres : ∀ (Z : Set X) (h : X → Y), h ∈ closure ((fun f : C(X, Y) => (f : X → Y)) '' F) →
        (fun z : Z => h z) ∈ closure (restrictFamily ((fun f : C(X, Y) => (f : X → Y)) '' F) Z) := by
      intro Z h hh
      have hc : Continuous (fun k : X → Y => fun z : Z => k z) :=
        continuous_pi fun z => continuous_apply (z : X)
      exact image_closure_subset_closure_image hc ⟨h, hh, rfl⟩
    -- The closure of the family in `Y^X` (product topology) is compact.
    have hcl : IsCompact (closure ((fun f : C(X, Y) => (f : X → Y)) '' F)) := by
      have hpi : IsCompact (Set.pi univ fun x : X => closure ((fun f : C(X, Y) => f x) '' F)) :=
        isCompact_univ_pi fun x => hK x
      refine hpi.of_isClosed_subset isClosed_closure ?_
      intro g hg x _
      have h1 := image_closure_subset_closure_image (continuous_apply x)
        (mem_image_of_mem (fun k : X → Y => k x) hg)
      have h2 : (fun k : X → Y => k x) '' ((fun f : C(X, Y) => (f : X → Y)) '' F) =
          (fun f : C(X, Y) => f x) '' F := by
        rw [Set.image_image]
      rw [h2] at h1
      exact h1
    -- Every element of the closure is continuous.
    have hcont : ∀ g ∈ closure ((fun f : C(X, Y) => (f : X → Y)) '' F), Continuous g := by
      intro g hg
      refine (continuous_iff_forall_compact_restrict_continuous hX g).2 ?_
      intro Z hZ
      have hZc : IsCompact Z := isCompact_iff_compactSpace.2 (isCompactSpace_iff.1 hZ).2
      exact (closure_subset_continuous_aux hYreg _ (hA' Z hZc)) (hres Z g hg)
    -- Local lemma: on a compact `Z`, the evenly continuous family controls the values on `Z`
    -- uniformly for elements of the closure.
    have hL : ∀ (Z : Set X), IsCompact Z → ∀ (V : Set Y), IsOpen V →
        ∀ g : X → Y, g ∈ closure ((fun f : C(X, Y) => (f : X → Y)) '' F) → MapsTo g Z V →
        ∃ N : Set (X → Y), IsOpen N ∧ g ∈ N ∧
          ∀ h : X → Y, h ∈ closure ((fun f : C(X, Y) => (f : X → Y)) '' F) → h ∈ N →
            MapsTo h Z V := by
      intro Z hZ V hV g hg hgV
      have hG := evenlyContinuous_closure_aux hYreg
        (restrictFamily ((fun f : C(X, Y) => (f : X → Y)) '' F) Z) (hA' Z hZ)
      have hZc : CompactSpace ↥Z := isCompact_iff_compactSpace.1 hZ
      choose U' W hU' hW hcond using fun x : ↥Z => hG x (g x.1) V ⟨hV, hgV x.2⟩
      obtain ⟨t, ht⟩ := (isCompact_univ (X := ↥Z)).elim_finite_subcover U' (fun x => (hU' x).1)
        (fun u _ => mem_iUnion.2 ⟨u, (hU' u).2⟩)
      refine ⟨⋂ x ∈ t, (fun k : X → Y => k x.1) ⁻¹' W x, ?_, ?_, ?_⟩
      · exact isOpen_biInter_finset fun x _ => (hW x).1.preimage (continuous_apply _)
      · exact mem_iInter₂.2 fun x _ => (hW x).2
      · intro h hh hN u hu
        have hu' : (⟨u, hu⟩ : ↥Z) ∈ ⋃ x ∈ t, U' x := ht (mem_univ _)
        obtain ⟨x, hxt, hxU⟩ := mem_iUnion₂.1 hu'
        have hN' : h x.1 ∈ W x := mem_iInter₂.1 hN x hxt
        exact hcond x _ (hres Z h hh) hN' ⟨u, hu⟩ hxU
    -- Local pieces of the compact-open topology.
    have hloc : ∀ O : Set C(X, Y), IsOpen O → ∀ f ∈ O,
        (f : X → Y) ∈ closure ((fun f : C(X, Y) => (f : X → Y)) '' F) →
        ∃ N : Set (X → Y), IsOpen N ∧ (f : X → Y) ∈ N ∧
          ∀ h : C(X, Y), (h : X → Y) ∈ closure ((fun f : C(X, Y) => (f : X → Y)) '' F) →
            (h : X → Y) ∈ N → h ∈ O := by
      intro O hO
      induction hO with
      | basic s hs =>
        obtain ⟨K, hK', V, hV, rfl⟩ := hs
        intro f hf hfc
        obtain ⟨N, hN, hfN, hNc⟩ := hL K hK' V hV f hfc hf
        exact ⟨N, hN, hfN, fun h hh hhN => hNc h hh hhN⟩
      | univ =>
        intro f _ _
        exact ⟨univ, isOpen_univ, mem_univ _, fun _ _ _ => mem_univ _⟩
      | inter s t _ _ ih1 ih2 =>
        intro f hf hfc
        obtain ⟨N1, hN1, hf1, k1⟩ := ih1 f hf.1 hfc
        obtain ⟨N2, hN2, hf2, k2⟩ := ih2 f hf.2 hfc
        exact ⟨N1 ∩ N2, hN1.inter hN2, ⟨hf1, hf2⟩,
          fun h hh hhN => ⟨k1 h hh hhN.1, k2 h hh hhN.2⟩⟩
      | sUnion S _ ih =>
        intro f hf hfc
        obtain ⟨s, hs, hfs⟩ := hf
        obtain ⟨N, hN, hfN, k⟩ := ih s hs f hfs hfc
        exact ⟨N, hN, hfN, fun h hh hhN => ⟨s, hs, k h hh hhN⟩⟩
    -- `F` is closed in the compact-open topology, and the closure is the family itself.
    have hFeq : {f : C(X, Y) | (f : X → Y) ∈ closure ((fun f : C(X, Y) => (f : X → Y)) '' F)} = F := by
      ext f
      constructor
      · intro hf
        by_contra hfF
        obtain ⟨N, hN, hfN, k⟩ := hloc Fᶜ hF.isOpen_compl f hfF hf
        obtain ⟨y, hyN, hyS⟩ := (mem_closure_iff.1 hf) N hN hfN
        obtain ⟨g, hgF, rfl⟩ := hyS
        exact k g (subset_closure ⟨g, hgF, rfl⟩) hyN hgF
      · intro hfF
        exact subset_closure ⟨f, hfF, rfl⟩
    -- The map from the compact closure to `C(X, Y)`, and its continuity.
    have : CompactSpace ↥(closure ((fun f : C(X, Y) => (f : X → Y)) '' F)) :=
      isCompact_iff_compactSpace.1 hcl
    have hhc : Continuous (fun a : ↥(closure ((fun f : C(X, Y) => (f : X → Y)) '' F)) =>
        (⟨a.1, hcont a.1 a.2⟩ : C(X, Y))) := by
      apply continuous_generateFrom_iff.2
      intro s hs
      obtain ⟨K, hK', V, hV, rfl⟩ := Set.mem_image2.1 hs
      refine isOpen_iff_forall_mem_open.2 fun a ha => ?_
      obtain ⟨N, hN, haN, hNc⟩ := hL K hK' V hV a.1 a.2 ha
      exact ⟨Subtype.val ⁻¹' N, fun b hb => hNc b.1 b.2 hb, hN.preimage continuous_subtypeVal, haN⟩
    have hrange : Set.range (fun a : ↥(closure ((fun f : C(X, Y) => (f : X → Y)) '' F)) =>
        (⟨a.1, hcont a.1 a.2⟩ : C(X, Y))) = F := by
      ext f
      constructor
      · rintro ⟨a, rfl⟩
        exact (Set.ext_iff.1 hFeq _).1 a.2
      · intro hf
        exact ⟨⟨(f : X → Y), (Set.ext_iff.1 hFeq f).2 hf⟩, ContinuousMap.ext fun _ => rfl⟩
    have hfin := isCompact_range hhc
    rwa [hrange] at hfin

end Engelking

end I8_2_11

section I8_2_3

open Set Topology
namespace Engelking

universe u

section Helpers

/-- Auxiliary: `x ~ y` iff `ρ(x,y) = 0`, for a pseudometric `ρ`. -/
private def aux823Setoid {X : Type u} (ρ : X → X → ℝ) (h : IsPseudometric ρ) : Setoid X where
  r x y := ρ x y = 0
  iseqv :=
    ⟨fun x => h.1 x,
     fun {x y} hxy => by
       have hxy' : ρ x y = 0 := hxy
       show ρ y x = 0
       rw [h.2.2.1 y x]
       exact hxy',
     fun {x y z} hxy hyz => by
       have hxy' : ρ x y = 0 := hxy
       have hyz' : ρ y z = 0 := hyz
       show ρ x z = 0
       have h1 := h.2.2.2 x y z
       have h2 := h.2.1 x z
       linarith⟩

private lemma aux823_left {X : Type u} {ρ : X → X → ℝ} (h : IsPseudometric ρ) {a a' b : X}
    (ha : ρ a a' = 0) : ρ a b = ρ a' b := by
  have h1 := h.2.2.2 a a' b
  have h2 := h.2.2.2 a' a b
  have h3 := h.2.2.1 a' a
  linarith

private lemma aux823_right {X : Type u} {ρ : X → X → ℝ} (h : IsPseudometric ρ) {a b b' : X}
    (hb : ρ b b' = 0) : ρ a b = ρ a b' := by
  rw [h.2.2.1 a b, h.2.2.1 a b']
  exact aux823_left h hb

/-- Auxiliary: the metric `ρ̄([x],[y]) = ρ(x,y)` on the quotient by `ρ = 0`. -/
private noncomputable def aux823Dist {X : Type u} {ρ : X → X → ℝ} (h : IsPseudometric ρ) :
    Quotient (aux823Setoid ρ h) → Quotient (aux823Setoid ρ h) → ℝ :=
  Quotient.lift₂ ρ fun a₁ a₂ b₁ b₂ ha hb =>
    (aux823_left h (a := a₁) (a' := b₁) (b := a₂) ha).trans
      (aux823_right h (a := b₁) (b := a₂) (b' := b₂) hb)

private lemma aux823_isMetric {X : Type u} {ρ : X → X → ℝ} (h : IsPseudometric ρ) :
    IsMetric (aux823Dist h) := by
  unfold IsMetric IsPseudometric
  refine ⟨⟨fun x => ?_, fun x y => ?_, fun x y => ?_, fun x y z => ?_⟩, fun x y => ?_⟩
  · exact Quotient.inductionOn x fun a => h.1 a
  · exact Quotient.inductionOn₂ x y fun a b => h.2.1 a b
  · exact Quotient.inductionOn₂ x y fun a b => h.2.2.1 a b
  · exact Quotient.inductionOn₃ x y z fun a b c => h.2.2.2 a b c
  · refine Quotient.inductionOn₂ x y ?_
    intro a b hab
    exact Quotient.sound (show ρ a b = 0 from hab)

/-- Auxiliary: membership in the uniformity of a pseudometric. -/
private lemma aux823_mem_metric {Y : Type u} {d : Y → Y → ℝ} (hd : IsPseudometric d)
    {V : Set (Y × Y)} :
    V ∈ metricUniformity d ↔ IsDiagEntourage V ∧ ∃ i : ℕ, 1 ≤ i ∧ pseudoEntourage d i ⊆ V := by
  unfold metricUniformity uniformityOfPseudometrics
  simp only [Set.mem_ofPred_eq, Set.mem_singleton_iff]
  constructor
  · rintro ⟨hV, ρ', rfl, i, hi, -, hsub⟩
    exact ⟨hV, i, hi, hsub⟩
  · rintro ⟨hV, i, hi, hsub⟩
    refine ⟨hV, d, rfl, i, hi, ?_, hsub⟩
    constructor
    · intro p hp
      have hp' : p.1 = p.2 := hp
      show d p.1 p.2 < 1 / (2:ℝ) ^ i
      rw [hp', hd.1 p.2]
      positivity
    · ext p
      show d p.2 p.1 < 1 / (2:ℝ) ^ i ↔ d p.1 p.2 < 1 / (2:ℝ) ^ i
      rw [hd.2.2.1 p.2 p.1]

/-- Auxiliary: the sets `{p | ρ(p) < 1/2^i}` are entourages of the diagonal. -/
private lemma aux823_diag {Y : Type u} {d : Y → Y → ℝ} (hpd : IsPseudometric d) (i : ℕ) :
    IsDiagEntourage (pseudoEntourage d i) := by
  constructor
  · intro p hp
    have hp' : p.1 = p.2 := hp
    show d p.1 p.2 < 1 / (2:ℝ) ^ i
    rw [hp', hpd.1 p.2]
    positivity
  · ext p
    show d p.2 p.1 < 1 / (2:ℝ) ^ i ↔ d p.1 p.2 < 1 / (2:ℝ) ^ i
    rw [hpd.2.2.1 p.2 p.1]

/-- Auxiliary: the metric uniformity of a metric is a uniformity. -/
private lemma aux823_isUniformity {Y : Type u} {d : Y → Y → ℝ} (hd : IsMetric d) :
    IsUniformity (metricUniformity d) := by
  have hpd : IsPseudometric d := hd.1
  have hdiag : ∀ i : ℕ, IsDiagEntourage (pseudoEntourage d i) := aux823_diag hpd
  have hanti : ∀ i k : ℕ, i ≤ k → pseudoEntourage d k ⊆ pseudoEntourage d i := by
    intro i k hik p hp
    have hp' : d p.1 p.2 < 1 / (2:ℝ) ^ k := hp
    show d p.1 p.2 < 1 / (2:ℝ) ^ i
    have hle : (1:ℝ) / 2 ^ k ≤ 1 / 2 ^ i :=
      one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by norm_num) hik)
    linarith
  refine ⟨⟨pseudoEntourage d 1, (aux823_mem_metric hpd).2 ⟨hdiag 1, 1, le_rfl, subset_rfl⟩⟩,
    ?_, ?_, ?_, ?_, ?_⟩
  · intro V hV
    exact ((aux823_mem_metric hpd).1 hV).1
  · intro V hV W hW hVW
    obtain ⟨-, i, hi, hE⟩ := (aux823_mem_metric hpd).1 hV
    exact (aux823_mem_metric hpd).2 ⟨hW, i, hi, hE.trans hVW⟩
  · intro V₁ h₁ V₂ h₂
    obtain ⟨d₁, i, hi, e₁⟩ := (aux823_mem_metric hpd).1 h₁
    obtain ⟨d₂, j, hj, e₂⟩ := (aux823_mem_metric hpd).1 h₂
    exact (aux823_mem_metric hpd).2 ⟨d₁.inter d₂, i + j, by omega,
      subset_inter ((hanti i (i + j) (by omega)).trans e₁)
        ((hanti j (i + j) (by omega)).trans e₂)⟩
  · intro V hV
    obtain ⟨-, i, hi, hE⟩ := (aux823_mem_metric hpd).1 hV
    refine ⟨pseudoEntourage d (i + 1),
      (aux823_mem_metric hpd).2 ⟨hdiag (i + 1), i + 1, by omega, subset_rfl⟩, ?_⟩
    intro p hp
    obtain ⟨z, h1, h2⟩ := hp
    apply hE
    have h1' : d p.1 z < 1 / (2:ℝ) ^ (i + 1) := h1
    have h2' : d z p.2 < 1 / (2:ℝ) ^ (i + 1) := h2
    have hT := hpd.2.2.2 p.1 z p.2
    have e : (1:ℝ) / 2 ^ i = 1 / 2 ^ (i + 1) + 1 / 2 ^ (i + 1) := by
      rw [pow_succ]; ring
    show d p.1 p.2 < 1 / (2:ℝ) ^ i
    linarith
  · apply Subset.antisymm
    · intro p hp
      have hzero : d p.1 p.2 = 0 := by
        by_contra hne
        have hpos : 0 < d p.1 p.2 := lt_of_le_of_ne (hpd.2.1 p.1 p.2) (Ne.symm hne)
        obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hpos (by norm_num : (1 / 2 : ℝ) < 1)
        have hmem : p ∈ pseudoEntourage d (n + 1) :=
          Set.mem_sInter.1 hp _ ((aux823_mem_metric hpd).2 ⟨hdiag (n + 1), n + 1, by omega, subset_rfl⟩)
        have hmem' : d p.1 p.2 < 1 / (2:ℝ) ^ (n + 1) := hmem
        have h1 : (1 / (2:ℝ)) ^ n = 1 / 2 ^ n := one_div_pow _ _
        have h2 : (1:ℝ) / 2 ^ (n + 1) ≤ 1 / 2 ^ n :=
          one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by norm_num) (by omega))
        rw [h1] at hn
        linarith
      show p.1 = p.2
      exact hd.2 p.1 p.2 hzero
    · intro p hp
      refine Set.mem_sInter.2 fun V hV => ?_
      exact (((aux823_mem_metric hpd).1 hV).1.1) hp

/-- Auxiliary: the chain of entourages `V_1 = V`, `V_{n+2} = next V_{n+1}`, with `V_0 = X × X`. -/
private def aux823Chain {X : Type u} (next : Set (X × X) → Set (X × X)) (V : Set (X × X)) :
    ℕ → Set (X × X)
  | 0 => univ
  | 1 => V
  | n + 2 => next (aux823Chain next V (n + 1))

/-- Auxiliary: every member of `𝒰` contains `W₂` with `3W₂ ⊆ W`. -/
private lemma aux823_next {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U)
    {W : Set (X × X)} (hW : W ∈ U) : ∃ W' ∈ U, relPow W' 3 ⊆ W := by
  obtain ⟨W₁, hW₁, h₁⟩ := hU.comp W hW
  obtain ⟨W₂, hW₂, h₂⟩ := hU.comp W₁ hW₁
  refine ⟨W₂, hW₂, ?_⟩
  have hd₂ : SetRel.id ⊆ W₂ := (hU.diag W₂ hW₂).1
  have hsub : W₂ ⊆ W₁ := by
    intro p hp
    exact h₂ (show p ∈ SetRel.comp W₂ W₂ from
      ⟨p.1, hd₂ (show (p.1, p.1) ∈ SetRel.id from rfl), hp⟩)
  intro p hp
  have hp' : p ∈ SetRel.comp (SetRel.comp W₂ W₂) W₂ := hp
  obtain ⟨z, hz₁, hz₂⟩ := hp'
  exact h₁ (show p ∈ SetRel.comp W₁ W₁ from ⟨z, h₂ hz₁, hsub hz₂⟩)

/-- Auxiliary: the chain sequence consists of members of `𝒰`. -/
private lemma aux823_chain_mem {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U)
    {next : Set (X × X) → Set (X × X)} (hnext : ∀ W ∈ U, next W ∈ U) {V : Set (X × X)}
    (hV : V ∈ U) : ∀ n, aux823Chain next V n ∈ U := by
  have huniv : (univ : Set (X × X)) ∈ U := by
    refine hU.up V hV univ ⟨subset_univ _, ?_⟩ (subset_univ V)
    ext p
    simp [SetRel.inv]
  have hall : ∀ n, aux823Chain next V n ∈ U ∧ aux823Chain next V (n + 1) ∈ U := by
    intro n
    induction n with
    | zero => exact ⟨huniv, hV⟩
    | succ n ih => exact ⟨ih.2, hnext _ ih.2⟩
  exact fun n => (hall n).1

/-- Auxiliary: the chain sequence satisfies the step condition of 8.1.10. -/
private lemma aux823_chain_step {X : Type u} {U : Set (Set (X × X))}
    {next : Set (X × X) → Set (X × X)} (hnext : ∀ W ∈ U, next W ∈ U ∧ relPow (next W) 3 ⊆ W)
    {V : Set (X × X)} (hV : V ∈ U) (hmem : ∀ n, aux823Chain next V n ∈ U) :
    ∀ i : ℕ, 1 ≤ i → relPow (aux823Chain next V (i + 1)) 3 ⊆ aux823Chain next V i := by
  intro i hi
  rcases i with _ | _ | m
  · exact absurd hi (by norm_num)
  · exact (hnext V hV).2
  · exact (hnext _ (hmem (m + 1 + 1))).2

/-- Auxiliary: the main construction, given a family of pseudometrics `ρ_V` (`V ∈ 𝒰`) with the
properties coming from 8.1.10. -/
private theorem aux823_main {X : Type u} (U : Set (Set (X × X))) (hU : IsUniformity U)
    (ρ : Set (X × X) → X → X → ℝ)
    (hρ : ∀ V ∈ U, IsPseudometric (ρ V) ∧
      (∀ i : ℕ, 1 ≤ i → ∃ W ∈ U, W ⊆ {p : X × X | ρ V p.1 p.2 < 1 / (2:ℝ) ^ i}) ∧
      {p : X × X | ρ V p.1 p.2 < 1 / (2:ℝ) ^ 1} ⊆ V) :
    ∃ (ι : Type u) (Z : ι → Type u) (V : ∀ s, Set (Set (Z s × Z s))),
      (∀ s, IsUniformity (V s) ∧ IsMetrizableUniformity (V s)) ∧
        ∃ M : Set (∀ s, Z s),
          UniformlyIsomorphic U (subspaceUniformity (productUniformity V) M) := by
  have hpm : ∀ s : {V : Set (X × X) // V ∈ U}, IsPseudometric (ρ s.1) :=
    fun s => (hρ s.1 s.2).1
  have hcov : ∀ s : {V : Set (X × X) // V ∈ U}, ∀ i : ℕ, 1 ≤ i →
      ∃ W ∈ U, W ⊆ {p : X × X | ρ s.1 p.1 p.2 < 1 / (2:ℝ) ^ i} :=
    fun s => (hρ s.1 s.2).2.1
  have hsub1 : ∀ s : {V : Set (X × X) // V ∈ U},
      {p : X × X | ρ s.1 p.1 p.2 < 1 / (2:ℝ) ^ 1} ⊆ s.1 :=
    fun s => (hρ s.1 s.2).2.2
  let Z : {V : Set (X × X) // V ∈ U} → Type u :=
    fun s => Quotient (aux823Setoid (ρ s.1) (hpm s))
  let dd : ∀ s : {V : Set (X × X) // V ∈ U}, Z s → Z s → ℝ :=
    fun s => aux823Dist (hpm s)
  let VV : ∀ s : {V : Set (X × X) // V ∈ U}, Set (Set (Z s × Z s)) :=
    fun s => metricUniformity (dd s)
  let F : X → ∀ s : {V : Set (X × X) // V ∈ U}, Z s :=
    fun x s => Quotient.mk (aux823Setoid (ρ s.1) (hpm s)) x
  have hdd : ∀ s, IsMetric (dd s) := fun s => aux823_isMetric (hpm s)
  have hmemE : ∀ (s : {V : Set (X × X) // V ∈ U}) (W : Set (Z s × Z s)),
      W ∈ VV s ↔ IsDiagEntourage W ∧ ∃ i : ℕ, 1 ≤ i ∧ pseudoEntourage (dd s) i ⊆ W :=
    fun s W => aux823_mem_metric (hdd s).1
  have hE1 : ∀ s, pseudoEntourage (dd s) 1 ∈ VV s := fun s =>
    (hmemE s _).2 ⟨aux823_diag (hdd s).1 1, 1, le_rfl, subset_rfl⟩
  have hVU : ∀ s, IsUniformity (VV s) := fun s => aux823_isUniformity (hdd s)
  have hcoord : ∀ s, IsUniformlyContinuous U (VV s) (fun x => F x s) := by
    intro s W hW
    obtain ⟨-, i, hi, hWi⟩ := (hmemE s W).1 hW
    obtain ⟨W', hW'U, hW's⟩ := hcov s i hi
    exact ⟨W', hW'U, fun x x' hx =>
      hWi (show (F x s, F x' s) ∈ pseudoEntourage (dd s) i from hW's hx)⟩
  have hF : IsUniformlyContinuous U (productUniformity VV) F :=
    (isUniformlyContinuous_pi_iff_forall_coordinates U hU VV hVU F).2 hcoord
  have hinj : Function.Injective F := by
    intro a b hab
    have hmem : (a, b) ∈ ⋂₀ U := by
      refine Set.mem_sInter.2 fun V hV => ?_
      have h1 : F a ⟨V, hV⟩ = F b ⟨V, hV⟩ := congrFun hab ⟨V, hV⟩
      have h2 : ρ V a b = 0 := Quotient.exact h1
      exact hsub1 ⟨V, hV⟩ (show ρ V a b < 1 / (2:ℝ) ^ 1 by rw [h2]; norm_num)
    rw [hU.sInter_eq] at hmem
    exact hmem
  let g : Set.range F → X := fun y => Classical.choose (Set.mem_range.1 y.2)
  have hgF : ∀ y : Set.range F, F (g y) = y.1 := fun y => Classical.choose_spec (Set.mem_range.1 y.2)
  have hG : IsUniformlyContinuous (subspaceUniformity (productUniformity VV) (Set.range F)) U g := by
    intro W' hW'U
    let s0 : {V : Set (X × X) // V ∈ U} := ⟨W', hW'U⟩
    let W0 : Set ((∀ s, Z s) × (∀ s, Z s)) :=
      {p | ∀ s ∈ ({s0} : Finset {V : Set (X × X) // V ∈ U}), (p.1 s, p.2 s) ∈ pseudoEntourage (dd s) 1}
    have hcyl : W0 ∈ productBase VV :=
      mem_productBase.2 ⟨{s0}, fun s => pseudoEntourage (dd s) 1, fun s => hE1 s, rfl⟩
    have hW0 : W0 ∈ productUniformity VV :=
      ⟨(productBase_isBUBase hVU).2.1 hcyl, W0, hcyl, subset_rfl⟩
    refine ⟨subspacePre (Set.range F) W0, mem_subspaceUniformity.2 ⟨W0, hW0, rfl⟩, ?_⟩
    intro y y' hyy'
    have hyy'' : ∀ s ∈ ({s0} : Finset {V : Set (X × X) // V ∈ U}),
        (y.1 s, y'.1 s) ∈ pseudoEntourage (dd s) 1 := hyy'
    have h0 := hyy'' s0 (Finset.mem_singleton_self s0)
    have e1 : F (g y) s0 = y.1 s0 := congrFun (hgF y) s0
    have e2 : F (g y') s0 = y'.1 s0 := congrFun (hgF y') s0
    have h3 : ρ s0.1 (g y) (g y') < 1 / (2:ℝ) ^ 1 := by
      have h := h0
      rw [← e1, ← e2] at h
      exact h
    exact hsub1 s0 h3
  refine ⟨{V : Set (X × X) // V ∈ U}, Z, VV, fun s => ⟨hVU s, dd s, hdd s, rfl⟩,
    Set.range F, ?_⟩
  unfold UniformlyIsomorphic IsUniformIsomorphism
  refine ⟨fun x => ⟨F x, Set.mem_range_self x⟩, g, ?_, ?_, ?_, ?_⟩
  · intro x
    exact hinj (hgF ⟨F x, Set.mem_range_self x⟩)
  · intro y
    exact Subtype.ext (hgF y)
  · intro W hW
    obtain ⟨W0, hW0, rfl⟩ := mem_subspaceUniformity.1 hW
    obtain ⟨W', hW'U, hW'⟩ := hF W0 hW0
    exact ⟨W', hW'U, fun x x' hx => hW' x x' hx⟩
  · exact hG

end Helpers

/-- Engelking 8.2.3. Every uniform space `(X, 𝒰)` is uniformly isomorphic to a subspace of the
Cartesian product of a family of metrizable uniform spaces: there are a family `(Z_s, 𝒱_s)` of
metrizable uniform spaces, indexed by `ι`, and a subset `M` of the product `∏_s Z_s` such that
`(X, 𝒰)` is uniformly isomorphic to `(M, (∏_s 𝒱_s)_M)`. -/
theorem uniform_space_uniformlyIsomorphic_subspace_productMetrizable {X : Type u}
    (U : Set (Set (X × X))) (hU : IsUniformity U) :
    ∃ (ι : Type u) (Z : ι → Type u) (V : ∀ s, Set (Set (Z s × Z s))),
      (∀ s, IsUniformity (V s) ∧ IsMetrizableUniformity (V s)) ∧
        ∃ M : Set (∀ s, Z s),
          UniformlyIsomorphic U (subspaceUniformity (productUniformity V) M) := by
  have hnextEx : ∀ W ∈ U, ∃ W' ∈ U, relPow W' 3 ⊆ W := fun W hW => aux823_next hU hW
  choose! next hnext using hnextEx
  have hnextU : ∀ W ∈ U, next W ∈ U := fun W hW => (hnext W hW).1
  have h810 : ∀ V ∈ U, ∃ ρ : X → X → ℝ, IsPseudometric ρ ∧
      ∀ i : ℕ, 1 ≤ i → ({p : X × X | ρ p.1 p.2 < 1 / (2:ℝ) ^ i} ⊆ aux823Chain next V i ∧
        aux823Chain next V i ⊆ {p : X × X | ρ p.1 p.2 ≤ 1 / (2:ℝ) ^ i}) := by
    intro V hV
    exact exists_pseudometric_of_entourage_seq U hU (aux823Chain next V)
      (aux823_chain_mem hU hnextU hV) rfl
      (aux823_chain_step hnext hV (aux823_chain_mem hU hnextU hV))
  choose! ρ hρ using h810
  refine aux823_main U hU ρ ?_
  intro V hV
  refine ⟨(hρ V hV).1, ?_, ?_⟩
  · intro i hi
    refine ⟨aux823Chain next V (i + 1), aux823_chain_mem hU hnextU hV (i + 1), ?_⟩
    intro p hp
    have h1 : ρ V p.1 p.2 ≤ 1 / (2:ℝ) ^ (i + 1) := ((hρ V hV).2 (i + 1) (by omega)).2 hp
    have hpos : (0:ℝ) < 1 / 2 ^ (i + 1) := by positivity
    have e : (1:ℝ) / 2 ^ i = 1 / 2 ^ (i + 1) + 1 / 2 ^ (i + 1) := by
      rw [pow_succ]; ring
    show ρ V p.1 p.2 < 1 / (2:ℝ) ^ i
    linarith
  · exact ((hρ V hV).2 1 le_rfl).1

end Engelking

end I8_2_3

section I8_2_4

open Set Topology
namespace Engelking

universe u

/-! ### Auxiliary lemmas about uniformities and metric uniformities -/

/-- The whole space is a member of a uniformity. -/
private lemma i8_2_4_univ_mem {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U) :
    (univ : Set (X × X)) ∈ U := by
  obtain ⟨V, hV⟩ := hU.nonempty
  refine hU.up V hV univ ⟨subset_univ _, ?_⟩ (subset_univ _)
  exact Set.eq_univ_of_forall fun _ => trivial

/-- A finite intersection of members of a uniformity is a member. -/
private lemma i8_2_4_finInter_mem {ι : Type*} {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U)
    (F : Finset ι) (G : ι → Set (X × X)) (hG : ∀ s, G s ∈ U) :
    {p : X × X | ∀ s ∈ F, p ∈ G s} ∈ U := by
  classical
  refine Finset.induction_on F ?_ ?_
  · simpa using i8_2_4_univ_mem hU
  · intro a F ha ih
    have e : {p : X × X | ∀ s ∈ insert a F, p ∈ G s} =
        G a ∩ {p : X × X | ∀ s ∈ F, p ∈ G s} := by
      ext p
      simp only [Finset.mem_insert, forall_eq_or_imp, mem_inter_iff, Set.mem_ofPred_eq]
    rw [e]
    exact hU.inter _ (hG a) _ ih

/-- Cylinder entourages of a product of diagonal entourages are diagonal entourages. -/
private lemma i8_2_4_cyl_diag {ι : Type*} {Z : ι → Type u} (F : Finset ι)
    (E : ∀ s, Set (Z s × Z s)) (hE : ∀ s, IsDiagEntourage (E s)) :
    IsDiagEntourage {p : (∀ s, Z s) × (∀ s, Z s) | ∀ s ∈ F, (p.1 s, p.2 s) ∈ E s} := by
  refine ⟨fun p hp => ?_, ?_⟩
  · have hp' : p.1 = p.2 := hp
    intro s _
    show (p.1 s, p.2 s) ∈ E s
    rw [hp']
    exact (hE s).1 rfl
  · ext p
    exact forall_congr' fun s => imp_congr_right fun _ => isDiag_mem_swap_iff (hE s) _ _

/-- The entourages `{(x,y) : ρ(x,y) < 1/2^i}` of a metric are entourages of the diagonal. -/
private theorem i8_2_4_isDiag_pseudo {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ) (i : ℕ) :
    IsDiagEntourage (pseudoEntourage ρ i) := by
  obtain ⟨⟨h0, _, hsymm, _⟩, _⟩ := hρ
  refine ⟨fun p hp => ?_, ?_⟩
  · have hp' : p.1 = p.2 := hp
    show ρ p.1 p.2 < 1 / (2 : ℝ) ^ i
    rw [hp', h0]
    positivity
  · ext p
    show ρ p.2 p.1 < _ ↔ ρ p.1 p.2 < _
    rw [hsymm p.2 p.1]

/-- A diagonal entourage containing `{ρ < 1/2^i}` with `i ≥ 1` lies in the metric uniformity. -/
private theorem i8_2_4_mem_metric_of_sub {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ)
    {V : Set (X × X)} (hV : IsDiagEntourage V) {i : ℕ} (hi : 1 ≤ i)
    (hsub : pseudoEntourage ρ i ⊆ V) : V ∈ metricUniformity ρ :=
  ⟨hV, ρ, Set.mem_singleton ρ, i, hi, i8_2_4_isDiag_pseudo hρ i, hsub⟩

/-- `{ρ < 1/2^i}` belongs to the metric uniformity for `i ≥ 1`. -/
private theorem i8_2_4_pseudo_mem_metric {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ)
    {i : ℕ} (hi : 1 ≤ i) : pseudoEntourage ρ i ∈ metricUniformity ρ :=
  i8_2_4_mem_metric_of_sub hρ (i8_2_4_isDiag_pseudo hρ i) hi subset_rfl

/-- Members of the metric uniformity contain some `{ρ < 1/2^i}` with `i ≥ 1`. -/
private theorem i8_2_4_exists_sub {X : Type u} {ρ : X → X → ℝ} {V : Set (X × X)}
    (hV : V ∈ metricUniformity ρ) : ∃ i : ℕ, 1 ≤ i ∧ pseudoEntourage ρ i ⊆ V := by
  obtain ⟨_, ρ', hρ', i, hi, _, hsub⟩ := hV
  rw [Set.mem_singleton_iff.1 hρ'] at hsub
  exact ⟨i, hi, hsub⟩

/-- Members of the metric uniformity are entourages of the diagonal. -/
private theorem i8_2_4_isDiag_of_mem {X : Type u} {ρ : X → X → ℝ} {V : Set (X × X)}
    (hV : V ∈ metricUniformity ρ) : IsDiagEntourage V := by
  obtain ⟨hd, _⟩ := hV
  exact hd

/-- The sets `{ρ < 1/2^j}` decrease as `j` grows. -/
private theorem i8_2_4_pseudo_anti {X : Type u} (ρ : X → X → ℝ) {i j : ℕ} (hij : i ≤ j) :
    pseudoEntourage ρ j ⊆ pseudoEntourage ρ i := by
  intro p hp
  have hp' : ρ p.1 p.2 < 1 / (2 : ℝ) ^ j := hp
  have hle : 1 / (2 : ℝ) ^ j ≤ 1 / (2 : ℝ) ^ i :=
    one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by norm_num) hij)
  exact lt_of_lt_of_le hp' hle

/-- For a metric `ρ`, `metricUniformity ρ` is a uniformity. -/
private theorem i8_2_4_isUniformity_metric {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ) :
    IsUniformity (metricUniformity ρ) where
  nonempty := ⟨pseudoEntourage ρ 1, i8_2_4_pseudo_mem_metric hρ le_rfl⟩
  diag := fun V hV => i8_2_4_isDiag_of_mem hV
  up := fun V hV W hW hVW => by
    obtain ⟨i, hi, hsub⟩ := i8_2_4_exists_sub hV
    exact i8_2_4_mem_metric_of_sub hρ hW hi (hsub.trans hVW)
  inter := fun V₁ h₁ V₂ h₂ => by
    obtain ⟨i₁, hi₁, hs₁⟩ := i8_2_4_exists_sub h₁
    obtain ⟨i₂, _, hs₂⟩ := i8_2_4_exists_sub h₂
    exact i8_2_4_mem_metric_of_sub hρ
      ((i8_2_4_isDiag_of_mem h₁).inter (i8_2_4_isDiag_of_mem h₂))
      (le_trans hi₁ (le_max_left _ _))
      (subset_inter ((i8_2_4_pseudo_anti ρ (le_max_left i₁ i₂)).trans hs₁)
        ((i8_2_4_pseudo_anti ρ (le_max_right i₁ i₂)).trans hs₂))
  comp := fun V hV => by
    obtain ⟨i, hi, hsub⟩ := i8_2_4_exists_sub hV
    refine ⟨pseudoEntourage ρ (i + 1), i8_2_4_pseudo_mem_metric hρ (by omega), ?_⟩
    intro p hp
    obtain ⟨y, h1, h2⟩ := hp
    have h1' : ρ p.1 y < 1 / (2 : ℝ) ^ (i + 1) := h1
    have h2' : ρ y p.2 < 1 / (2 : ℝ) ^ (i + 1) := h2
    have htri := hρ.1.2.2.2 p.1 y p.2
    have e : 1 / (2 : ℝ) ^ i = 1 / (2 : ℝ) ^ (i + 1) + 1 / (2 : ℝ) ^ (i + 1) := by
      rw [pow_succ]; ring
    exact hsub (show ρ p.1 p.2 < 1 / (2 : ℝ) ^ i by rw [e]; linarith)
  sInter_eq := by
    apply Set.Subset.antisymm
    · intro p hp
      by_contra hne
      have hne' : p.1 ≠ p.2 := fun h => hne (show p ∈ SetRel.id from h)
      have hpos : 0 < ρ p.1 p.2 :=
        lt_of_le_of_ne (hρ.1.2.1 p.1 p.2) (fun h => hne' (hρ.2 p.1 p.2 h.symm))
      obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hpos (by norm_num : (1 / 2 : ℝ) < 1)
      rw [one_div_pow] at hn
      have hp2 : p ∈ pseudoEntourage ρ (n + 1) :=
        Set.mem_sInter.1 hp _ (i8_2_4_pseudo_mem_metric hρ (by omega : 1 ≤ n + 1))
      have h2 : ρ p.1 p.2 < 1 / (2 : ℝ) ^ (n + 1) := hp2
      have key : 1 / (2 : ℝ) ^ (n + 1) ≤ 1 / (2 : ℝ) ^ n :=
        one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by norm_num) (by omega))
      linarith
    · intro p hp
      refine Set.mem_sInter.2 fun V hV => ?_
      have hd := i8_2_4_isDiag_of_mem hV
      exact hd.1 hp

/-! ### Sequences of entourages and pseudometrics -/

/-- If `A` is a member of a uniformity, some member `W` has `W^3 ⊆ A`. -/
private lemma i8_2_4_exists_relPow {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U)
    {A : Set (X × X)} (hA : A ∈ U) : ∃ W ∈ U, relPow W 3 ⊆ A := by
  obtain ⟨H, hH, hHH⟩ := hU.comp A hA
  obtain ⟨K, hK, hKK⟩ := hU.comp H hH
  refine ⟨K ∩ H, hU.inter _ hK _ hH, ?_⟩
  rintro ⟨p, q⟩ hpq
  change (p, q) ∈ SetRel.comp (SetRel.comp (K ∩ H) (K ∩ H)) (K ∩ H) at hpq
  obtain ⟨b, ⟨c, h1, h2⟩, h3⟩ := hpq
  have hpb : (p, b) ∈ H := hKK ⟨c, h1.1, h2.1⟩
  exact hHH ⟨b, hpb, h3.2⟩

open Classical in
/-- A choice of a smaller member `W` with `W^3 ⊆ A` (and the identity off the uniformity). -/
private noncomputable def i8_2_4_step {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U)
    (A : Set (X × X)) : Set (X × X) :=
  if h : A ∈ U then Classical.choose (i8_2_4_exists_relPow hU h) else A

private lemma i8_2_4_step_spec {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U)
    {A : Set (X × X)} (hA : A ∈ U) : i8_2_4_step hU A ∈ U ∧ relPow (i8_2_4_step hU A) 3 ⊆ A := by
  have e : i8_2_4_step hU A = Classical.choose (i8_2_4_exists_relPow hU hA) := by
    unfold i8_2_4_step
    simp only [hA, ↓reduceDIte]
  rw [e]
  exact Classical.choose_spec (i8_2_4_exists_relPow hU hA)

/-- The sequence `V 0 = X × X`, `V 1 = b`, `V (n+2) = step (V (n+1))`. -/
private noncomputable def i8_2_4_seq {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U)
    (b : Set (X × X)) : ℕ → Set (X × X)
  | 0 => univ
  | 1 => b
  | (n + 2) => i8_2_4_step hU (i8_2_4_seq hU b (n + 1))

private lemma i8_2_4_seq_mem {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U)
    {b : Set (X × X)} (hb : b ∈ U) : ∀ n, i8_2_4_seq hU b n ∈ U ∧ i8_2_4_seq hU b (n + 1) ∈ U := by
  intro n
  induction n with
  | zero => exact ⟨i8_2_4_univ_mem hU, hb⟩
  | succ n ih => exact ⟨ih.2, (i8_2_4_step_spec hU ih.2).1⟩

private lemma i8_2_4_seq_step {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U)
    {b : Set (X × X)} (hb : b ∈ U) :
    ∀ i : ℕ, 1 ≤ i → relPow (i8_2_4_seq hU b (i + 1)) 3 ⊆ i8_2_4_seq hU b i := by
  intro i hi
  obtain ⟨n, rfl⟩ : ∃ n, i = n + 1 := ⟨i - 1, by omega⟩
  exact (i8_2_4_step_spec hU (i8_2_4_seq_mem hU hb n).2).2

/-! ### The quotient pseudometric space -/

/-- The equivalence relation `ρ(x,y) = 0` of a pseudometric. -/
private def i8_2_4_setoid {X : Type u} (ρ : X → X → ℝ) (hρ : IsPseudometric ρ) : Setoid X where
  r x y := ρ x y = 0
  iseqv := ⟨fun x => hρ.1 x,
    fun {x y} h => by
      show ρ y x = 0
      rw [hρ.2.2.1 y x]
      exact h,
    fun {x y z} h1 h2 => by
      have t := hρ.2.2.2 x y z
      have n := hρ.2.1 x z
      show ρ x z = 0
      have h1' : ρ x y = 0 := h1
      have h2' : ρ y z = 0 := h2
      linarith⟩

/-- The metric induced by a pseudometric on the quotient by `ρ(x,y) = 0`. -/
private noncomputable def i8_2_4_quotDist {X : Type u} (ρ : X → X → ℝ) (hρ : IsPseudometric ρ) :
    Quotient (i8_2_4_setoid ρ hρ) → Quotient (i8_2_4_setoid ρ hρ) → ℝ :=
  Quotient.lift₂ ρ (fun a₁ b₁ a₂ b₂ h1 h2 => by
    have e1 : ρ a₁ a₂ = 0 := h1
    have e2 : ρ b₁ b₂ = 0 := h2
    have t1 := hρ.2.2.2 a₁ a₂ b₁
    have t2 := hρ.2.2.2 a₂ b₂ b₁
    have t3 := hρ.2.2.2 a₂ a₁ b₂
    have t4 := hρ.2.2.2 a₁ b₁ b₂
    have s1 := hρ.2.2.1 a₂ a₁
    have s2 := hρ.2.2.1 b₂ b₁
    apply le_antisymm <;> linarith)

private lemma i8_2_4_quotDist_isMetric {X : Type u} (ρ : X → X → ℝ) (hρ : IsPseudometric ρ) :
    IsMetric (i8_2_4_quotDist ρ hρ) := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ?_⟩
  · intro q
    obtain ⟨x, rfl⟩ := Quotient.exists_rep q
    exact hρ.1 x
  · intro q r
    obtain ⟨x, rfl⟩ := Quotient.exists_rep q
    obtain ⟨y, rfl⟩ := Quotient.exists_rep r
    exact hρ.2.1 x y
  · intro q r
    obtain ⟨x, rfl⟩ := Quotient.exists_rep q
    obtain ⟨y, rfl⟩ := Quotient.exists_rep r
    exact hρ.2.2.1 x y
  · intro q r s
    obtain ⟨x, rfl⟩ := Quotient.exists_rep q
    obtain ⟨y, rfl⟩ := Quotient.exists_rep r
    obtain ⟨z, rfl⟩ := Quotient.exists_rep s
    exact hρ.2.2.2 x y z
  · intro q r h
    obtain ⟨x, rfl⟩ := Quotient.exists_rep q
    obtain ⟨y, rfl⟩ := Quotient.exists_rep r
    exact Quotient.sound (show ρ x y = 0 from h)

/-! ### The main construction -/

/-- The map `x ↦ (p b x)_b` is a uniform isomorphism of `(X, U)` onto its image in the product of the metric
spaces `(Z b, d b)`, for any data `ρ b`, `V b`, `p b` as in the statement of 8.2.4. -/
private theorem i8_2_4_main {X : Type u} (U : Set (Set (X × X))) (hU : IsUniformity U)
    (B : Set (Set (X × X))) (hB : IsBaseForUniformity U B)
    (ρ : B → X → X → ℝ)
    (V : B → ℕ → Set (X × X))
    (hV1 : ∀ b : B, V b 1 = b.1)
    (hVU : ∀ (b : B) (i : ℕ), V b i ∈ U)
    (hsand : ∀ (b : B) (i : ℕ), 1 ≤ i →
      pseudoEntourage (ρ b) i ⊆ V b i ∧ V b i ⊆ {p | ρ b p.1 p.2 ≤ 1 / (2 : ℝ) ^ i})
    (Z : B → Type u) (d : ∀ b, Z b → Z b → ℝ) (p : ∀ b, X → Z b)
    (hd : ∀ b, IsMetric (d b))
    (hp : ∀ b x y, d b (p b x) (p b y) = ρ b x y) :
    IsUniformIsomorphism U
      (subspaceUniformity (productUniformity (fun b => metricUniformity (d b)))
        (Set.range (fun (x : X) (b : B) => p b x)))
      (fun x => (⟨fun b => p b x, x, rfl⟩ : Set.range (fun (x : X) (b : B) => p b x))) := by
  -- basic consequences of the hypotheses
  have key1 : ∀ (b : B) (x x' : X), ρ b x x' < 1 / (2 : ℝ) ^ 1 → (x, x') ∈ b.1 := by
    intro b x x' h
    have h1 := (hsand b 1 le_rfl).1
    rw [hV1 b] at h1
    exact h1 h
  have key2 : ∀ (b : B) (j : ℕ), 1 ≤ j → ∀ x x' : X,
      (x, x') ∈ V b j → ρ b x x' ≤ 1 / (2 : ℝ) ^ j := by
    intro b j hj x x' h
    exact (hsand b j hj).2 h
  have hBase : ∀ W ∈ U, ∃ b : B, b.1 ⊆ W := by
    intro W hW
    obtain ⟨W', hW', hWW⟩ := hB.2 W hW
    exact ⟨⟨W', hW'⟩, hWW⟩
  -- injectivity of the map
  have hinj : ∀ x x' : X, (∀ b : B, p b x = p b x') → x = x' := by
    intro x x' h
    have hmem : (x, x') ∈ ⋂₀ U := by
      refine Set.mem_sInter.2 fun W hW => ?_
      obtain ⟨b, hb⟩ := hBase W hW
      apply hb
      apply key1 b x x'
      have h0 : ρ b x x' = 0 := by
        rw [← hp b x x', h b, (hd b).1.1]
      rw [h0]
      norm_num
    rw [hU.sInter_eq] at hmem
    exact hmem
  have hFinj : Function.Injective (fun (x : X) (b : B) => p b x) :=
    fun x x' h => hinj x x' (fun b => congrFun h b)
  have hmem : ∀ y : Set.range (fun (x : X) (b : B) => p b x),
      ∃ x : X, (fun (x : X) (b : B) => p b x) x = y.1 := fun y => y.2
  refine ⟨fun y => Classical.choose (hmem y), ?_, ?_, ?_, ?_⟩
  · -- left inverse
    intro x
    apply hFinj
    exact Classical.choose_spec (hmem ⟨fun b => p b x, x, rfl⟩)
  · -- right inverse
    intro y
    exact Subtype.ext (Classical.choose_spec (hmem y))
  · -- the map is uniformly continuous
    intro W' hW'
    obtain ⟨C, hC, rfl⟩ := hW'
    rcases hC with ⟨-, D, hD, hDC⟩
    obtain ⟨Fi, E, hE, hDeq⟩ := mem_productBase.1 hD
    have hi : ∀ s : B, ∃ i : ℕ, 1 ≤ i ∧ pseudoEntourage (d s) i ⊆ E s :=
      fun s => i8_2_4_exists_sub (hE s)
    choose I hI1 hIsub using hi
    refine ⟨{p | ∀ s ∈ Fi, p ∈ V s (I s + 1)},
      i8_2_4_finInter_mem hU Fi (fun s => V s (I s + 1)) (fun s => hVU s (I s + 1)), ?_⟩
    intro x x' hx
    have hx' : ∀ s ∈ Fi, (x, x') ∈ V s (I s + 1) := hx
    show ((fun b => p b x), (fun b => p b x')) ∈ C
    apply hDC
    rw [hDeq]
    intro s hs
    apply hIsub s
    show d s (p s x) (p s x') < 1 / (2 : ℝ) ^ (I s)
    have hle := key2 s (I s + 1) (by have := hI1 s; omega) x x' (hx' s hs)
    have hlt : (1 : ℝ) / 2 ^ (I s + 1) < 1 / 2 ^ (I s) := by
      have h0 : (0 : ℝ) < 2 ^ I s := by positivity
      apply one_div_lt_one_div_of_lt h0
      rw [pow_succ]
      linarith
    rw [hp s x x']
    exact lt_of_le_of_lt hle hlt
  · -- the inverse is uniformly continuous
    intro W hW
    obtain ⟨b, hb⟩ := hBase W hW
    have hE0 : ∀ s : B, pseudoEntourage (d s) 1 ∈ metricUniformity (d s) :=
      fun s => i8_2_4_pseudo_mem_metric (hd s) le_rfl
    have hC0 : {q : (∀ s : B, Z s) × (∀ s : B, Z s) |
        ∀ s ∈ ({b} : Finset B), (q.1 s, q.2 s) ∈ (fun s => pseudoEntourage (d s) 1) s} ∈
        productUniformity (fun s => metricUniformity (d s)) :=
      ⟨i8_2_4_cyl_diag ({b} : Finset B) (fun s => pseudoEntourage (d s) 1)
          (fun s => i8_2_4_isDiag_of_mem (hE0 s)),
        _, mem_productBase.2 ⟨{b}, fun s => pseudoEntourage (d s) 1, hE0, rfl⟩, subset_rfl⟩
    refine ⟨subspacePre _ _, ⟨_, hC0, rfl⟩, ?_⟩
    intro y y' hyy
    have hyy' : ∀ s ∈ ({b} : Finset B), (y.1 s, y'.1 s) ∈ pseudoEntourage (d s) 1 := hyy
    have h1 : (y.1 b, y'.1 b) ∈ pseudoEntourage (d b) 1 := hyy' b (Finset.mem_singleton_self b)
    have e1 : p b (Classical.choose (hmem y)) = y.1 b := congrFun (Classical.choose_spec (hmem y)) b
    have e2 : p b (Classical.choose (hmem y')) = y'.1 b :=
      congrFun (Classical.choose_spec (hmem y')) b
    have hdist : d b (p b (Classical.choose (hmem y))) (p b (Classical.choose (hmem y')))
        < 1 / (2 : ℝ) ^ 1 := by
      rw [e1, e2]
      exact h1
    rw [hp] at hdist
    exact hb (key1 b _ _ hdist)

/-! ### Statements of 8.2.4 -/

/-- Engelking 8.2.4 (first clause). Remark on the proof of 8.2.3: if only entourages from a base
`ℬ` of the uniformity are used there, the map `f` of that proof is still a uniform isomorphism onto
its image in the product of the factor spaces.

Here the factor spaces `Z b` (one for each `b ∈ ℬ`) come with pseudometrics `ρ b` and sequences `V b i`
as in the proof of 8.2.3: `V b 0 = X × X`, `V b 1 = b`, `V b i ∈ 𝒰`, `3 V b (i+1) ⊆ V b i` for `i ≥ 1`,
and `{ρ b < 1/2^i} ⊆ V b i ⊆ {ρ b ≤ 1/2^i}` for `i ≥ 1`. The metric `d b` on `Z b` is the one that
`ρ b` induces on the classes, and `p b : X → Z b` is the class map, so that `d b (p b x) (p b y) = ρ b x y`.
The map `f x = (p b x)_{b ∈ ℬ}` is then a uniform isomorphism of `(X, 𝒰)` onto the subspace of the
product. The statement is for any such data; the quotient construction of the book supplies it. -/
theorem uniformSpace_uniformlyIsomorphic_subspace_productMetrizable_of_base
    {X : Type u} (U : Set (Set (X × X))) (hU : IsUniformity U)
    (B : Set (Set (X × X))) (hB : IsBaseForUniformity U B)
    (ρ : B → X → X → ℝ) (hρ : ∀ b, IsUniformPseudometric U (ρ b))
    (V : B → ℕ → Set (X × X))
    (hV : ∀ b : B, V b 0 = univ ∧ V b 1 = b.1 ∧ (∀ i, V b i ∈ U) ∧
      (∀ i, 1 ≤ i → ∀ x y : X,
        (∃ a c : X, (x, a) ∈ V b (i + 1) ∧ (a, c) ∈ V b (i + 1) ∧ (c, y) ∈ V b (i + 1)) →
          (x, y) ∈ V b i) ∧
      (∀ i, 1 ≤ i → pseudoEntourage (ρ b) i ⊆ V b i ∧ V b i ⊆ {p | ρ b p.1 p.2 ≤ 1 / (2 : ℝ) ^ i}))
    (Z : B → Type u) (d : ∀ b, Z b → Z b → ℝ) (p : ∀ b, X → Z b)
    (hd : ∀ b, IsMetric (d b))
    (hp : ∀ b x y, d b (p b x) (p b y) = ρ b x y) :
    IsUniformIsomorphism U
      (subspaceUniformity (productUniformity (fun b => metricUniformity (d b)))
        (Set.range (fun (x : X) (b : B) => p b x)))
      (fun x => (⟨fun b => p b x, x, rfl⟩ : Set.range (fun (x : X) (b : B) => p b x))) := by
  have _hρ_used := hρ
  exact i8_2_4_main U hU B hB ρ V (fun b => (hV b).2.1) (fun b i => (hV b).2.2.1 i)
    (fun b i hi => (hV b).2.2.2.2 i hi) Z d p hd hp

/-- Engelking 8.2.4 (second clause). Every uniform space of weight `m` is uniformly isomorphic to a
subspace of the Cartesian product of `m` metrizable uniform spaces. The index set has cardinality `m`. -/
theorem uniformSpace_uniformlyIsomorphic_subspace_productMetrizable_of_weight
    {X : Type u} (U : Set (Set (X × X))) (hU : IsUniformity U) (m : Cardinal.{u})
    (hw : uniformSpaceWeight U = m) :
    ∃ (S : Type u) (Z : S → Type u) (W : ∀ s, Set (Set (Z s × Z s))) (M : Set (∀ s, Z s)),
      Cardinal.mk S = m ∧
      (∀ s, IsUniformity (W s) ∧ IsMetrizableUniformity (W s)) ∧
      UniformlyIsomorphic U (subspaceUniformity (productUniformity W) M) := by
  -- a base of cardinality equal to the weight
  have hne : {κ : Cardinal.{u} | ∃ B : Set (Set (X × X)), IsBaseForUniformity U B ∧
      κ = Cardinal.mk B}.Nonempty :=
    ⟨_, U, ⟨subset_rfl, fun V hV => ⟨V, hV, subset_rfl⟩⟩, rfl⟩
  obtain ⟨B, hB, hmB⟩ := csInf_mem hne
  have hBm : Cardinal.mk B = m := by
    rw [← hmB]
    exact hw
  have hBU : ∀ b : B, b.1 ∈ U := fun b => hB.1 b.2
  -- the pseudometrics of the book (Theorem 8.1.10) for the sequences of entourages
  have hseq : ∀ b : B, ∃ ρ : X → X → ℝ, IsPseudometric ρ ∧
      ∀ i : ℕ, 1 ≤ i →
        {p : X × X | ρ p.1 p.2 < 1 / (2 : ℝ) ^ i} ⊆ i8_2_4_seq hU b.1 i ∧
        i8_2_4_seq hU b.1 i ⊆ {p : X × X | ρ p.1 p.2 ≤ 1 / (2 : ℝ) ^ i} := fun b =>
    exists_pseudometric_of_entourage_seq U hU (i8_2_4_seq hU b.1)
      (fun i => (i8_2_4_seq_mem hU (hBU b) i).1) rfl (i8_2_4_seq_step hU (hBU b))
  choose ρ hρ using hseq
  refine ⟨B, fun b => Quotient (i8_2_4_setoid (ρ b) (hρ b).1),
    fun b => metricUniformity (i8_2_4_quotDist (ρ b) (hρ b).1),
    Set.range (fun (x : X) (b : B) => Quotient.mk (i8_2_4_setoid (ρ b) (hρ b).1) x),
    hBm, fun b => ⟨i8_2_4_isUniformity_metric (i8_2_4_quotDist_isMetric (ρ b) (hρ b).1),
      ⟨_, i8_2_4_quotDist_isMetric (ρ b) (hρ b).1, rfl⟩⟩, ?_⟩
  exact ⟨_, i8_2_4_main U hU B hB ρ (fun b i => i8_2_4_seq hU b.1 i) (fun b => rfl)
    (fun b i => (i8_2_4_seq_mem hU (hBU b) i).1) (fun b i hi => (hρ b).2 i hi)
    (fun b => Quotient (i8_2_4_setoid (ρ b) (hρ b).1))
    (fun b => i8_2_4_quotDist (ρ b) (hρ b).1)
    (fun b x => Quotient.mk (i8_2_4_setoid (ρ b) (hρ b).1) x)
    (fun b => i8_2_4_quotDist_isMetric (ρ b) (hρ b).1) (fun b x y => rfl)⟩

end Engelking

end I8_2_4

section I8_2_D_theorem_3_4_15_remark

open Set Topology
namespace Engelking

universe u v

/-- If `x` and `y` are related by a symmetric entourage `V`, so are `y` and `x`. -/
private theorem swap_mem_of_symm_entourage {Y : Type v} {V : Set (Y × Y)}
    (hs : SetRel.IsSymm (V : SetRel Y Y)) {x y : Y} (h : (x, y) ∈ V) : (y, x) ∈ V := by
  have h2 : Prod.swap ⁻¹' V = V := SetRel.inv_eq_self_iff.2 hs
  have h1 : (y, x) ∈ Prod.swap ⁻¹' V := h
  rw [h2] at h1
  exact h1

/-- Engelking 8.2.D.theorem-3.4.15-remark (input to the proof): every Tychonoff space `Y` is uniformizable,
that is, its topology is induced by some uniformity on `Y`. The book takes this from its Chapter 8 theory of
uniformizable spaces. -/
theorem isUniformizable_of_isTychonoff {Y : Type v} [TopologicalSpace Y] (hY : IsTychonoff Y) :
    IsUniformizable Y := by
  have hcr : CompletelyRegularSpace Y := (isTychonoff_iff.1 hY).2
  obtain ⟨u, hu⟩ := CompletelyRegularSpace.exists_uniformSpace (X := Y)
  subst hu
  have ht1 : T1Space Y := (isTychonoff_iff.1 hY).1
  -- The symmetric entourages of Mathlib's uniformity form the book's uniformity `𝒰`.
  refine ⟨{V : Set (Y × Y) | V ∈ uniformity Y ∧ SetRel.IsSymm (V : SetRel Y Y)},
    ⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ?_⟩
  · exact ⟨univ, Filter.univ_mem, inferInstance⟩
  · rintro V ⟨hV, hs⟩
    refine ⟨?_, SetRel.inv_eq_self_iff.2 hs⟩
    intro p hp
    obtain ⟨a, b⟩ := p
    have h : a = b := hp
    subst h
    exact refl_mem_uniformity hV
  · rintro V ⟨hV, hs⟩ W hW hVW
    exact ⟨Filter.mem_of_superset hV hVW, SetRel.inv_eq_self_iff.1 hW.2⟩
  · rintro V₁ ⟨h1, s1⟩ V₂ ⟨h2, s2⟩
    have := s1
    have := s2
    exact ⟨Filter.inter_mem h1 h2, inferInstance⟩
  · rintro V ⟨hV, -⟩
    obtain ⟨t, ht, hts, htV⟩ := comp_symm_mem_uniformity_sets hV
    exact ⟨t, ⟨ht, hts⟩, htV⟩
  · apply Set.Subset.antisymm
    · intro p hp
      obtain ⟨x, y⟩ := p
      have hxy : x = y := eq_of_forall_symmetric fun {V} hV hs => hp V ⟨hV, hs⟩
      show x = y
      exact hxy
    · intro p hp
      obtain ⟨x, y⟩ := p
      have hxy : x = y := hp
      subst hxy
      intro V hV
      exact refl_mem_uniformity hV.1
  · intro G
    rw [isOpen_iff_ball_subset]
    constructor
    · intro h x hx
      obtain ⟨V, hV, hVG⟩ := h x hx
      obtain ⟨V', ⟨hV', hs'⟩, hV'V⟩ := UniformSpace.hasBasis_symmetric.mem_iff.1 hV
      refine ⟨V', ⟨hV', hs'⟩, fun y hy => hVG ?_⟩
      exact hV'V (swap_mem_of_symm_entourage (x := x) (y := y) hs' hy)
    · intro h x hx
      obtain ⟨V, ⟨hV, hs⟩, hVG⟩ := h x hx
      refine ⟨V, hV, fun y hy => hVG ?_⟩
      exact swap_mem_of_symm_entourage (x := y) (y := x) hs hy

/-- Private core argument: if the compact-open topology on `C(X, Y)` is the topology of the uniformity of
uniform convergence on compacta, then `C(X, Y)` with the compact-open topology is a Tychonoff space. -/
private theorem tychonoff_compactOpen_of_convergence {X : Type u} [TopologicalSpace X] [T2Space X]
    {Y : Type v} [TopologicalSpace Y] (U : Set (Set (Y × Y))) (hU : IsUniformity U)
    (h826 : (ContinuousMap.compactOpen : TopologicalSpace C(X, Y)) =
      topOfUniformity (uniformityOfCompactConvergence (X := X) U)
        (isUniformity_uniformityOfCompactConvergence hU)) :
    @IsTychonoff C(X, Y) ContinuousMap.compactOpen := by
  have hW := isUniformity_uniformityOfCompactConvergence (X := X) hU
  rw [h826]
  have hT1 : @T1Space C(X, Y) (topOfUniformity (uniformityOfCompactConvergence (X := X) U) hW) :=
    topOfUniformity_t1 _ hW
  have hCR : @CompletelyRegularSpace C(X, Y)
      (topOfUniformity (uniformityOfCompactConvergence (X := X) U) hW) :=
    @CompletelyRegularSpace.of_exists_uniformSpace C(X, Y)
      (topOfUniformity (uniformityOfCompactConvergence (X := X) U) hW) ⟨hW.uniformSpace, rfl⟩
  exact (@isTychonoff_iff C(X, Y) (topOfUniformity (uniformityOfCompactConvergence (X := X) U) hW)).2
    ⟨hT1, hCR⟩

/-- Engelking 8.2.D.theorem-3.4.15-remark (the case of Theorem 3.4.15): for a Hausdorff space `X` and a
Tychonoff space `Y`, the space `Y^X` of continuous mappings with the compact-open topology is a Tychonoff space. -/
theorem isTychonoff_compactOpen_of_t2Space {X : Type u} [TopologicalSpace X] [T2Space X]
    {Y : Type v} [TopologicalSpace Y] (hY : IsTychonoff Y) :
    @IsTychonoff C(X, Y) ContinuousMap.compactOpen := by
  obtain ⟨U, hU, hind⟩ := isUniformizable_of_isTychonoff hY
  exact tychonoff_compactOpen_of_convergence U hU
    (topOfUniformity_compactConvergence_eq_compactOpen hU hind).symm

/-- Engelking 8.2.D.theorem-3.4.15-remark (the implication from Theorem 8.2.6): let `X` be Hausdorff and let
`𝒰` be a uniformity on `Y` inducing the topology of `Y`. If the compact-open topology on `Y^X` coincides with
the topology induced by the uniformity of uniform convergence on compacta `𝒰̂|𝒵(X)` (Theorem 8.2.6 for this
`X` and `(Y, 𝒰)`), then `Y^X` with the compact-open topology is a Tychonoff space. -/
theorem isTychonoff_compactOpen_of_uniformConvergenceOnCompacta {X : Type u} [TopologicalSpace X] [T2Space X]
    {Y : Type v} [TopologicalSpace Y] (U : Set (Set (Y × Y))) (hU : IsUniformity U)
    (hind : InducedBy U inferInstance)
    (h826 : (ContinuousMap.compactOpen : TopologicalSpace C(X, Y)) =
      topOfUniformity (uniformityOfCompactConvergence (X := X) U)
        (isUniformity_uniformityOfCompactConvergence hU)) :
    @IsTychonoff C(X, Y) ContinuousMap.compactOpen := by
  -- The topology of `Y` is already encoded in `h826`; the hypothesis `hind` is not needed for this step.
  have _unused := hind
  exact tychonoff_compactOpen_of_convergence U hU h826

end Engelking

end I8_2_D_theorem_3_4_15_remark

section I8_3_2

open Set Topology
namespace Engelking

universe u

/-- Helper (Engelking 8.3.2): if `(X, 𝒰)` is totally bounded and `V ∈ 𝒰`, there is a finite `B ⊆ M` such that
every point of `M` is `V`-close to a point of `B`. A `W ∈ 𝒰` with `W ∘ W ⊆ V` is used, and each point of a
finite `W`-dense set of `X` that is `W`-close to `M` is replaced by a point of `M` that is `W`-close to it. -/
private theorem exists_finite_subset_of_totallyBounded {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U)
    (hTB : IsTotallyBoundedUniform U) {M : Set X} {V : Set (X × X)} (hV : V ∈ U) :
    ∃ B : Set X, B.Finite ∧ B ⊆ M ∧ ∀ x ∈ M, ∃ b ∈ B, (x, b) ∈ V := by
  obtain ⟨W, hW, hWV⟩ := hU.comp V hV
  have hWd : IsDiagEntourage W := hU.diag W hW
  obtain ⟨A, hAf, hA⟩ := hTB W hW
  have hch : ∀ a : X, ∃ m : X, (∃ m' ∈ M, (m', a) ∈ W) → (m ∈ M ∧ (m, a) ∈ W) := by
    intro a
    by_cases h : ∃ m' ∈ M, (m', a) ∈ W
    · obtain ⟨m', hm', ha⟩ := h
      exact ⟨m', fun _ => ⟨hm', ha⟩⟩
    · exact ⟨a, fun h' => absurd h' h⟩
  choose g hg using hch
  refine ⟨g '' (A ∩ {a | ∃ m' ∈ M, (m', a) ∈ W}), (hAf.subset Set.inter_subset_left).image g, ?_, ?_⟩
  · rintro _ ⟨a, ha, rfl⟩
    exact (hg a ha.2).1
  · intro x hxM
    obtain ⟨a, haA, hxa⟩ := hA x
    have hmem : ∃ m' ∈ M, (m', a) ∈ W := ⟨x, hxM, hxa⟩
    refine ⟨g a, ⟨a, ⟨haA, hmem⟩, rfl⟩, ?_⟩
    have h1 : (a, g a) ∈ W := (isDiag_mem_swap_iff hWd a (g a)).1 (hg a hmem).2
    exact hWV (show (x, g a) ∈ SetRel.comp W W from ⟨a, hxa, h1⟩)

/-- Helper (Engelking 8.3.2): a point `x` of the closure of `M` in the topology induced by `𝒰` is `V`-close
to a point of `M`, for every `V ∈ 𝒰`. The ball `B(x, V)` is a neighbourhood of `x`. -/
private theorem exists_mem_of_mem_closure_uniform {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U)
    {M : Set X} {x : X} (hx : x ∈ @closure X (topOfUniformity U hU) M) {V : Set (X × X)} (hV : V ∈ U) :
    ∃ m ∈ M, (x, m) ∈ V := by
  let : TopologicalSpace X := topOfUniformity U hU
  have hnhds : ballOf x V ∈ 𝓝 x := by
    have hinv : (SetRel.inv V : Set (X × X)) = V := (hU.diag V hV).2
    have hV' : SetRel.inv V ∈ @uniformity X hU.uniformSpace := by
      rw [hinv, hU.uniformity_eq]
      exact (hU.mem_filter_iff).2 ⟨V, hV, subset_rfl⟩
    exact @SetRel.ball_mem_nhds X hU.uniformSpace x (SetRel.inv V) hV'
  obtain ⟨m, hm, hmM⟩ := mem_closure_iff_nhds.1 hx (ballOf x V) hnhds
  exact ⟨m, hmM, mem_ballOf.1 hm⟩

/-- Engelking 8.3.2, first part. If a uniform space `(X, 𝒰)` is totally bounded, then every subspace
`(M, 𝒰_M)` is totally bounded. -/
theorem isTotallyBoundedUniform_subspaceUniformity {X : Type u} (U : Set (Set (X × X)))
    (hU : IsUniformity U) (hTB : IsTotallyBoundedUniform U) (M : Set X) :
    IsTotallyBoundedUniform (subspaceUniformity U M) := by
  intro V' hV'
  obtain ⟨V, hV, rfl⟩ := hV'
  obtain ⟨B, hBf, hBM, hB⟩ := exists_finite_subset_of_totallyBounded hU hTB hV
  refine ⟨Subtype.val ⁻¹' B, Set.Finite.preimage Subtype.val_injective.injOn hBf, ?_⟩
  intro y
  obtain ⟨b, hbB, hyb⟩ := hB y.1 y.2
  exact ⟨⟨b, hBM hbB⟩, hbB, hyb⟩

/-- Engelking 8.3.2, second part. If a uniform space `(X, 𝒰)` is totally bounded, then the subspace
`(M̄, 𝒰_M̄)` on the closure `M̄` of a set `M`, taken in the topology induced by `𝒰`, is totally bounded. -/
theorem isTotallyBoundedUniform_subspaceUniformity_closure {X : Type u} (U : Set (Set (X × X)))
    (hU : IsUniformity U) (hTB : IsTotallyBoundedUniform U) (M : Set X) :
    IsTotallyBoundedUniform (subspaceUniformity U (@closure X (topOfUniformity U hU) M)) := by
  intro V' hV'
  obtain ⟨V, hV, rfl⟩ := hV'
  obtain ⟨W, hW, hWV⟩ := hU.comp V hV
  obtain ⟨B, hBf, hBM, hB⟩ := exists_finite_subset_of_totallyBounded hU hTB hW
  refine ⟨Subtype.val ⁻¹' B, Set.Finite.preimage Subtype.val_injective.injOn hBf, ?_⟩
  intro y
  obtain ⟨m, hmM, hym⟩ := exists_mem_of_mem_closure_uniform hU y.2 hW
  obtain ⟨b, hbB, hmb⟩ := hB m hmM
  refine ⟨⟨b, ?_⟩, hbB, ?_⟩
  · exact @subset_closure X (topOfUniformity U hU) M b (hBM hbB)
  · exact hWV (show (y.1, b) ∈ SetRel.comp W W from ⟨m, hym, hmb⟩)

end Engelking

end I8_3_2

section I8_3_12

open Set Topology
namespace Engelking

universe u v w

/-! ### Auxiliary material for Theorem 8.3.12

A completion is handled through an *embedding datum* `ι : X → Y` with three properties:
`(1)` every `V`-entourage pulls back to a `𝒰`-entourage, `(2)` every `𝒰`-entourage contains a pullback of
a `V`-entourage, `(3)` the image of `ι` is `V`-dense. Such a datum comes from any completion (by the uniform
isomorphism onto the subspace `A`), and the weight and total boundedness claims are proved from it. -/

/-- Auxiliary: a symmetric entourage of the diagonal is symmetric as a relation. -/
private theorem i8312_symm {Y : Type*} {Z : Set (Y × Y)} (hZ : IsDiagEntourage Z) {a b : Y}
    (h : (a, b) ∈ Z) : (b, a) ∈ Z := by
  have h2 : (b, a) ∈ SetRel.inv Z := h
  rwa [hZ.2] at h2

/-- Auxiliary: a symmetric member of a uniformity is an entourage of the diagonal. -/
private theorem i8312_isDiag_of_mem {Y : Type*} [UniformSpace Y] {Z : Set (Y × Y)}
    (hZ : Z ∈ uniformity Y) (hs : SetRel.IsSymm Z) : IsDiagEntourage Z := by
  refine ⟨fun p hp => ?_, ?_⟩
  · obtain ⟨a, b⟩ := p
    have hab : a = b := hp
    subst hab
    exact refl_mem_uniformity hZ
  · have := hs
    exact SetRel.inv_eq_self Z

/-- Auxiliary: the uniformity of `Y` restricted to its symmetric members, as Engelking's family of entourages. -/
private def i8312_V0 (Y : Type u) [UniformSpace Y] : Set (Set (Y × Y)) :=
  {Z | IsDiagEntourage Z ∧ Z ∈ uniformity Y}

/-- Auxiliary: the symmetric members of a Hausdorff uniformity form a uniformity in the sense of 8.1. -/
private theorem i8312_isUniformity_V0 (Y : Type u) [UniformSpace Y] [T0Space Y] :
    IsUniformity (i8312_V0 Y) where
  nonempty := by
    refine ⟨Set.univ, ?_, Filter.univ_mem⟩
    exact ⟨subset_univ _, Set.preimage_univ⟩
  diag := fun Z hZ => hZ.1
  up := fun Z hZ W hW hZW => ⟨hW, Filter.mem_of_superset hZ.2 hZW⟩
  inter := fun Z1 h1 Z2 h2 => ⟨h1.1.inter h2.1, Filter.inter_mem h1.2 h2.2⟩
  comp := fun Z hZ => by
    obtain ⟨t, ht, hsym, hts⟩ := comp_symm_mem_uniformity_sets hZ.2
    exact ⟨t, ⟨i8312_isDiag_of_mem ht hsym, ht⟩, hts⟩
  sInter_eq := by
    ext ⟨x, y⟩
    constructor
    · intro hxy
      have hxy' : x = y := eq_of_uniformity fun {V} hV => by
        obtain ⟨t, ht, hsym, htV⟩ := symm_of_uniformity hV
        exact htV (Set.mem_sInter.1 hxy t ⟨i8312_isDiag_of_mem ht hsym, ht⟩)
      exact hxy'
    · intro hxy
      have hxy' : x = y := hxy
      subst hxy'
      intro Z hZ
      exact hZ.1.1 rfl

/-- Auxiliary: the uniformity of `Y` is generated by the symmetric members of `𝒰_Y`. -/
private theorem i8312_uniformity_eq (Y : Type u) [UniformSpace Y] [T0Space Y] :
    @uniformity Y (i8312_isUniformity_V0 Y).uniformSpace = uniformity Y := by
  rw [(i8312_isUniformity_V0 Y).uniformity_eq]
  refine Filter.ext fun S => ?_
  rw [(i8312_isUniformity_V0 Y).mem_filter_iff]
  constructor
  · rintro ⟨Z, hZ, hZS⟩
    exact Filter.mem_of_superset hZ.2 hZS
  · intro hS
    obtain ⟨t, ht, hsym, hts⟩ := symm_of_uniformity hS
    exact ⟨t, ⟨i8312_isDiag_of_mem ht hsym, ht⟩, hts⟩

/-- Auxiliary: Engelking completeness is Mathlib's `CompleteSpace` (copy of the bridge in 8.3.9). -/
private theorem i8312_complete_iff {X : Type u} [UniformSpace X] {U : Set (Set (X × X))}
    (hU : IsUniformity U) (hUe : uniformity X = hU.filterBasis.filter)
    (hTop : ∀ F : Set X, IsUniformClosed U F ↔ IsClosed F) :
    IsCompleteUniform U ↔ CompleteSpace X := by
  have hmemU : ∀ V ∈ U, V ∈ uniformity X := fun V hV => by
    rw [hUe]; exact (hU.mem_filter_iff).2 ⟨V, hV, subset_rfl⟩
  have hsmall : ∀ s ∈ uniformity X, ∃ V ∈ U, V ⊆ s := fun s hs => by
    rw [hUe] at hs; exact (hU.mem_filter_iff).1 hs
  constructor
  · intro h
    unfold IsCompleteUniform at h
    constructor
    intro f hf
    obtain ⟨hne, hcau⟩ := cauchy_iff.1 hf
    have := hne
    obtain ⟨𝓕, h𝓕⟩ : ∃ 𝓕 : Set (Set X), ∀ F, F ∈ 𝓕 ↔ ∃ A ∈ f, F = closure A :=
      ⟨{F | ∃ A ∈ f, F = closure A}, fun F => Iff.rfl⟩
    have hcl : ∀ F ∈ 𝓕, IsUniformClosed U F := by
      intro F hF
      obtain ⟨A, -, rfl⟩ := (h𝓕 F).1 hF
      exact (hTop _).2 isClosed_closure
    have hfip : FiniteIntersectionPropertySet 𝓕 := by
      unfold FiniteIntersectionPropertySet FiniteIntersectionProperty
      have hex : ∀ i : 𝓕, ∃ A, A ∈ f ∧ (i : Set X) = closure A := fun i => by
        obtain ⟨A, hA, hi⟩ := (h𝓕 _).1 i.2
        exact ⟨A, hA, hi⟩
      choose g hgf hgi using hex
      refine ⟨⟨⟨closure univ, (h𝓕 _).2 ⟨univ, Filter.univ_mem, rfl⟩⟩⟩, fun T _ => ?_⟩
      have hB : (⋂ i ∈ T, g i) ∈ f := (Filter.biInter_finset_mem T).2 fun i _ => hgf i
      obtain ⟨x, hx⟩ := Filter.nonempty_of_mem hB
      refine ⟨x, ?_⟩
      simp only [Set.mem_iInter₂] at hx ⊢
      intro i hi
      rw [hgi i]
      exact subset_closure (hx i hi)
    have harb : ContainsArbitrarilySmallSets U 𝓕 := by
      intro V hV
      obtain ⟨W, ⟨hWu, hWc⟩, hWV⟩ := uniformity_hasBasis_closed.mem_iff.1 (hmemU V hV)
      obtain ⟨t, ht, htW⟩ := hcau W hWu
      refine ⟨closure t, (h𝓕 _).2 ⟨t, ht, rfl⟩, ?_⟩
      show closure t ×ˢ closure t ⊆ V
      calc closure t ×ˢ closure t = closure (t ×ˢ t) := closure_prod_eq.symm
        _ ⊆ W := closure_minimal htW hWc
        _ ⊆ V := hWV
    obtain ⟨x, hx⟩ := h 𝓕 hcl hfip harb
    refine ⟨x, le_nhds_of_cauchy_adhp hf (clusterPt_iff_forall_mem_closure.2 fun A hA => ?_)⟩
    exact Set.mem_sInter.1 hx (closure A) ((h𝓕 _).2 ⟨A, hA, rfl⟩)
  · intro hc
    unfold IsCompleteUniform
    intro 𝓕 hcl hfip harb
    classical
    unfold FiniteIntersectionPropertySet FiniteIntersectionProperty at hfip
    obtain ⟨⟨F0⟩, hT⟩ := hfip
    obtain ⟨x0, -⟩ := hT {F0} (Finset.singleton_nonempty F0)
    have : Nonempty X := ⟨x0⟩
    have hfin : ∀ t : Set (Set X), t ⊆ 𝓕 → t.Finite → (⋂₀ t).Nonempty := by
      intro t hts htf
      rcases t.eq_empty_or_nonempty with rfl | htne
      · simp
      · obtain ⟨A0, hA0⟩ := htne
        have hS : (htf.toFinset.subtype (· ∈ 𝓕)).Nonempty :=
          ⟨⟨A0, hts hA0⟩, Finset.mem_subtype.2 (htf.mem_toFinset.2 hA0)⟩
        obtain ⟨x, hx⟩ := hT _ hS
        simp only [Set.mem_iInter₂] at hx
        exact ⟨x, Set.mem_sInter.2 fun A hA => hx ⟨A, hts hA⟩ (Finset.mem_subtype.2 (htf.mem_toFinset.2 hA))⟩
    have : (Filter.generate 𝓕).NeBot := Filter.generate_neBot_iff.2 hfin
    have hcauchy : Cauchy (Filter.generate 𝓕) := by
      refine cauchy_iff.2 ⟨inferInstance, fun s hs => ?_⟩
      obtain ⟨V, hV, hVs⟩ := hsmall s hs
      obtain ⟨F, hF, hFV⟩ := harb V hV
      exact ⟨F, Filter.mem_generate_of_mem hF, (show F ×ˢ F ⊆ V from hFV).trans hVs⟩
    obtain ⟨x, hx⟩ := CompleteSpace.complete hcauchy
    have htend : Filter.Tendsto (id : X → X) (Filter.generate 𝓕) (𝓝 x) := by
      rw [Filter.Tendsto, Filter.map_id]; exact hx
    refine ⟨x, Set.mem_sInter.2 fun F hF => ?_⟩
    exact IsClosed.mem_of_tendsto ((hTop F).1 (hcl F hF)) htend
      (Filter.eventually_mem_set.2 (Filter.mem_generate_of_mem hF))

/-- Auxiliary: an *embedding datum* for a completion candidate `(Y, V)` of `(X, U)`: a map `ι : X → Y` which
pulls back `V`-entourages to `U`-entourages and conversely, and has `V`-dense image. -/
private def i8312_Emb {X : Type u} {Y : Type v} (U : Set (Set (X × X))) (V : Set (Set (Y × Y)))
    (ι : X → Y) : Prop :=
  (∀ Z ∈ V, ∃ W ∈ U, ∀ x x' : X, (x, x') ∈ W → (ι x, ι x') ∈ Z) ∧
  (∀ W ∈ U, ∃ Z ∈ V, ∀ x x' : X, (ι x, ι x') ∈ Z → (x, x') ∈ W) ∧
  (∀ y : Y, ∀ Z ∈ V, ∃ x : X, (y, ι x) ∈ Z)

/-- Auxiliary: every completion of `(X, 𝒰)` yields an embedding datum (the composite of the uniform isomorphism
onto the subspace `A` with the inclusion of `A`). -/
private theorem i8312_exists_emb {X : Type u} {Y : Type v} {U : Set (Set (X × X))}
    {V : Set (Set (Y × Y))} (hc : IsUniformCompletion U V) : ∃ ι : X → Y, i8312_Emb U V ι := by
  obtain ⟨-, -, -, A, hA, hiso⟩ := hc
  obtain ⟨f, g, hgf, hfg, hfu, hgu⟩ := hiso
  refine ⟨fun x => (f x).1, ?_, ?_, ?_⟩
  · intro Z hZ
    obtain ⟨W, hW, hWf⟩ := hfu (subspacePre A Z) ⟨Z, hZ, rfl⟩
    exact ⟨W, hW, fun x x' h => hWf x x' h⟩
  · intro W hW
    obtain ⟨W', hW', hgW⟩ := hgu W hW
    obtain ⟨Z, hZ, hZW⟩ := mem_subspaceUniformity.1 hW'
    refine ⟨Z, hZ, fun x x' h => ?_⟩
    have h' : (f x, f x') ∈ W' := by
      rw [← hZW]
      exact h
    have := hgW _ _ h'
    rwa [hgf x, hgf x'] at this
  · intro y Z hZ
    obtain ⟨a, haB, haA⟩ := hA y Z hZ
    refine ⟨g ⟨a, haA⟩, ?_⟩
    have he : (f (g ⟨a, haA⟩)).1 = a := congrArg Subtype.val (hfg ⟨a, haA⟩)
    show (y, (f (g ⟨a, haA⟩)).1) ∈ Z
    rw [he]
    exact haB

/-- Auxiliary: the cylinder set of points that are `Z`-close to a `ι`-pulled-back `W`-chain. -/
private def i8312_embSet {X : Type u} {Y : Type v} (V : Set (Set (Y × Y))) (ι : X → Y) (W : Set (X × X)) :
    Set (Y × Y) :=
  {p | ∀ Z ∈ V, ∃ x x' : X, (x, x') ∈ W ∧ (p.1, ι x) ∈ Z ∧ (ι x', p.2) ∈ Z}

/-- Auxiliary: the symmetrised cylinder set, which is an entourage of the diagonal when it lies in `V`. -/
private def i8312_embBase {X : Type u} {Y : Type v} (V : Set (Set (Y × Y))) (ι : X → Y) (W : Set (X × X)) :
    Set (Y × Y) :=
  i8312_embSet V ι W ∩ Prod.swap ⁻¹' i8312_embSet V ι W

/-- Auxiliary: triple chains. For `T ∈ V` there is `R ∈ V` such that any chain of three `R`-steps is a `T`-step. -/
private theorem i8312_triple {Y : Type v} {V : Set (Set (Y × Y))} (hV : IsUniformity V) {T : Set (Y × Y)}
    (hT : T ∈ V) : ∃ R ∈ V, ∀ a b c d : Y, (a, b) ∈ R → (b, c) ∈ R → (c, d) ∈ R → (a, d) ∈ T := by
  obtain ⟨S1, hS1, h1⟩ := hV.comp T hT
  obtain ⟨S2, hS2, h2⟩ := hV.comp S1 hS1
  refine ⟨S1 ∩ S2, hV.inter S1 hS1 S2 hS2, ?_⟩
  intro a b c d hab hbc hcd
  have hac : (a, c) ∈ S1 := h2 ⟨b, hab.2, hbc.2⟩
  exact h1 ⟨c, hac, hcd.1⟩

/-- Auxiliary: the set `embBase V ι W` belongs to `V` when `W` is a `U`-entourage. -/
private theorem i8312_embBase_mem {X : Type u} {Y : Type v} {U : Set (Set (X × X))}
    {V : Set (Set (Y × Y))} {ι : X → Y} (hV : IsUniformity V) (h : i8312_Emb U V ι)
    {W : Set (X × X)} (hWU : W ∈ U) : i8312_embBase V ι W ∈ V := by
  obtain ⟨T, hT, hTW⟩ := h.2.1 W hWU
  obtain ⟨R, hR, hchain⟩ := i8312_triple hV hT
  have hall : ∀ q ∈ R, q ∈ i8312_embSet V ι W := by
    intro q hq Z hZ
    have hS : R ∩ Z ∈ V := hV.inter R hR Z hZ
    obtain ⟨x, hx⟩ := h.2.2 q.1 (R ∩ Z) hS
    obtain ⟨x', hx'⟩ := h.2.2 q.2 (R ∩ Z) hS
    have hT' : (ι x, ι x') ∈ T :=
      hchain (ι x) q.1 q.2 (ι x') (i8312_symm (hV.diag R hR) hx.1) hq hx'.1
    exact ⟨x, x', hTW x x' hT', hx.2, i8312_symm (hV.diag Z hZ) hx'.2⟩
  have hsub : R ⊆ i8312_embBase V ι W := fun q hq =>
    ⟨hall q hq, hall (q.2, q.1) (i8312_symm (hV.diag R hR) hq)⟩
  have hdiag : IsDiagEntourage (i8312_embBase V ι W) := by
    refine ⟨fun p hp => hsub ((hV.diag R hR).1 hp), ?_⟩
    ext p
    exact and_comm
  exact hV.up R hR _ hdiag hsub

/-- Auxiliary (base of `𝒱`): the family `{embBase V ι W : W ∈ ℬ}` is a base of `V` when `ℬ` is a base of `U`. -/
private theorem i8312_base_V {X : Type u} {Y : Type u} {U : Set (Set (X × X))}
    {V : Set (Set (Y × Y))} {ι : X → Y} (hV : IsUniformity V) (h : i8312_Emb U V ι)
    {B : Set (Set (X × X))} (hB : IsBaseForUniformity U B) :
    ∃ BV : Set (Set (Y × Y)), IsBaseForUniformity V BV ∧ Cardinal.mk BV ≤ Cardinal.mk B := by
  refine ⟨i8312_embBase V ι '' B, ⟨?_, ?_⟩, Cardinal.mk_image_le⟩
  · rintro _ ⟨W, hW, rfl⟩
    exact i8312_embBase_mem hV h (hB.1 hW)
  · intro Z hZ
    obtain ⟨T1, hT1, hchain⟩ := i8312_triple hV hZ
    obtain ⟨WT, hWT, hWTT⟩ := h.1 T1 hT1
    obtain ⟨W0, hW0, hW0WT⟩ := hB.2 WT hWT
    refine ⟨i8312_embBase V ι W0, ⟨W0, hW0, rfl⟩, ?_⟩
    intro p hp
    obtain ⟨x, x', hxx, hpx, hxp⟩ := hp.1 T1 hT1
    exact hchain p.1 (ι x) (ι x') p.2 hpx (hWTT x x' (hW0WT hxx)) hxp

/-- Auxiliary (base of `𝒰`): a base of `V` pulls back to a base of `U` of no larger cardinality. -/
private theorem i8312_base_U {X : Type u} {Y : Type u} {U : Set (Set (X × X))}
    {V : Set (Set (Y × Y))} {ι : X → Y} (h : i8312_Emb U V ι)
    {B : Set (Set (Y × Y))} (hB : IsBaseForUniformity V B) :
    ∃ BU : Set (Set (X × X)), IsBaseForUniformity U BU ∧ Cardinal.mk BU ≤ Cardinal.mk B := by
  have hP : ∀ E ∈ B, ∃ W ∈ U, ∀ x x' : X, (x, x') ∈ W → (ι x, ι x') ∈ E :=
    fun E hE => h.1 E (hB.1 hE)
  choose! Wf hWfU hWf using hP
  refine ⟨Wf '' B, ⟨?_, ?_⟩, Cardinal.mk_image_le⟩
  · rintro _ ⟨E, hE, rfl⟩
    exact hWfU E hE
  · intro W hW
    obtain ⟨Z, hZ, hZW⟩ := h.2.1 W hW
    obtain ⟨E, hE, hEZ⟩ := hB.2 Z hZ
    exact ⟨Wf E, ⟨E, hE, rfl⟩, fun p hp => hZW p.1 p.2 (hEZ (hWf E hE p.1 p.2 hp))⟩

/-- Auxiliary: weight is invariant under an embedding datum. -/
private theorem i8312_weight_eq {X : Type u} {Y : Type u} {U : Set (Set (X × X))}
    {V : Set (Set (Y × Y))} (hV : IsUniformity V) {ι : X → Y}
    (h : i8312_Emb U V ι) : uniformityWeight V = uniformityWeight U := by
  have hbU : IsBaseForUniformity U U := ⟨subset_rfl, fun W hW => ⟨W, hW, subset_rfl⟩⟩
  have hbV : IsBaseForUniformity V V := ⟨subset_rfl, fun W hW => ⟨W, hW, subset_rfl⟩⟩
  unfold uniformityWeight
  apply le_antisymm
  · refine le_csInf ⟨Cardinal.mk U, U, hbU, rfl⟩ ?_
    rintro κ ⟨B, hB, rfl⟩
    obtain ⟨BV, hBV, hle⟩ := i8312_base_V hV h hB
    have hmem : Cardinal.mk BV ∈ {κ : Cardinal.{u} | ∃ B, IsBaseForUniformity V B ∧ κ = Cardinal.mk B} :=
      ⟨BV, hBV, rfl⟩
    exact (csInf_le' hmem).trans hle
  · refine le_csInf ⟨Cardinal.mk V, V, hbV, rfl⟩ ?_
    rintro κ ⟨B, hB, rfl⟩
    obtain ⟨BU, hBU, hle⟩ := i8312_base_U h hB
    have hmem : Cardinal.mk BU ∈ {κ : Cardinal.{u} | ∃ B, IsBaseForUniformity U B ∧ κ = Cardinal.mk B} :=
      ⟨BU, hBU, rfl⟩
    exact (csInf_le' hmem).trans hle

/-- Auxiliary: an embedding datum gives total boundedness of `V` from that of `U`. -/
private theorem i8312_tb {X : Type u} {Y : Type v} {U : Set (Set (X × X))}
    {V : Set (Set (Y × Y))} {ι : X → Y} (hV : IsUniformity V) (h : i8312_Emb U V ι)
    (hX : IsTotallyBoundedUniform U) : IsTotallyBoundedUniform V := by
  intro Z hZ
  obtain ⟨T, hT, hTZ⟩ := hV.comp Z hZ
  obtain ⟨W, hW, hWT⟩ := h.1 T hT
  obtain ⟨F, hF, hFW⟩ := hX W hW
  refine ⟨ι '' F, hF.image ι, fun y => ?_⟩
  obtain ⟨x, hx⟩ := h.2.2 y T hT
  obtain ⟨f, hfF, hxf⟩ := hFW x
  exact ⟨ι f, Set.mem_image_of_mem ι hfF, hTZ ⟨ι x, hx, hWT x f hxf⟩⟩

/-- Auxiliary: an embedding datum whose domain is a uniform space gives a uniform isomorphism onto the subspace
`ι(X)` of `(Y, V)`. -/
private theorem i8312_iso_range {X : Type u} {Y : Type v} {U : Set (Set (X × X))}
    {V : Set (Set (Y × Y))} {ι : X → Y} (hU : IsUniformity U) (hV : IsUniformity V)
    (h : i8312_Emb U V ι) : UniformlyIsomorphic U (subspaceUniformity V (Set.range ι)) := by
  have hinj : Function.Injective ι := by
    intro x x' hxx
    have hmem : (x, x') ∈ ⋂₀ U := by
      refine Set.mem_sInter.2 fun W hW => ?_
      obtain ⟨Z, hZ, hZW⟩ := h.2.1 W hW
      apply hZW
      rw [hxx]
      exact (hV.diag Z hZ).1 (show (ι x', ι x') ∈ SetRel.id from rfl)
    rw [hU.sInter_eq] at hmem
    exact hmem
  have hg : ∀ a : Set.range ι, ι (Classical.choose a.2) = a.1 := fun a =>
    Classical.choose_spec a.2
  refine ⟨fun x => ⟨ι x, Set.mem_range_self x⟩, fun a => Classical.choose a.2, ?_, ?_, ?_, ?_⟩
  · intro x
    apply hinj
    exact hg ⟨ι x, Set.mem_range_self x⟩
  · intro a
    exact Subtype.ext (hg a)
  · intro W' hW'
    obtain ⟨Z, hZ, rfl⟩ := mem_subspaceUniformity.1 hW'
    obtain ⟨W, hW, hWZ⟩ := h.1 Z hZ
    exact ⟨W, hW, fun x x' hx => hWZ x x' hx⟩
  · intro W hW
    obtain ⟨Z, hZ, hZW⟩ := h.2.1 W hW
    refine ⟨subspacePre (Set.range ι) Z, ⟨Z, hZ, rfl⟩, fun a a' ha => ?_⟩
    apply hZW
    rw [hg a, hg a']
    exact ha

/-- Auxiliary: the embedding datum of a dense uniform embedding is `V`-dense. -/
private theorem i8312_dense_range {X : Type u} {Y : Type v} {U : Set (Set (X × X))}
    {V : Set (Set (Y × Y))} {ι : X → Y} (h : i8312_Emb U V ι) : IsUniformDense V (Set.range ι) := by
  intro y Z hZ
  obtain ⟨x, hx⟩ := h.2.2 y Z hZ
  exact ⟨ι x, mem_ballOf.2 hx, Set.mem_range_self x⟩

/-- Auxiliary: existence of the completion of a uniform space whose uniformity is generated by `U`. -/
private theorem i8312_exists_gen {X : Type u} [UniformSpace X] {U : Set (Set (X × X))}
    (hU : IsUniformity U) (hUe : uniformity X = hU.filterBasis.filter) :
    ∃ (Y : Type u) (V : Set (Set (Y × Y))), IsUniformCompletion U V := by
  refine ⟨UniformSpace.Completion X, i8312_V0 (UniformSpace.Completion X), ?_⟩
  have hV0 := i8312_isUniformity_V0 (UniformSpace.Completion X)
  have hEq := i8312_uniformity_eq (UniformSpace.Completion X)
  have hcs : @CompleteSpace (UniformSpace.Completion X) hV0.uniformSpace := by
    have hinst : hV0.uniformSpace = (inferInstance : UniformSpace (UniformSpace.Completion X)) :=
      UniformSpace.ext hEq
    rw [hinst]
    infer_instance
  have hcomp : IsCompleteUniform (i8312_V0 (UniformSpace.Completion X)) :=
    (@i8312_complete_iff (UniformSpace.Completion X) hV0.uniformSpace _ hV0 hV0.uniformity_eq
      (fun _ => isUniformClosed_iff_isClosed hV0)).2 hcs
  have hemb : i8312_Emb U (i8312_V0 (UniformSpace.Completion X))
      (fun x : X => (x : UniformSpace.Completion X)) := by
    refine ⟨?_, ?_, ?_⟩
    · intro Z hZ
      have hpre : (fun p : X × X => ((p.1 : UniformSpace.Completion X), (p.2 : UniformSpace.Completion X))) ⁻¹' Z
          ∈ uniformity X := by
        rw [← UniformSpace.Completion.comap_coe_eq_uniformity]
        exact Filter.preimage_mem_comap hZ.2
      rw [hUe] at hpre
      obtain ⟨W, hW, hWsub⟩ := (hU.mem_filter_iff).1 hpre
      exact ⟨W, hW, fun x x' hx => hWsub hx⟩
    · intro W hW
      have hW' : W ∈ uniformity X := by
        rw [hUe]
        exact (hU.mem_filter_iff).2 ⟨W, hW, subset_rfl⟩
      rw [← UniformSpace.Completion.comap_coe_eq_uniformity, Filter.mem_comap] at hW'
      obtain ⟨t, ht, htW⟩ := hW'
      obtain ⟨t', ht', hsym, ht't⟩ := symm_of_uniformity ht
      refine ⟨t', ⟨i8312_isDiag_of_mem ht' hsym, ht'⟩, fun x x' hx => htW (ht't hx)⟩
    · intro y Z hZ
      obtain ⟨b, hb1, x, rfl⟩ := UniformSpace.mem_closure_iff_ball.1 (UniformSpace.Completion.denseRange_coe y)
        hZ.2
      exact ⟨x, i8312_symm hZ.1 hb1⟩
  exact ⟨hU, i8312_isUniformity_V0 (UniformSpace.Completion X), hcomp, Set.range (fun x : X => (x : UniformSpace.Completion X)),
    i8312_dense_range hemb, i8312_iso_range hU (i8312_isUniformity_V0 (UniformSpace.Completion X)) hemb⟩

/-! ### Statements of Theorem 8.3.12 -/

/-- Engelking 8.3.12 (existence). Every uniform space `(X, 𝒰)` has a completion: a complete uniform space
`(Y, 𝒱)` containing a dense subset `A` with respect to which `(X, 𝒰)` is uniformly isomorphic to the subspace
`(A, 𝒱_A)`. The completion is taken in the same universe as `X`. -/
theorem exists_isUniformCompletion {X : Type u} (U : Set (Set (X × X))) (hU : IsUniformity U) :
    ∃ (Y : Type u) (V : Set (Set (Y × Y))), IsUniformCompletion U V := by
  exact @i8312_exists_gen X hU.uniformSpace U hU hU.uniformity_eq

/-- Engelking 8.3.12 (uniqueness). Any two completions of a uniform space `(X, 𝒰)` are uniformly isomorphic. -/
theorem uniformlyIsomorphic_of_isUniformCompletion {X : Type u} {Y : Type v} {Y' : Type w}
    {U : Set (Set (X × X))} {V : Set (Set (Y × Y))} {V' : Set (Set (Y' × Y'))}
    (hc : IsUniformCompletion U V) (hc' : IsUniformCompletion U V') :
    UniformlyIsomorphic V V' := by
  obtain ⟨hU, hV, hVc, A, hAd, h1⟩ := hc
  obtain ⟨-, hV', hV'c, B, hBd, h2⟩ := hc'
  obtain ⟨f1, g1, hg1f1, hf1g1, hf1, hg1⟩ := h1
  obtain ⟨f2, g2, hg2f2, hf2g2, hf2, hg2⟩ := h2
  have hiso : IsUniformIsomorphism (subspaceUniformity V A) (subspaceUniformity V' B)
      (fun a => f2 (g1 a)) := by
    refine ⟨fun b => f1 (g2 b), ?_, ?_, ?_, ?_⟩
    · intro a
      show f1 (g2 (f2 (g1 a))) = a
      rw [hg2f2, hf1g1]
    · intro b
      show f2 (g1 (f1 (g2 b))) = b
      rw [hg1f1, hf2g2]
    · exact IsUniformlyContinuous.comp hg1 hf2
    · exact IsUniformlyContinuous.comp hg2 hf1
  obtain ⟨F, hF, -⟩ := exists_uniformIsomorphism_extension_of_dense_complete V V' hV hV' hVc hV'c A B
    hAd hBd (fun a => f2 (g1 a)) hiso
  exact ⟨F, hF⟩

/-- Engelking 8.3.12 (weight). A completion `(Y, 𝒱)` of `(X, 𝒰)` has the same uniform weight as `(X, 𝒰)`,
that is `w(𝒱) = w(𝒰)`. -/
theorem uniformityWeight_eq_of_isUniformCompletion {X : Type u} {Y : Type u}
    {U : Set (Set (X × X))} {V : Set (Set (Y × Y))}
    (hc : IsUniformCompletion U V) :
    uniformityWeight V = uniformityWeight U := by
  obtain ⟨ι, h⟩ := i8312_exists_emb hc
  exact i8312_weight_eq hc.2.1 h

/-- Engelking 8.3.12 (total boundedness). If `(X, 𝒰)` is totally bounded, then so is every completion
`(Y, 𝒱)` of it. -/
theorem isTotallyBoundedUniform_of_isUniformCompletion {X : Type u} {Y : Type v}
    {U : Set (Set (X × X))} {V : Set (Set (Y × Y))}
    (hXtb : IsTotallyBoundedUniform U) (hc : IsUniformCompletion U V) :
    IsTotallyBoundedUniform V := by
  obtain ⟨ι, h⟩ := i8312_exists_emb hc
  exact i8312_tb hc.2.1 h hXtb

end Engelking

end I8_3_12

section I8_3_14

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.3.14. A uniformity on a compact uniform space (the topology it induces is compact) is totally bounded. -/
theorem isTotallyBoundedUniform_of_isCompactUniform {X : Type u} (U : Set (Set (X × X)))
    (hU : IsUniformity U) (hc : IsCompactUniform U) :
    IsTotallyBoundedUniform U := by
  -- Compactness of the induced topology gives compactness of the whole space, and a compact subset of a
  -- uniform space is totally bounded; the bridge lemma translates this back to Engelking's notion.
  rw [isTotallyBoundedUniform_iff hU]
  have hcs : @CompactSpace X (topOfUniformity U hU) := (isCompactUniform_iff_compactSpace hU).1 hc
  have hcomp : @IsCompact X hU.uniformSpace.toTopologicalSpace univ :=
    @isCompact_univ X (topOfUniformity U hU) hcs
  exact @IsCompact.totallyBounded X hU.uniformSpace univ hcomp

end Engelking

end I8_3_14

section I8_3_16

open Set Topology
namespace Engelking

universe u

/-- Auxiliary (Engelking 8.3.16): a uniform space `(X, 𝒰)` in which every family of closed sets with the finite
intersection property and arbitrarily small members has non-empty intersection (`IsCompleteUniform`) is complete in
Mathlib's sense: every Cauchy filter converges. The family used is the closures of the members of the filter. -/
private theorem completeSpace_of_isCompleteUniform_I8_3_16 {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U)
    (hc : IsCompleteUniform U) : @CompleteSpace X hU.uniformSpace := by
  refine @CompleteSpace.mk X hU.uniformSpace ?_
  intro f hf
  have : f.NeBot := hf.1
  let 𝓕 : Set (Set X) := {F | ∃ t ∈ f, F = @closure X (topOfUniformity U hU) t}
  -- every closure of a member of `f` is closed in the uniform topology
  have hclosed : ∀ F ∈ 𝓕, IsUniformClosed U F := by
    rintro F ⟨t, _, rfl⟩
    exact (isUniformClosed_iff_isClosed hU).2 (@isClosed_closure X (topOfUniformity U hU) _)
  -- the closures of members of a filter have the finite intersection property
  have hch : ∀ i : 𝓕, ∃ t, t ∈ f ∧ (i : Set X) = @closure X (topOfUniformity U hU) t := fun i => by
    obtain ⟨t, ht, h⟩ := i.2
    exact ⟨t, ht, h⟩
  choose T hTf hTi using hch
  have hfip : FiniteIntersectionPropertySet 𝓕 := by
    refine ⟨⟨⟨@closure X (topOfUniformity U hU) univ, univ, Filter.univ_mem, rfl⟩⟩, fun S _ => ?_⟩
    have hfin : (⋂ i ∈ S, T i) ∈ f := (Filter.biInter_finset_mem S).2 fun i _ => hTf i
    obtain ⟨x, hx⟩ := Filter.nonempty_of_mem hfin
    refine ⟨x, Set.mem_iInter₂.2 fun i hi => ?_⟩
    show x ∈ (i : Set X)
    rw [hTi i]
    have hsub : T i ⊆ @closure X (topOfUniformity U hU) (T i) := @subset_closure X (topOfUniformity U hU) (T i)
    exact hsub (Set.mem_iInter₂.1 hx i hi)
  -- the closures of members of a Cauchy filter contain arbitrarily small sets
  have hsmall : ContainsArbitrarilySmallSets U 𝓕 := by
    intro V hV
    have hVm : V ∈ @uniformity X hU.uniformSpace := by
      rw [hU.uniformity_eq]
      exact (hU.mem_filter_iff).2 ⟨V, hV, subset_rfl⟩
    obtain ⟨Vc, hVcm, hVcC, hVcV⟩ := @mem_uniformity_isClosed X hU.uniformSpace V hVm
    obtain ⟨t, ht, htV⟩ := (Filter.mem_prod_self_iff).1 (hf.2 hVcm)
    refine ⟨@closure X (topOfUniformity U hU) t, ⟨t, ht, rfl⟩, ?_⟩
    show @closure X (topOfUniformity U hU) t ×ˢ @closure X (topOfUniformity U hU) t ⊆ V
    rw [← @closure_prod_eq X X (topOfUniformity U hU) (topOfUniformity U hU)]
    exact (@closure_minimal (X × X) (@instTopologicalSpaceProd X X (topOfUniformity U hU) (topOfUniformity U hU))
      (t ×ˢ t) Vc (fun p hp => htV hp) hVcC).trans hVcV
  obtain ⟨x, hx⟩ := hc 𝓕 hclosed hfip hsmall
  refine ⟨x, @le_nhds_of_cauchy_adhp X hU.uniformSpace f x hf ?_⟩
  refine (@clusterPt_iff_forall_mem_closure X hU.uniformSpace.toTopologicalSpace x f).2 fun s hs => ?_
  exact Set.mem_sInter.1 hx _ ⟨s, hs, rfl⟩

/-- Engelking 8.3.16. A uniform space `(X,𝒰)` is compact if and only if it is both totally bounded and complete. -/
theorem isCompactUniform_iff_isTotallyBoundedUniform_and_isCompleteUniform {X : Type u}
    (U : Set (Set (X × X))) (hU : IsUniformity U) :
    IsCompactUniform U ↔ IsTotallyBoundedUniform U ∧ IsCompleteUniform U := by
  constructor
  · intro hc
    exact ⟨isTotallyBoundedUniform_of_isCompactUniform U hU hc, isCompleteUniform_of_isCompactUniform U hU hc⟩
  · rintro ⟨htb, hcomp⟩
    rw [isCompactUniform_iff_compactSpace hU]
    have hC : @CompleteSpace X hU.uniformSpace := completeSpace_of_isCompleteUniform_I8_3_16 hU hcomp
    have htb' : @TotallyBounded X hU.uniformSpace univ := (isTotallyBoundedUniform_iff hU).1 htb
    have hK : @IsCompact X (topOfUniformity U hU) univ :=
      @TotallyBounded.isCompact_of_isClosed X hU.uniformSpace hC univ htb' (@isClosed_univ X hU.uniformSpace.toTopologicalSpace)
    exact (@isCompact_univ_iff X (topOfUniformity U hU)).1 hK

end Engelking

end I8_3_16

section I8_3_17

open Set Topology
namespace Engelking

universe u v

/-- Auxiliary: uniform continuity for two uniformities possibly living in different universes, read through the
Mathlib uniform structures (the glossary bridge `isUniformlyContinuous_iff` forces one universe). -/
private theorem isUniformlyContinuous_iff_uniformContinuous {X : Type u} {Y : Type v} {U : Set (Set (X × X))}
    {V : Set (Set (Y × Y))} (hU : IsUniformity U) (hV : IsUniformity V) {f : X → Y} :
    IsUniformlyContinuous U V f ↔ @UniformContinuous X Y hU.uniformSpace hV.uniformSpace f := by
  rw [@uniformContinuous_def X Y hU.uniformSpace hV.uniformSpace, hU.uniformity_eq, hV.uniformity_eq]
  constructor
  · intro h r hr
    obtain ⟨W, hW, hWr⟩ := (hV.mem_filter_iff).1 hr
    obtain ⟨W', hW', hW'f⟩ := h W hW
    exact Filter.mem_of_superset ((hU.mem_filter_iff).2 ⟨W', hW', subset_rfl⟩)
      fun p hp => hWr (hW'f p.1 p.2 hp)
  · intro h W hW
    obtain ⟨W', hW', hW'f⟩ := (hU.mem_filter_iff).1 (h W ((hV.mem_filter_iff).2 ⟨W, hW, subset_rfl⟩))
    exact ⟨W', hW', fun x x' hx => hW'f hx⟩

/-- Auxiliary: the subspace uniformity of `A ⊆ Y` has the Mathlib subtype uniform structure. -/
private theorem uniformSpace_subspace_eq {Y : Type v} {V : Set (Set (Y × Y))} (hV : IsUniformity V) (A : Set Y) :
    (isUniformity_subspaceUniformity hV A).uniformSpace =
      @instUniformSpaceSubtype Y (fun y => y ∈ A) hV.uniformSpace :=
  UniformSpace.ext ((isUniformity_subspaceUniformity hV A).uniformity_eq.trans
    (uniformity_subspaceUniformity_eq hV A).symm)

/-- Auxiliary: uniform continuity of a map into a subspace `A ⊆ Y`, read through the Mathlib subtype structure. -/
private theorem isUniformlyContinuous_into_subspace_iff {X : Type u} {Y : Type v} {U : Set (Set (X × X))}
    {V : Set (Set (Y × Y))} (hU : IsUniformity U) (hV : IsUniformity V) (A : Set Y) (f : X → A) :
    IsUniformlyContinuous U (subspaceUniformity V A) f ↔
      @UniformContinuous X A hU.uniformSpace (@instUniformSpaceSubtype Y (fun y => y ∈ A) hV.uniformSpace) f := by
  have h := isUniformlyContinuous_iff_uniformContinuous hU (isUniformity_subspaceUniformity hV A) (f := f)
  rw [uniformSpace_subspace_eq hV A] at h
  exact h

/-- Auxiliary: uniform continuity of a map out of a subspace `A ⊆ Y`, read through the Mathlib subtype structure. -/
private theorem isUniformlyContinuous_from_subspace_iff {X : Type u} {Y : Type v} {U : Set (Set (X × X))}
    {V : Set (Set (Y × Y))} (hU : IsUniformity U) (hV : IsUniformity V) (A : Set Y) (g : A → X) :
    IsUniformlyContinuous (subspaceUniformity V A) U g ↔
      @UniformContinuous A X (@instUniformSpaceSubtype Y (fun y => y ∈ A) hV.uniformSpace) hU.uniformSpace g := by
  have h := isUniformlyContinuous_iff_uniformContinuous (isUniformity_subspaceUniformity hV A) hU (f := g)
  rw [uniformSpace_subspace_eq hV A] at h
  exact h

/-- Auxiliary: if `(X, 𝒰)` is uniformly isomorphic to a dense subspace `A` of `(Y, 𝒱)`, then `𝒱` is totally bounded
exactly when `𝒰` is. The forward direction pulls total boundedness of `Y` back to `A` and then maps it onto `X`;
the backward direction pushes total boundedness of `X` onto `A`, passes to `Y` and takes closures. -/
private theorem isTotallyBoundedUniform_iff_of_isUniformIsomorphism {X : Type u} {Y : Type v}
    {U : Set (Set (X × X))} {V : Set (Set (Y × Y))} (hU : IsUniformity U) (hV : IsUniformity V)
    (A : Set Y) (hAd : IsUniformDense V A) (f : X → A) (g : A → X)
    (hlf : Function.LeftInverse g f) (hrf : Function.RightInverse g f)
    (hf : IsUniformlyContinuous U (subspaceUniformity V A) f)
    (hg : IsUniformlyContinuous (subspaceUniformity V A) U g) :
    IsTotallyBoundedUniform V ↔ IsTotallyBoundedUniform U := by
  let : UniformSpace X := hU.uniformSpace
  let : UniformSpace Y := hV.uniformSpace
  have hfc : UniformContinuous f := (isUniformlyContinuous_into_subspace_iff hU hV A f).1 hf
  have hgc : UniformContinuous g := (isUniformlyContinuous_from_subspace_iff hU hV A g).1 hg
  rw [isTotallyBoundedUniform_iff hU, isTotallyBoundedUniform_iff hV]
  constructor
  · intro hY
    have hA : TotallyBounded (univ : Set A) := by
      have := totallyBounded_preimage (isUniformInducing_val A) hY
      simpa using this
    have hX : TotallyBounded (g '' univ) := hA.image hgc
    rwa [Set.image_univ_of_surjective hlf.surjective] at hX
  · intro hX
    have hA : TotallyBounded (f '' univ) := hX.image hfc
    rw [Set.image_univ_of_surjective hrf.surjective] at hA
    have hAY : TotallyBounded (Subtype.val '' (univ : Set A)) :=
      (totallyBounded_image_iff (isUniformInducing_val A)).2 hA
    rw [Set.image_univ, Subtype.range_coe] at hAY
    have hcl : TotallyBounded (closure A) := hAY.closure
    have hdense : closure A = univ := (isUniformDense_iff_dense hV).1 hAd |>.closure_eq
    rwa [hdense] at hcl

/-- Engelking 8.3.17. Let `(X, 𝒰)` be a uniform space and `(Y, 𝒱)` its completion in the sense of Theorem 8.3.12.
Then `(Y, 𝒱)` is compact if and only if `(X, 𝒰)` is totally bounded. -/
theorem isCompactUniform_completion_iff_isTotallyBoundedUniform {X : Type u} {Y : Type v}
    (U : Set (Set (X × X))) (V : Set (Set (Y × Y))) (hc : IsUniformCompletion U V) :
    IsCompactUniform V ↔ IsTotallyBoundedUniform U := by
  obtain ⟨hU, hV, hcV, A, hAd, f, g, hlf, hrf, hf, hg⟩ := hc
  rw [isCompactUniform_iff_isTotallyBoundedUniform_and_isCompleteUniform V hV]
  have key := isTotallyBoundedUniform_iff_of_isUniformIsomorphism hU hV A hAd f g hlf hrf hf hg
  constructor
  · exact fun h => key.1 h.1
  · intro h
    exact ⟨key.2 h, hcV⟩

end Engelking

end I8_3_17

section I8_3_18

open Set Topology
namespace Engelking

universe u

/-- Auxiliary: a topology induced by a uniformity is the topology of that uniformity (determined by its open sets). -/
private theorem topology_eq_of_inducedBy_aux {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U)
    {T : TopologicalSpace X} (hT : InducedBy U T) : T = topOfUniformity U hU :=
  TopologicalSpace.ext_iff.2 fun G => (hT G).trans (isOpen_topOfUniformity_iff hU).symm

/-- Auxiliary: a bounded continuous real function is uniformly continuous for the uniformity `𝒞*`, since
`|g(x) - g(y)|` is one of the pseudometrics `ρ_{f}` with `f ∈ C*(X)`. -/
private theorem uniformContinuous_of_bounded_aux {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    (g : X → ℝ) (hg : Continuous g) (hb : IsBoundedFunction g) :
    @UniformContinuous X ℝ (isUniformity_uniformityCStar hX).uniformSpace _ g := by
  have hU := isUniformity_uniformityCStar hX
  refine (@uniformContinuous_def X ℝ (isUniformity_uniformityCStar hX).uniformSpace _ g).2 ?_
  intro r hr
  obtain ⟨ε, hε, hεr⟩ := Metric.mem_uniformity_dist.1 hr
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt (1 / ε) (one_lt_two : (1 : ℝ) < 2)
  set ρ : X → X → ℝ := fnPseudometric (fun _ : Fin 1 => g) with hρdef
  have hρ : ∀ a b, ρ a b = |g a - g b| := fun a b => by simp [hρdef, fnPseudometric]
  have hsmall : 1 / (2 : ℝ) ^ (n + 1) < ε := by
    have hpos : (0 : ℝ) < 2 ^ (n + 1) := by positivity
    rw [div_lt_iff₀ hpos]
    rw [div_lt_iff₀ hε] at hn
    rw [pow_succ]
    nlinarith
  have hdiag : IsDiagEntourage (pseudoEntourage ρ (n + 1)) := by
    refine ⟨?_, ?_⟩
    · rintro ⟨x, y⟩ hp
      simp only [SetRel.id, Set.mem_ofPred_eq] at hp
      subst hp
      show ρ x x < 1 / (2 : ℝ) ^ (n + 1)
      rw [hρ, sub_self, abs_zero]
      positivity
    · ext ⟨a, b⟩
      simp [SetRel.inv, pseudoEntourage, hρ, abs_sub_comm]
  have hρmem : ρ ∈ fnPseudometricFamily (contBoundedRealFuns X) :=
    show ∃ k : ℕ, ∃ fs : Fin k → X → ℝ, (∀ i, fs i ∈ contBoundedRealFuns X) ∧ ρ = fnPseudometric fs from
      ⟨1, fun _ => g, fun _ => (And.intro hg hb : Continuous g ∧ IsBoundedFunction g), rfl⟩
  have hWU : pseudoEntourage ρ (n + 1) ∈ uniformityCStar X :=
    (show IsDiagEntourage (pseudoEntourage ρ (n + 1)) ∧
        ∃ σ ∈ fnPseudometricFamily (contBoundedRealFuns X), ∃ i : ℕ, 1 ≤ i ∧
          IsDiagEntourage (pseudoEntourage σ i) ∧ pseudoEntourage σ i ⊆ pseudoEntourage ρ (n + 1) from
      ⟨hdiag, ρ, hρmem, n + 1, by omega, hdiag, subset_rfl⟩)
  refine (hU.mem_filter_iff).2 ⟨_, hWU, ?_⟩
  rintro ⟨x, y⟩ hp
  have hp' : ρ x y < 1 / (2 : ℝ) ^ (n + 1) := hp
  rw [hρ] at hp'
  show (g x, g y) ∈ r
  apply hεr
  rw [Real.dist_eq]
  linarith

/-- Auxiliary: every bounded continuous real function on `X` extends continuously to the completion `Y`. -/
private theorem exists_extension_bounded_aux {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    {Y : Type u} {V : Set (Set (Y × Y))} (hV : IsUniformity V) (A : Set Y) (hA : IsUniformDense V A)
    (f : X → A) (hf : IsUniformIsomorphism (uniformityCStar X) (subspaceUniformity V A) f)
    (g : X → ℝ) (hg : Continuous g) (hb : IsBoundedFunction g) :
    ∃ H : Y → ℝ, @Continuous Y ℝ (topOfUniformity V hV) _ H ∧ ∀ x, H (f x : Y) = g x := by
  have hf' := hf
  obtain ⟨g0, hgl, hgr, -, hg0⟩ := hf'
  let : UniformSpace Y := hV.uniformSpace
  let : UniformSpace X := (isUniformity_uniformityCStar hX).uniformSpace
  let : UniformSpace A := @instUniformSpaceSubtype Y (fun y => y ∈ A) hV.uniformSpace
  have hUA := isUniformity_subspaceUniformity hV A
  have hUAeq : hUA.uniformSpace = @instUniformSpaceSubtype Y (fun y => y ∈ A) hV.uniformSpace :=
    UniformSpace.ext (hUA.uniformity_eq.trans (uniformity_subspaceUniformity_eq hV A).symm)
  have hg0U : @UniformContinuous A X (@instUniformSpaceSubtype Y (fun y => y ∈ A) hV.uniformSpace)
      (isUniformity_uniformityCStar hX).uniformSpace g0 := by
    rw [← hUAeq]
    exact (isUniformlyContinuous_iff hUA (isUniformity_uniformityCStar hX)).1 hg0
  have hgU := uniformContinuous_of_bounded_aux hX g hg hb
  have hφ := hgU.comp hg0U
  have hdA : Dense A := (isUniformDense_iff_dense hV).1 hA
  refine ⟨hdA.extend (g ∘ g0), (hdA.uniformContinuous_extend hφ).continuous, fun x => ?_⟩
  rw [hdA.extend_of_ind hφ (f x)]
  exact congrArg g (hgl x)

/-- Auxiliary: for a completion `f : (X, 𝒞*) → (A, 𝒱_A)` (with `A` dense), the map `x ↦ f x` is a continuous embedding
of the topology of `X` into the topology of `Y`, with dense range. -/
private theorem completion_map_aux {X : Type u} {Y : Type u} {U : Set (Set (X × X))}
    {V : Set (Set (Y × Y))} (hU : IsUniformity U) (hV : IsUniformity V)
    {T : TopologicalSpace X} (hT : InducedBy U T)
    {T' : TopologicalSpace Y} (hT' : InducedBy V T') (A : Set Y) (hA : IsUniformDense V A)
    (f : X → A) (hf : IsUniformIsomorphism U (subspaceUniformity V A) f) :
    @Continuous X Y T T' (fun x => (f x : Y)) ∧ @IsEmbedding X Y T T' (fun x => (f x : Y)) ∧
      @Dense Y T' (Set.range (fun x => (f x : Y))) := by
  obtain rfl : T = topOfUniformity U hU := topology_eq_of_inducedBy_aux hU hT
  obtain rfl : T' = topOfUniformity V hV := topology_eq_of_inducedBy_aux hV hT'
  have hf' := hf
  obtain ⟨g0, hgl, hgr, hf1, hg0⟩ := hf'
  let : UniformSpace X := hU.uniformSpace
  let : UniformSpace A := @instUniformSpaceSubtype Y (fun y => y ∈ A) hV.uniformSpace
  have hUA := isUniformity_subspaceUniformity hV A
  have hUAeq : hUA.uniformSpace = @instUniformSpaceSubtype Y (fun y => y ∈ A) hV.uniformSpace :=
    UniformSpace.ext (hUA.uniformity_eq.trans (uniformity_subspaceUniformity_eq hV A).symm)
  have hcont : @Continuous X Y (topOfUniformity U hU) (topOfUniformity V hV) (fun x => (f x : Y)) :=
    (hf1.comp (isUniformlyContinuous_subspaceVal A)).continuous
      (inducedBy_topOfUniformity hU) (inducedBy_topOfUniformity hV)
  have hg0U : @UniformContinuous A X (@instUniformSpaceSubtype Y (fun y => y ∈ A) hV.uniformSpace)
      hU.uniformSpace g0 := by
    rw [← hUAeq]
    exact (isUniformlyContinuous_iff hUA hU).1 hg0
  let : TopologicalSpace Y := topOfUniformity V hV
  let : TopologicalSpace X := topOfUniformity U hU
  have hg0c : @Continuous A X inferInstance (topOfUniformity U hU) g0 := hg0U.continuous
  have hfc : @Continuous X A (topOfUniformity U hU) inferInstance f :=
    continuous_induced_rng.2 hcont
  have hemb : @IsEmbedding X A (topOfUniformity U hU) inferInstance f :=
    Function.LeftInverse.isEmbedding hgl hg0c hfc
  refine ⟨hcont, IsEmbedding.subtypeVal.comp hemb, ?_⟩
  have hrange : Set.range (fun x => (f x : Y)) = A := by
    ext y
    constructor
    · rintro ⟨x, rfl⟩
      exact (f x).2
    · intro hy
      refine ⟨g0 ⟨y, hy⟩, ?_⟩
      exact congrArg Subtype.val (hgr ⟨y, hy⟩)
  rw [hrange]
  exact (isUniformDense_iff_dense hV).1 hA

/-- Engelking 8.3.18 (via 8.3.4). For a Tychonoff space `X`, the uniformity `𝒞*` on `X` is totally bounded. -/
theorem isTotallyBoundedUniform_uniformityCStar' {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) :
    IsTotallyBoundedUniform (uniformityCStar X) :=
  isTotallyBoundedUniform_uniformityCStar hX

/-- Engelking 8.3.18. For a Tychonoff space `X`, the completion of `(X, 𝒞*)` is a compact uniform space. -/
theorem isCompactUniform_completion_uniformityCStar {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    {Y : Type u} (V : Set (Set (Y × Y))) (hc : IsUniformCompletion (uniformityCStar X) V) :
    IsCompactUniform V := by
  have hU := isUniformity_uniformityCStar hX
  have hV := hc.2.1
  let : UniformSpace X := hU.uniformSpace
  let : UniformSpace Y := hV.uniformSpace
  obtain ⟨A, hAd, f, hf⟩ := hc.2.2.2
  obtain ⟨-, -, hdens⟩ := completion_map_aux hU hV (inducedBy_uniformityCStar hX)
    (inducedBy_topOfUniformity hV) A hAd f hf
  have hcU : IsUniformlyContinuous (uniformityCStar X) V (fun x => (f x : Y)) := by
    have hf' := hf
    obtain ⟨-, -, -, hf1, -⟩ := hf'
    exact hf1.comp (isUniformlyContinuous_subspaceVal A)
  have hcUC := (isUniformlyContinuous_iff hU hV).1 hcU
  have htbX := (isTotallyBoundedUniform_iff hU).1 (isTotallyBoundedUniform_uniformityCStar' hX)
  have htbc := htbX.image hcUC
  have hdens' : Dense (Set.range (fun x => (f x : Y))) := hdens
  have htbY : TotallyBounded (univ : Set Y) := by
    have h := htbc.closure
    rw [Set.image_univ, hdens'.closure_eq] at h
    exact h
  rw [isCompactUniform_iff_isTotallyBoundedUniform_and_isCompleteUniform V hV]
  exact ⟨(isTotallyBoundedUniform_iff hV).2 htbY, hc.2.2.1⟩

/-- Engelking 8.3.18. For a Tychonoff space `X`, the completion `X̃` of `(X, 𝒞*)`, with the topology induced
by its uniformity, is a compact Hausdorff space in which (an image of) `X` is embedded as a dense subspace. -/
theorem completion_uniformityCStar_isCompactification {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    {Y : Type u} (V : Set (Set (Y × Y))) (T : TopologicalSpace Y)
    (hc : IsUniformCompletion (uniformityCStar X) V) (hT : InducedBy V T) :
    @CompactSpace Y T ∧ @T2Space Y T ∧
      ∃ c : X → Y, @IsEmbedding X Y _ T c ∧ @Dense Y T (Set.range c) := by
  have hU := isUniformity_uniformityCStar hX
  have hV := hc.2.1
  obtain rfl : T = topOfUniformity V hV := topology_eq_of_inducedBy_aux hV hT
  obtain ⟨A, hAd, f, hf⟩ := hc.2.2.2
  obtain ⟨-, hemb, hdens⟩ := completion_map_aux hU hV (inducedBy_uniformityCStar hX)
    (inducedBy_topOfUniformity hV) A hAd f hf
  have hcpt : @CompactSpace Y (topOfUniformity V hV) :=
    (isCompactUniform_iff_compactSpace hV).1 (isCompactUniform_completion_uniformityCStar hX V hc)
  have ht2 : @T2Space Y (topOfUniformity V hV) := by
    let : UniformSpace Y := hV.uniformSpace
    have : T0Space Y := @T1Space.t0Space Y _ (topOfUniformity_t1 V hV)
    exact inferInstance
  exact ⟨hcpt, ht2, fun x => (f x : Y), hemb, hdens⟩

/-- Engelking 8.3.18. For a Tychonoff space `X`, the completion `X̃` of `(X, 𝒞*)` is the Čech–Stone
compactification `βX`: there is a dense subset `A` of `X̃` and a uniform isomorphism `f` of `(X, 𝒞*)` onto
`(A, 𝒱_A)`, and a homeomorphism `h` of `X̃` onto `βX` which, composed with `f`, gives the canonical embedding
of `X` into `βX`. -/
theorem completion_uniformityCStar_isCechStone {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    {Y : Type u} (V : Set (Set (Y × Y))) (T : TopologicalSpace Y)
    (hc : IsUniformCompletion (uniformityCStar X) V) (hT : InducedBy V T) :
    ∃ A : Set Y, IsUniformDense V A ∧
      ∃ f : X → A, IsUniformIsomorphism (uniformityCStar X) (subspaceUniformity V A) f ∧
        ∃ h : @Homeomorph Y (betaCompactification X hX).Y T (betaCompactification X hX).top,
          ∀ x : X, h (f x).1 = (betaCompactification X hX).c x := by
  have hU := isUniformity_uniformityCStar hX
  have hV := hc.2.1
  obtain rfl : T = topOfUniformity V hV := topology_eq_of_inducedBy_aux hV hT
  obtain ⟨A, hAd, f, hf⟩ := hc.2.2.2
  obtain ⟨hFc, -, hdens⟩ := completion_map_aux hU hV (inducedBy_uniformityCStar hX)
    (inducedBy_topOfUniformity hV) A hAd f hf
  have hcpt : @CompactSpace Y (topOfUniformity V hV) :=
    (isCompactUniform_iff_compactSpace hV).1 (isCompactUniform_completion_uniformityCStar hX V hc)
  have ht2 : @T2Space Y (topOfUniformity V hV) := by
    let : UniformSpace Y := hV.uniformSpace
    have : T0Space Y := @T1Space.t0Space Y _ (topOfUniformity_t1 V hV)
    exact inferInstance
  let : TopologicalSpace Y := topOfUniformity V hV
  have : T2Space Y := ht2
  have : CompactSpace Y := hcpt
  obtain ⟨ψ, hψ, hψu⟩ : ∃ ψ : StoneCech X → Y, Continuous ψ ∧
      ψ ∘ stoneCechUnit = (fun x => (f x : Y)) :=
    ⟨stoneCechExtend hFc, continuous_stoneCechExtend hFc, stoneCechExtend_extends hFc⟩
  -- `ψ` is injective: separate two points of `βX` by a continuous function and use the extension of
  -- bounded functions to `X̃`.
  have hinj : Function.Injective ψ := by
    intro p q hpq
    by_contra hne
    obtain ⟨F, hF0, hF1, hFI⟩ := exists_continuous_zero_one_of_isClosed
      (isClosed_singleton (x := p)) (isClosed_singleton (x := q)) (Set.disjoint_singleton.2 hne)
    have hgc : Continuous (fun x => F (stoneCechUnit x)) := F.continuous.comp continuous_stoneCechUnit
    have hgb : IsBoundedFunction (fun x => F (stoneCechUnit x)) := by
      unfold IsBoundedFunction IsBoundedReal
      exact ⟨0, 1, by rintro _ ⟨x, rfl⟩; exact hFI _⟩
    obtain ⟨H, hH, hHg⟩ := exists_extension_bounded_aux hX hV A hAd f hf
      (fun x => F (stoneCechUnit x)) hgc hgb
    have heq : H ∘ ψ = fun y => F y := by
      refine Continuous.ext_on (s := Set.range (stoneCechUnit : X → StoneCech X))
        denseRange_stoneCechUnit (hH.comp hψ) F.continuous ?_
      rintro _ ⟨x, rfl⟩
      show H (ψ (stoneCechUnit x)) = F (stoneCechUnit x)
      rw [show ψ (stoneCechUnit x) = (f x : Y) from congrFun hψu x]
      exact hHg x
    have hp : H (ψ p) = F p := congrFun heq p
    have hq : H (ψ q) = F q := congrFun heq q
    rw [hpq] at hp
    have h0 : F p = 0 := hF0 rfl
    have h1 : F q = 1 := hF1 rfl
    linarith
  -- `ψ` is surjective: its range is compact, hence closed, and contains the dense set `f(X)`.
  have hsurj : Function.Surjective ψ := by
    have hsub : Set.range (fun x => (f x : Y)) ⊆ Set.range ψ := by
      rintro _ ⟨x, rfl⟩
      exact ⟨stoneCechUnit x, congrFun hψu x⟩
    have hdR : Dense (Set.range ψ) := hdens.mono hsub
    have hclosed : IsClosed (Set.range ψ) := (isCompact_range hψ).isClosed
    have huniv : Set.range ψ = univ := by
      have := hclosed.closure_eq
      rw [hdR.closure_eq] at this
      exact this.symm
    intro y
    have : y ∈ Set.range ψ := by rw [huniv]; trivial
    exact this
  have hbij : Function.Bijective ψ := ⟨hinj, hsurj⟩
  let e : StoneCech X ≃ₜ Y :=
    Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective ψ hbij) hψ
  refine ⟨A, hAd, f, hf, e.symm, fun x => ?_⟩
  show e.symm (f x : Y) = stoneCechUnit x
  exact (e.symm_apply_eq).2 (congrFun hψu x).symm

end Engelking

end I8_3_18

section I8_3_19

open Set Topology
namespace Engelking

universe u

/-! ### The real line (as `ULift ℝ`, so that the factors live in the universe of `X`) and its uniformity -/

/-- Auxiliary: `dist` is a metric on any metric space. -/
private theorem i8319_isMetric_dist {Y : Type u} [MetricSpace Y] : IsMetric (dist : Y → Y → ℝ) :=
  ⟨⟨fun x => dist_self x, fun _ _ => dist_nonneg, fun x y => dist_comm x y,
    fun x y z => dist_triangle x y z⟩, fun _ _ h => dist_eq_zero.1 h⟩

/-- Auxiliary: `{ρ < 1/2^i}` is an entourage of the diagonal when `ρ` is a metric. -/
private theorem i8319_isDiag_pe {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ) (i : ℕ) :
    IsDiagEntourage (pseudoEntourage ρ i) := by
  obtain ⟨⟨h0, _, hsymm, _⟩, _⟩ := hρ
  refine ⟨fun p hp => ?_, ?_⟩
  · have hp' : p.1 = p.2 := hp
    show ρ p.1 p.2 < 1 / (2 : ℝ) ^ i
    rw [hp', h0]
    positivity
  · ext p
    show ρ p.2 p.1 < _ ↔ ρ p.1 p.2 < _
    rw [hsymm p.2 p.1]

/-- Auxiliary: a diagonal entourage containing `{ρ < 1/2^i}` with `i ≥ 1` lies in `metricUniformity ρ`. -/
private theorem i8319_mem_of_sub {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ)
    {V : Set (X × X)} (hV : IsDiagEntourage V) {i : ℕ} (hi : 1 ≤ i)
    (hsub : pseudoEntourage ρ i ⊆ V) : V ∈ metricUniformity ρ :=
  ⟨hV, ρ, Set.mem_singleton ρ, i, hi, i8319_isDiag_pe hρ i, hsub⟩

/-- Auxiliary: `{ρ < 1/2^i}` belongs to the metric uniformity for `i ≥ 1`. -/
private theorem i8319_pe_mem {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ)
    {i : ℕ} (hi : 1 ≤ i) : pseudoEntourage ρ i ∈ metricUniformity ρ :=
  i8319_mem_of_sub hρ (i8319_isDiag_pe hρ i) hi subset_rfl

/-- Auxiliary: members of the metric uniformity contain some `{ρ < 1/2^i}` with `i ≥ 1`. -/
private theorem i8319_exists_sub {X : Type u} {ρ : X → X → ℝ} {V : Set (X × X)}
    (hV : V ∈ metricUniformity ρ) : ∃ i : ℕ, 1 ≤ i ∧ pseudoEntourage ρ i ⊆ V := by
  obtain ⟨_, ρ', hρ', i, hi, _, hsub⟩ := hV
  rw [Set.mem_singleton_iff.1 hρ'] at hsub
  exact ⟨i, hi, hsub⟩

/-- Auxiliary: members of the metric uniformity are diagonal entourages. -/
private theorem i8319_isDiag_of_mem {X : Type u} {ρ : X → X → ℝ} {V : Set (X × X)}
    (hV : V ∈ metricUniformity ρ) : IsDiagEntourage V := by
  obtain ⟨hd, _⟩ := hV
  exact hd

/-- Auxiliary: the sets `{ρ < 1/2^j}` decrease as `j` grows. -/
private theorem i8319_pe_anti {X : Type u} (ρ : X → X → ℝ) {i j : ℕ} (hij : i ≤ j) :
    pseudoEntourage ρ j ⊆ pseudoEntourage ρ i := by
  intro p hp
  have hp' : ρ p.1 p.2 < 1 / (2 : ℝ) ^ j := hp
  have hle : 1 / (2 : ℝ) ^ j ≤ 1 / (2 : ℝ) ^ i :=
    one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by norm_num) hij)
  exact lt_of_lt_of_le hp' hle

/-- Auxiliary: for a metric `ρ`, `metricUniformity ρ` is a uniformity. -/
private theorem i8319_isUniformity_metric {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ) :
    IsUniformity (metricUniformity ρ) where
  nonempty := ⟨pseudoEntourage ρ 1, i8319_pe_mem hρ le_rfl⟩
  diag := fun V hV => i8319_isDiag_of_mem hV
  up := fun V hV W hW hVW => by
    obtain ⟨i, hi, hsub⟩ := i8319_exists_sub hV
    exact i8319_mem_of_sub hρ hW hi (hsub.trans hVW)
  inter := fun V₁ h₁ V₂ h₂ => by
    obtain ⟨i₁, hi₁, hs₁⟩ := i8319_exists_sub h₁
    obtain ⟨i₂, _, hs₂⟩ := i8319_exists_sub h₂
    exact i8319_mem_of_sub hρ
      ((i8319_isDiag_of_mem h₁).inter (i8319_isDiag_of_mem h₂))
      (le_trans hi₁ (le_max_left _ _))
      (subset_inter ((i8319_pe_anti ρ (le_max_left i₁ i₂)).trans hs₁)
        ((i8319_pe_anti ρ (le_max_right i₁ i₂)).trans hs₂))
  comp := fun V hV => by
    obtain ⟨i, hi, hsub⟩ := i8319_exists_sub hV
    refine ⟨pseudoEntourage ρ (i + 1), i8319_pe_mem hρ (by omega), ?_⟩
    intro p hp
    obtain ⟨y, h1, h2⟩ := hp
    have h1' : ρ p.1 y < 1 / (2 : ℝ) ^ (i + 1) := h1
    have h2' : ρ y p.2 < 1 / (2 : ℝ) ^ (i + 1) := h2
    have htri := hρ.1.2.2.2 p.1 y p.2
    have e : 1 / (2 : ℝ) ^ i = 1 / (2 : ℝ) ^ (i + 1) + 1 / (2 : ℝ) ^ (i + 1) := by
      rw [pow_succ]; ring
    exact hsub (show ρ p.1 p.2 < 1 / (2 : ℝ) ^ i by rw [e]; linarith)
  sInter_eq := by
    apply Set.Subset.antisymm
    · intro p hp
      by_contra hne
      have hne' : p.1 ≠ p.2 := fun h => hne (show p ∈ SetRel.id from h)
      have hpos : 0 < ρ p.1 p.2 :=
        lt_of_le_of_ne (hρ.1.2.1 p.1 p.2) (fun h => hne' (hρ.2 p.1 p.2 h.symm))
      obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hpos (by norm_num : (1 / 2 : ℝ) < 1)
      rw [one_div_pow] at hn
      have hp2 : p ∈ pseudoEntourage ρ (n + 1) :=
        Set.mem_sInter.1 hp _ (i8319_pe_mem hρ (by omega : 1 ≤ n + 1))
      have h2 : ρ p.1 p.2 < 1 / (2 : ℝ) ^ (n + 1) := hp2
      have key : 1 / (2 : ℝ) ^ (n + 1) ≤ 1 / (2 : ℝ) ^ n :=
        one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by norm_num) (by omega))
      linarith
    · intro p hp
      refine Set.mem_sInter.2 fun V hV => ?_
      have hd := i8319_isDiag_of_mem hV
      exact hd.1 hp

/-- Auxiliary: the real line `ULift ℝ` with its metric uniformity is a uniformity. -/
private theorem i8319_isUniformity_L :
    IsUniformity (metricUniformity (dist : ULift.{u} ℝ → ULift.{u} ℝ → ℝ)) :=
  i8319_isUniformity_metric i8319_isMetric_dist

/-- Auxiliary: the metric uniformity of `ULift ℝ` is complete. -/
private theorem i8319_complete_L :
    IsCompleteUniform (metricUniformity (dist : ULift.{u} ℝ → ULift.{u} ℝ → ℝ)) :=
  (isCompleteUniform_iff_isCompleteMetric_of_metricUniformity
    (metricUniformity (dist : ULift.{u} ℝ → ULift.{u} ℝ → ℝ)) dist i8319_isMetric_dist rfl).2
    (isCompleteMetric_dist_iff.2 inferInstance)

/-- Auxiliary: the topology induced by the metric uniformity of `ULift ℝ` is its usual topology. -/
private theorem i8319_indL :
    InducedBy (metricUniformity (dist : ULift.{u} ℝ → ULift.{u} ℝ → ℝ))
      (inferInstance : TopologicalSpace (ULift.{u} ℝ)) := by
  have h := inducedBy_metricUniformity_metricTopology (dist : ULift.{u} ℝ → ULift.{u} ℝ → ℝ)
    i8319_isMetric_dist
  rwa [metricTopology_dist] at h

/-- Auxiliary: `1/2^(i+1) < 1/2^i`. -/
private theorem i8319_half_lt (i : ℕ) : 1 / (2 : ℝ) ^ (i + 1) < 1 / (2 : ℝ) ^ i :=
  one_div_lt_one_div_of_lt (by positivity) (pow_lt_pow_right₀ (by norm_num) (by omega))

/-! ### The diagonal map `F : X → ∏_{f ∈ C(X)} ℝ` and the product uniformity -/

/-- Auxiliary: the Cartesian product `∏_{f ∈ C(X)} 𝒰_ℝ` of copies of the real line. -/
private noncomputable def i8319_prodUnif (X : Type u) [TopologicalSpace X] :
    Set (Set ((↥(contRealFuns X) → ULift.{u} ℝ) × (↥(contRealFuns X) → ULift.{u} ℝ))) :=
  productUniformity (Z := fun _ : ↥(contRealFuns X) => ULift.{u} ℝ)
    (fun _ => metricUniformity (dist : ULift.{u} ℝ → ULift.{u} ℝ → ℝ))

/-- Auxiliary: the diagonal map `x ↦ (f x)_{f ∈ C(X)}`. -/
private def i8319_F (X : Type u) [TopologicalSpace X] : X → (↥(contRealFuns X) → ULift.{u} ℝ) :=
  fun x f => ULift.up (f.1 x)

/-- Auxiliary: the product uniformity is a uniformity. -/
private theorem i8319_isUniformity_prod (X : Type u) [TopologicalSpace X] :
    IsUniformity (i8319_prodUnif X) :=
  isUniformity_productUniformity (fun _ => i8319_isUniformity_L)

/-- Auxiliary: the product uniformity is complete. -/
private theorem i8319_complete_prod (X : Type u) [TopologicalSpace X] :
    IsCompleteUniform (i8319_prodUnif X) :=
  (isCompleteUniform_productUniformity_iff
    (fun _ : ↥(contRealFuns X) => metricUniformity (dist : ULift.{u} ℝ → ULift.{u} ℝ → ℝ))
    (fun _ => i8319_isUniformity_L) (fun _ => inferInstance)).2 (fun _ => i8319_complete_L)

/-- Auxiliary: the topology induced by the product uniformity (not registered as an instance). -/
private noncomputable abbrev i8319_TP (X : Type u) [TopologicalSpace X] :
    TopologicalSpace (↥(contRealFuns X) → ULift.{u} ℝ) :=
  topOfUniformity (i8319_prodUnif X) (i8319_isUniformity_prod X)

/-- Auxiliary: the topology induced by the product uniformity is the product topology. -/
private theorem i8319_topProd_eq (X : Type u) [TopologicalSpace X] :
    topOfUniformity (i8319_prodUnif X) (i8319_isUniformity_prod X) =
      (inferInstance : TopologicalSpace (↥(contRealFuns X) → ULift.{u} ℝ)) := by
  have hind : InducedBy (i8319_prodUnif X)
      (inferInstance : TopologicalSpace (↥(contRealFuns X) → ULift.{u} ℝ)) :=
    inducedBy_productUniformity_tychonoff (fun _ => i8319_isUniformity_L) (fun _ => i8319_indL)
  refine TopologicalSpace.ext (funext fun G => propext ?_)
  exact (inducedBy_topOfUniformity (i8319_isUniformity_prod X) G).trans (hind G).symm

/-- Auxiliary: `{|f x - f y| < 1/2^i}` is a diagonal entourage. -/
private theorem i8319_isDiag_abs {X : Type u} (f : X → ℝ) (i : ℕ) :
    IsDiagEntourage {p : X × X | |f p.1 - f p.2| < 1 / (2 : ℝ) ^ i} := by
  refine ⟨fun p hp => ?_, ?_⟩
  · have hp' : p.1 = p.2 := hp
    show |f p.1 - f p.2| < 1 / (2 : ℝ) ^ i
    rw [hp', sub_self, abs_zero]
    positivity
  · ext p
    show |f p.2 - f p.1| < _ ↔ |f p.1 - f p.2| < _
    rw [abs_sub_comm]

/-- Auxiliary: a continuous `f` gives a uniformly continuous map `x ↦ ULift.up (f x)` into `ULift ℝ`. -/
private theorem i8319_uc_coord {X : Type u} [TopologicalSpace X] (f : X → ℝ) (hf : Continuous f) :
    IsUniformlyContinuous (uniformityC X) (metricUniformity (dist : ULift.{u} ℝ → ULift.{u} ℝ → ℝ))
      (fun x => ULift.up (f x)) := by
  intro W hW
  obtain ⟨i, hi, hsub⟩ := i8319_exists_sub hW
  have hfn : ∀ x y : X, fnPseudometric ![f] x y = |f x - f y| := by
    intro x y
    unfold fnPseudometric
    rw [ciSup_unique]
    simp
  have hpe : pseudoEntourage (fnPseudometric ![f]) i
      = {p : X × X | |f p.1 - f p.2| < 1 / (2 : ℝ) ^ i} := by
    ext p
    show fnPseudometric ![f] p.1 p.2 < _ ↔ _
    rw [hfn]
    rfl
  refine ⟨{p : X × X | |f p.1 - f p.2| < 1 / (2 : ℝ) ^ i}, ?_, ?_⟩
  · refine ⟨i8319_isDiag_abs f i, fnPseudometric ![f], ?_, i, hi, ?_, le_of_eq hpe⟩
    · refine ⟨1, ![f], fun j => ?_, rfl⟩
      rw [Subsingleton.elim j 0]
      exact hf
    · exact hpe ▸ i8319_isDiag_abs f i
  · intro x x' hx
    apply hsub
    show dist (f x) (f x') < 1 / (2 : ℝ) ^ i
    rw [Real.dist_eq]
    exact hx

/-- Auxiliary: `F` is uniformly continuous from `𝒞` to the product uniformity. -/
private theorem i8319_uc_F {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) :
    IsUniformlyContinuous (uniformityC X) (i8319_prodUnif X) (i8319_F X) := by
  have key := (isUniformlyContinuous_pi_iff_forall_coordinates (uniformityC X)
    (isUniformity_uniformityC hX)
    (fun _ : ↥(contRealFuns X) => metricUniformity (dist : ULift.{u} ℝ → ULift.{u} ℝ → ℝ))
    (fun _ => i8319_isUniformity_L) (i8319_F X)).2 (fun s => i8319_uc_coord s.1 s.2)
  exact key

/-- Auxiliary: the uniform embedding property of `F`: entourages of `𝒞` are pulled back from
the product uniformity. -/
private theorem i8319_emb_F {X : Type u} [TopologicalSpace X] {V' : Set (X × X)}
    (hV' : V' ∈ uniformityC X) :
    ∃ Vp ∈ i8319_prodUnif X, ∀ x x' : X, (i8319_F X x, i8319_F X x') ∈ Vp → (x, x') ∈ V' := by
  classical
  obtain ⟨_, ρ, hρ, i, hi, _, hsub⟩ := hV'
  obtain ⟨k, fs, hfs, rfl⟩ := hρ
  let J : Finset ↥(contRealFuns X) :=
    Finset.univ.image (fun j : Fin k => (⟨fs j, hfs j⟩ : ↥(contRealFuns X)))
  let Vp : Set ((↥(contRealFuns X) → ULift.{u} ℝ) × (↥(contRealFuns X) → ULift.{u} ℝ)) :=
    {p | ∀ s ∈ J, (p.1 s, p.2 s) ∈ pseudoEntourage (dist : ULift.{u} ℝ → ULift.{u} ℝ → ℝ) (i + 1)}
  refine ⟨Vp, ?_, ?_⟩
  · refine ⟨?_, Vp, ⟨J, fun _ => pseudoEntourage (dist : ULift.{u} ℝ → ULift.{u} ℝ → ℝ) (i + 1),
      fun _ => i8319_pe_mem i8319_isMetric_dist (by omega), rfl⟩, subset_rfl⟩
    refine ⟨fun p hp s _ => ?_, ?_⟩
    · have hp' : p.1 = p.2 := hp
      show dist (p.1 s) (p.2 s) < 1 / (2 : ℝ) ^ (i + 1)
      rw [hp', dist_self]
      positivity
    · ext p
      refine ⟨fun h s hs => ?_, fun h s hs => ?_⟩
      · have h' : dist (p.2 s) (p.1 s) < 1 / (2 : ℝ) ^ (i + 1) := h s hs
        show dist (p.1 s) (p.2 s) < _
        rw [dist_comm]
        exact h'
      · have h' : dist (p.1 s) (p.2 s) < 1 / (2 : ℝ) ^ (i + 1) := h s hs
        show dist (p.2 s) (p.1 s) < _
        rw [dist_comm]
        exact h'
  · intro x x' hxx
    have hxx' : ∀ s ∈ J, (i8319_F X x s, i8319_F X x' s)
        ∈ pseudoEntourage (dist : ULift.{u} ℝ → ULift.{u} ℝ → ℝ) (i + 1) := hxx
    have hle : fnPseudometric fs x x' ≤ 1 / (2 : ℝ) ^ (i + 1) := by
      unfold fnPseudometric
      apply Real.iSup_le
      · intro j
        have hj := hxx' ⟨fs j, hfs j⟩ (Finset.mem_image.2 ⟨j, Finset.mem_univ _, rfl⟩)
        have hj' : dist (fs j x) (fs j x') < 1 / (2 : ℝ) ^ (i + 1) := hj
        rw [Real.dist_eq] at hj'
        exact hj'.le
      · positivity
    apply hsub
    show fnPseudometric fs x x' < 1 / (2 : ℝ) ^ i
    exact lt_of_le_of_lt hle (i8319_half_lt i)

/-- Auxiliary: the diagonal map `F` is injective, by complete regularity (Tychonoff) of `X`. -/
private theorem i8319_inj {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) :
    Function.Injective (i8319_F X) := by
  intro x y hxy
  by_contra hne
  have := hX.1
  obtain ⟨φ, hφ, h0, h1⟩ :=
    hX.2 y {x} isClosed_singleton (fun h => hne (Set.mem_singleton_iff.1 h).symm)
  have hx1 : φ x = 1 := h1 x (Set.mem_singleton x)
  have h := congrFun hxy ⟨fun z => (φ z : ℝ), continuous_subtypeVal.comp hφ⟩
  have h' : (φ x : ℝ) = (φ y : ℝ) := congrArg ULift.down h
  rw [hx1, h0] at h'
  norm_num at h'

/-- Auxiliary: balls of a uniformity are neighbourhoods of their centres. -/
private theorem i8319_ball_nhds {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U) (x : X)
    {V : Set (X × X)} (hV : V ∈ U) : ballOf x V ∈ @nhds X (topOfUniformity U hU) x := by
  have hinv : (SetRel.inv V : Set (X × X)) = V := (hU.diag V hV).2
  have hV' : SetRel.inv V ∈ @uniformity X hU.uniformSpace := by
    rw [hinv, hU.uniformity_eq]
    exact (hU.mem_filter_iff).2 ⟨V, hV, subset_rfl⟩
  exact @SetRel.ball_mem_nhds X hU.uniformSpace x (SetRel.inv V) hV'

/-- Auxiliary: a map which is uniformly continuous, injective, and whose entourage pull-backs
generate the uniformity of the source is a topological embedding. -/
private theorem i8319_isEmbedding {X Y : Type u} {U : Set (Set (X × X))} {V : Set (Set (Y × Y))}
    (hU : IsUniformity U) (hV : IsUniformity V) {f : X → Y}
    (hf : IsUniformlyContinuous U V f) (hinj : Function.Injective f)
    (hEmb : ∀ V' ∈ U, ∃ W ∈ V, ∀ x x' : X, (f x, f x') ∈ W → (x, x') ∈ V') :
    @IsEmbedding X Y (topOfUniformity U hU) (topOfUniformity V hV) f := by
  have hUC : @UniformContinuous X Y hU.uniformSpace hV.uniformSpace f :=
    (isUniformlyContinuous_iff hU hV).1 hf
  have hle : Filter.comap (Prod.map f f) (@uniformity Y hV.uniformSpace)
      ≤ @uniformity X hU.uniformSpace := by
    intro s hs
    rw [hU.uniformity_eq] at hs
    obtain ⟨V', hV', hV's⟩ := (hU.mem_filter_iff).1 hs
    obtain ⟨W, hW, hWV⟩ := hEmb V' hV'
    rw [Filter.mem_comap]
    exact ⟨W, mem_uniformity_of_mem hV hW, fun p hp => hV's (hWV p.1 p.2 hp)⟩
  have huni : @IsUniformInducing X Y hU.uniformSpace hV.uniformSpace f :=
    (@isUniformInducing_iff' X Y hU.uniformSpace hV.uniformSpace f).2 ⟨hUC, hle⟩
  have hind : @IsInducing X Y (topOfUniformity U hU) (topOfUniformity V hV) f :=
    @IsUniformInducing.isInducing X Y hU.uniformSpace hV.uniformSpace f huni
  exact @IsEmbedding.mk X Y (topOfUniformity U hU) (topOfUniformity V hV) f hind hinj

/-! ### Engelking 8.3.19 -/

/-- Engelking 8.3.19. Let `X` be a Tychonoff space and `𝒞` its uniformity of continuous functions (Example 8.1.19).
If `(X̃, 𝒞̃)` is the completion of `(X, 𝒞)` (Theorem 8.3.12), then `X̃` is the Hewitt realcompactification of `X`.
Concretely, `X̃` is realcompact, there is a dense embedding `c` of `X` into `X̃`, and every continuous real function
on `X` extends continuously over `X̃` through `c`. The completion is taken as any `(Y, V)` with `IsUniformCompletion`;
its topology is the one induced by `V`. -/
theorem completion_uniformityC_isHewittRealcompactification {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    {Y : Type u} {V : Set (Set (Y × Y))} (h : IsUniformCompletion (uniformityC X) V) :
    @IsRealcompactSpace Y (topOfUniformity V h.2.1) ∧
      ∃ c : X → Y, @IsEmbedding X Y _ (topOfUniformity V h.2.1) c ∧
        @closure Y (topOfUniformity V h.2.1) (range c) = univ ∧
        ∀ f : X → ℝ, Continuous f → ∃ g : Y → ℝ, @Continuous Y ℝ (topOfUniformity V h.2.1) _ g ∧ g ∘ c = f := by
  classical
  have hUC : IsUniformity (uniformityC X) := isUniformity_uniformityC hX
  have hVu : IsUniformity V := h.2.1
  have hYc : IsCompleteUniform V := h.2.2.1
  obtain ⟨A, hAd, φ, hφ⟩ := h.2.2.2
  obtain ⟨g, hgl, hgr, hφu, hgu⟩ := hφ
  -- the closure `Zs` of the diagonal image in the product uniformity
  let Zs : Set (↥(contRealFuns X) → ULift.{u} ℝ) := @closure _ (i8319_TP X) (Set.range (i8319_F X))
  have hZc : @IsClosed _ (i8319_TP X) Zs := @isClosed_closure _ (i8319_TP X) _
  have hZU : IsUniformClosed (i8319_prodUnif X) Zs :=
    (isUniformClosed_iff_isClosed (i8319_isUniformity_prod X)).2 hZc
  have hWu : IsUniformity (subspaceUniformity (i8319_prodUnif X) Zs) :=
    isUniformity_subspaceUniformity (i8319_isUniformity_prod X) Zs
  have hWc : IsCompleteUniform (subspaceUniformity (i8319_prodUnif X) Zs) :=
    isCompleteUniform_subspaceUniformity_of_isUniformClosed (i8319_isUniformity_prod X)
      (i8319_complete_prod X) Zs hZU
  -- the set `B` of points of `Zs` that come from `X`
  let B : Set ↥Zs := {z | ∃ x, i8319_F X x = z.1}
  let Rmap : X → ↥B := fun x =>
    ⟨⟨i8319_F X x, @subset_closure _ (i8319_TP X) (Set.range (i8319_F X)) _ (Set.mem_range_self x)⟩, x, rfl⟩
  let Rinv : ↥B → X := fun b => Classical.choose (b.2 : ∃ x, i8319_F X x = b.1.1)
  have hRinv : ∀ b : ↥B, i8319_F X (Rinv b) = b.1.1 :=
    fun b => Classical.choose_spec (b.2 : ∃ x, i8319_F X x = b.1.1)
  have hBd : IsUniformDense (subspaceUniformity (i8319_prodUnif X) Zs) B := by
    intro z Wv hWv
    obtain ⟨Vp, hVp, rfl⟩ := hWv
    have hball := i8319_ball_nhds (i8319_isUniformity_prod X) z.1 hVp
    obtain ⟨y, hy1, hy2⟩ := (@mem_closure_iff_nhds _ (i8319_TP X) _ _).1 z.2 _ hball
    obtain ⟨x, rfl⟩ := hy2
    refine ⟨⟨i8319_F X x, @subset_closure _ (i8319_TP X) (Set.range (i8319_F X)) _ (Set.mem_range_self x)⟩,
      ?_, ⟨x, rfl⟩⟩
    exact mem_ballOf.2 (mem_ballOf.1 hy1)
  have hRU : IsUniformlyContinuous (uniformityC X)
      (subspaceUniformity (subspaceUniformity (i8319_prodUnif X) Zs) B) Rmap := by
    intro Wb hWb
    obtain ⟨Wz, hWz, rfl⟩ := hWb
    obtain ⟨Vp, hVp, rfl⟩ := hWz
    obtain ⟨W', hW', hW's⟩ := i8319_uc_F hX Vp hVp
    exact ⟨W', hW', fun x x' hx => hW's x x' hx⟩
  have hRinvU : IsUniformlyContinuous
      (subspaceUniformity (subspaceUniformity (i8319_prodUnif X) Zs) B) (uniformityC X) Rinv := by
    intro Vc hVc
    obtain ⟨Vp, hVp, hVps⟩ := i8319_emb_F hVc
    refine ⟨subspacePre B (subspacePre Zs Vp), ⟨subspacePre Zs Vp, ⟨Vp, hVp, rfl⟩, rfl⟩, ?_⟩
    intro b b' hbb
    apply hVps
    rw [hRinv b, hRinv b']
    exact hbb
  have hRl : ∀ x, Rinv (Rmap x) = x := fun x =>
    i8319_inj hX (show i8319_F X (Rinv (Rmap x)) = i8319_F X x from hRinv (Rmap x))
  have hRr : ∀ b, Rmap (Rinv b) = b := fun b => Subtype.ext (Subtype.ext (hRinv b))
  have hR : IsUniformIsomorphism (uniformityC X)
      (subspaceUniformity (subspaceUniformity (i8319_prodUnif X) Zs) B) Rmap :=
    ⟨Rinv, hRl, hRr, hRU, hRinvU⟩
  have hf : IsUniformIsomorphism (subspaceUniformity V A)
      (subspaceUniformity (subspaceUniformity (i8319_prodUnif X) Zs) B) (fun a => Rmap (g a)) := by
    refine ⟨fun b => φ (Rinv b), ?_, ?_, ?_, ?_⟩
    · intro a
      show φ (Rinv (Rmap (g a))) = a
      rw [hRl]
      exact hgr a
    · intro b
      show Rmap (g (φ (Rinv b))) = b
      rw [hgl]
      exact hRr b
    · exact IsUniformlyContinuous.comp hgu hRU
    · exact IsUniformlyContinuous.comp hRinvU hφu
  -- extend the uniform isomorphism to the completions (Engelking 8.3.11)
  obtain ⟨G, hGiso, hG⟩ :=
    exists_uniformIsomorphism_extension_of_dense_complete V (subspaceUniformity (i8319_prodUnif X) Zs)
      hVu hWu hYc hWc A B hAd hBd (fun a => Rmap (g a)) hf
  obtain ⟨Gi, hGl, hGr, hGu, hGiu⟩ := hGiso
  -- the embedding `e : Y → ∏ ℝ` with closed range `Zs`
  let eP : Y → (↥(contRealFuns X) → ULift.{u} ℝ) := fun y => (G y).1
  have hPi : i8319_TP X = (Pi.topologicalSpace : TopologicalSpace (↥(contRealFuns X) → ULift.{u} ℝ)) :=
    i8319_topProd_eq X
  have hfe : IsUniformlyContinuous V (i8319_prodUnif X) eP :=
    IsUniformlyContinuous.comp hGu (isUniformlyContinuous_subspaceVal Zs)
  have hinjE : Function.Injective eP := by
    intro y y' hyy
    have h1 : G y = G y' := Subtype.ext hyy
    calc y = Gi (G y) := (hGl y).symm
      _ = Gi (G y') := by rw [h1]
      _ = y' := hGl y'
  have hembE : ∀ V' ∈ V, ∃ W' ∈ i8319_prodUnif X, ∀ y y' : Y, (eP y, eP y') ∈ W' → (y, y') ∈ V' := by
    intro V' hV'
    obtain ⟨Wn, hWn, hWnp⟩ := hGiu V' hV'
    obtain ⟨Wp, hWp, hWpeq⟩ := hWn
    refine ⟨Wp, hWp, fun y y' hyy => ?_⟩
    have hmem : (G y, G y') ∈ Wn := by
      rw [← hWpeq]
      exact hyy
    have h2 := hWnp (G y) (G y') hmem
    rwa [hGl y, hGl y'] at h2
  have hEP := i8319_isEmbedding hVu (i8319_isUniformity_prod X) hfe hinjE hembE
  have hEPi : @IsEmbedding Y (↥(contRealFuns X) → ULift.{u} ℝ) (topOfUniformity V hVu)
      Pi.topologicalSpace eP := by
    have h := hEP
    rw [i8319_topProd_eq X] at h
    exact h
  -- the range of `eP` is `Zs`
  have hrange : Set.range eP = Zs := by
    ext p
    constructor
    · rintro ⟨y, rfl⟩
      exact (G y).2
    · intro hp
      refine ⟨Gi ⟨p, hp⟩, ?_⟩
      show (G (Gi ⟨p, hp⟩)).1 = p
      rw [hGr ⟨p, hp⟩]
  have hZcPi : @IsClosed _ Pi.topologicalSpace Zs := by
    rw [← hPi]
    exact hZc
  -- the realcompactness of `Y` (Engelking 3.11.3)
  let Q1 : @Homeomorph (↥(contRealFuns X) → ULift.{u} ℝ) (↥(contRealFuns X) → ℝ)
      Pi.topologicalSpace Pi.topologicalSpace :=
    Homeomorph.piCongrRight (fun _ => Homeomorph.ulift)
  let Q2 : (↥(contRealFuns X) → ℝ) ≃ₜ RealPower (Cardinal.mk ↥(contRealFuns X)) :=
    Homeomorph.piCongrLeft (Y := fun _ : (Cardinal.mk ↥(contRealFuns X)).out => ℝ)
      (Cardinal.outMkEquiv (α := ↥(contRealFuns X))).symm
  let Qt := Q1.trans Q2
  have hclosed : IsClosed (Set.range (fun y => Qt (eP y))) := by
    have hcomp : Set.range (fun y => Qt (eP y)) = Qt '' Zs := by
      rw [← hrange]
      exact Set.range_comp Qt eP
    rw [hcomp]
    exact Qt.isClosed_image.2 hZcPi
  have hQE : @IsEmbedding Y (RealPower (Cardinal.mk ↥(contRealFuns X))) (topOfUniformity V hVu)
      _ (Qt ∘ eP) :=
    @IsEmbedding.comp Y (↥(contRealFuns X) → ULift.{u} ℝ) (RealPower (Cardinal.mk ↥(contRealFuns X)))
      eP Qt (topOfUniformity V hVu) Pi.topologicalSpace _ Qt.isEmbedding hEPi
  have hrc : @IsRealcompactSpace Y (topOfUniformity V hVu) :=
    (@isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower Y (topOfUniformity V hVu)).2
      ⟨Cardinal.mk ↥(contRealFuns X), Qt ∘ eP, hQE, hclosed⟩
  -- the dense embedding `c` of `X` into `Y`
  let c : X → Y := fun x => ((φ x : ↥A) : Y)
  have hcU : IsUniformlyContinuous (uniformityC X) V c :=
    IsUniformlyContinuous.comp hφu (isUniformlyContinuous_subspaceVal A)
  have hcinj : Function.Injective c := by
    intro x x' hxx
    have h1 : φ x = φ x' := Subtype.ext hxx
    calc x = g (φ x) := (hgl x).symm
      _ = g (φ x') := by rw [h1]
      _ = x' := hgl x'
  have hcEmb : ∀ V' ∈ uniformityC X, ∃ W ∈ V, ∀ x x' : X, (c x, c x') ∈ W → (x, x') ∈ V' := by
    intro V' hV'
    obtain ⟨Wt, hWt, hWt'⟩ := hgu V' hV'
    obtain ⟨Wv, hWv, hWvt⟩ := hWt
    refine ⟨Wv, hWv, fun x x' hxx => ?_⟩
    have hmem : (φ x, φ x') ∈ Wt := by
      rw [← hWvt]
      exact hxx
    have h2 := hWt' (φ x) (φ x') hmem
    rwa [hgl x, hgl x'] at h2
  have hcE := i8319_isEmbedding hUC hVu hcU hcinj hcEmb
  have hXT : topOfUniformity (uniformityC X) hUC = (inferInstance : TopologicalSpace X) :=
    TopologicalSpace.ext (funext fun G => propext
      ((inducedBy_topOfUniformity hUC G).trans (inducedBy_uniformityC hX G).symm))
  rw [hXT] at hcE
  have hdenseC : @closure Y (topOfUniformity V hVu) (Set.range c) = univ := by
    have hAsub : A ⊆ Set.range c := fun a ha => ⟨g ⟨a, ha⟩, by
      show (φ (g ⟨a, ha⟩)).1 = a
      rw [hgr ⟨a, ha⟩]⟩
    have hdense : @Dense Y (topOfUniformity V hVu) A := (isUniformDense_iff_dense hVu).1 hAd
    apply Set.eq_univ_of_univ_subset
    rw [← @Dense.closure_eq Y (topOfUniformity V hVu) A hdense]
    exact @closure_mono Y (topOfUniformity V hVu) A (Set.range c) hAsub
  -- extension of real functions
  have hext : ∀ f : X → ℝ, Continuous f →
      ∃ k : Y → ℝ, @Continuous Y ℝ (topOfUniformity V hVu) _ k ∧ k ∘ c = f := by
    intro f hfc
    refine ⟨fun y => (eP y ⟨f, hfc⟩).down, ?_, ?_⟩
    · have hcY : @Continuous Y (↥(contRealFuns X) → ULift.{u} ℝ) (topOfUniformity V hVu)
          Pi.topologicalSpace eP :=
        @IsEmbedding.continuous Y (↥(contRealFuns X) → ULift.{u} ℝ) eP (topOfUniformity V hVu)
          Pi.topologicalSpace hEPi
      have hev : Continuous (fun p : ↥(contRealFuns X) → ULift.{u} ℝ => p ⟨f, hfc⟩) :=
        continuous_apply _
      have hdn : Continuous (fun p : ULift.{u} ℝ => p.down) := Homeomorph.ulift.continuous
      have h4 := @Continuous.comp Y (↥(contRealFuns X) → ULift.{u} ℝ) (ULift.{u} ℝ)
        (topOfUniformity V hVu) Pi.topologicalSpace _ _ _ hev hcY
      exact @Continuous.comp Y (ULift.{u} ℝ) ℝ (topOfUniformity V hVu) _ _ _ _ hdn h4
    · funext x
      have h2 : (G (c x)).1 = i8319_F X (g (φ x)) := congrArg Subtype.val (hG (φ x))
      rw [hgl x] at h2
      have h3 : eP (c x) = i8319_F X x := h2
      show (eP (c x) ⟨f, hfc⟩).down = f x
      rw [h3]
      rfl
  exact ⟨hrc, c, hcE, hdenseC, hext⟩

end Engelking

end I8_3_19

section I8_3_19_restriction_isomorphism

open Set Topology
namespace Engelking

universe u

/-- LOCAL DEF (auxiliary for 8.3.19). The diagonal map `x ↦ (f x)_{f ∈ C(X)}` of the family `C(X)` of
continuous real-valued functions, taken as a point of the Cartesian product `∏_{f ∈ C(X)} ℝ`. -/
def diagContMap (X : Type u) [TopologicalSpace X] : X → (∀ _ : ↥(contRealFuns X), ℝ) :=
  fun x f => f.1 x

/-- A set which is `-V = V` and contains the diagonal is an entourage of the diagonal (auxiliary). -/
private theorem ri_isDiag_of_symm {T : Type*} {E : Set (T × T)} (h0 : ∀ a, (a, a) ∈ E)
    (hs : ∀ a b, (a, b) ∈ E → (b, a) ∈ E) : IsDiagEntourage E := by
  refine ⟨fun p hp => ?_, ?_⟩
  · obtain ⟨a, b⟩ := p
    have hab : a = b := hp
    subst hab
    exact h0 a
  · exact Set.ext fun p => ⟨hs p.2 p.1, hs p.1 p.2⟩

/-- The entourages `{(x,y) : ρ(x,y) < 1/2^i}` of a symmetric pseudometric are entourages of the diagonal. -/
private theorem ri_pe_isDiag {X : Type u} (ρ : X → X → ℝ) (hs : ∀ x y, ρ x y = ρ y x)
    (h0 : ∀ x, ρ x x = 0) (i : ℕ) : IsDiagEntourage (pseudoEntourage ρ i) := by
  refine ri_isDiag_of_symm (fun a => ?_) (fun a b h => ?_)
  · show ρ a a < 1 / (2 : ℝ) ^ i
    rw [h0]
    positivity
  · show ρ b a < 1 / (2 : ℝ) ^ i
    rw [hs]
    exact h

private theorem ri_fn_symm {X : Type u} {k : ℕ} (fs : Fin k → X → ℝ) (x y : X) :
    fnPseudometric fs x y = fnPseudometric fs y x := by
  simp only [fnPseudometric, abs_sub_comm]

private theorem ri_fn_self {X : Type u} {k : ℕ} (fs : Fin k → X → ℝ) (x : X) :
    fnPseudometric fs x x = 0 := by
  simp [fnPseudometric]

private theorem ri_le_fn {X : Type u} {k : ℕ} (fs : Fin k → X → ℝ) (x x' : X) (i : Fin k) :
    |fs i x - fs i x'| ≤ fnPseudometric fs x x' :=
  le_ciSup (Set.finite_range (fun i => |fs i x - fs i x'|)).bddAbove i

/-- The basic entourages of `𝒞(X)` built from finitely many functions are in `uniformityC X`. -/
private theorem ri_mem_uniformityC {X : Type u} [TopologicalSpace X] {k : ℕ} (fs : Fin k → X → ℝ)
    (hfs : ∀ i, fs i ∈ contRealFuns X) (N : ℕ) (hN : 1 ≤ N) :
    pseudoEntourage (fnPseudometric fs) N ∈ uniformityC X :=
  ⟨ri_pe_isDiag _ (ri_fn_symm fs) (ri_fn_self fs) N, fnPseudometric fs, ⟨_, fs, hfs, rfl⟩, N, hN,
    ri_pe_isDiag _ (ri_fn_symm fs) (ri_fn_self fs) N, subset_rfl⟩

/-- Any finite family of elements of `C(X)` is enumerated by a finite sequence of functions. -/
private theorem ri_enum_finset {X : Type u} [TopologicalSpace X]
    (F : Finset ↥(contRealFuns X)) :
    ∃ (k : ℕ) (fs : Fin k → X → ℝ), (∀ i, fs i ∈ contRealFuns X) ∧ ∀ s ∈ F, ∃ i, fs i = s.1 :=
  ⟨Fintype.card ↥F, fun i => ((Fintype.equivFin ↥F).symm i).1.1,
    fun i => ((Fintype.equivFin ↥F).symm i).1.2,
    fun s hs => ⟨Fintype.equivFin ↥F ⟨s, hs⟩, by simp⟩⟩

/-- Every member of the product uniformity contains a cylinder over a finite set of coordinates with
a uniform bound, which yields the forward uniform continuity of `F`. -/
private theorem ri_cyl_bound {X : Type u} [TopologicalSpace X]
    (V0 : Set ((∀ _ : ↥(contRealFuns X), ℝ) × (∀ _ : ↥(contRealFuns X), ℝ)))
    (hV0 : V0 ∈ productUniformity (Z := fun _ : ↥(contRealFuns X) => ℝ)
      (fun _ => metricUniformity (fun a b : ℝ => dist a b))) :
    ∃ (F : Finset ↥(contRealFuns X)) (N : ℕ), 1 ≤ N ∧
      ∀ x x' : X, (∀ s ∈ F, |s.1 x - s.1 x'| < 1 / (2 : ℝ) ^ N) →
        (diagContMap X x, diagContMap X x') ∈ V0 := by
  obtain ⟨_, B, hB, hBV⟩ := hV0
  obtain ⟨F, W, hW, rfl⟩ := hB
  have key : ∀ s, ∃ i : ℕ, 1 ≤ i ∧ pseudoEntourage (fun a b : ℝ => dist a b) i ⊆ W s := by
    intro s
    obtain ⟨_, ρ, hρ, i, hi, _, hsub⟩ := hW s
    rw [Set.mem_singleton_iff] at hρ
    subst hρ
    exact ⟨i, hi, hsub⟩
  choose m _ hmsub using key
  refine ⟨F, F.sup m + 1, by omega, fun x x' hx => hBV ?_⟩
  intro s hs
  refine hmsub s ?_
  show dist (s.1 x) (s.1 x') < 1 / (2 : ℝ) ^ (m s)
  have h1 := hx s hs
  have h2 : m s ≤ F.sup m := Finset.le_sup hs
  have h3 : 1 / (2 : ℝ) ^ (F.sup m + 1) ≤ 1 / (2 : ℝ) ^ (m s) :=
    one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by norm_num) (by omega))
  rw [Real.dist_eq]
  exact lt_of_lt_of_le h1 h3

/-- Forward direction: `F` is uniformly continuous from `(X, 𝒞)` to the subspace. -/
private theorem ri_fwd {X : Type u} [TopologicalSpace X] :
    IsUniformlyContinuous (uniformityC X)
      (subspaceUniformity
        (productUniformity (Z := fun _ : ↥(contRealFuns X) => ℝ)
          (fun _ => metricUniformity (fun a b : ℝ => dist a b)))
        (Set.range (diagContMap X)))
      (Set.rangeFactorization (diagContMap X)) := by
  intro W hW
  obtain ⟨V0, hV0, rfl⟩ := hW
  obtain ⟨F, N, hN, hF⟩ := ri_cyl_bound V0 hV0
  obtain ⟨k, fs, hfs, hcov⟩ := ri_enum_finset F
  refine ⟨pseudoEntourage (fnPseudometric fs) N, ri_mem_uniformityC fs hfs N hN, fun x x' hxx => ?_⟩
  show (diagContMap X x, diagContMap X x') ∈ V0
  have hxx' : fnPseudometric fs x x' < 1 / (2 : ℝ) ^ N := hxx
  apply hF x x'
  intro s hs
  obtain ⟨i, hi⟩ := hcov s hs
  rw [← hi]
  exact lt_of_le_of_lt (ri_le_fn fs x x' i) hxx'

/-- Backward direction: the inverse of `F` is uniformly continuous from the subspace to `(X, 𝒞)`. -/
private theorem ri_bwd {X : Type u} [TopologicalSpace X] :
    IsUniformlyContinuous
      (subspaceUniformity
        (productUniformity (Z := fun _ : ↥(contRealFuns X) => ℝ)
          (fun _ => metricUniformity (fun a b : ℝ => dist a b)))
        (Set.range (diagContMap X)))
      (uniformityC X)
      (Set.rangeSplitting (diagContMap X)) := by
  classical
  intro W hW
  obtain ⟨_, ρ, hρ, j, hj, _, hsub⟩ := hW
  obtain ⟨k, fs, hfs, rfl⟩ := hρ
  obtain ⟨F, hFmem⟩ : ∃ F : Finset ↥(contRealFuns X), ∀ i, (⟨fs i, hfs i⟩ : ↥(contRealFuns X)) ∈ F :=
    ⟨Finset.univ.image (fun i => (⟨fs i, hfs i⟩ : ↥(contRealFuns X))),
      fun i => Finset.mem_image_of_mem _ (Finset.mem_univ i)⟩
  obtain ⟨V0, hV0def⟩ : ∃ V0 : Set ((∀ _ : ↥(contRealFuns X), ℝ) × (∀ _ : ↥(contRealFuns X), ℝ)),
      ∀ p, p ∈ V0 ↔ ∀ s ∈ F, (p.1 s, p.2 s) ∈ pseudoEntourage (fun a b : ℝ => dist a b) (j + 1) :=
    ⟨{p | ∀ s ∈ F, (p.1 s, p.2 s) ∈ pseudoEntourage (fun a b : ℝ => dist a b) (j + 1)},
      fun p => Iff.rfl⟩
  have hmet : pseudoEntourage (fun a b : ℝ => dist a b) (j + 1) ∈
      metricUniformity (fun a b : ℝ => dist a b) :=
    ⟨ri_pe_isDiag _ (fun x y => dist_comm x y) (fun x => dist_self x) (j + 1),
      fun a b : ℝ => dist a b, Set.mem_singleton _, j + 1, by omega,
      ri_pe_isDiag _ (fun x y => dist_comm x y) (fun x => dist_self x) (j + 1), subset_rfl⟩
  have hV0 : V0 ∈ productUniformity (Z := fun _ : ↥(contRealFuns X) => ℝ)
      (fun _ => metricUniformity (fun a b : ℝ => dist a b)) := by
    have hdiag : IsDiagEntourage V0 := by
      refine ri_isDiag_of_symm (fun a => (hV0def _).2 fun s _ => ?_) (fun a b h => (hV0def _).2 fun s hs => ?_)
      · show dist (a s) (a s) < 1 / (2 : ℝ) ^ (j + 1)
        rw [dist_self]
        positivity
      · have := (hV0def _).1 h s hs
        show dist (b s) (a s) < 1 / (2 : ℝ) ^ (j + 1)
        rw [dist_comm]
        exact this
    have hset : V0 = {p : (∀ _ : ↥(contRealFuns X), ℝ) × (∀ _ : ↥(contRealFuns X), ℝ) |
        ∀ s ∈ F, (p.1 s, p.2 s) ∈ pseudoEntourage (fun a b : ℝ => dist a b) (j + 1)} :=
      Set.ext fun p => hV0def p
    exact ⟨hdiag, V0, ⟨F, fun _ => pseudoEntourage (fun a b : ℝ => dist a b) (j + 1),
      fun _ => hmet, hset⟩, subset_rfl⟩
  refine ⟨subspacePre (Set.range (diagContMap X)) V0, ⟨V0, hV0, rfl⟩, fun y y' hyy => ?_⟩
  have h1 : (y.1, y'.1) ∈ V0 := hyy
  have hyy' : ∀ s ∈ F, dist (y.1 s) (y'.1 s) < 1 / (2 : ℝ) ^ (j + 1) := fun s hs =>
    (hV0def _).1 h1 s hs
  set x := Set.rangeSplitting (diagContMap X) y with hxdef
  set x' := Set.rangeSplitting (diagContMap X) y' with hx'def
  have hx : diagContMap X x = y.1 := Set.apply_rangeSplitting (diagContMap X) y
  have hx' : diagContMap X x' = y'.1 := Set.apply_rangeSplitting (diagContMap X) y'
  have hfx : ∀ i, |fs i x - fs i x'| ≤ 1 / (2 : ℝ) ^ (j + 1) := by
    intro i
    have hi := hyy' ⟨fs i, hfs i⟩ (hFmem i)
    rw [← hx, ← hx', Real.dist_eq] at hi
    exact le_of_lt hi
  have hbound : fnPseudometric fs x x' ≤ 1 / (2 : ℝ) ^ (j + 1) :=
    Real.iSup_le hfx (by positivity)
  have hlt : 1 / (2 : ℝ) ^ (j + 1) < 1 / (2 : ℝ) ^ j :=
    one_div_lt_one_div_of_lt (by positivity) (pow_lt_pow_right₀ (by norm_num) (by omega))
  exact hsub (show (x, x') ∈ pseudoEntourage (fnPseudometric fs) j from
    lt_of_le_of_lt hbound hlt)

/-- Engelking 8.3.19.restriction-isomorphism. For a Tychonoff space `X`, the restriction `F` of the diagonal
map of `C(X)` to `X` is a uniform isomorphism of `(X, 𝒞)` onto a subspace of the Cartesian product of copies
of `ℝ`, each carrying the uniformity of its natural metric. -/
theorem diagContMap_isUniformIsomorphism_subspace (X : Type u) [TopologicalSpace X] (hX : IsTychonoff X) :
    IsUniformIsomorphism (uniformityC X)
      (subspaceUniformity
        (productUniformity (Z := fun _ : ↥(contRealFuns X) => ℝ)
          (fun _ => metricUniformity (fun a b : ℝ => dist a b)))
        (Set.range (diagContMap X)))
      (Set.rangeFactorization (diagContMap X)) := by
  have hinj : Function.Injective (diagContMap X) := by
    intro x x' h
    by_contra hne
    obtain ⟨hT1, hsep⟩ := hX
    have : T1Space X := hT1
    obtain ⟨φ, hφc, hφx, hφx'⟩ := hsep x {x'} isClosed_singleton
      (fun h' => hne (Set.mem_singleton_iff.1 h'))
    have hcont : Continuous (fun y => ((φ y : unitInterval) : ℝ)) :=
      continuous_subtypeVal.comp hφc
    have h1 : ((φ x : unitInterval) : ℝ) = ((φ x' : unitInterval) : ℝ) :=
      congrFun h ⟨fun y => ((φ y : unitInterval) : ℝ), hcont⟩
    simp [hφx, hφx' x' (Set.mem_singleton x')] at h1
  unfold IsUniformIsomorphism
  exact ⟨Set.rangeSplitting (diagContMap X), fun x => hinj (Set.apply_rangeSplitting _ _),
    fun y => Subtype.ext (Set.apply_rangeSplitting (diagContMap X) y), ri_fwd, ri_bwd⟩

end Engelking

end I8_3_19_restriction_isomorphism

section I8_3_3

open Set Topology
namespace Engelking

universe u v

/-- Helper: a cylinder set `{p | ∀ s ∈ F, (p₁ s, p₂ s) ∈ W s}` with all `W s ∈ 𝒰_s` is an entourage of the
product uniformity. -/
private theorem cylinder_mem_productUniformity {ι : Type u} {Z : ι → Type v}
    {U : ∀ s, Set (Set (Z s × Z s))} (hU : ∀ s, IsUniformity (U s)) (F : Finset ι)
    (W : ∀ s, Set (Z s × Z s)) (hW : ∀ s, W s ∈ U s) :
    {p : (∀ s, Z s) × (∀ s, Z s) | ∀ s ∈ F, (p.1 s, p.2 s) ∈ W s} ∈ productUniformity U := by
  refine ⟨⟨fun p hp s _ => ?_, ?_⟩, _, mem_productBase.2 ⟨F, W, hW, rfl⟩, subset_rfl⟩
  · have hp' : p.1 = p.2 := hp
    rw [hp']
    exact (hU s).diag (W s) (hW s) |>.1 rfl
  · ext p
    exact forall_congr' fun s => imp_congr_right fun _ =>
      isDiag_mem_swap_iff ((hU s).diag (W s) (hW s)) _ _

/-- Engelking 8.3.3. For a family of non-empty uniform spaces `(Z s, 𝒰_s)`, the Cartesian product
uniformity on `∀ s, Z s` is totally bounded if and only if every factor uniformity is totally bounded. -/
theorem isTotallyBoundedUniform_productUniformity_iff {ι : Type u} {Z : ι → Type v}
    (U : ∀ s, Set (Set (Z s × Z s))) (hU : ∀ s, IsUniformity (U s))
    (hne : ∀ s, Nonempty (Z s)) :
    IsTotallyBoundedUniform (productUniformity U) ↔ ∀ s, IsTotallyBoundedUniform (U s) := by
  classical
  constructor
  · -- Necessity: a finite net for the cylinder over `s` projects to a finite net in `Z s`.
    intro hP s V hV
    choose V0 hV0 using fun t => (hU t).nonempty
    let W : ∀ t, Set (Z t × Z t) := fun t => Function.update V0 s V t
    have hW : ∀ t, W t ∈ U t := by
      intro t
      by_cases h : t = s
      · subst h
        simpa [W] using hV
      · simp only [W, Function.update_of_ne h]
        exact hV0 t
    obtain ⟨A, hAf, hA⟩ := hP _ (cylinder_mem_productUniformity hU {s} W hW)
    refine ⟨(fun y : ∀ t, Z t => y s) '' A, hAf.image _, fun x0 => ?_⟩
    let a : ∀ t, Z t := fun t => (hne t).some
    obtain ⟨y, hyA, hy⟩ := hA (Function.update a s x0)
    refine ⟨y s, ⟨y, hyA, rfl⟩, ?_⟩
    have hy' : ∀ t ∈ ({s} : Finset ι), ((Function.update a s x0) t, y t) ∈ W t := hy
    have h := hy' s (Finset.mem_singleton_self s)
    show (x0, y s) ∈ V
    simpa [W] using h
  · -- Sufficiency: approximate the finitely many coordinates of a cylinder entourage and freeze the others.
    intro hT V hV
    have hV' : V ∈ uniformityOfBase (productBase U) := hV
    obtain ⟨-, W, hWB, hWV⟩ := hV'
    obtain ⟨F, Wf, hWf, rfl⟩ := mem_productBase.1 hWB
    choose A hAf hAd using fun s => hT s (Wf s) (hWf s)
    let a : ∀ t, Z t := fun t => (hne t).some
    let G : (∀ t : F, Z t.1) → (∀ t, Z t) := fun c t => if h : t ∈ F then c ⟨t, h⟩ else a t
    refine ⟨G '' Set.pi univ (fun t : F => A t.1), ?_, ?_⟩
    · exact (Set.Finite.pi fun t : F => hAf t.1).image _
    · intro x
      choose yy hyA hyd using fun t => hAd t (x t)
      refine ⟨G (fun t : F => yy t.1), ⟨fun t : F => yy t.1, fun t _ => hyA t.1, rfl⟩, hWV ?_⟩
      intro t ht
      have hG : G (fun t : F => yy t.1) t = yy t := by simp [G, ht]
      show (x t, G (fun t : F => yy t.1) t) ∈ Wf t
      rw [hG]
      exact hyd t

end Engelking

end I8_3_3

section I8_3_8

open Set Topology
namespace Engelking

universe u

section Helpers

/-- Bridge (auxiliary): for a uniform space `X` whose uniformity is generated by `U`, Engelking's completeness
(closed families with the finite intersection property and arbitrarily small members have non-empty intersection)
is equivalent to Mathlib's `CompleteSpace`. -/
private theorem comp_iff_aux_838 {X : Type u} [UniformSpace X] {U : Set (Set (X × X))}
    (hU : IsUniformity U) (hUe : uniformity X = hU.filterBasis.filter)
    (hTop : ∀ F : Set X, IsUniformClosed U F ↔ IsClosed F) :
    IsCompleteUniform U ↔ CompleteSpace X := by
  have hmemU : ∀ V ∈ U, V ∈ uniformity X := fun V hV => by
    rw [hUe]; exact (hU.mem_filter_iff).2 ⟨V, hV, subset_rfl⟩
  have hsmall : ∀ s ∈ uniformity X, ∃ V ∈ U, V ⊆ s := fun s hs => by
    rw [hUe] at hs; exact (hU.mem_filter_iff).1 hs
  constructor
  · intro h
    unfold IsCompleteUniform at h
    constructor
    intro f hf
    obtain ⟨hne, hcau⟩ := cauchy_iff.1 hf
    have := hne
    obtain ⟨𝓕, h𝓕⟩ : ∃ 𝓕 : Set (Set X), ∀ F, F ∈ 𝓕 ↔ ∃ A ∈ f, F = closure A :=
      ⟨{F | ∃ A ∈ f, F = closure A}, fun F => Iff.rfl⟩
    have hcl : ∀ F ∈ 𝓕, IsUniformClosed U F := by
      intro F hF
      obtain ⟨A, -, rfl⟩ := (h𝓕 F).1 hF
      exact (hTop _).2 isClosed_closure
    have hfip : FiniteIntersectionPropertySet 𝓕 := by
      unfold FiniteIntersectionPropertySet FiniteIntersectionProperty
      have hex : ∀ i : 𝓕, ∃ A, A ∈ f ∧ (i : Set X) = closure A := fun i => by
        obtain ⟨A, hA, hi⟩ := (h𝓕 _).1 i.2
        exact ⟨A, hA, hi⟩
      choose g hgf hgi using hex
      refine ⟨⟨⟨closure univ, (h𝓕 _).2 ⟨univ, Filter.univ_mem, rfl⟩⟩⟩, fun T _ => ?_⟩
      have hB : (⋂ i ∈ T, g i) ∈ f := (Filter.biInter_finset_mem T).2 fun i _ => hgf i
      obtain ⟨x, hx⟩ := Filter.nonempty_of_mem hB
      refine ⟨x, ?_⟩
      simp only [Set.mem_iInter₂] at hx ⊢
      intro i hi
      rw [hgi i]
      exact subset_closure (hx i hi)
    have harb : ContainsArbitrarilySmallSets U 𝓕 := by
      intro V hV
      obtain ⟨W, ⟨hWu, hWc⟩, hWV⟩ := uniformity_hasBasis_closed.mem_iff.1 (hmemU V hV)
      obtain ⟨t, ht, htW⟩ := hcau W hWu
      refine ⟨closure t, (h𝓕 _).2 ⟨t, ht, rfl⟩, ?_⟩
      show closure t ×ˢ closure t ⊆ V
      calc closure t ×ˢ closure t = closure (t ×ˢ t) := closure_prod_eq.symm
        _ ⊆ W := closure_minimal htW hWc
        _ ⊆ V := hWV
    obtain ⟨x, hx⟩ := h 𝓕 hcl hfip harb
    refine ⟨x, le_nhds_of_cauchy_adhp hf (clusterPt_iff_forall_mem_closure.2 fun A hA => ?_)⟩
    exact Set.mem_sInter.1 hx (closure A) ((h𝓕 _).2 ⟨A, hA, rfl⟩)
  · intro hc
    unfold IsCompleteUniform
    intro 𝓕 hcl hfip harb
    classical
    unfold FiniteIntersectionPropertySet FiniteIntersectionProperty at hfip
    obtain ⟨⟨F0⟩, hT⟩ := hfip
    obtain ⟨x0, -⟩ := hT {F0} (Finset.singleton_nonempty F0)
    have : Nonempty X := ⟨x0⟩
    have hfin : ∀ t : Set (Set X), t ⊆ 𝓕 → t.Finite → (⋂₀ t).Nonempty := by
      intro t hts htf
      rcases t.eq_empty_or_nonempty with rfl | htne
      · simp
      · obtain ⟨A0, hA0⟩ := htne
        have hS : (htf.toFinset.subtype (· ∈ 𝓕)).Nonempty :=
          ⟨⟨A0, hts hA0⟩, Finset.mem_subtype.2 (htf.mem_toFinset.2 hA0)⟩
        obtain ⟨x, hx⟩ := hT _ hS
        simp only [Set.mem_iInter₂] at hx
        exact ⟨x, Set.mem_sInter.2 fun A hA => hx ⟨A, hts hA⟩ (Finset.mem_subtype.2 (htf.mem_toFinset.2 hA))⟩
    have : (Filter.generate 𝓕).NeBot := Filter.generate_neBot_iff.2 hfin
    have hcauchy : Cauchy (Filter.generate 𝓕) := by
      refine cauchy_iff.2 ⟨inferInstance, fun s hs => ?_⟩
      obtain ⟨V, hV, hVs⟩ := hsmall s hs
      obtain ⟨F, hF, hFV⟩ := harb V hV
      exact ⟨F, Filter.mem_generate_of_mem hF, (show F ×ˢ F ⊆ V from hFV).trans hVs⟩
    obtain ⟨x, hx⟩ := CompleteSpace.complete hcauchy
    have htend : Filter.Tendsto (id : X → X) (Filter.generate 𝓕) (𝓝 x) := by
      rw [Filter.Tendsto, Filter.map_id]; exact hx
    refine ⟨x, Set.mem_sInter.2 fun F hF => ?_⟩
    exact IsClosed.mem_of_tendsto ((hTop F).1 (hcl F hF)) htend
      (Filter.eventually_mem_set.2 (Filter.mem_generate_of_mem hF))


/-- Completeness of `(X, 𝒰)` is Mathlib's `CompleteSpace` for `hU.uniformSpace`. -/
private theorem completeUniform_iff_completeSpace_838 {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U) :
    IsCompleteUniform U ↔ @CompleteSpace X hU.uniformSpace :=
  @comp_iff_aux_838 X hU.uniformSpace U hU hU.uniformity_eq (fun _ => isUniformClosed_iff_isClosed hU)

/-- The Mathlib subtype uniformity on `↥M` agrees with the one built from `𝒰_M`. -/
private theorem uniformSpace_sub_eq_838 {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U) (M : Set X) :
    @instUniformSpaceSubtype X (fun x => x ∈ M) hU.uniformSpace =
      (isUniformity_subspaceUniformity hU M).uniformSpace :=
  UniformSpace.ext ((uniformity_subspaceUniformity_eq hU M).trans
    (isUniformity_subspaceUniformity hU M).uniformity_eq.symm)

/-- Product uniformity: the uniform structure of `∏ s, Z s` built from the family, equals Mathlib's `Pi`. -/
private theorem uniformSpace_prod_eq_838 {ι : Type u} {Z : ι → Type u} {U : ∀ s, Set (Set (Z s × Z s))}
    (hU : ∀ s, IsUniformity (U s)) :
    @Pi.uniformSpace ι Z (fun s => (hU s).uniformSpace) =
      (isUniformity_productUniformity hU).uniformSpace :=
  UniformSpace.ext ((uniformity_productUniformity_eq hU).trans
    (isUniformity_productUniformity hU).uniformity_eq.symm)

/-- Completeness of the subspace `(M, 𝒰_M)` is Mathlib's `CompleteSpace` for the subtype structure. -/
private theorem completeUniform_sub_iff_838 {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U) (M : Set X) :
    IsCompleteUniform (subspaceUniformity U M) ↔
      @CompleteSpace ↥M (@instUniformSpaceSubtype X (fun x => x ∈ M) hU.uniformSpace) := by
  have hsub := isUniformity_subspaceUniformity hU M
  have hEq := uniformSpace_sub_eq_838 hU M
  exact @comp_iff_aux_838 ↥M (@instUniformSpaceSubtype X (fun x => x ∈ M) hU.uniformSpace)
    (subspaceUniformity U M) hsub (uniformity_subspaceUniformity_eq hU M) (fun F => by
      rw [isUniformClosed_iff_isClosed hsub, hEq])

/-- A map into a product is uniform inducing when each coordinate map is (Mathlib's `Pi` structure). -/
private theorem pi_isUniformInducing_838 {ι : Type u} {A B : ι → Type u} [∀ i, UniformSpace (A i)]
    [∀ i, UniformSpace (B i)] (f : ∀ i, A i → B i) (hf : ∀ i, IsUniformInducing (f i)) :
    IsUniformInducing (fun (a : ∀ i, A i) (i : ι) => f i (a i)) := by
  rw [isUniformInducing_iff_uniformSpace, Pi.uniformSpace_eq, Pi.uniformSpace_eq, UniformSpace.comap_iInf]
  refine iInf_congr fun i => ?_
  rw [← isUniformInducing_iff_uniformSpace.1 (hf i)]
  rw [← UniformSpace.comap_comap, ← UniformSpace.comap_comap]
  rfl

/-- A uniform isomorphism in Mathlib's sense gives Engelking's uniform isomorphism. -/
private theorem uniformlyIsomorphic_of_continuous_838 {X Y : Type u} {U : Set (Set (X × X))}
    {V : Set (Set (Y × Y))} (hU : IsUniformity U) (hV : IsUniformity V) (f : X → Y) (g : Y → X)
    (hl : ∀ x, g (f x) = x) (hr : ∀ y, f (g y) = y)
    (hf : @UniformContinuous X Y hU.uniformSpace hV.uniformSpace f)
    (hg : @UniformContinuous Y X hV.uniformSpace hU.uniformSpace g) :
    UniformlyIsomorphic U V :=
  ⟨f, g, hl, hr, (isUniformlyContinuous_iff hU hV).2 hf, (isUniformlyContinuous_iff hV hU).2 hg⟩

end Helpers

/-- Engelking 8.3.8. Every complete uniform space `(X, 𝒰)` is uniformly isomorphic to a closed subspace of the
Cartesian product `∏ s, (Z s, 𝒱 s)` of a family of complete metrizable uniform spaces. Here the family is indexed by
`ι` and its members live in the same universe as `X`; each factor is complete (`IsCompleteUniform`) and metrizable
(`IsMetrizableUniformity`), and the closed subspace `M` is taken for the topology induced by the product uniformity. -/
theorem isUniformlyIsomorphic_closed_subspace_productUniformity {X : Type u}
    (U : Set (Set (X × X))) (hU : IsUniformity U) (hcomplete : IsCompleteUniform U) :
    ∃ (ι : Type u) (Z : ι → Type u) (V : ∀ s, Set (Set (Z s × Z s))) (M : Set (∀ s, Z s)),
      (∀ s, IsUniformity (V s) ∧ IsCompleteUniform (V s) ∧ IsMetrizableUniformity (V s)) ∧
      IsUniformClosed (productUniformity V) M ∧
      UniformlyIsomorphic U (subspaceUniformity (productUniformity V) M) := by
  obtain ⟨ι, Z0, V0, hV0, M0, hiso0⟩ :=
    uniform_space_uniformlyIsomorphic_subspace_productMetrizable U hU
  have hV0' : ∀ s, IsUniformity (V0 s) := fun s => (hV0 s).1
  choose Y W hWu hWm hWc M hMiso using fun s =>
    exists_complete_metrizable_uniform_superspace (V0 s) (hV0 s).1 (hV0 s).2
  have hMiso' : ∀ s, ∃ f : Z0 s → ↥(M s), ∃ g : ↥(M s) → Z0 s,
      Function.LeftInverse g f ∧ Function.RightInverse g f ∧
        IsUniformlyContinuous (V0 s) (subspaceUniformity (W s) (M s)) f ∧
        IsUniformlyContinuous (subspaceUniformity (W s) (M s)) (V0 s) g :=
    fun s => hMiso s
  choose fs gs hgf hfg hfc hgc using hMiso'
  obtain ⟨f0, g0, hg0f0, hf0g0, hf0c, hg0c⟩ := hiso0
  let _ : ∀ s, UniformSpace (Z0 s) := fun s => (hV0 s).1.uniformSpace
  let _ : ∀ s, UniformSpace (Y s) := fun s => (hWu s).uniformSpace
  let _ : UniformSpace X := hU.uniformSpace
  -- The embedding `Φ` of the product of the `Z0 s` into the product of the completions `Y s`.
  obtain ⟨Φ, hΦ⟩ : ∃ Φ : (∀ s, Z0 s) → (∀ s, Y s),
      ∀ x s, Φ x s = ((fs s (x s) : ↥(M s)) : Y s) :=
    ⟨fun x s => ((fs s (x s) : ↥(M s)) : Y s), fun _ _ => rfl⟩
  have hΦinj : Function.Injective Φ := by
    intro x x' h
    funext s
    have h2 : fs s (x s) = fs s (x' s) := Subtype.ext (by
      have := congrFun h s
      rwa [hΦ, hΦ] at this)
    calc x s = gs s (fs s (x s)) := (hgf s (x s)).symm
      _ = gs s (fs s (x' s)) := by rw [h2]
      _ = x' s := hgf s (x' s)
  -- Each factor map and its inverse are uniformly continuous in Mathlib's sense.
  have hfsC : ∀ s, UniformContinuous (fs s) := fun s => by
    have h := (isUniformlyContinuous_iff (hV0 s).1
      (isUniformity_subspaceUniformity (hWu s) (M s))).1 (hfc s)
    rw [← uniformSpace_sub_eq_838 (hWu s) (M s)] at h
    exact h
  have hgsC : ∀ s, UniformContinuous (gs s) := fun s => by
    have h := (isUniformlyContinuous_iff (isUniformity_subspaceUniformity (hWu s) (M s))
      (hV0 s).1).1 (hgc s)
    rw [← uniformSpace_sub_eq_838 (hWu s) (M s)] at h
    exact h
  -- `Φ` is uniformly continuous for the product uniformities.
  have hΦc : UniformContinuous Φ := by
    refine uniformContinuous_pi.2 fun s => ?_
    have hfun : (fun x => Φ x s) = fun x => ((fs s (x s) : ↥(M s)) : Y s) :=
      funext fun x => hΦ x s
    rw [hfun]
    exact uniformContinuous_subtypeVal.comp ((hfsC s).comp (Pi.uniformContinuous_proj _ s))
  -- `Φ` is uniform inducing: it factors as the coordinatewise inverse-having map followed by the inclusions.
  have hΦind : IsUniformInducing Φ := by
    have hPc : UniformContinuous (fun (x : ∀ s, Z0 s) (s : ι) => fs s (x s)) :=
      uniformContinuous_pi.2 fun s => (hfsC s).comp (Pi.uniformContinuous_proj _ s)
    have hGc : UniformContinuous (fun (t : ∀ s, ↥(M s)) (s : ι) => gs s (t s)) :=
      uniformContinuous_pi.2 fun s => (hgsC s).comp (Pi.uniformContinuous_proj _ s)
    have hPind : IsUniformInducing (fun (x : ∀ s, Z0 s) (s : ι) => fs s (x s)) := by
      refine IsUniformInducing.of_comp hPc hGc ?_
      have hid : ((fun (t : ∀ s, ↥(M s)) (s : ι) => gs s (t s)) ∘
          (fun (x : ∀ s, Z0 s) (s : ι) => fs s (x s))) = id :=
        funext fun x => funext fun s => hgf s (x s)
      rw [hid]
      exact IsUniformInducing.id
    have hQind : IsUniformInducing (fun (t : ∀ s, ↥(M s)) (s : ι) => (t s : Y s)) :=
      pi_isUniformInducing_838 (fun s => (Subtype.val : ↥(M s) → Y s))
        (fun s => isUniformEmbedding_subtypeVal.isUniformInducing)
    have hEq : Φ = (fun (t : ∀ s, ↥(M s)) (s : ι) => (t s : Y s)) ∘
        (fun (x : ∀ s, Z0 s) (s : ι) => fs s (x s)) :=
      funext fun x => funext fun s => hΦ x s
    rw [hEq]
    exact hQind.comp hPind
  -- The uniform isomorphism `X ≃ M0` and the bijection `M0 ≃ Φ '' M0`.
  have hf0M : UniformContinuous f0 := by
    have h := (isUniformlyContinuous_iff hU
      (isUniformity_subspaceUniformity (isUniformity_productUniformity hV0') M0)).1 hf0c
    rw [← uniformSpace_sub_eq_838 (isUniformity_productUniformity hV0') M0,
      ← uniformSpace_prod_eq_838 hV0'] at h
    exact h
  have hg0M : UniformContinuous g0 := by
    have h := (isUniformlyContinuous_iff
      (isUniformity_subspaceUniformity (isUniformity_productUniformity hV0') M0) hU).1 hg0c
    rw [← uniformSpace_sub_eq_838 (isUniformity_productUniformity hV0') M0,
      ← uniformSpace_prod_eq_838 hV0'] at h
    exact h
  let E0 : X ≃ᵤ ↥M0 :=
    { toEquiv := ⟨f0, g0, hg0f0, hf0g0⟩
      uniformContinuous_toFun := hf0M
      uniformContinuous_invFun := hg0M }
  let eM := Equiv.Set.image Φ M0 hΦinj
  have hΦval : Φ ∘ (fun y : ↥(Φ '' M0) => ((eM.symm y : ↥M0) : ∀ s, Z0 s)) = Subtype.val := by
    funext y
    exact congrArg Subtype.val (eM.apply_symm_apply y)
  have hkC : UniformContinuous (fun y : ↥(Φ '' M0) => ((eM.symm y : ↥M0) : ∀ s, Z0 s)) :=
    hΦind.uniformContinuous_iff.2 (by rw [hΦval]; exact uniformContinuous_subtypeVal)
  let E1 : ↥M0 ≃ᵤ ↥(Φ '' M0) :=
    { toEquiv := eM
      uniformContinuous_toFun := (hΦc.comp uniformContinuous_subtypeVal).subtype_mk _
      uniformContinuous_invFun := hkC.subtype_mk _ }
  let E : X ≃ᵤ ↥(Φ '' M0) := E0.trans E1
  -- The final uniform isomorphism onto the subspace `Φ '' M0`.
  have hfinal : UniformlyIsomorphic U (subspaceUniformity (productUniformity W) (Φ '' M0)) := by
    refine uniformlyIsomorphic_of_continuous_838 hU
      (isUniformity_subspaceUniformity (isUniformity_productUniformity hWu) (Φ '' M0))
      E E.symm (fun x => E.symm_apply_apply x) (fun y => E.apply_symm_apply y) ?_ ?_
    · rw [← uniformSpace_sub_eq_838 (isUniformity_productUniformity hWu) (Φ '' M0),
        ← uniformSpace_prod_eq_838 hWu]
      exact E.uniformContinuous
    · rw [← uniformSpace_sub_eq_838 (isUniformity_productUniformity hWu) (Φ '' M0),
        ← uniformSpace_prod_eq_838 hWu]
      exact E.symm.uniformContinuous
  -- Closedness, via completeness of the subspace.
  have hCSM : CompleteSpace ↥(Φ '' M0) :=
    E.completeSpace_iff.1 ((completeUniform_iff_completeSpace_838 hU).1 hcomplete)
  have hcompSub : IsCompleteUniform
      (subspaceUniformity (productUniformity W) (Φ '' M0)) := by
    rw [completeUniform_sub_iff_838 (isUniformity_productUniformity hWu) (Φ '' M0),
      ← uniformSpace_prod_eq_838 hWu]
    exact hCSM
  have hclosed : IsUniformClosed (productUniformity W) (Φ '' M0) :=
    isUniformClosed_of_isCompleteUniform_subspaceUniformity
      (isUniformity_productUniformity hWu) (Φ '' M0) hcompSub
  exact ⟨ι, Y, W, Φ '' M0, fun s => ⟨hWu s, hWc s, hWm s⟩, hclosed, hfinal⟩

end Engelking

end I8_3_8

section I8_4_11

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.4.11. For a Tychonoff space `X` and a compactification `K` of `X`, the relation `proxOfCompactification K`
(sets `A`, `B` are close when the closures of their images in `cX` meet) is a proximity on `X`. -/
theorem isProximity_proxOfCompactification {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    (K : Compactification X) :
    IsProximity (proxOfCompactification K) := by
  have _ := hX
  refine ⟨fun A B h => ?_, fun A B C => ?_, fun x y => ?_, ?_, fun A B hAB => ?_⟩
  · unfold proxOfCompactification at h ⊢
    rwa [Set.inter_comm] at h
  · unfold proxOfCompactification
    rw [Set.image_union, closure_union, Set.inter_union_distrib_left, Set.union_nonempty]
  · unfold proxOfCompactification
    rw [Set.image_singleton, Set.image_singleton, (isClosed_singleton (x := K.c x)).closure_eq,
      (isClosed_singleton (x := K.c y)).closure_eq]
    constructor
    · rintro ⟨z, hz1, hz2⟩
      rw [Set.mem_singleton_iff] at hz1 hz2
      exact K.isEmbedding.injective (hz1.symm.trans hz2)
    · rintro rfl
      exact ⟨K.c x, rfl, rfl⟩
  · intro h
    unfold proxOfCompactification at h
    rw [Set.image_empty, closure_empty, Set.empty_inter] at h
    exact Set.not_nonempty_empty h
  · unfold proxOfCompactification at hAB
    have hdisj : Disjoint (closure (K.c '' A)) (closure (K.c '' B)) :=
      Set.disjoint_iff_inter_eq_empty.mpr (Set.not_nonempty_iff_eq_empty.mp hAB)
    obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ :=
      SeparatedNhds.of_isCompact_isCompact isClosed_closure.isCompact isClosed_closure.isCompact hdisj
    have hCsub : closure (K.c '' (K.c ⁻¹' Uᶜ)) ⊆ Uᶜ :=
      closure_minimal (Set.image_preimage_subset _ _) hU.isClosed_compl
    have hDsub : closure (K.c '' (K.c ⁻¹' Vᶜ)) ⊆ Vᶜ :=
      closure_minimal (Set.image_preimage_subset _ _) hV.isClosed_compl
    refine ⟨K.c ⁻¹' Uᶜ, K.c ⁻¹' Vᶜ, ?_, ?_, ?_⟩
    · rintro ⟨z, hz1, hz2⟩
      exact hCsub hz2 (hAU hz1)
    · rintro ⟨z, hz1, hz2⟩
      exact hDsub hz2 (hBV hz1)
    · refine Set.eq_univ_of_forall fun x => ?_
      by_cases h : K.c x ∈ U
      · exact Or.inr fun hv => Set.disjoint_left.mp hUV h hv
      · exact Or.inl h

/-- Engelking 8.4.11. For a Tychonoff space `X` and compactifications `K₁`, `K₂` of `X`, the proximities induced by
them coincide exactly when the compactifications are equivalent. -/
theorem proxOfCompactification_eq_iff_compactificationEquiv {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    (K₁ K₂ : Compactification X) :
    proxOfCompactification K₁ = proxOfCompactification K₂ ↔ CompactificationEquiv K₁ K₂ := by
  have _ := hX
  constructor
  · intro h
    refine (compactificationEquiv_iff_disjoint_closure_images K₁ K₂).mpr ?_
    intro A B _ _
    have h' : proxOfCompactification K₁ A B ↔ proxOfCompactification K₂ A B := by rw [h]
    unfold proxOfCompactification at h'
    rw [← Set.not_nonempty_iff_eq_empty, ← Set.not_nonempty_iff_eq_empty]
    exact not_iff_not.mpr h'
  · intro hE
    have key : ∀ A B : Set X, proxOfCompactification K₁ A B ↔ proxOfCompactification K₂ A B := by
      intro A B
      have hiff := (compactificationEquiv_iff_disjoint_closure_images K₁ K₂).mp hE (closure A) (closure B)
        isClosed_closure isClosed_closure
      rw [closure_image_closure K₁.isEmbedding.continuous, closure_image_closure K₁.isEmbedding.continuous,
        closure_image_closure K₂.isEmbedding.continuous, closure_image_closure K₂.isEmbedding.continuous] at hiff
      unfold proxOfCompactification
      rw [← Set.not_nonempty_iff_eq_empty, ← Set.not_nonempty_iff_eq_empty] at hiff
      exact not_iff_not.mp hiff
    exact funext fun A => funext fun B => propext (key A B)

end Engelking

end I8_4_11

section I8_4_8

open Set Topology
namespace Engelking

universe u

/-! Helpers. Throughout, `δ` is a proximity, `StronglyContained δ A B` is `A ≪ B`, and a family
`A : ι → Set X` is a *δ-uniform family* (`dcFam δ A`) when it covers `X` and has shrinkings `B i ≪ A i`
covering `X`. -/

/-- A family with the properties of a finite `δ`-uniform cover, indexed by an arbitrary type. -/
private abbrev dcFam {X : Type u} (δ : Set X → Set X → Prop) {ι : Type} (A : ι → Set X) : Prop :=
  (⋃ i, A i) = univ ∧ ∃ B : ι → Set X, (⋃ i, B i) = univ ∧ ∀ i, StronglyContained δ (B i) (A i)

/-- Set-level barycentric refinement: the star of every point with respect to `ℬ` lies in a member of `𝒜`. -/
private def dcBary {X : Type u} (ℬ 𝒜 : Set (Set X)) : Prop :=
  ∀ x : X, ∃ E ∈ 𝒜, starOfPointSet ℬ x ⊆ E

/-- Intersections of strong inclusions are strong inclusions (SI4'). -/
private lemma dc_sr_inter {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ) {a b c d : Set X}
    (h1 : StronglyContained δ a b) (h2 : StronglyContained δ c d) :
    StronglyContained δ (a ∩ c) (b ∩ d) :=
  (stronglyContained_union_iff_inter hδ).1
    (fun _ _ _ _ h1 h2 => StronglyContained.union hδ h1 h2) a c b d h1 h2

/-- Interpolation (SI5): if `A ≪ B` then there is `C` with `A ≪ C ≪ B`. -/
private lemma dc_interp {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ) {A B : Set X}
    (h : StronglyContained δ A B) : ∃ C : Set X, StronglyContained δ A C ∧ StronglyContained δ C B := by
  obtain ⟨C, -, hAC, hsub, hCB⟩ := exists_isOpen_stronglyContained_closure_stronglyContained hδ h
  exact ⟨C, hAC, StronglyContained.mono hδ hCB hsub subset_rfl⟩

/-- A δ-uniform family indexed by a finite type gives a δ-uniform set cover of its range. -/
private lemma dc_set_of_fam {X : Type u} {δ : Set X → Set X → Prop} {ι : Type} [Fintype ι] {A : ι → Set X}
    (h : dcFam δ A) : IsDeltaUniformSetCover δ (Set.range A) := by
  obtain ⟨hcov, B, hB, hBA⟩ := h
  let e : ι ≃ Fin (Fintype.card ι) := Fintype.equivFin ι
  refine ⟨Fintype.card ι, fun j => A (e.symm j), ?_, ?_, fun j => B (e.symm j), ?_, fun j => hBA (e.symm j)⟩
  · exact e.symm.surjective.range_comp A
  · rw [e.symm.surjective.iUnion_comp A]
    exact hcov
  · rw [e.symm.surjective.iUnion_comp B]
    exact hB

/-- Products of δ-uniform families are δ-uniform. -/
private lemma dc_fam_prod {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ) {ι κ : Type}
    {A : ι → Set X} {A' : κ → Set X} (hA : dcFam δ A) (hA' : dcFam δ A') :
    dcFam δ (fun p : ι × κ => A p.1 ∩ A' p.2) := by
  obtain ⟨hcov, B, hB, hBA⟩ := hA
  obtain ⟨hcov', B', hB', hBA'⟩ := hA'
  refine ⟨?_, fun p => B p.1 ∩ B' p.2, ?_, fun p => dc_sr_inter hδ (hBA p.1) (hBA' p.2)⟩
  · apply Set.eq_univ_of_forall
    intro x
    have h1 : x ∈ ⋃ i, A i := by rw [hcov]; exact mem_univ x
    have h2 : x ∈ ⋃ j, A' j := by rw [hcov']; exact mem_univ x
    obtain ⟨i, hi⟩ := mem_iUnion.1 h1
    obtain ⟨j, hj⟩ := mem_iUnion.1 h2
    exact mem_iUnion.2 ⟨(i, j), ⟨hi, hj⟩⟩
  · apply Set.eq_univ_of_forall
    intro x
    have h1 : x ∈ ⋃ i, B i := by rw [hB]; exact mem_univ x
    have h2 : x ∈ ⋃ j, B' j := by rw [hB']; exact mem_univ x
    obtain ⟨i, hi⟩ := mem_iUnion.1 h1
    obtain ⟨j, hj⟩ := mem_iUnion.1 h2
    exact mem_iUnion.2 ⟨(i, j), ⟨hi, hj⟩⟩

/-- The set-level collection `{univ}` is a δ-uniform cover. -/
private lemma dc_univ {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ) :
    IsDeltaUniformSetCover δ ({univ} : Set (Set X)) := by
  refine ⟨1, fun _ => univ, Set.range_const, ?_, fun _ => univ, ?_, fun _ => ?_⟩
  · exact Set.iUnion_const _
  · exact Set.iUnion_const _
  · unfold StronglyContained
    rw [compl_univ]
    intro h
    exact hδ.empty_remote (hδ.symm _ _ h)

/-- A δ-uniform set cover is a cover. -/
private lemma dc_cover {X : Type u} {δ : Set X → Set X → Prop} {𝒜 : Set (Set X)}
    (h : IsDeltaUniformSetCover δ 𝒜) : IsCoverSet 𝒜 := by
  obtain ⟨k, A, rfl, hA⟩ := h
  unfold IsCoverSet
  rw [Set.sUnion_range]
  exact hA.1

/-- Membership in the collection `deltaRefinableCovers δ` from a δ-uniform refinement. -/
private lemma dc_mem_of {X : Type u} {δ : Set X → Set X → Prop} {𝒜 : Set (Set X)} (hc : IsCoverSet 𝒜)
    (h : ∃ ℬ : Set (Set X), IsDeltaUniformSetCover δ ℬ ∧ IsRefinementSet ℬ 𝒜) :
    𝒜 ∈ deltaRefinableCovers δ := by
  simp only [deltaRefinableCovers, Set.mem_ofPred_eq]
  exact ⟨hc, h⟩

/-- A δ-uniform set cover belongs to `deltaRefinableCovers δ`. -/
private lemma dc_mem_of_C0 {X : Type u} {δ : Set X → Set X → Prop} {𝒜 : Set (Set X)}
    (h : IsDeltaUniformSetCover δ 𝒜) : 𝒜 ∈ deltaRefinableCovers δ :=
  dc_mem_of (dc_cover h) ⟨𝒜, h, fun A hA => ⟨A, hA, subset_rfl⟩⟩

/-- Members of `deltaRefinableCovers δ` have a δ-uniform refinement. -/
private lemma dc_refines_of_mem {X : Type u} {δ : Set X → Set X → Prop} {𝒜 : Set (Set X)}
    (h : 𝒜 ∈ deltaRefinableCovers δ) : ∃ ℬ : Set (Set X), IsDeltaUniformSetCover δ ℬ ∧ IsRefinementSet ℬ 𝒜 := by
  simp only [deltaRefinableCovers, Set.mem_ofPred_eq] at h
  exact h.2

/-- Members of `deltaRefinableCovers δ` are covers. -/
private lemma dc_cover_of_mem {X : Type u} {δ : Set X → Set X → Prop} {𝒜 : Set (Set X)}
    (h : 𝒜 ∈ deltaRefinableCovers δ) : IsCoverSet 𝒜 := by
  simp only [deltaRefinableCovers, Set.mem_ofPred_eq] at h
  exact h.1

/-- Refinement is transitive. -/
private lemma dc_ref_trans {X : Type u} {a b c : Set (Set X)} (h1 : IsRefinementSet a b)
    (h2 : IsRefinementSet b c) : IsRefinementSet a c := by
  intro A hA
  obtain ⟨B, hB, hAB⟩ := h1 A hA
  obtain ⟨C, hC, hBC⟩ := h2 B hB
  exact ⟨C, hC, hAB.trans hBC⟩

/-- The common refinement of two δ-uniform set covers. -/
private lemma dc_C0_inter {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ) {𝒜₁ 𝒜₂ : Set (Set X)}
    (h₁ : IsDeltaUniformSetCover δ 𝒜₁) (h₂ : IsDeltaUniformSetCover δ 𝒜₂) :
    ∃ 𝒜 : Set (Set X), IsDeltaUniformSetCover δ 𝒜 ∧ IsRefinementSet 𝒜 𝒜₁ ∧ IsRefinementSet 𝒜 𝒜₂ := by
  obtain ⟨k, A₁, rfl, hA₁⟩ := h₁
  obtain ⟨m, A₂, rfl, hA₂⟩ := h₂
  refine ⟨Set.range (fun p : Fin k × Fin m => A₁ p.1 ∩ A₂ p.2),
    dc_set_of_fam (dc_fam_prod hδ hA₁ hA₂), ?_, ?_⟩
  · rintro _ ⟨p, rfl⟩
    exact ⟨A₁ p.1, ⟨p.1, rfl⟩, inter_subset_left⟩
  · rintro _ ⟨p, rfl⟩
    exact ⟨A₂ p.2, ⟨p.2, rfl⟩, inter_subset_right⟩

/-- Finitely many δ-uniform set covers have a common δ-uniform refinement. -/
private lemma dc_common {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ) {ι : Type}
    [DecidableEq ι] (𝒞 : ι → Set (Set X)) (h𝒞 : ∀ i, IsDeltaUniformSetCover δ (𝒞 i)) (s : Finset ι) :
    ∃ 𝒟 : Set (Set X), IsDeltaUniformSetCover δ 𝒟 ∧ ∀ i ∈ s, IsRefinementSet 𝒟 (𝒞 i) := by
  induction s using Finset.induction_on with
  | empty => exact ⟨{univ}, dc_univ hδ, fun i hi => absurd hi (Finset.notMem_empty i)⟩
  | insert a s ha ih =>
    obtain ⟨𝒟, h𝒟, hr⟩ := ih
    obtain ⟨𝒟', h𝒟', hr1, hr2⟩ := dc_C0_inter hδ h𝒟 (h𝒞 a)
    refine ⟨𝒟', h𝒟', fun i hi => ?_⟩
    rcases Finset.mem_insert.1 hi with rfl | hi
    · exact hr2
    · exact dc_ref_trans hr1 (hr i hi)

/-- The two-element case: two δ-uniform covers with shrinkings give a δ-uniform barycentric refinement. -/
private lemma dc_two {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ) {A₁ A₂ B₁ B₂ : Set X}
    (h₁ : StronglyContained δ B₁ A₁) (h₂ : StronglyContained δ B₂ A₂) (hcov : B₁ ∪ B₂ = univ) :
    ∃ ℬ : Set (Set X), IsDeltaUniformSetCover δ ℬ ∧ dcBary ℬ {A₁, A₂} := by
  obtain ⟨C₁, hBC₁, hC₁A⟩ := dc_interp hδ h₁
  obtain ⟨C₂, hBC₂, hC₂A⟩ := dc_interp hδ h₂
  have hB₁C₁ : B₁ ⊆ C₁ := hBC₁.subset hδ
  have hB₂C₂ : B₂ ⊆ C₂ := hBC₂.subset hδ
  have hB₁A₁ : B₁ ⊆ A₁ := h₁.subset hδ
  have hB₂A₂ : B₂ ⊆ A₂ := h₂.subset hδ
  have e1 : StronglyContained δ (C₁ ∩ C₂ᶜ) (A₁ ∩ B₂ᶜ) :=
    dc_sr_inter hδ hC₁A (StronglyContained.compl hδ hBC₂)
  have e2 : StronglyContained δ (C₂ ∩ C₁ᶜ) (A₂ ∩ B₁ᶜ) :=
    dc_sr_inter hδ hC₂A (StronglyContained.compl hδ hBC₁)
  have e3 : StronglyContained δ (C₁ ∩ C₂) (A₁ ∩ A₂) := dc_sr_inter hδ hC₁A hC₂A
  have hfam : dcFam δ ![A₁ ∩ B₂ᶜ, A₂ ∩ B₁ᶜ, A₁ ∩ A₂] := by
    refine ⟨?_, ![C₁ ∩ C₂ᶜ, C₂ ∩ C₁ᶜ, C₁ ∩ C₂], ?_, ?_⟩
    · apply Set.eq_univ_of_forall
      intro x
      have hx : x ∈ B₁ ∪ B₂ := by rw [hcov]; exact mem_univ x
      rcases hx with hx | hx
      · have hxA : x ∈ A₁ := hB₁A₁ hx
        by_cases h2 : x ∈ A₂
        · exact mem_iUnion.2 ⟨2, ⟨hxA, h2⟩⟩
        · exact mem_iUnion.2 ⟨0, ⟨hxA, fun hb => h2 (hB₂A₂ hb)⟩⟩
      · have hxA : x ∈ A₂ := hB₂A₂ hx
        by_cases h1 : x ∈ A₁
        · exact mem_iUnion.2 ⟨2, ⟨h1, hxA⟩⟩
        · exact mem_iUnion.2 ⟨1, ⟨hxA, fun hb => h1 (hB₁A₁ hb)⟩⟩
    · apply Set.eq_univ_of_forall
      intro x
      have hx : x ∈ B₁ ∪ B₂ := by rw [hcov]; exact mem_univ x
      have hxC : x ∈ C₁ ∪ C₂ := by
        rcases hx with hx | hx
        · exact Or.inl (hB₁C₁ hx)
        · exact Or.inr (hB₂C₂ hx)
      rcases hxC with hxC | hxC
      · by_cases h2 : x ∈ C₂
        · exact mem_iUnion.2 ⟨2, ⟨hxC, h2⟩⟩
        · exact mem_iUnion.2 ⟨0, ⟨hxC, h2⟩⟩
      · by_cases h1 : x ∈ C₁
        · exact mem_iUnion.2 ⟨2, ⟨h1, hxC⟩⟩
        · exact mem_iUnion.2 ⟨1, ⟨hxC, h1⟩⟩
    · intro i
      fin_cases i
      · exact e1
      · exact e2
      · exact e3
  refine ⟨Set.range ![A₁ ∩ B₂ᶜ, A₂ ∩ B₁ᶜ, A₁ ∩ A₂], dc_set_of_fam hfam, ?_⟩
  intro x
  by_cases hx : x ∈ A₂ ∩ B₁ᶜ
  · refine ⟨A₂, by simp, fun y hy => ?_⟩
    obtain ⟨D, hD, hxD, hyD⟩ := mem_starOfPointSet_iff.1 hy
    obtain ⟨i, rfl⟩ := hD
    fin_cases i
    · exfalso
      have hxB₂ : x ∈ B₂ := by
        have hxB : x ∈ B₁ ∪ B₂ := by rw [hcov]; exact mem_univ x
        rcases hxB with hb | hb
        · exact absurd hb hx.2
        · exact hb
      exact hxD.2 hxB₂
    · exact hyD.1
    · exact hyD.2
  · refine ⟨A₁, by simp, fun y hy => ?_⟩
    obtain ⟨D, hD, hxD, hyD⟩ := mem_starOfPointSet_iff.1 hy
    obtain ⟨i, rfl⟩ := hD
    fin_cases i
    · exact hyD.1
    · exact (hx hxD).elim
    · exact hyD.1

/-- Barycentric refinements can be found inside any δ-uniform set cover. -/
private lemma dc_bary_exist {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ) {𝒜 : Set (Set X)}
    (h𝒜 : IsDeltaUniformSetCover δ 𝒜) :
    ∃ ℬ : Set (Set X), IsDeltaUniformSetCover δ ℬ ∧ dcBary ℬ 𝒜 := by
  obtain ⟨k, A, rfl, hA⟩ := h𝒜
  obtain ⟨hcov, B, hB, hBA⟩ := hA
  have key : ∀ i : Fin k, ∃ ℬ : Set (Set X), IsDeltaUniformSetCover δ ℬ ∧ dcBary ℬ {A i, (B i)ᶜ} := by
    intro i
    obtain ⟨C, hBC, hCA⟩ := dc_interp hδ (hBA i)
    exact dc_two hδ hCA (StronglyContained.compl hδ hBC) (Set.union_compl_self C)
  choose ℬ hℬ hbary using key
  obtain ⟨𝒟, h𝒟, hr⟩ := dc_common hδ ℬ hℬ Finset.univ
  refine ⟨𝒟, h𝒟, ?_⟩
  intro x
  obtain ⟨i, hi⟩ := mem_iUnion.1 (show x ∈ ⋃ i, B i by rw [hB]; exact mem_univ x)
  have hstar : starOfPointSet 𝒟 x ⊆ starOfPointSet (ℬ i) x := by
    intro y hy
    obtain ⟨D, hD, hxD, hyD⟩ := mem_starOfPointSet_iff.1 hy
    obtain ⟨E, hE, hDE⟩ := hr i (Finset.mem_univ i) D hD
    exact mem_starOfPointSet_iff.2 ⟨E, hE, hDE hxD, hDE hyD⟩
  have hxstar : x ∈ starOfPointSet 𝒟 x := by
    have hc : ⋃₀ 𝒟 = univ := dc_cover h𝒟
    have hx : x ∈ ⋃₀ 𝒟 := by rw [hc]; exact mem_univ x
    obtain ⟨D, hD, hxD⟩ := mem_sUnion.1 hx
    exact mem_starOfPointSet_iff.2 ⟨D, hD, hxD, hxD⟩
  obtain ⟨E, hE, hsub⟩ := hbary i x
  have hsub' : starOfPointSet 𝒟 x ⊆ E := (hstar.trans hsub)
  simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hE
  rcases hE with rfl | rfl
  · exact ⟨A i, ⟨i, rfl⟩, hsub'⟩
  · exact (hsub' hxstar hi).elim

/-- Star refinements of unindexed families, unfolded. -/
private lemma dc_star_iff {X : Type u} {𝓑 𝓐 : Set (Set X)} :
    IsStarRefinementSet 𝓑 𝓐 ↔ ∀ B ∈ 𝓑, ∃ A ∈ 𝓐, starOfSetSet 𝓑 B ⊆ A := by
  unfold IsStarRefinementSet IsStarRefinement
  constructor
  · intro h B hB
    obtain ⟨s, hs⟩ := h ⟨B, hB⟩
    exact ⟨s.1, s.2, hs⟩
  · intro h t
    obtain ⟨A, hA, hs⟩ := h t.1 t.2
    exact ⟨⟨A, hA⟩, hs⟩

/-- From barycentric refinements `𝓑' ≺ 𝓑 ≺ 𝒜` one gets a star refinement `𝓑' ≺ 𝒜`. -/
private lemma dc_star_of_bary {X : Type u} {𝓑' 𝓑 𝒜 : Set (Set X)} (hne : 𝒜.Nonempty)
    (h1 : dcBary 𝓑' 𝓑) (h2 : dcBary 𝓑 𝒜) : IsStarRefinementSet 𝓑' 𝒜 := by
  rw [dc_star_iff]
  intro B' hB'
  rcases B'.eq_empty_or_nonempty with hB0 | ⟨x0, hx0⟩
  · obtain ⟨A, hA⟩ := hne
    refine ⟨A, hA, fun y hy => ?_⟩
    obtain ⟨D, hD, ⟨z, hz1, _⟩, _⟩ := mem_starOfSetSet_iff.1 hy
    simp [hB0] at hz1
  · obtain ⟨A, hA, hsubA⟩ := h2 x0
    refine ⟨A, hA, fun y hy => ?_⟩
    obtain ⟨D, hD, ⟨x, hxB', hxD⟩, hyD⟩ := mem_starOfSetSet_iff.1 hy
    obtain ⟨E, hE, hsubE⟩ := h1 x
    have hx0E : x0 ∈ E := hsubE (mem_starOfPointSet_iff.2 ⟨B', hB', hxB', hx0⟩)
    have hyE : y ∈ E := hsubE (mem_starOfPointSet_iff.2 ⟨D, hD, hxD, hyD⟩)
    have hEA : E ⊆ starOfPointSet 𝓑 x0 := fun z hz => mem_starOfPointSet_iff.2 ⟨E, hE, hx0E, hz⟩
    exact hsubA (hEA hyE)

/-- Star refinement is preserved by passing to a coarser cover. -/
private lemma dc_star_trans {X : Type u} {𝓑' 𝓑 𝒜 : Set (Set X)} (h1 : IsStarRefinementSet 𝓑' 𝓑)
    (h2 : IsRefinementSet 𝓑 𝒜) : IsStarRefinementSet 𝓑' 𝒜 := by
  rw [dc_star_iff] at h1 ⊢
  intro B' hB'
  obtain ⟨A, hA, hsub⟩ := h1 B' hB'
  obtain ⟨D, hD, hAD⟩ := h2 A hA
  exact ⟨D, hD, hsub.trans hAD⟩

/-- (UC3) for `deltaRefinableCovers`. -/
private lemma dc_uc3 {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ) {𝒜 : Set (Set X)}
    (h𝒜 : 𝒜 ∈ deltaRefinableCovers δ) : ∃ ℬ ∈ deltaRefinableCovers δ, IsStarRefinementSet ℬ 𝒜 := by
  obtain ⟨ℬ0, hℬ0, href⟩ := dc_refines_of_mem h𝒜
  by_cases hX : Nonempty X
  · obtain ⟨x⟩ := hX
    have hne : ℬ0.Nonempty := by
      have hc : ⋃₀ ℬ0 = univ := dc_cover hℬ0
      have hx : x ∈ ⋃₀ ℬ0 := by rw [hc]; exact mem_univ x
      obtain ⟨A, hA, -⟩ := mem_sUnion.1 hx
      exact ⟨A, hA⟩
    obtain ⟨𝓑, h𝓑, hb1⟩ := dc_bary_exist hδ hℬ0
    obtain ⟨𝓑', h𝓑', hb2⟩ := dc_bary_exist hδ h𝓑
    exact ⟨𝓑', dc_mem_of_C0 h𝓑', dc_star_trans (dc_star_of_bary hne hb2 hb1) href⟩
  · refine ⟨ℬ0, dc_mem_of_C0 hℬ0, ?_⟩
    rw [dc_star_iff]
    intro B' hB'
    obtain ⟨A, hA, -⟩ := href B' hB'
    exact ⟨A, hA, fun y _ => (hX ⟨y⟩).elim⟩

/-- The star-of-point relation for unions of point-stars: `starOfPointSet` monotone in refinement. -/
private lemma dc_cov_mono {X : Type u} {ℬ 𝒜 : Set (Set X)} (hr : IsRefinementSet ℬ 𝒜) :
    coverEntourage ℬ ⊆ coverEntourage 𝒜 := by
  rintro ⟨x, y⟩ hp
  obtain ⟨H, hH, hx, hy⟩ := mem_iUnion₂.1 hp
  obtain ⟨B, hB, hHB⟩ := hr H hH
  exact mem_iUnion₂.2 ⟨B, hB, hHB hx, hHB hy⟩

/-- Membership of a pair in `⋃{H × H : H ∈ 𝒜}`. -/
private lemma dc_mem_cov {X : Type u} {𝒜 : Set (Set X)} {x y : X} :
    (x, y) ∈ coverEntourage 𝒜 ↔ ∃ H ∈ 𝒜, x ∈ H ∧ y ∈ H := by
  constructor
  · intro h
    obtain ⟨H, hH, hxy⟩ := mem_iUnion₂.1 h
    exact ⟨H, hH, hxy.1, hxy.2⟩
  · rintro ⟨H, hH, hx, hy⟩
    exact mem_iUnion₂.2 ⟨H, hH, hx, hy⟩

/-- For a cover, `⋃{H × H : H ∈ 𝒜}` is an entourage of the diagonal. -/
private lemma dc_diag {X : Type u} {𝒜 : Set (Set X)} (h : IsCoverSet 𝒜) :
    IsDiagEntourage (coverEntourage 𝒜) := by
  have hc : ⋃₀ 𝒜 = univ := h
  have hself : ∀ x : X, (x, x) ∈ coverEntourage 𝒜 := by
    intro x
    have hx : x ∈ ⋃₀ 𝒜 := by rw [hc]; exact mem_univ x
    obtain ⟨H, hH, hxH⟩ := mem_sUnion.1 hx
    exact dc_mem_cov.2 ⟨H, hH, hxH, hxH⟩
  refine ⟨?_, ?_⟩
  · rintro ⟨x, y⟩ hxy
    have hxy' : x = y := hxy
    subst hxy'
    exact hself x
  · ext ⟨x, y⟩
    show (y, x) ∈ coverEntourage 𝒜 ↔ (x, y) ∈ coverEntourage 𝒜
    rw [dc_mem_cov, dc_mem_cov]
    constructor
    · rintro ⟨H, hH, h1, h2⟩
      exact ⟨H, hH, h2, h1⟩
    · rintro ⟨H, hH, h1, h2⟩
      exact ⟨H, hH, h2, h1⟩

/-- A δ-uniform family gives an entourage in the proximity uniformity. -/
private lemma dc_mem_prox_U {X : Type u} {δ : Set X → Set X → Prop} {k : ℕ} {D : Fin k → Set X}
    (hD : IsDeltaUniformCover δ D) : coverEntourage (Set.range D) ∈ proximityUniformity δ := by
  have hc : IsCoverSet (Set.range D) := dc_cover (dc_set_of_fam hD)
  rw [proximityUniformity, uniformityOfCovers, Set.mem_ofPred_eq]
  exact ⟨dc_diag hc, Set.range D, dc_mem_of_C0 (dc_set_of_fam hD), dc_diag hc, subset_rfl⟩

/-- The congruence of `proxTopology` in the proximity. -/
private lemma dc_proxTopology_congr {X : Type u} {δ δ' : Set X → Set X → Prop} (h : δ = δ')
    (p : IsProximity δ) (q : IsProximity δ') : proxTopology p = proxTopology q := by
  subst h
  rfl

/-- Engelking 8.4.8. For a proximity `δ` on `X`, the collection of covers that have a `δ`-uniform refinement
satisfies the cover conditions (UC1)–(UC4). -/
theorem deltaRefinableCovers_isUniformCoverCollection {X : Type u} {δ : Set X → Set X → Prop}
    (hδ : IsProximity δ) :
    IsUniformCoverCollection (deltaRefinableCovers δ) := by
  refine ⟨?_, ?_, fun 𝒜 h𝒜 => dc_uc3 hδ h𝒜, ?_⟩
  · intro 𝒜 h𝒜 ℬ hℬ hr
    obtain ⟨ℬ0, hℬ0, href⟩ := dc_refines_of_mem h𝒜
    exact dc_mem_of hℬ ⟨ℬ0, hℬ0, dc_ref_trans href hr⟩
  · intro 𝒜₁ h₁ 𝒜₂ h₂
    obtain ⟨ℬ1, hℬ1, r1⟩ := dc_refines_of_mem h₁
    obtain ⟨ℬ2, hℬ2, r2⟩ := dc_refines_of_mem h₂
    obtain ⟨𝒜, h𝒜, s1, s2⟩ := dc_C0_inter hδ hℬ1 hℬ2
    exact ⟨𝒜, dc_mem_of_C0 h𝒜, dc_ref_trans s1 r1, dc_ref_trans s2 r2⟩
  · intro x y hxy
    have hn : ¬ δ {x} {y} := by
      rw [hδ.singleton x y]
      exact hxy
    have key : ∃ (k : ℕ) (Ai : Fin k → Set X), IsDeltaUniformCover δ Ai ∧ ∀ j, ¬ (x ∈ Ai j ∧ y ∈ Ai j) := by
      by_contra hcon
      apply hn
      rw [proximity_iff_forall_deltaUniformCover hδ]
      intro k Ai hAi
      by_contra hj
      exact hcon ⟨k, Ai, hAi, fun j hj' => hj ⟨j, ⟨x, rfl, hj'.1⟩, ⟨y, rfl, hj'.2⟩⟩⟩
    obtain ⟨k, Ai, hAi, hno⟩ := key
    refine ⟨Set.range Ai, dc_mem_of_C0 (dc_set_of_fam hAi), ?_⟩
    rintro _ ⟨j, rfl⟩ ⟨hxj, hyj⟩
    exact hno j ⟨hxj, hyj⟩

/-- Engelking 8.4.8. For a proximity `δ` on `X`, the uniformity generated by the covers that have a `δ`-uniform
refinement is a uniformity on `X`. -/
theorem proximityUniformity_isUniformity {X : Type u} {δ : Set X → Set X → Prop}
    (hδ : IsProximity δ) :
    IsUniformity (proximityUniformity δ) := by
  unfold proximityUniformity
  exact isUniformity_uniformityOfCovers (deltaRefinableCovers_isUniformCoverCollection hδ)
    (fun 𝒜 h𝒜 => dc_cover_of_mem h𝒜) ⟨{univ}, dc_mem_of_C0 (dc_univ hδ)⟩

/-- Engelking 8.4.8. For a proximity `δ` on `X`, the uniformity generated by the covers that have a `δ`-uniform
refinement is totally bounded. -/
theorem proximityUniformity_isTotallyBounded {X : Type u} {δ : Set X → Set X → Prop}
    (hδ : IsProximity δ) :
    IsTotallyBoundedUniform (proximityUniformity δ) := by
  classical
  have _h := hδ
  unfold IsTotallyBoundedUniform
  intro V hV
  simp only [proximityUniformity, uniformityOfCovers, Set.mem_ofPred_eq] at hV
  obtain ⟨-, 𝒜, h𝒜, -, hsub⟩ := hV
  obtain ⟨ℬ, hℬ, href⟩ := dc_refines_of_mem h𝒜
  obtain ⟨k, D, rfl, hD⟩ := hℬ
  have hDc : (⋃ i, D i) = univ := by
    have := dc_cover (dc_set_of_fam (A := D) hD)
    unfold IsCoverSet at this
    rw [Set.sUnion_range] at this
    exact this
  have hcovV : coverEntourage (Set.range D) ⊆ V := (dc_cov_mono href).trans hsub
  refine ⟨⋃ i, (if h : (D i).Nonempty then ({h.some} : Set X) else ∅), ?_, ?_⟩
  · apply Set.finite_iUnion
    intro i
    split_ifs
    · exact Set.finite_singleton _
    · exact Set.finite_empty
  · unfold IsVDense
    intro x
    have hx : x ∈ ⋃ i, D i := by rw [hDc]; exact mem_univ x
    obtain ⟨i, hxi⟩ := mem_iUnion.1 hx
    have hne : (D i).Nonempty := ⟨x, hxi⟩
    refine ⟨hne.some, mem_iUnion.2 ⟨i, ?_⟩, ?_⟩
    · simp [hne]
    · exact hcovV (dc_mem_cov.2 ⟨D i, ⟨i, rfl⟩, hxi, hne.some_mem⟩)

/-- Engelking 8.4.8. For a proximity `δ` on `X`, the proximity induced by the uniformity generated by the covers
that have a `δ`-uniform refinement is `δ` itself. -/
theorem proxOfUniformity_proximityUniformity {X : Type u} {δ : Set X → Set X → Prop}
    (hδ : IsProximity δ) :
    proxOfUniformity (proximityUniformity δ) = δ := by
  funext A B
  apply propext
  rw [proximity_iff_forall_deltaUniformCover hδ A B]
  constructor
  · intro hprox k Ai hAi
    obtain ⟨⟨a, b⟩, hpV, hpAB⟩ := hprox _ (dc_mem_prox_U hAi)
    obtain ⟨H, ⟨j, rfl⟩, haH, hbH⟩ := dc_mem_cov.1 hpV
    exact ⟨j, ⟨a, hpAB.1, haH⟩, ⟨b, hpAB.2, hbH⟩⟩
  · intro h V hV
    simp only [proximityUniformity, uniformityOfCovers, Set.mem_ofPred_eq] at hV
    obtain ⟨-, 𝒜, h𝒜, -, hsub⟩ := hV
    obtain ⟨ℬ, hℬ, href⟩ := dc_refines_of_mem h𝒜
    obtain ⟨k, D, rfl, hD⟩ := hℬ
    obtain ⟨j, ⟨a, haA, haD⟩, ⟨b, hbB, hbD⟩⟩ := h k D hD
    have hab : (a, b) ∈ coverEntourage (Set.range D) := dc_mem_cov.2 ⟨D j, ⟨j, rfl⟩, haD, hbD⟩
    exact ⟨(a, b), hsub (dc_cov_mono href hab), Set.mk_mem_prod haA hbB⟩

/-- Engelking 8.4.8. For a proximity `δ` on `X`, the topology induced by the uniformity generated by the covers
that have a `δ`-uniform refinement is the topology induced by `δ`. -/
theorem proximityUniformity_inducedBy_proxTopology {X : Type u} {δ : Set X → Set X → Prop}
    (hδ : IsProximity δ) :
    InducedBy (proximityUniformity δ) (proxTopology hδ) := by
  have hU := proximityUniformity_isUniformity hδ
  have hE : proxOfUniformity (proximityUniformity δ) = δ := proxOfUniformity_proximityUniformity hδ
  have hT : proxTopology hδ = proxTopology (isProximity_proxOfUniformity hU) :=
    dc_proxTopology_congr hE.symm hδ (isProximity_proxOfUniformity hU)
  rw [hT, proxTopology_proxOfUniformity_eq_topOfUniformity hU]
  exact inducedBy_topOfUniformity hU

end Engelking

end I8_4_8

section I8_4_12

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.4.12. For a Tychonoff space `X` and a proximity `δ` on `X` that induces the topology of `X`,
there is a compactification `K` of `X` whose induced proximity `proxOfCompactification K` is `δ`. -/
theorem exists_compactification_proxOfCompactification_eq {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    (δ : Set X → Set X → Prop) (hδ : IsProximityOnSpace X δ) :
    ∃ K : Compactification X, proxOfCompactification K = δ := by
  obtain ⟨hp, hind⟩ := hδ
  -- The uniformity `𝒰` induced by `δ` (8.4.8) is totally bounded and induces the topology of `X`.
  set U : Set (Set (X × X)) := proximityUniformity δ with hUdef
  have hU : IsUniformity U := proximityUniformity_isUniformity hp
  have hTB : IsTotallyBoundedUniform U := proximityUniformity_isTotallyBounded hp
  have hIB : InducedBy U (inferInstance : TopologicalSpace X) := fun G =>
    (hind G).symm.trans (proximityUniformity_inducedBy_proxTopology hp G)
  have htop : topOfUniformity U hU = (inferInstance : TopologicalSpace X) :=
    TopologicalSpace.ext_iff.2 fun G => (isOpen_topOfUniformity_iff hU).trans (hIB G).symm
  -- The Mathlib uniform space `(X, 𝒰)`, with its topology replaced by the given one.
  have hEq : (inferInstance : TopologicalSpace X) = hU.uniformSpace.toTopologicalSpace := htop.symm
  let Ux : UniformSpace X := hU.uniformSpace.replaceTopology hEq
  have hUX : @uniformity X Ux = hU.filterBasis.filter := hU.uniformity_eq
  have hTBX : TotallyBounded (univ : Set X) := (isTotallyBoundedUniform_iff hU).1 hTB
  have : T1Space X := hX.1
  -- The completion `X̃` of `(X, 𝒰)` is a compactification of `X` (Mathlib completion, totally bounded).
  let _ : UniformSpace X := Ux
  have hemb : IsEmbedding ((↑) : X → UniformSpace.Completion X) :=
    (UniformSpace.Completion.isUniformEmbedding_coe X).isEmbedding
  have hcpt : CompactSpace (UniformSpace.Completion X) := by
    rw [← isCompact_univ_iff]
    have h1 : TotallyBounded ((↑) '' (univ : Set X) : Set (UniformSpace.Completion X)) :=
      hTBX.image (UniformSpace.Completion.uniformContinuous_coe X)
    have h2 := h1.closure
    rw [Set.image_univ, UniformSpace.Completion.denseRange_coe.closure_range] at h2
    exact h2.isCompact_of_isClosed isClosed_univ
  let K : Compactification X :=
    { Y := UniformSpace.Completion X
      c := (↑)
      isEmbedding := hemb
      dense := UniformSpace.Completion.denseRange_coe }
  refine ⟨K, ?_⟩
  -- The uniformity of the completion pulls back to the uniformity `𝒰` of `X`.
  have hcomap : Filter.comap (fun q : X × X => (((↑) : X → UniformSpace.Completion X) q.1,
      ((↑) : X → UniformSpace.Completion X) q.2)) (uniformity (UniformSpace.Completion X)) = @uniformity X Ux :=
    (UniformSpace.Completion.isUniformInducing_coe X).comap_uniformity
  -- Step 1: `A δ B` iff every entourage of `𝒰` meets `A × B` (8.4.8).
  have hSdelta : ∀ A B : Set X, δ A B ↔ ∀ t ∈ @uniformity X Ux, (t ∩ (A ×ˢ B)).Nonempty := by
    intro A B
    have h0 : proxOfUniformity U A B = δ A B :=
      congrFun (congrFun (proxOfUniformity_proximityUniformity hp) A) B
    rw [← h0]
    unfold proxOfUniformity
    constructor
    · intro h t ht
      rw [hUX, hU.mem_filter_iff] at ht
      obtain ⟨V, hV, hVt⟩ := ht
      obtain ⟨p, hp1, hp2⟩ := h V hV
      exact ⟨p, hVt hp1, hp2⟩
    · intro h V hV
      have hVmem : V ∈ @uniformity X Ux := by
        rw [hUX]
        exact (hU.mem_filter_iff).2 ⟨V, hV, subset_rfl⟩
      obtain ⟨p, hp1, hp2⟩ := h V hVmem
      exact ⟨p, hp1, hp2⟩
  funext A B
  apply propext
  show (closure (((↑) : X → UniformSpace.Completion X) '' A) ∩
    closure (((↑) : X → UniformSpace.Completion X) '' B)).Nonempty ↔ δ A B
  rw [hSdelta A B]
  constructor
  · rintro ⟨y, hyA, hyB⟩ t ht
    rw [← hcomap] at ht
    obtain ⟨s, hs, hst⟩ := Filter.mem_comap.1 ht
    obtain ⟨W, hW, hWsymm, hWs⟩ := comp_symm_mem_uniformity_sets hs
    have : SetRel.IsSymm W := hWsymm
    obtain ⟨p, hpW, hpA⟩ := UniformSpace.mem_closure_iff_ball.1 hyA hW
    obtain ⟨a, ha, rfl⟩ := hpA
    obtain ⟨q, hqW, hqB⟩ := UniformSpace.mem_closure_iff_ball.1 hyB hW
    obtain ⟨b, hb, rfl⟩ := hqB
    have h1 : (((↑) : X → UniformSpace.Completion X) a, y) ∈ W := SetRel.mem_ball.1 hpW
    have h2 : (y, ((↑) : X → UniformSpace.Completion X) b) ∈ W := SetRel.symm W (SetRel.mem_ball.1 hqW)
    have hmem := hWs (SetRel.prodMk_mem_comp h1 h2)
    exact ⟨(a, b), hst hmem, Set.mk_mem_prod ha hb⟩
  · intro h
    by_contra hne
    have hd : Disjoint (closure (((↑) : X → UniformSpace.Completion X) '' A))
        (closure (((↑) : X → UniformSpace.Completion X) '' B)) :=
      Set.disjoint_iff_inter_eq_empty.2 (Set.not_nonempty_iff_eq_empty.1 hne)
    obtain ⟨V, hV, hdisj⟩ := Disjoint.exists_uniform_thickening isClosed_closure.isCompact isClosed_closure hd
    have ht : (fun q : X × X => (((↑) : X → UniformSpace.Completion X) q.1,
        ((↑) : X → UniformSpace.Completion X) q.2)) ⁻¹' V ∈ @uniformity X Ux := by
      rw [← hcomap]
      exact Filter.preimage_mem_comap hV
    obtain ⟨⟨a, b⟩, hab, hAB⟩ := h _ ht
    exact Set.disjoint_left.1 hdisj
      (mem_iUnion₂.2 ⟨((↑) : X → UniformSpace.Completion X) a, subset_closure ⟨a, hAB.1, rfl⟩,
        SetRel.mem_ball.2 (refl_mem_uniformity hV)⟩)
      (mem_iUnion₂.2 ⟨((↑) : X → UniformSpace.Completion X) b, subset_closure ⟨b, hAB.2, rfl⟩,
        SetRel.mem_ball.2 hab⟩)

end Engelking

end I8_4_12

section I8_4_13

open Set Topology
namespace Engelking

universe u

/-- The closure operator (4) of the proximity `δ(K)` is the closure in `X`: `x` is in the closure of `A` for `δ(K)`
iff `c x` lies in the closure of `c(A)` in `cX`, and since `c` is an embedding this is the same as `x ∈ closure A`. -/
private lemma proxClosure_proxOfCompactification_eq {X : Type u} [TopologicalSpace X] (K : Compactification X)
    (A : Set X) : proxClosure (proxOfCompactification K) A = closure A := by
  ext x
  show (closure (K.c '' {x}) ∩ closure (K.c '' A)).Nonempty ↔ x ∈ closure A
  rw [Set.image_singleton, (isClosed_singleton (x := K.c x)).closure_eq,
    K.isEmbedding.closure_eq_preimage_closure_image A]
  constructor
  · rintro ⟨z, hz1, hz2⟩
    rw [Set.mem_singleton_iff] at hz1
    subst hz1
    exact hz2
  · intro h
    exact ⟨K.c x, Set.mem_singleton _, h⟩

/-- Engelking 8.4.13. For a compactification `K` of a Tychonoff space `X`, the relation `δ(K)` (the proximity of
a compactification, 8.4.11) is a proximity on the space `X`. -/
theorem proxOfCompactification_isProximityOnSpace {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    (K : Compactification X) : IsProximityOnSpace X (proxOfCompactification K) := by
  have _ := hX
  refine ⟨isProximity_proxOfCompactification hX K, fun G => ?_⟩
  rw [isOpen_proxTopology_iff, proxClosure_proxOfCompactification_eq, closure_eq_iff_isClosed, isClosed_compl_iff]

/-- Engelking 8.4.13. For compactifications `K₁`, `K₂` of a Tychonoff space `X`, the proximities `δ(K₁)` and `δ(K₂)`
coincide exactly when the compactifications are equivalent. Thus the assignment `K ↦ δ(K)` identifies equivalent
compactifications and separates inequivalent ones (injectivity of the correspondence). -/
theorem proxOfCompactification_eq_iff_compactificationEquiv' {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    (K₁ K₂ : Compactification X) :
    proxOfCompactification K₁ = proxOfCompactification K₂ ↔ CompactificationEquiv K₁ K₂ := by
  exact proxOfCompactification_eq_iff_compactificationEquiv hX K₁ K₂

/-- Engelking 8.4.13. Every proximity `δ` on a Tychonoff space `X` which induces the topology of `X` is of the form
`δ(K)` for some compactification `K` of `X` (surjectivity of the correspondence). -/
theorem exists_compactification_proxOfCompactification_eq' {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    (δ : Set X → Set X → Prop) (hδ : IsProximityOnSpace X δ) :
    ∃ K : Compactification X, proxOfCompactification K = δ := by
  exact exists_compactification_proxOfCompactification_eq hX δ hδ

end Engelking

end I8_4_13

section I8_4_14

open Set Topology
namespace Engelking

universe u

/-- Complete separation of `A` and `B` in `X` is the same as disjointness of the closures of their images in the
Stone–Čech compactification. Forward: a separating map extends over `βX` and is `0` on one closure and `1` on the
other. Backward: Urysohn's lemma in the compact Hausdorff (hence normal) space `βX` gives a separating function, which
is then restricted along the unit map. -/
private lemma cs_iff_disjoint_closure_stoneCech {X : Type u} [TopologicalSpace X] (A B : Set X) :
    CompletelySeparated A B ↔
      Disjoint (closure (stoneCechUnit '' A)) (closure (stoneCechUnit '' B)) := by
  constructor
  · rintro ⟨f, hf, h0, h1⟩
    have hF : Continuous (stoneCechExtend hf) := continuous_stoneCechExtend hf
    have hFc : ∀ x, stoneCechExtend hf (stoneCechUnit x) = f x := fun x => stoneCechExtend_stoneCechUnit hf x
    have hA' : closure (stoneCechUnit '' A) ⊆ {q | stoneCechExtend hf q = 0} := by
      refine closure_minimal ?_ (isClosed_eq hF continuous_const)
      rintro _ ⟨a, ha, rfl⟩
      show stoneCechExtend hf (stoneCechUnit a) = 0
      rw [hFc, h0 a ha]
    have hB' : closure (stoneCechUnit '' B) ⊆ {q | stoneCechExtend hf q = 1} := by
      refine closure_minimal ?_ (isClosed_eq hF continuous_const)
      rintro _ ⟨b, hb, rfl⟩
      show stoneCechExtend hf (stoneCechUnit b) = 1
      rw [hFc, h1 b hb]
    rw [Set.disjoint_left]
    intro p hpA hpB
    have e0 : stoneCechExtend hf p = 0 := hA' hpA
    have e1 : stoneCechExtend hf p = 1 := hB' hpB
    exact zero_ne_one (e0.symm.trans e1)
  · intro hd
    obtain ⟨g, hg0, hg1, hgmem⟩ :=
      exists_continuous_zero_one_of_isClosed (X := StoneCech X) isClosed_closure isClosed_closure hd
    refine ⟨fun x => ⟨g (stoneCechUnit x), hgmem _⟩, ?_, ?_, ?_⟩
    · exact (g.continuous.comp continuous_stoneCechUnit).subtype_mk _
    · intro x hx
      apply Subtype.ext
      exact hg0 (subset_closure ⟨x, hx, rfl⟩)
    · intro x hx
      apply Subtype.ext
      exact hg1 (subset_closure ⟨x, hx, rfl⟩)

/-- Engelking 8.4.14. For a Tychonoff space `X`, the proximity `proxNotCompletelySeparated` of Example 8.4.4
coincides with the proximity `proxOfCompactification` of the Čech–Stone compactification `βX`
(`betaCompactification X hX`). This is the claim that the reader is left to verify. -/
theorem proxNotCompletelySeparated_eq_proxOfCompactification_beta {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) :
    (proxNotCompletelySeparated (X := X)) = proxOfCompactification (betaCompactification X hX) := by
  have _ := hX
  funext A B
  apply propext
  show (A.Nonempty ∧ B.Nonempty ∧ ¬ CompletelySeparated A B) ↔
    (closure (stoneCechUnit '' A) ∩ closure (stoneCechUnit '' B)).Nonempty
  have hD : CompletelySeparated A B ↔ ¬ (closure (stoneCechUnit '' A) ∩ closure (stoneCechUnit '' B)).Nonempty := by
    rw [cs_iff_disjoint_closure_stoneCech, Set.not_nonempty_iff_eq_empty, disjoint_iff_inter_eq_empty]
  constructor
  · rintro ⟨_, _, h⟩
    exact not_not.mp (hD.not.mp h)
  · rintro ⟨p, hpA, hpB⟩
    exact ⟨Set.image_nonempty.mp (closure_nonempty_iff.mp ⟨p, hpA⟩),
      Set.image_nonempty.mp (closure_nonempty_iff.mp ⟨p, hpB⟩), hD.not.mpr (not_not.mpr ⟨p, hpA, hpB⟩)⟩

end Engelking

end I8_4_14

section I8_4_3

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.4.3. For an arbitrary set `X`, declaring `A` close to `B` exactly when `A ∩ B` is nonempty
gives a proximity on `X`: the relation satisfies (P1)–(P5). -/
theorem isProximity_inter_nonempty (X : Type u) :
    IsProximity (fun A B : Set X => (A ∩ B).Nonempty) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · -- (P1) symmetry of intersection
    intro A B h
    rwa [Set.inter_comm]
  · -- (P2) distributivity of intersection over union
    intro A B C
    rw [Set.inter_union_distrib_left, Set.union_nonempty]
  · -- (P3) two singletons meet exactly when they are equal
    intro x y
    rw [Set.singleton_inter_nonempty, Set.mem_singleton_iff]
  · -- (P4) the empty set meets nothing
    simp
  · -- (P5) the complements of `A` and `B` witness the splitting
    intro A B h
    refine ⟨Aᶜ, Bᶜ, ?_, ?_, ?_⟩
    · rw [Set.not_nonempty_iff_eq_empty, Set.inter_compl_self]
    · rw [Set.not_nonempty_iff_eq_empty, Set.inter_compl_self]
    · rw [Set.not_nonempty_iff_eq_empty] at h
      rw [← Set.compl_inter, h, Set.compl_empty]

/-- Engelking 8.4.3. The topology induced by the proximity "close means intersecting" on an arbitrary set `X`
is the discrete topology on `X`. This is the discrete proximity space. -/
theorem discreteTopology_proxTopology_inter (X : Type u) :
    @DiscreteTopology X (proxTopology (isProximity_inter_nonempty X)) := by
  -- The closure of `A` is `A` itself, so every set is closed and hence open.
  have hcl : ∀ A : Set X, proxClosure (fun A B : Set X => (A ∩ B).Nonempty) A = A := by
    intro A
    ext x
    show ({x} ∩ A).Nonempty ↔ x ∈ A
    rw [Set.singleton_inter_nonempty]
  rw [@discreteTopology_iff_forall_isOpen X (proxTopology (isProximity_inter_nonempty X))]
  intro G
  show proxClosure (fun A B : Set X => (A ∩ B).Nonempty) Gᶜ = Gᶜ
  exact hcl _

end Engelking

end I8_4_3

section I8_4_6

open Set Topology
namespace Engelking

universe u

/-! Helpers. `pseudoEntourage ρ i = {(x,y) : ρ(x,y) < 1/2^i}`; the entourages `pseudoEntourage ρ i` with `i ≥ 1`
generate `metricUniformity ρ`. -/

/-- The entourages `{(x,y) : ρ(x,y) < 1/2^i}` of a metric are entourages of the diagonal. -/
private lemma isDiag_pseudoEntourage_of_isMetric {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ) (i : ℕ) :
    IsDiagEntourage (pseudoEntourage ρ i) := by
  obtain ⟨⟨h0, _, hsymm, _⟩, _⟩ := hρ
  refine ⟨fun p hp => ?_, ?_⟩
  · have hp' : p.1 = p.2 := hp
    show ρ p.1 p.2 < 1 / (2 : ℝ) ^ i
    rw [hp', h0]
    positivity
  · ext p
    show ρ p.2 p.1 < _ ↔ ρ p.1 p.2 < _
    rw [hsymm p.2 p.1]

/-- Larger index gives a smaller entourage. -/
private lemma pseudoEntourage_anti_I8_4_6 {X : Type u} (ρ : X → X → ℝ) {i j : ℕ} (hij : i ≤ j) :
    pseudoEntourage ρ j ⊆ pseudoEntourage ρ i := by
  intro p hp
  have hp' : ρ p.1 p.2 < 1 / (2 : ℝ) ^ j := hp
  show ρ p.1 p.2 < 1 / (2 : ℝ) ^ i
  exact lt_of_lt_of_le hp'
    (one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by norm_num) hij))

/-- For every `ε > 0` some index `i ≥ 1` has `1/2^i < ε`. -/
private lemma exists_half_pow_lt {ε : ℝ} (hε : 0 < ε) : ∃ i : ℕ, 1 ≤ i ∧ 1 / (2 : ℝ) ^ i < ε := by
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hε (by norm_num : (1 / 2 : ℝ) < 1)
  rw [one_div_pow] at hn
  refine ⟨n + 1, by omega, lt_of_le_of_lt ?_ hn⟩
  exact one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by norm_num) (by omega))

/-- Membership in `metricUniformity ρ`, unfolded: `V` is diagonal and contains some `pseudoEntourage ρ i`, `i ≥ 1`. -/
private lemma mem_metricUniformity_iff {X : Type u} {ρ : X → X → ℝ} {V : Set (X × X)} :
    V ∈ metricUniformity ρ ↔ IsDiagEntourage V ∧
      ∃ i : ℕ, 1 ≤ i ∧ IsDiagEntourage (pseudoEntourage ρ i) ∧ pseudoEntourage ρ i ⊆ V := by
  unfold metricUniformity uniformityOfPseudometrics
  simp only [mem_ofPred_eq, mem_singleton_iff]
  constructor
  · rintro ⟨hV, σ, rfl, i, hi, hd, hs⟩
    exact ⟨hV, i, hi, hd, hs⟩
  · rintro ⟨hV, i, hi, hd, hs⟩
    exact ⟨hV, ρ, rfl, i, hi, hd, hs⟩

/-- Engelking 8.4.6. Recalled from Section 8.1: the family of entourages `metricUniformity ρ` induced by a metric `ρ`
on `X` is a uniformity on `X`. -/
theorem isUniformity_metricUniformity {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ) :
    IsUniformity (metricUniformity ρ) := by
  have hdiag : ∀ i : ℕ, IsDiagEntourage (pseudoEntourage ρ i) := fun i =>
    isDiag_pseudoEntourage_of_isMetric hρ i
  have hmem : ∀ i : ℕ, 1 ≤ i → pseudoEntourage ρ i ∈ metricUniformity ρ := fun i hi =>
    mem_metricUniformity_iff.2 ⟨hdiag i, i, hi, hdiag i, subset_rfl⟩
  refine ⟨⟨pseudoEntourage ρ 1, hmem 1 le_rfl⟩, fun V hV => (mem_metricUniformity_iff.1 hV).1, ?_, ?_, ?_, ?_⟩
  · -- (U1) upward closure inside the diagonal entourages
    intro V hV W hW hVW
    obtain ⟨_, i, hi, _, hs⟩ := mem_metricUniformity_iff.1 hV
    exact mem_metricUniformity_iff.2 ⟨hW, i, hi, hdiag i, hs.trans hVW⟩
  · -- (U2) finite intersections: take the larger index
    intro V1 hV1 V2 hV2
    obtain ⟨d1, i1, hi1, _, hs1⟩ := mem_metricUniformity_iff.1 hV1
    obtain ⟨d2, i2, hi2, _, hs2⟩ := mem_metricUniformity_iff.1 hV2
    refine mem_metricUniformity_iff.2 ⟨IsDiagEntourage.inter d1 d2, max i1 i2, by omega, hdiag _, ?_⟩
    exact subset_inter ((pseudoEntourage_anti_I8_4_6 ρ (le_max_left i1 i2)).trans hs1)
      ((pseudoEntourage_anti_I8_4_6 ρ (le_max_right i1 i2)).trans hs2)
  · -- (U3) the half-radius entourage composes into `V`, by the triangle inequality
    intro V hV
    obtain ⟨_, i, hi, _, hs⟩ := mem_metricUniformity_iff.1 hV
    refine ⟨pseudoEntourage ρ (i + 1), hmem (i + 1) (by omega), ?_⟩
    obtain ⟨⟨_, _, _, htri⟩, _⟩ := hρ
    rintro ⟨a, c⟩ ⟨y, h1, h2⟩
    have h1' : ρ a y < 1 / (2 : ℝ) ^ (i + 1) := h1
    have h2' : ρ y c < 1 / (2 : ℝ) ^ (i + 1) := h2
    have htr := htri a y c
    have key : 1 / (2 : ℝ) ^ (i + 1) + 1 / (2 : ℝ) ^ (i + 1) = 1 / (2 : ℝ) ^ i := by
      rw [pow_succ]
      ring
    apply hs
    show ρ a c < 1 / (2 : ℝ) ^ i
    linarith
  · -- (U4) the intersection of all entourages is the diagonal, by the separation condition (M1) of metrics
    ext p
    constructor
    · intro hp
      have hall : ∀ V ∈ metricUniformity ρ, p ∈ V := mem_sInter.1 hp
      obtain ⟨⟨_, hnn, _, _⟩, hsep⟩ := hρ
      have hlt : ∀ ε : ℝ, 0 < ε → ρ p.1 p.2 < ε := by
        intro ε hε
        obtain ⟨i, hi, hlt⟩ := exists_half_pow_lt hε
        have hp2 : p ∈ pseudoEntourage ρ i := hall _ (hmem i hi)
        have hp2' : ρ p.1 p.2 < 1 / (2 : ℝ) ^ i := hp2
        exact lt_trans hp2' hlt
      have hzero : ρ p.1 p.2 = 0 := by
        by_contra hne
        have hpos : 0 < ρ p.1 p.2 := lt_of_le_of_ne (hnn _ _) (Ne.symm hne)
        exact lt_irrefl _ (hlt _ hpos)
      exact hsep _ _ hzero
    · intro hp
      exact mem_sInter.2 fun V hV => (mem_metricUniformity_iff.1 hV).1.1 hp

/-- Engelking 8.4.6. For a metric `ρ`, the proximity induced by the uniformity `metricUniformity ρ` (sets are close when
every entourage of the uniformity meets `A × B`) relates `A` and `B` exactly when `ρ(A, B) = 0`, in the
ε-form `proxOfMetric ρ`. -/
theorem proxOfUniformity_metricUniformity_iff_proxOfMetric {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ)
    (A B : Set X) :
    proxOfUniformity (metricUniformity ρ) A B ↔ proxOfMetric ρ A B := by
  unfold proxOfUniformity proxOfMetric
  constructor
  · intro h ε hε
    obtain ⟨i, hi, hlt⟩ := exists_half_pow_lt hε
    have hd : IsDiagEntourage (pseudoEntourage ρ i) := isDiag_pseudoEntourage_of_isMetric hρ i
    obtain ⟨p, hpV, hpAB⟩ := h (pseudoEntourage ρ i) (mem_metricUniformity_iff.2 ⟨hd, i, hi, hd, subset_rfl⟩)
    have hp1 : ρ p.1 p.2 < 1 / (2 : ℝ) ^ i := hpV
    obtain ⟨ha, hb⟩ := Set.mem_prod.1 hpAB
    exact ⟨p.1, ha, p.2, hb, lt_trans hp1 hlt⟩
  · intro h V hV
    obtain ⟨_, i, hi, _, hs⟩ := mem_metricUniformity_iff.1 hV
    obtain ⟨a, ha, b, hb, hab⟩ := h (1 / (2 : ℝ) ^ i) (by positivity)
    have hmem : (a, b) ∈ pseudoEntourage ρ i := hab
    exact ⟨(a, b), hs hmem, Set.mem_prod.2 ⟨ha, hb⟩⟩

/-- Engelking 8.4.6. For a metric `ρ` on `X`, the relation `proxOfMetric ρ` (sets `A` and `B` are close when their
distance `ρ(A, B)` is zero) is a proximity on `X`. -/
theorem isProximity_proxOfMetric {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ) :
    IsProximity (proxOfMetric ρ) := by
  have hfun : proxOfMetric ρ = proxOfUniformity (metricUniformity ρ) :=
    funext fun A => funext fun B =>
      propext (proxOfUniformity_metricUniformity_iff_proxOfMetric hρ A B).symm
  rw [hfun]
  exact isProximity_proxOfUniformity (isUniformity_metricUniformity hρ)

end Engelking

end I8_4_6

section I8_4_9

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.4.9. A topological space `X` has its topology induced by some proximity on the
underlying set if and only if `X` is a Tychonoff space. -/
theorem exists_isProximityOnSpace_iff_isTychonoff (X : Type u) [TopologicalSpace X] :
    (∃ δ : Set X → Set X → Prop, IsProximityOnSpace X δ) ↔ IsTychonoff X := by
  constructor
  · -- A proximity inducing the topology gives a uniformity inducing it (8.4.8), so `X` is
    -- uniformizable and hence Tychonoff (8.1.20).
    rintro ⟨δ, hδ, hopen⟩
    have hInd := proximityUniformity_inducedBy_proxTopology hδ
    refine (isUniformizable_iff_isTychonoff X).1
      ⟨proximityUniformity δ, proximityUniformity_isUniformity hδ, fun G => ?_⟩
    exact (hopen G).symm.trans (hInd G)
  · -- A Tychonoff space carries the proximity of non-complete-separation (8.4.4),
    -- which induces its topology.
    intro hX
    have hδ := isProximity_proxNotCompletelySeparated_of_tychonoff hX
    exact ⟨_, hδ, proxTopology_proxNotCompletelySeparated_isOpen_iff hX hδ⟩

end Engelking

end I8_4_9

section I8_4_D_P5prime

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.4.D.P5prime. For a proximity `δ` on `X`, the axiom (P5) (split of remote sets) holds
exactly when its reformulation via strong inclusion holds: whenever `A` and `B` are remote, there are sets
`A₁`, `B₁` with `A ≪ A₁`, `B ≪ B₁` and `A₁ ∩ B₁ = ∅`. -/
theorem isProximity_remote_split_iff_strong_split {X : Type u} {δ : Set X → Set X → Prop}
    (hδ : IsProximity δ) :
    (∀ A B : Set X, ¬ δ A B → ∃ C D : Set X, ¬ δ A C ∧ ¬ δ B D ∧ C ∪ D = univ) ↔
      (∀ A B : Set X, ¬ δ A B →
        ∃ A₁ B₁ : Set X, StronglyContained δ A A₁ ∧ StronglyContained δ B B₁ ∧ A₁ ∩ B₁ = ∅) := by
  constructor
  · -- (P5) gives strong splits: the glossary lemma packages the complement trick.
    intro _ A B hAB
    exact (hδ.remote_split_iff_strong A B).1 hAB
  · -- Conversely, take the complements of `A₁` and `B₁`; disjointness becomes covering.
    intro h A B hAB
    obtain ⟨A₁, B₁, hA, hB, hAB'⟩ := h A B hAB
    refine ⟨A₁ᶜ, B₁ᶜ, hA, hB, ?_⟩
    rw [← compl_inter, hAB', compl_empty]

end Engelking

end I8_4_D_P5prime

section I8_4_D_SI1

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.4.D.SI1. If `A` is strongly contained in `B` with respect to a proximity `δ`, then
the complement of `B` is strongly contained in the complement of `A`. -/
theorem stronglyContained_compl_of_stronglyContained {X : Type u} {δ : Set X → Set X → Prop}
    (hδ : IsProximity δ) {A B : Set X} (h : StronglyContained δ A B) :
    StronglyContained δ Bᶜ Aᶜ := by
  exact StronglyContained.compl hδ h

end Engelking

end I8_4_D_SI1

section I8_4_D_SI2

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.4.D.SI2. For a proximity `δ` on `X`, if `A` is strongly contained in `B` (`A ≪ B`),
then `A` is a subset of `B`. -/
theorem stronglyContained_imp_subset {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ)
    {A B : Set X} (h : StronglyContained δ A B) :
    A ⊆ B := by
  -- If a point `x ∈ A` lay outside `B`, then `{x}` would meet both `A` and `Bᶜ`,
  -- so `A` would be close to `Bᶜ`, contradicting `A ≪ B`. The glossary has this argument.
  exact StronglyContained.subset hδ h

end Engelking

end I8_4_D_SI2

section I8_4_D_SI3

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.4.D.SI3. Let `δ` be a proximity on `X`. If `A₁ ⊆ A`, `A ≪ B` and `B ⊆ B₁`, then `A₁ ≪ B₁`
(strong inclusion is monotone: it survives shrinking the left set and enlarging the right set). -/
theorem stronglyContained_of_subset_of_subset {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ)
    {A A₁ B B₁ : Set X} (hA₁ : A₁ ⊆ A) (h : StronglyContained δ A B) (hB₁ : B ⊆ B₁) :
    StronglyContained δ A₁ B₁ :=
  -- The glossary lemma `StronglyContained.mono` is exactly this monotonicity statement.
  StronglyContained.mono hδ h hA₁ hB₁

end Engelking

end I8_4_D_SI3

section I8_4_D_SI4

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.4.D.SI4. For a proximity `δ` on `X`, strong containment is preserved by finite unions:
if `A₁` is strongly contained in `B₁` and `A₂` is strongly contained in `B₂`, then `A₁ ∪ A₂` is strongly
contained in `B₁ ∪ B₂`. -/
theorem stronglyContained_union_of_stronglyContained {X : Type u} {δ : Set X → Set X → Prop}
    (hδ : IsProximity δ) {A₁ A₂ B₁ B₂ : Set X}
    (h₁ : StronglyContained δ A₁ B₁) (h₂ : StronglyContained δ A₂ B₂) :
    StronglyContained δ (A₁ ∪ A₂) (B₁ ∪ B₂) := by
  -- Strong containment says that `A` is remote from the complement of `B`. Both complements
  -- `(B₁ ∪ B₂)ᶜ` lie inside `B₁ᶜ` and inside `B₂ᶜ`, so remoteness from the larger set
  -- transfers down to `(B₁ ∪ B₂)ᶜ`.
  intro h
  have hE₁ : (B₁ ∪ B₂)ᶜ ⊆ B₁ᶜ := Set.compl_subset_compl.2 Set.subset_union_left
  have hE₂ : (B₁ ∪ B₂)ᶜ ⊆ B₂ᶜ := Set.compl_subset_compl.2 Set.subset_union_right
  -- `(A₁ ∪ A₂) δ (B₁ ∪ B₂)ᶜ`, so by (P2) one of the two pieces is close to the complement.
  have hsymm := hδ.symm _ _ h
  rcases (hδ.union_right _ A₁ A₂).1 hsymm with h1 | h2
  · exact h₁ (hδ.mono_right (hδ.symm _ _ h1) hE₁)
  · exact h₂ (hδ.mono_right (hδ.symm _ _ h2) hE₂)

end Engelking

end I8_4_D_SI4

section I8_4_D_SI4_general

open Set Topology
namespace Engelking

universe u

/-- Finite version of (P2): if a set is close to a finite union, it is close to one of the pieces. -/
private theorem prox_exists_of_close_iUnion {X : Type u} {δ : Set X → Set X → Prop}
    (hδ : IsProximity δ) {k : ℕ} (E : Set X) (C : Fin k → Set X) (h : δ E (⋃ i, C i)) :
    ∃ i, δ E (C i) := by
  induction k with
  | zero =>
    have h0 : (⋃ i : Fin 0, C i) = ∅ := by simp
    rw [h0] at h
    exact absurd (hδ.symm _ _ h) (hδ.empty_remote_left E)
  | succ k ih =>
    have hsplit : (⋃ i, C i) = C 0 ∪ ⋃ i : Fin k, C i.succ := by
      ext x
      simp [Fin.exists_fin_succ]
    rw [hsplit] at h
    rcases (hδ.union_right E _ _).1 h with h1 | h1
    · exact ⟨0, h1⟩
    · obtain ⟨i, hi⟩ := ih (fun i => C i.succ) h1
      exact ⟨i.succ, hi⟩

/-- Engelking 8.4.D.SI4-general. For a proximity `δ` on `X`, strong containment is preserved by
finite unions: if `A i` is strongly contained in `B i` for each of the finitely many indices `i`,
then `⋃ i, A i` is strongly contained in `⋃ i, B i`. -/
theorem stronglyContained_iUnion_of_stronglyContained {X : Type u} {δ : Set X → Set X → Prop}
    (hδ : IsProximity δ) {k : ℕ} {A B : Fin k → Set X}
    (h : ∀ i, StronglyContained δ (A i) (B i)) :
    StronglyContained δ (⋃ i, A i) (⋃ i, B i) := by
  intro hE
  -- `hE : (⋃ A) δ (⋃ B)ᶜ`; the complement of `⋃ B` lies in every `(B i)ᶜ`.
  have hsymm := hδ.symm _ _ hE
  obtain ⟨i, hi⟩ := prox_exists_of_close_iUnion hδ _ A hsymm
  have hsub : (⋃ j, B j)ᶜ ⊆ (B i)ᶜ := Set.compl_subset_compl.2 (Set.subset_iUnion B i)
  exact h i (hδ.mono_right (hδ.symm _ _ hi) hsub)

/-- Engelking 8.4.D.SI4-general. For a proximity `δ` on `X`, strong containment is preserved by
finite intersections: if `A i` is strongly contained in `B i` for each of the finitely many indices `i`,
then `⋂ i, A i` is strongly contained in `⋂ i, B i`. -/
theorem stronglyContained_iInter_of_stronglyContained {X : Type u} {δ : Set X → Set X → Prop}
    (hδ : IsProximity δ) {k : ℕ} {A B : Fin k → Set X}
    (h : ∀ i, StronglyContained δ (A i) (B i)) :
    StronglyContained δ (⋂ i, A i) (⋂ i, B i) := by
  intro hE
  -- `(⋂ B)ᶜ` is the union of the `(B i)ᶜ`, so closeness splits over one index.
  rw [Set.compl_iInter] at hE
  obtain ⟨i, hi⟩ := prox_exists_of_close_iUnion hδ _ (fun j => (B j)ᶜ) hE
  exact h i (hδ.mono_left hi (Set.iInter_subset A i))

end Engelking

end I8_4_D_SI4_general

section I8_4_D_SI6

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.4.D.SI6. For a proximity `δ` on `X`, the empty set is strongly contained in itself. -/
theorem stronglyContained_empty_empty {X : Type u} {δ : Set X → Set X → Prop}
    (hδ : IsProximity δ) :
    StronglyContained δ (∅ : Set X) ∅ := by
  -- Unfolding, we need `¬ δ ∅ ∅ᶜ`, and `∅ᶜ = X`, which is exactly (P4).
  unfold StronglyContained
  rw [Set.compl_empty]
  exact hδ.empty_remote

end Engelking

end I8_4_D_SI6

section I8_4_D_SI7

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.4.D.SI7. Let `δ` be a proximity on a topological space `X` that induces its topology. For every
point `x` of `X` and every neighbourhood `A` of `x`, the singleton `{x}` is strongly contained in `A`. -/
theorem stronglyContained_singleton_of_isNbhd {X : Type u} [TopologicalSpace X] {δ : Set X → Set X → Prop}
    (hδ : IsProximityOnSpace X δ) (x : X) (A : Set X) (hA : IsNbhd x A) :
    StronglyContained δ {x} A := by
  obtain ⟨hδ', hind⟩ := hδ
  -- The neighbourhood `A` is open in the topology of `X`, hence open for the topology induced by `δ`.
  exact StronglyContained.singleton_of_isOpen hδ' ((hind A).2 hA.1) hA.2

end Engelking

end I8_4_D_SI7

section I8_4_D_eq9

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.4.D.eq9. For a proximity `δ` on a set `X`, two subsets are close exactly when their closures
(for the closure operator (4), `proxClosure δ`) are close. -/
theorem IsProximity.proxClosure_close_iff {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ)
    (A B : Set X) :
    δ A B ↔ δ (proxClosure δ A) (proxClosure δ B) := by
  constructor
  · -- If `A δ B`, enlarge to the closures using `A ⊆ Ā`, `B ⊆ B̄` and property (1).
    intro h
    exact hδ.mono_right (hδ.mono_left h (subset_proxClosure hδ A)) (subset_proxClosure hδ B)
  · -- If `A` and `B` are remote, then their closures are remote (Lemma 8.4.1 applied twice, with (P1)).
    intro h
    by_contra hAB
    have h1 : ¬ δ B (proxClosure δ A) :=
      remote_proxClosure_of_remote hδ A B (fun h' => hAB (hδ.symm _ _ h'))
    have h2 : ¬ δ (proxClosure δ A) B := fun h' => h1 (hδ.symm _ _ h')
    exact remote_proxClosure_of_remote hδ B (proxClosure δ A) h2 h

end Engelking

end I8_4_D_eq9

section I8_4_D_prop1

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.4.D.prop1 (1). Under the proximity axioms, closeness is preserved when the second set is
enlarged: if `A` is close to `B` and `B ⊆ C`, then `A` is close to `C`. -/
theorem IsProximity.of_close_of_subset_right {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ)
    {A B C : Set X} (h : δ A B) (hBC : B ⊆ C) :
    δ A C := by
  -- Since `B ⊆ C`, we have `B ∪ C = C`; then (P2) turns `A δ B` into `A δ (B ∪ C)`, i.e. `A δ C`.
  have hBC' : B ∪ C = C := Set.union_eq_right.2 hBC
  have h2 : δ A (B ∪ C) := (hδ.union_right A B C).2 (Or.inl h)
  rwa [hBC'] at h2

end Engelking

end I8_4_D_prop1

section I8_4_D_prop2

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.4.D.prop2 (2). For a proximity `δ` on `X`, if sets `A` and `B` have a common point, then
`A` is close to `B`. -/
theorem isProximity_close_of_inter_nonempty {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ)
    {A B : Set X} (h : (A ∩ B).Nonempty) :
    δ A B := by
  -- Pick a common point `x`; then `{x} δ {x}` by (P3), and monotonicity (1) carries
  -- closeness up to `A` and `B`, while symmetry (P1) gives `A δ {x}`.
  obtain ⟨x, hxA, hxB⟩ := h
  have h1 : δ {x} {x} := (hδ.singleton x x).2 rfl
  have h2 : δ {x} A := IsProximity.of_close_of_subset_right hδ h1 (Set.singleton_subset_iff.2 hxA)
  have h3 : δ A {x} := hδ.symm _ _ h2
  exact IsProximity.of_close_of_subset_right hδ h3 (Set.singleton_subset_iff.2 hxB)

end Engelking

end I8_4_D_prop2

section I8_4_D_prop3

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.4.D.prop3. For a proximity `δ` on `X`, the empty set is remote from every subset `A` of `X`. -/
theorem not_prox_empty_of_isProximity {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ) :
    ∀ A : Set X, ¬ δ ∅ A := by
  -- If `∅ δ A`, monotonicity (1) gives `∅ δ X`, contradicting (P4); this is the glossary lemma.
  intro A
  exact hδ.empty_remote_left A

end Engelking

end I8_4_D_prop3

section I8_4_D_proximal_iso_homeomorphism

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.4.D.proximal-iso-homeomorphism. Let `δ` and `δ'` be proximities on `X` and `Y`, inducing the
topologies `proxTopology hδ` and `proxTopology hδ'`. A proximal isomorphism `f : X → Y` is a homeomorphism
between these two induced topological spaces. -/
theorem isHomeomorphism_of_isProximalIsomorphism {X Y : Type u}
    {δ : Set X → Set X → Prop} {δ' : Set Y → Set Y → Prop}
    (hδ : IsProximity δ) (hδ' : IsProximity δ')
    {f : X → Y} (hf : IsProximalIsomorphism δ δ' f) :
    @IsHomeomorphism X Y (proxTopology hδ) (proxTopology hδ') f := by
  obtain ⟨hbij, hpc, hinv⟩ := hf
  -- The inverse of a bijection, viewed as an equivalence.
  let e : X ≃ Y := Equiv.ofBijective f hbij
  let g : Y → X := e.symm
  -- The inverse is proximally continuous, because its images are the preimages under `f`.
  have hgpc : IsProximallyContinuous δ' δ g := by
    intro A' B' h
    have himg : ∀ C : Set Y, g '' C = f ⁻¹' C := fun C =>
      congrFun (Set.image_eq_preimage_of_inverse (f := g) (g := f) (fun y => e.apply_symm_apply y)
        (fun x => e.symm_apply_apply x)) C
    rw [himg, himg]
    exact hinv A' B' h
  refine ⟨?_, hbij, g, fun x => e.symm_apply_apply x, ?_⟩
  · exact IsProximallyContinuous.continuous hδ hδ' hpc
  · exact IsProximallyContinuous.continuous hδ' hδ hgpc

end Engelking

end I8_4_D_proximal_iso_homeomorphism

section I8_4_D_proximally_continuous_composition

open Set Topology
namespace Engelking

universe u

-- The proof only pushes images through `f` and `g`, so the proximity axioms are not used.
set_option linter.unusedVariables false in
/-- Engelking 8.4.D.proximally-continuous-composition. Let `δ`, `δ'`, `δ''` be proximities on `X`, `Y`, `Z`.
If `f : X → Y` is proximally continuous from `δ` to `δ'` and `g : Y → Z` is proximally continuous from `δ'`
to `δ''`, then the composite `g ∘ f` is proximally continuous from `δ` to `δ''`. -/
theorem isProximallyContinuous_comp_of_isProximallyContinuous {X Y Z : Type u}
    {δ : Set X → Set X → Prop} {δ' : Set Y → Set Y → Prop} {δ'' : Set Z → Set Z → Prop}
    (hδ : IsProximity δ) (hδ' : IsProximity δ') (hδ'' : IsProximity δ'')
    {f : X → Y} {g : Y → Z}
    (hf : IsProximallyContinuous δ δ' f) (hg : IsProximallyContinuous δ' δ'' g) :
    IsProximallyContinuous δ δ'' (g ∘ f) := by
  -- Push `A δ B` forward through `f`, then through `g`; the images of `A` and `B` under `g ∘ f`
  -- are the images under `g` of the images under `f`.
  intro A B h
  have h' := hg _ _ (hf A B h)
  rwa [Set.image_comp, Set.image_comp]

end Engelking

end I8_4_D_proximally_continuous_composition

section I8_4_D_proximally_continuous_continuous

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.4.D.proximally-continuous-continuous. A proximally continuous map between proximity spaces is
continuous when each space carries the topology induced by its proximity. -/
theorem isProximallyContinuous_continuous_induced {X Y : Type u}
    {δ : Set X → Set X → Prop} {δ' : Set Y → Set Y → Prop} {f : X → Y}
    (hδ : IsProximity δ) (hδ' : IsProximity δ') (hf : IsProximallyContinuous δ δ' f) :
    @Continuous X Y (proxTopology hδ) (proxTopology hδ') f :=
  IsProximallyContinuous.continuous hδ hδ' hf

end Engelking

end I8_4_D_proximally_continuous_continuous

section I8_4_D_regular

open Set Topology
namespace Engelking

universe u

/-- Closure is idempotent for the closure operator (4) of a proximity: if `y` is close to the closure
of `A`, then `y` is already close to `A`. Otherwise (P5) splits `{y}` and `A` into `C`, `D` covering `X`;
points of the closure of `A` avoid `D`, so they lie in `C`, which contradicts `{y}` being remote from `C`. -/
private lemma proxClosure_idem_regular {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ)
    (A : Set X) : proxClosure δ (proxClosure δ A) = proxClosure δ A := by
  refine Set.Subset.antisymm ?_ (subset_proxClosure hδ _)
  intro y hy
  have hy' : δ {y} (proxClosure δ A) := hy
  by_contra hyA
  have hyA' : ¬ δ {y} A := hyA
  obtain ⟨C, D, hC, hD, hCD⟩ := hδ.remote_split {y} A hyA'
  apply hC
  refine hδ.mono_right hy' ?_
  intro z hz
  have hz' : δ {z} A := hz
  by_contra hzC
  have hzD : z ∈ D := by
    have hmem : z ∈ C ∪ D := by rw [hCD]; exact mem_univ z
    rcases hmem with h | h
    · exact absurd h hzC
    · exact h
  apply hD
  exact hδ.mono_right (hδ.symm _ _ hz') (singleton_subset_iff.2 hzD)

/-- In a proximity every point is close to the whole space: `{y} δ {y}` by (P3), and `{y} ∪ {y}ᶜ = X`
together with (P2). -/
private lemma delta_singleton_univ_regular {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ)
    (y : X) : δ {y} univ := by
  have h0 : δ {y} ({y} ∪ {y}ᶜ) :=
    (hδ.union_right _ _ _).2 (Or.inl ((hδ.singleton y y).2 rfl))
  rwa [Set.union_compl_self] at h0

/-- The complement of the closure of any set is open in the topology induced by a proximity. -/
private lemma isOpen_compl_proxClosure_regular {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ)
    (A : Set X) : @IsOpen X (proxTopology hδ) (proxClosure δ A)ᶜ :=
  (isOpen_proxTopology_iff hδ).2 (by rw [compl_compl, proxClosure_idem_regular hδ])

/-- Engelking 8.4.D.regular. The topology induced by a proximity `δ` on a set `X` makes `X` a regular
space (in the book's sense, which includes `T₁`). -/
theorem isRegularSpace_proxTopology {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ) :
    @IsRegularSpace X (proxTopology hδ) := by
  unfold IsRegularSpace
  refine ⟨proxTopology_t1 hδ, fun x F hF hx => ?_⟩
  rw [isClosed_proxTopology_iff hδ] at hF
  have hxF : ¬ δ {x} F := by
    intro h
    apply hx
    have h2 : x ∈ proxClosure δ F := h
    rwa [hF] at h2
  obtain ⟨C, D, hC, hD, hCD⟩ := hδ.remote_split {x} F hxF
  refine ⟨(proxClosure δ C)ᶜ, (proxClosure δ D)ᶜ, isOpen_compl_proxClosure_regular hδ C,
    isOpen_compl_proxClosure_regular hδ D, ?_, ?_, ?_⟩
  · show x ∉ proxClosure δ C
    exact hC
  · intro y hy hyD
    have hyD' : δ {y} D := hyD
    exact hD (hδ.mono_left hyD' (singleton_subset_iff.2 hy))
  · rw [Set.eq_empty_iff_forall_notMem]
    rintro y ⟨h1, h2⟩
    have hyCD : δ {y} (C ∪ D) := by
      rw [hCD]
      exact delta_singleton_univ_regular hδ y
    rcases (hδ.union_right {y} C D).1 hyCD with h | h
    · exact h1 h
    · exact h2 h

end Engelking

end I8_4_D_regular

section I8_4_D_topological_invariant_proximal

open Set Topology
namespace Engelking

universe u

/-- A proximal isomorphism whose inverse is given by `g` is a homeomorphism between the induced topologies.
Here we only need that the inverse `g` is continuous: `g⁻¹' G` is open when `G` is open, which follows from
the proximal continuity of `f⁻¹`. -/
private theorem proxInv_continuous {X Y : Type u}
    {δ : Set X → Set X → Prop} {δ' : Set Y → Set Y → Prop}
    (hδ : IsProximity δ) (hδ' : IsProximity δ') {f : X → Y}
    (hf : IsProximalIsomorphism δ δ' f) (g : Y → X)
    (hgf : ∀ x, g (f x) = x) (hfg : ∀ y, f (g y) = y) :
    @Continuous Y X (proxTopology hδ') (proxTopology hδ) g := by
  rw [@continuous_def Y X (proxTopology hδ') (proxTopology hδ)]
  intro G hG
  have hG' : proxClosure δ Gᶜ = Gᶜ := hG
  show proxClosure δ' (g ⁻¹' G)ᶜ = (g ⁻¹' G)ᶜ
  have hS : proxClosure δ' (g ⁻¹' G)ᶜ ⊆ (g ⁻¹' G)ᶜ := by
    intro y hy
    have hy' : δ' {y} (g ⁻¹' G)ᶜ := hy
    have h1 := hf.2.2 {y} _ hy'
    have e1 : f ⁻¹' {y} = {g y} := by
      ext x
      simp only [mem_preimage, mem_singleton_iff]
      constructor
      · intro h
        rw [← h, hgf]
      · intro h
        rw [h, hfg]
    have e2 : f ⁻¹' (g ⁻¹' G)ᶜ = Gᶜ := by
      ext x
      simp only [mem_preimage, mem_compl_iff, hgf]
    rw [e1, e2] at h1
    have h2 : g y ∈ proxClosure δ Gᶜ := h1
    rw [hG'] at h2
    exact h2
  exact Set.Subset.antisymm hS (subset_proxClosure hδ' _)

/-- Engelking 8.4.D.topological-invariant-proximal. A property of topological spaces that is invariant under
homeomorphisms gives a property of proximity spaces, namely the property of the topology induced by the
proximity, and this property is invariant under proximal isomorphisms. -/
theorem proxTopology_invariant_of_proximalIsomorphism {X Y : Type u}
    (P : (Z : Type u) → TopologicalSpace Z → Prop)
    (hP : ∀ (A B : Type u) (tA : TopologicalSpace A) (tB : TopologicalSpace B),
      Nonempty (@Homeomorph A B tA tB) → (P A tA ↔ P B tB))
    {δ : Set X → Set X → Prop} {δ' : Set Y → Set Y → Prop} {f : X → Y}
    (hδ : IsProximity δ) (hδ' : IsProximity δ') (hf : IsProximalIsomorphism δ δ' f) :
    P X (proxTopology hδ) ↔ P Y (proxTopology hδ') := by
  let e : X ≃ Y := Equiv.ofBijective f hf.1
  have h : @Homeomorph X Y (proxTopology hδ) (proxTopology hδ') :=
    @Homeomorph.mk X Y (proxTopology hδ) (proxTopology hδ') e
      (IsProximallyContinuous.continuous hδ hδ' hf.2.1)
      (proxInv_continuous hδ hδ' hf e.symm
        (fun x => e.symm_apply_apply x) (fun y => e.apply_symm_apply y))
  exact hP X Y (proxTopology hδ) (proxTopology hδ') ⟨h⟩

end Engelking

end I8_4_D_topological_invariant_proximal

section I8_4_D_totally_bounded_induced

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.4.D.totally-bounded-induced (the first claim). If a proximity `δ` is the proximity induced by a
totally bounded uniformity `𝒰`, then the uniformity induced by `δ` is `𝒰` itself. The book cites Exercise 8.4.D
for this fact, so it is stated as a `Cited` proposition. -/
def Cited.proximityUniformity_eq_of_totallyBounded {X : Type u} (U : Set (Set (X × X))) : Prop :=
  IsUniformity U → IsTotallyBoundedUniform U →
    ∀ δ : Set X → Set X → Prop, δ = proxOfUniformity U → proximityUniformity δ = U

/-- Engelking 8.4.D.totally-bounded-induced (the second claim). On a set `X`, the passage from a proximity to its
induced uniformity and the passage from a totally bounded uniformity to its induced proximity are mutually inverse,
so they give a one-to-one correspondence between proximities and totally bounded uniformities. The book derives this
from the first claim, so it is stated as a `Cited` proposition. -/
def Cited.proximity_totallyBounded_correspondence (X : Type u) : Prop :=
  (∀ δ : Set X → Set X → Prop, IsProximity δ →
      IsUniformity (proximityUniformity δ) ∧ IsTotallyBoundedUniform (proximityUniformity δ) ∧
        proxOfUniformity (proximityUniformity δ) = δ) ∧
  (∀ U : Set (Set (X × X)), IsUniformity U → IsTotallyBoundedUniform U →
      IsProximity (proxOfUniformity U) ∧ proximityUniformity (proxOfUniformity U) = U)

end Engelking

end I8_4_D_totally_bounded_induced

section I8_4_D_uniform_proximal

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.4.D.uniform-proximal. A map that is uniformly continuous with respect to two uniformities is
proximally continuous with respect to the proximities induced by those uniformities. -/
theorem isProximallyContinuous_proxOfUniformity_of_isUniformlyContinuous
    {X Y : Type u} {U : Set (Set (X × X))} {V : Set (Set (Y × Y))}
    (hU : IsUniformity U) (hV : IsUniformity V) {f : X → Y}
    (hf : IsUniformlyContinuous U V f) :
    IsProximallyContinuous (proxOfUniformity U) (proxOfUniformity V) f := by
  -- Take `A δ_U B` and an entourage `W ∈ 𝒱`. Uniform continuity gives `W' ∈ 𝒰` pulled back to `W`;
  -- closeness of `A` and `B` witnesses a pair in `W'` with one point in `A` and one in `B`, and its image
  -- is a pair in `W` with one point in `f '' A` and one in `f '' B`.
  -- The uniformity axioms are not needed for this argument; touch them so the linter is satisfied.
  have _ := hU
  have _ := hV
  intro A B hAB W hW
  obtain ⟨W', hW', hWW'⟩ := hf W hW
  obtain ⟨⟨a, b⟩, hp⟩ := hAB W' hW'
  have hab : (a, b) ∈ W' := hp.1
  have hmem : (a, b) ∈ A ×ˢ B := hp.2
  exact ⟨(f a, f b), hWW' a b hab, Set.mk_mem_prod ⟨a, hmem.1, rfl⟩ ⟨b, hmem.2, rfl⟩⟩

end Engelking

end I8_4_D_uniform_proximal

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MillerNyikosBlowUpSpaces
public import TopologyByExample.Spaces.SwingleProfiles
import Mathlib.Tactic.TypeStar

/-!
# Main-property closures for the Swingle expansions and Miller–Nyikos blow-ups

This file establishes general transfer and obstruction theorems for `MillerConeBlowUp` and
`DenseFilterExpansion.Data.Space`, and applies them to close main-property cells for the six
spaces in `TopologyByExample.Spaces.SwingleProfiles` and the eight spaces in
`TopologyByExample.Spaces.MillerNyikosBlowUpSpaces`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.SwingleMillerMainClosures

open OrdinalCombinatorics

/-! ### Part 1: General topological helpers -/

private theorem interior_closure_interior_closure {X : Type*} [TopologicalSpace X] (s : Set X) :
    interior (closure (interior (closure s))) = interior (closure s) :=
  Subset.antisymm
    (interior_mono (closure_minimal interior_subset isClosed_closure))
    (interior_maximal subset_closure isOpen_interior)

private theorem dense_inter_dense_open {X : Type*} [TopologicalSpace X] {s t : Set X}
    (hs : Dense s) (ht : Dense t) (hto : IsOpen t) : Dense (s ∩ t) := by
  rw [dense_iff_inter_open]
  intro U hUo hUne
  obtain ⟨x, hx, hxU⟩ := hs.exists_mem_open (hUo.inter hto) (ht.inter_open_nonempty U hUo hUne)
  exact ⟨x, hxU.1, hx, hxU.2⟩

/-- `UniformCone X` is first countable whenever `X` is first countable. -/
theorem firstCountableTopology_uniformCone {X : Type*} [TopologicalSpace X]
    [FirstCountableTopology X] : FirstCountableTopology (UniformCone X) where
  nhds_generated_countable z := by
    cases z with
    | none =>
      have hbasis : (𝓝 (UniformCone.apex : UniformCone X)).HasBasis (fun _ : ℕ ↦ True)
          (fun n : ℕ ↦ UniformCone.height ⁻¹' Iio (1 / ((n : ℝ) + 1))) := by
        refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨n, _, hn⟩ ↦ ?_⟩⟩
        · obtain ⟨ε, hε, hstrip⟩ := UniformCone.exists_strip_subset hs
          obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
          refine ⟨n, trivial, fun w hw ↦ hstrip (lt_trans hw hn)⟩
        · have ho : IsOpen (UniformCone.height ⁻¹' Iio (1 / ((n : ℝ) + 1)) : Set (UniformCone X)) :=
            isOpen_Iio.preimage UniformCone.continuous_height
          have ha : (UniformCone.apex : UniformCone X) ∈
              UniformCone.height ⁻¹' Iio (1 / ((n : ℝ) + 1)) := by
            change UniformCone.height (UniformCone.apex : UniformCone X) < _
            rw [UniformCone.height_apex]
            positivity
          exact Filter.mem_of_superset (ho.mem_nhds ha) hn
      exact hbasis.isCountablyGenerated
    | some p =>
      change (𝓝 (UniformCone.of p)).IsCountablyGenerated
      rw [← UniformCone.isOpenEmbedding_of.map_nhds_eq p]
      exact inferInstance

/-- `DoubleJones.Raw Y` is first countable whenever `Y` is first countable. -/
theorem firstCountableTopology_doubleJones_raw {Y : Type*} [TopologicalSpace Y]
    [FirstCountableTopology Y] : FirstCountableTopology (DoubleJones.Raw Y) where
  nhds_generated_countable x := by
    cases x with
    | neg =>
      have hbasis : (𝓝 (DoubleJones.Raw.neg : DoubleJones.Raw Y)).HasBasis (fun _ : ℤ ↦ True)
          (fun N : ℤ ↦ DoubleJones.Raw.lower N) := by
        refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨N, _, hN⟩ ↦
          Filter.mem_of_superset ((DoubleJones.Raw.isClopen_lower N).2.mem_nhds trivial) hN⟩⟩
        obtain ⟨U, hUs, hUo, hneg⟩ := mem_nhds_iff.mp hs
        obtain ⟨N, hN⟩ := (DoubleJones.Raw.isOpen_iff.mp hUo).2.1 hneg
        refine ⟨N, trivial, fun w hw ↦ hUs ?_⟩
        cases w with
        | neg => exact hneg
        | pos => exact False.elim hw
        | layer n y => exact hN n hw y
      exact hbasis.isCountablyGenerated
    | pos =>
      have hbasis : (𝓝 (DoubleJones.Raw.pos : DoubleJones.Raw Y)).HasBasis (fun _ : ℤ ↦ True)
          (fun N : ℤ ↦ DoubleJones.Raw.upper N) := by
        refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨N, _, hN⟩ ↦
          Filter.mem_of_superset ((DoubleJones.Raw.isClopen_upper N).2.mem_nhds trivial) hN⟩⟩
        obtain ⟨U, hUs, hUo, hpos⟩ := mem_nhds_iff.mp hs
        obtain ⟨N, hN⟩ := (DoubleJones.Raw.isOpen_iff.mp hUo).2.2 hpos
        refine ⟨N, trivial, fun w hw ↦ hUs ?_⟩
        cases w with
        | neg => exact False.elim hw
        | pos => exact hpos
        | layer n y => exact hN n hw y
      exact hbasis.isCountablyGenerated
    | layer n y =>
      have hinj : Function.Injective (DoubleJones.Raw.layer (Y := Y) n) := fun _ _ h ↦ by
        cases h; rfl
      have hopen : IsOpenEmbedding (DoubleJones.Raw.layer (Y := Y) n) :=
        IsOpenEmbedding.of_continuous_injective_isOpenMap
          (DoubleJones.Raw.continuous_layer n) hinj (DoubleJones.Raw.isOpenMap_layer n)
      rw [← hopen.map_nhds_eq y]
      exact inferInstance

/-- `DoubleJones.Space d` is first countable whenever `Y` is first countable. -/
theorem firstCountableTopology_doubleJones {Y : Type*} [TopologicalSpace Y]
    [FirstCountableTopology Y] (d : DoubleJones.Data Y) :
    FirstCountableTopology (DoubleJones.Space d) where
  nhds_generated_countable x := by
    let _ : FirstCountableTopology (DoubleJones.Raw Y) := firstCountableTopology_doubleJones_raw
    let F : Set (DoubleJones.Raw Y) := d.quotient ⁻¹' {x}
    have hFfin : F.Finite := d.finite_fibre x
    have hbas : ∀ z : DoubleJones.Raw Y, ∃ U : ℕ → Set (DoubleJones.Raw Y),
        (∀ n, IsOpen (U n)) ∧ (𝓝 z).HasAntitoneBasis U := fun z ↦ by
      obtain ⟨U, hU⟩ := exists_antitone_basis (𝓝 z)
      refine ⟨fun n ↦ interior (U n), fun _ ↦ isOpen_interior, ?_⟩
      refine ⟨⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨n, _, hn⟩ ↦
        Filter.mem_of_superset (interior_mem_nhds.mpr (hU.mem n)) hn⟩⟩,
        fun _ _ h ↦ interior_mono (hU.antitone h)⟩
      obtain ⟨n, hn⟩ := hU.mem_iff.mp hs
      exact ⟨n, trivial, interior_subset.trans hn⟩
    choose U hUo hUb using hbas
    let V : ℕ → Set (DoubleJones.Raw Y) := fun n ↦ ⋃ z ∈ F, U z n
    have hVo : ∀ n, IsOpen (V n) := fun n ↦ isOpen_biUnion fun z _ ↦ hUo z n
    let K : ℕ → Set (DoubleJones.Space d) := fun n ↦ kernImage d.quotient (V n)
    have hbasis : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) K := by
      refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨n, _, hn⟩ ↦ ?_⟩⟩
      · obtain ⟨W, hWs, hWo, hxW⟩ := mem_nhds_iff.mp hs
        have hpre : ∀ z ∈ F, d.quotient ⁻¹' W ∈ 𝓝 z := fun z hz ↦
          (hWo.preimage d.isQuotientMap.continuous).mem_nhds (by simpa [F] using hz ▸ hxW)
        have hex : ∀ z : F, ∃ m : ℕ, U z.val m ⊆ d.quotient ⁻¹' W := fun z ↦
          (hUb z.val).mem_iff.mp (hpre z.val z.property)
        choose m hm using hex
        let _ : Fintype F := hFfin.fintype
        let M : ℕ := (Finset.univ : Finset F).sup m
        refine ⟨M, trivial, fun y hy ↦ hWs ?_⟩
        obtain ⟨z, rfl⟩ := d.surjective_quotient y
        have hzV : z ∈ V M := hy rfl
        obtain ⟨w, hwF, hzw⟩ := mem_iUnion₂.mp hzV
        have hle : m ⟨w, hwF⟩ ≤ M := Finset.le_sup (Finset.mem_univ (⟨w, hwF⟩ : F))
        exact hm ⟨w, hwF⟩ ((hUb w).antitone hle hzw)
      · have hKo : IsOpen (K n) := isClosedMap_iff_kernImage.mp d.isClosedMap (hVo n)
        have hxK : x ∈ K n := fun z hz ↦
          mem_iUnion₂.mpr ⟨z, hz, mem_of_mem_nhds ((hUb z).mem n)⟩
        exact Filter.mem_of_superset (hKo.mem_nhds hxK) hn
    exact hbasis.isCountablyGenerated

/-- `RationalKSpace` is first countable. -/
theorem firstCountableTopology_rationalKSpace : FirstCountableTopology RationalKSpace where
  nhds_generated_countable x := by
    by_cases hx0 : x.val = 0
    · have hxeq : x = ⟨0⟩ := RationalKSpace.ext hx0
      subst hxeq
      let B : ℕ → Set RationalKSpace :=
        fun n ↦ {y | |(y.val : ℝ)| < 1 / ((n : ℝ) + 1) ∧ y.val ∉ RationalKSpace.KSet}
      have hBo : ∀ n, IsOpen (B n) := fun n ↦ by
        refine ⟨fun y hy hy0 ↦ ?_,
          fun _ ↦ ⟨1 / ((n : ℝ) + 1), by positivity, fun z hz hzK ↦ ⟨hz, hzK⟩⟩⟩
        have hopenK : IsOpen (RationalKSpace.val ⁻¹' RationalKSpace.KSet)ᶜ :=
          RationalKSpace.isClosed_KSet.isOpen_compl
        obtain ⟨δ₁, hδ₁, hK⟩ := hopenK.1 y hy.2 hy0
        let δ₂ := 1 / ((n : ℝ) + 1) - |(y.val : ℝ)|
        have hδ₂ : 0 < δ₂ := sub_pos.mpr hy.1
        refine ⟨min δ₁ δ₂, lt_min hδ₁ hδ₂, fun z hz ↦ ⟨?_, hK z (hz.trans_le (min_le_left _ _))⟩⟩
        have hlt : |(z : ℝ) - (y.val : ℝ)| < δ₂ := hz.trans_le (min_le_right _ _)
        have htri : |(z : ℝ)| ≤ |(z : ℝ) - (y.val : ℝ)| + |(y.val : ℝ)| := by
          simpa only [sub_add_cancel] using abs_add_le ((z : ℝ) - (y.val : ℝ)) (y.val : ℝ)
        dsimp only [δ₂] at hlt
        linarith
      have hbasis : (𝓝 (⟨0⟩ : RationalKSpace)).HasBasis (fun _ : ℕ ↦ True) B := by
        refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨n, _, hn⟩ ↦
          Filter.mem_of_superset
            ((hBo n).mem_nhds ⟨by simp only [Rat.cast_zero, abs_zero]; positivity,
              RationalKSpace.zero_notMem_KSet⟩) hn⟩⟩
        obtain ⟨U, hUs, hUo, h0U⟩ := mem_nhds_iff.mp hs
        obtain ⟨ε, hε, hUε⟩ := hUo.2 h0U
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
        exact ⟨n, trivial, fun y hy ↦ hUs (hUε y.val (hy.1.trans hn) hy.2)⟩
      exact hbasis.isCountablyGenerated
    · let B : ℕ → Set RationalKSpace :=
        fun n ↦ {y | |(y.val : ℝ) - (x.val : ℝ)| < min (1 / ((n : ℝ) + 1)) |(x.val : ℝ)|}
      have hBo : ∀ n, IsOpen (B n) := fun n ↦ by
        refine ⟨fun y hy _ ↦ ?_, fun h0 ↦ ?_⟩
        · let δ := min (1 / ((n : ℝ) + 1)) |(x.val : ℝ)| - |(y.val : ℝ) - (x.val : ℝ)|
          have hδ : 0 < δ := sub_pos.mpr hy
          refine ⟨δ, hδ, fun z hz ↦ ?_⟩
          have htri : |(z : ℝ) - (x.val : ℝ)| ≤
              |(z : ℝ) - (y.val : ℝ)| + |(y.val : ℝ) - (x.val : ℝ)| := by
            have heq : (z : ℝ) - (x.val : ℝ) =
                ((z : ℝ) - (y.val : ℝ)) + ((y.val : ℝ) - (x.val : ℝ)) := by ring
            rw [heq]
            exact abs_add_le _ _
          dsimp only [δ] at hz
          change |(z : ℝ) - (x.val : ℝ)| < min (1 / ((n : ℝ) + 1)) |(x.val : ℝ)|
          linarith
        · exfalso
          have h0' : |((0 : ℚ) : ℝ) - (x.val : ℝ)| <
              min (1 / ((n : ℝ) + 1)) |(x.val : ℝ)| := h0
          simp only [Rat.cast_zero, zero_sub, abs_neg] at h0'
          exact not_lt_of_ge (min_le_right _ _) h0'
      have hbasis : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) B := by
        refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨n, _, hn⟩ ↦ ?_⟩⟩
        · obtain ⟨U, hUs, hUo, hxU⟩ := mem_nhds_iff.mp hs
          obtain ⟨ε, hε, hUε⟩ := hUo.1 x hxU hx0
          obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
          exact ⟨n, trivial,
            fun y hy ↦ hUs (hUε y.val ((hy.trans_le (min_le_left _ _)).trans hn))⟩
        · have hxB : x ∈ B n := by
            change |(x.val : ℝ) - (x.val : ℝ)| < min (1 / ((n : ℝ) + 1)) |(x.val : ℝ)|
            rw [sub_self, abs_zero]
            exact lt_min (by positivity) (abs_pos.mpr (by exact_mod_cast hx0))
          exact Filter.mem_of_superset ((hBo n).mem_nhds hxB) hn
      exact hbasis.isCountablyGenerated

/-- `CountablyTightSpace` is hereditary under inducing maps. -/
theorem not_countablyTightSpace_of_isInducing {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : IsInducing f) (h : ¬CountablyTightSpace X) :
    ¬CountablyTightSpace Y := by
  intro hct
  apply h
  refine ⟨fun A x hx ↦ ?_⟩
  have hfx : f x ∈ closure (f '' A) := by
    rw [hf.closure_eq_preimage_closure_image] at hx
    exact hx
  obtain ⟨C', hC'sub, hC'cnt, hfxC'⟩ := hct.out (f '' A) (f x) hfx
  classical
  have hmem : ∀ y : C', ∃ a ∈ A, f a = y.val := fun y ↦ hC'sub y.property
  choose g hgA hgf using hmem
  let C : Set X := range g
  refine ⟨C, ?_, ?_, ?_⟩
  · rintro _ ⟨y, rfl⟩; exact hgA y
  · have : Countable C' := hC'cnt.to_subtype
    exact countable_range g
  · rw [hf.closure_eq_preimage_closure_image]
    have himg : f '' C = C' := by
      ext z
      constructor
      · rintro ⟨_, ⟨y, rfl⟩, rfl⟩; rw [hgf y]; exact y.property
      · intro hz; exact ⟨g ⟨z, hz⟩, mem_range_self _, hgf ⟨z, hz⟩⟩
    rwa [himg]

/-- `CantorContinuumCube` (`ℝ → Bool`) is not countably tight. -/
theorem not_countablyTightSpace_cantorContinuumCube :
    ¬CountablyTightSpace CantorContinuumCube := by
  intro hct
  let z : CantorContinuumCube := fun _ ↦ false
  let A : Set CantorContinuumCube := {f | {r : ℝ | f r = false}.Finite}
  have hzcl : z ∈ closure A := by
    rw [mem_closure_iff]
    intro U hUo hzU
    obtain ⟨I, V, hV, hsub⟩ := isOpen_pi_iff.mp hUo z hzU
    classical
    let f : CantorContinuumCube := fun r ↦ decide (r ∉ I)
    refine ⟨f, hsub fun r hr ↦ ?_, ?_⟩
    · have hr' : r ∈ I := hr
      have : f r = z r := by simp only [decide_not, hr', decide_true, Bool.not_true, f, z]
      simpa only [this] using (hV r hr).2
    · change {r : ℝ | f r = false}.Finite
      have heq : {r : ℝ | f r = false} = (I : Set ℝ) := by ext r; simp only [decide_not,
          Bool.not_eq_eq_eq_not, Bool.not_false, decide_eq_true_eq, SetLike.setOfPred_mem_eq,
          SetLike.mem_coe, f]
      rw [heq]
      exact I.finite_toSet
  obtain ⟨C, hCA, hCcnt, hzC⟩ := hct.out A z hzcl
  have hunion : (⋃ f ∈ C, {r : ℝ | f r = false}).Countable :=
    hCcnt.biUnion fun f hf ↦ (hCA hf).countable
  have hnotuniv : (⋃ f ∈ C, {r : ℝ | f r = false}) ≠ univ := by
    intro heq
    exact Cardinal.not_countable_real (heq ▸ hunion)
  obtain ⟨r₀, hr₀⟩ : ∃ r₀ : ℝ, r₀ ∉ ⋃ f ∈ C, {r : ℝ | f r = false} := by
    by_contra! hall
    exact hnotuniv (eq_univ_of_forall hall)
  let U : Set CantorContinuumCube := (fun f : CantorContinuumCube ↦ f r₀) ⁻¹' {false}
  have hUo : IsOpen U := (isOpen_discrete ({false} : Set Bool)).preimage (continuous_apply r₀)
  obtain ⟨f, hfU, hfC⟩ := mem_closure_iff.mp hzC U hUo rfl
  exact hr₀ (mem_iUnion₂.mpr ⟨f, hfC, hfU⟩)

/-- `NaturalsContinuumPower` (`unitInterval → ℕ`) is not countably tight. -/
theorem not_countablyTightSpace_naturalsContinuumPower :
    ¬CountablyTightSpace NaturalsContinuumPower := by
  intro hct
  let z : NaturalsContinuumPower := fun _ ↦ 0
  let A : Set NaturalsContinuumPower := {f | {r : unitInterval | f r = 0}.Finite}
  have hzcl : z ∈ closure A := by
    rw [mem_closure_iff]
    intro U hUo hzU
    obtain ⟨I, V, hV, hsub⟩ := isOpen_pi_iff.mp hUo z hzU
    classical
    let f : NaturalsContinuumPower := fun r ↦ if r ∈ I then 0 else 1
    refine ⟨f, hsub fun r hr ↦ ?_, ?_⟩
    · have hr' : r ∈ I := hr
      have : f r = z r := by simp only [hr', ↓reduceIte, f, z]
      simpa only [this] using (hV r hr).2
    · change {r : unitInterval | f r = 0}.Finite
      have heq : {r : unitInterval | f r = 0} = (I : Set unitInterval) := by ext r; simp only [
          ite_eq_left_iff, one_ne_zero, imp_false, Decidable.not_not, SetLike.setOfPred_mem_eq,
          SetLike.mem_coe, f]
      rw [heq]
      exact I.finite_toSet
  obtain ⟨C, hCA, hCcnt, hzC⟩ := hct.out A z hzcl
  have hunion : (⋃ f ∈ C, {r : unitInterval | f r = 0}).Countable :=
    hCcnt.biUnion fun f hf ↦ (hCA hf).countable
  have hnotuniv : (⋃ f ∈ C, {r : unitInterval | f r = 0}) ≠ univ := by
    intro heq
    have hcnt : Countable unitInterval := countable_univ_iff.mp (heq ▸ hunion)
    have hle : #unitInterval ≤ ℵ₀ := Cardinal.mk_le_aleph0
    rw [Cardinal.mk_unitInterval] at hle
    exact Cardinal.aleph0_lt_continuum.not_ge hle
  obtain ⟨r₀, hr₀⟩ : ∃ r₀ : unitInterval, r₀ ∉ ⋃ f ∈ C, {r : unitInterval | f r = 0} := by
    by_contra! hall
    exact hnotuniv (eq_univ_of_forall hall)
  let U : Set NaturalsContinuumPower := (fun f : NaturalsContinuumPower ↦ f r₀) ⁻¹' {0}
  have hUo : IsOpen U := (isOpen_discrete ({0} : Set ℕ)).preimage (continuous_apply r₀)
  obtain ⟨f, hfU, hfC⟩ := mem_closure_iff.mp hzC U hUo rfl
  exact hr₀ (mem_iUnion₂.mpr ⟨f, hfC, hfU⟩)

/-- `SequentiallyDiscreteSpace` passes back along continuous injections. -/
theorem not_sequentiallyDiscreteSpace_of_continuous_injective {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : Continuous f) (hinj : Function.Injective f)
    (h : ¬SequentiallyDiscreteSpace X) : ¬SequentiallyDiscreteSpace Y := by
  intro hsd
  apply h
  refine ⟨fun u x hu ↦ ?_⟩
  have hfu : Tendsto (f ∘ u) atTop (𝓝 (f x)) := (hf.tendsto x).comp hu
  filter_upwards [hsd.eventually_eq_of_tendsto (f ∘ u) (f x) hfu] with n hn
  exact hinj hn

/-- `LindelofSpace` is closed-hereditary. -/
theorem not_lindelofSpace_of_isClosedEmbedding {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : IsClosedEmbedding f) (h : ¬LindelofSpace X) :
    ¬LindelofSpace Y := by
  intro _
  apply h
  have hL : IsLindelof (range f) := hf.isClosed_range.isLindelof
  have hL' : IsLindelof (univ : Set X) := by
    rw [hf.isInducing.isLindelof_iff]
    simpa only [image_univ] using hL
  exact ⟨hL'⟩

/-- `SemiregularSpace` is preserved by disjoint sums. -/
theorem semiregularSpace_sum {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [SemiregularSpace X] [SemiregularSpace Y] : SemiregularSpace (X ⊕ Y) := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ ?_) fun z U hzU hUo ↦ ?_⟩
  · rw [← hs]; exact isOpen_interior
  · cases z with
    | inl x =>
      obtain ⟨V, hVreg, hxV, hVU⟩ :=
        (SemiregularSpace.isTopologicalBasis (X := X)).exists_subset_of_mem_open hzU
          (hUo.preimage continuous_inl)
      have hVo : IsOpen V := by rw [← hVreg]; exact isOpen_interior
      refine ⟨Sum.inl '' V, ?_, mem_image_of_mem _ hxV, image_subset_iff.mpr hVU⟩
      change interior (closure (Sum.inl '' V)) = Sum.inl '' V
      rw [(IsClosedEmbedding.inl (X := X) (Y := Y)).closure_image_eq V]
      refine Subset.antisymm ?_
        (interior_maximal (image_mono subset_closure)
          ((IsOpenEmbedding.inl (X := X) (Y := Y)).isOpenMap V hVo))
      rintro w hw
      have hw' : w ∈ Sum.inl '' closure V := interior_subset hw
      obtain ⟨x', _, rfl⟩ := hw'
      have hx' : x' ∈ interior (closure V) := by
        refine mem_interior.mpr ⟨(Sum.inl : X → X ⊕ Y) ⁻¹'
          interior (closure ((Sum.inl : X → X ⊕ Y) '' V)), ?_,
          isOpen_interior.preimage continuous_inl, ?_⟩
        · intro a ha
          have ha' : (Sum.inl a : X ⊕ Y) ∈ Sum.inl '' closure V := by
            rw [← (IsClosedEmbedding.inl (X := X) (Y := Y)).closure_image_eq V]
            exact interior_subset ha
          obtain ⟨b, hb, hab⟩ := ha'
          exact Sum.inl.inj hab ▸ hb
        · simpa only [(IsClosedEmbedding.inl (X := X) (Y := Y)).closure_image_eq V,
            mem_preimage] using hw
      rw [hVreg] at hx'
      exact mem_image_of_mem _ hx'
    | inr y =>
      obtain ⟨V, hVreg, hyV, hVU⟩ :=
        (SemiregularSpace.isTopologicalBasis (X := Y)).exists_subset_of_mem_open hzU
          (hUo.preimage continuous_inr)
      have hVo : IsOpen V := by rw [← hVreg]; exact isOpen_interior
      refine ⟨Sum.inr '' V, ?_, mem_image_of_mem _ hyV, image_subset_iff.mpr hVU⟩
      change interior (closure (Sum.inr '' V)) = Sum.inr '' V
      rw [(IsClosedEmbedding.inr (X := X) (Y := Y)).closure_image_eq V]
      refine Subset.antisymm ?_
        (interior_maximal (image_mono subset_closure)
          ((IsOpenEmbedding.inr (X := X) (Y := Y)).isOpenMap V hVo))
      rintro w hw
      have hw' : w ∈ Sum.inr '' closure V := interior_subset hw
      obtain ⟨y', _, rfl⟩ := hw'
      have hy' : y' ∈ interior (closure V) := by
        refine mem_interior.mpr ⟨(Sum.inr : Y → X ⊕ Y) ⁻¹'
          interior (closure ((Sum.inr : Y → X ⊕ Y) '' V)), ?_,
          isOpen_interior.preimage continuous_inr, ?_⟩
        · intro a ha
          have ha' : (Sum.inr a : X ⊕ Y) ∈ Sum.inr '' closure V := by
            rw [← (IsClosedEmbedding.inr (X := X) (Y := Y)).closure_image_eq V]
            exact interior_subset ha
          obtain ⟨b, hb, hab⟩ := ha'
          exact Sum.inr.inj hab ▸ hb
        · simpa only [(IsClosedEmbedding.inr (X := X) (Y := Y)).closure_image_eq V,
            mem_preimage] using hw
      rw [hVreg] at hy'
      exact mem_image_of_mem _ hy'

/-- `NyikosDowker.Space hdiam` is not Lindelöf (being regular and not countably metacompact). -/
theorem not_lindelofSpace_nyikos (hdiam : Diamond) : ¬LindelofSpace (NyikosDowker.Space hdiam) := by
  intro _
  let _ : ParacompactSpace (NyikosDowker.Space hdiam) :=
    paracompactSpace_of_regularSpace_of_lindelofSpace
  exact NyikosDowker.physical_not_countablyMetacompactSpace _ _
    (inferInstance : CountablyMetacompactSpace (NyikosDowker.Space hdiam))

/-- `NaturalsContinuumPower` is not Lindelöf (being regular and not countably metacompact). -/
theorem not_lindelofSpace_naturalsContinuumPower : ¬LindelofSpace NaturalsContinuumPower := by
  intro _
  let _ : ParacompactSpace NaturalsContinuumPower :=
    paracompactSpace_of_regularSpace_of_lindelofSpace
  exact NaturalsPowerMetacompact.not_countablyMetacompactContinuum inferInstance

/-! ### Part 2: General theorems for `MillerConeBlowUp` -/

section MillerConeBlowUp

variable {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} {D : Type*} [TopologicalSpace D]
  [Nonempty D] [SeparableSpace D]

/-- `MillerConeBlowUp hCH D` is separable because the open graph of the punctured second-countable
Miller set is dense. -/
theorem millerConeBlowUp_separableSpace : SeparableSpace (MillerConeBlowUp hCH D) :=
  MillerConeBlowUp.denseRange_graph.separableSpace
    MillerConeBlowUp.isOpenEmbedding_graph.continuous

/-- `MillerConeBlowUp hCH D` is first countable whenever `D` is first countable. -/
theorem millerConeBlowUp_firstCountableTopology [FirstCountableTopology D] :
    FirstCountableTopology (MillerConeBlowUp hCH D) := by
  let _ : FirstCountableTopology (UniformCone D) := firstCountableTopology_uniformCone
  infer_instance

/-- `MillerConeBlowUp hCH D` is not sequentially discrete, because the punctured Miller set is
crowded and metrizable and embeds openly into it. -/
theorem millerConeBlowUp_not_sequentiallyDiscreteSpace :
    ¬SequentiallyDiscreteSpace (MillerConeBlowUp hCH D) := by
  let _ : Nontrivial MillerBiconnectedSet := MillerBiconnectedSet.nontrivial hCH
  let _ : PreconnectedSpace MillerBiconnectedSet :=
    (MillerBiconnectedSet.connectedSpace hCH).toPreconnectedSpace
  obtain ⟨x₀, hx₀⟩ := exists_ne (MillerConeBlowUp.basePt hCH)
  have hnotiso : ∀ n : ℕ, ∃ y : ({MillerConeBlowUp.basePt hCH}ᶜ : Set MillerBiconnectedSet),
      y ≠ ⟨x₀, hx₀⟩ ∧ dist y.val x₀ < 1 / ((n : ℝ) + 1) := by
    intro n
    let U : Set MillerBiconnectedSet :=
      Metric.ball x₀ (min (1 / ((n : ℝ) + 1)) (dist x₀ (MillerConeBlowUp.basePt hCH)))
    have hUo : IsOpen U := Metric.isOpen_ball
    have hx₀U : x₀ ∈ U := Metric.mem_ball_self
      (lt_min (by positivity) (dist_pos.mpr hx₀))
    have hne : (U \ {x₀}).Nonempty := by
      by_contra hempty
      rw [Set.not_nonempty_iff_eq_empty, sdiff_eq_empty] at hempty
      have hopen_sing : IsOpen ({x₀} : Set MillerBiconnectedSet) := by
        have heq : ({x₀} : Set MillerBiconnectedSet) = U :=
          Subset.antisymm (singleton_subset_iff.mpr hx₀U) hempty
        rw [heq]; exact hUo
      have hclop : IsClopen ({x₀} : Set MillerBiconnectedSet) := ⟨isClosed_singleton, hopen_sing⟩
      have huniv : ({x₀} : Set MillerBiconnectedSet) = univ := hclop.eq_univ (singleton_nonempty x₀)
      have hmem : MillerConeBlowUp.basePt hCH ∈ ({x₀} : Set MillerBiconnectedSet) := by
        rw [huniv]; trivial
      exact hx₀ hmem.symm
    obtain ⟨y, hyU, hyx₀⟩ := hne
    have hyp : y ≠ MillerConeBlowUp.basePt hCH := by
      intro heq
      have hlt : dist y x₀ < dist x₀ (MillerConeBlowUp.basePt hCH) :=
        (Metric.mem_ball.mp hyU).trans_le (min_le_right _ _)
      rw [heq, dist_comm] at hlt
      exact lt_irrefl _ hlt
    exact ⟨⟨y, hyp⟩, fun h ↦ hyx₀ (congrArg Subtype.val h),
      (Metric.mem_ball.mp hyU).trans_le (min_le_left _ _)⟩
  choose u hu_ne hu_dist using hnotiso
  have htend : Tendsto u atTop
      (𝓝 (⟨x₀, hx₀⟩ : ({MillerConeBlowUp.basePt hCH}ᶜ : Set MillerBiconnectedSet))) := by
    rw [tendsto_subtype_rng, Metric.tendsto_atTop]
    intro ε hε
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
    refine ⟨N, fun n hn ↦ (hu_dist n).trans_le ?_⟩
    exact (one_div_le_one_div_of_le (by positivity)
      (by exact_mod_cast Nat.add_le_add_right hn 1)).trans hN.le
  intro hsd
  have htend' : Tendsto (MillerConeBlowUp.graph (hCH := hCH) (D := D) ∘ u) atTop
      (𝓝 (MillerConeBlowUp.graph (hCH := hCH) (D := D) ⟨x₀, hx₀⟩)) :=
    (MillerConeBlowUp.isOpenEmbedding_graph.continuous.tendsto _).comp htend
  obtain ⟨n, hn⟩ := (hsd.eventually_eq_of_tendsto _ _ htend').exists
  exact hu_ne n (MillerConeBlowUp.graph_injective hn)

/-- `MillerBiconnectedSet` is not all of `MillerPlane.carrier`. -/
private theorem exists_notMem_millerBiconnectedSet
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ q : MillerPlane.carrier, q ∉ millerBiconnectedSet := by
  by_contra! hall
  have heq : millerBiconnectedSet = univ := eq_univ_of_forall hall
  have : CompactSpace MillerPlane.carrier :=
    isCompact_iff_compactSpace.mp MillerPlane.isCompact_carrier
  have hcomp : IsCompact millerBiconnectedSet := by
    rw [heq]
    exact isCompact_univ
  have : CompactSpace MillerBiconnectedSet := isCompact_iff_compactSpace.mp hcomp
  exact MillerBiconnectedSet.not_isCompletelyMetrizableSpace hCH inferInstance

/-- `MillerConeBlowUp hCH D` is not pseudocompact: the reciprocal distance to a missing point of
the ambient bucket-handle continuum gives an unbounded continuous real function. -/
theorem millerConeBlowUp_not_pseudocompactSpace :
    ¬PseudocompactSpace (MillerConeBlowUp hCH D) := by
  obtain ⟨q, hqnot⟩ := exists_notMem_millerBiconnectedSet hCH
  let f : C(MillerConeBlowUp hCH D, ℝ) :=
    ⟨fun z ↦ 1 / dist (MillerConeBlowUp.proj z).val q, by
      refine continuous_const.div ?_ fun z ↦ ?_
      · exact (continuous_subtypeVal.comp MillerConeBlowUp.continuous_proj).dist continuous_const
      · refine (dist_pos.mpr fun h ↦ hqnot ?_).ne'
        rw [← h]
        exact (MillerConeBlowUp.proj z).property⟩
  intro hp
  obtain ⟨M, hM⟩ := (hp.bddAbove_and_bddBelow_range f).1
  let ε : ℝ := min (1 / (max M 0 + 1)) (dist (MillerConeBlowUp.basePt hCH).val q)
  have hε_pos : 0 < ε := lt_min (by positivity)
    (dist_pos.mpr fun h ↦ hqnot (by rw [← h]; exact (MillerConeBlowUp.basePt hCH).property))
  obtain ⟨x, hxball, hxM⟩ := mem_closure_iff.mp (MillerBiconnectedSet.dense hCH q)
    (Metric.ball q ε) Metric.isOpen_ball (Metric.mem_ball_self hε_pos)
  have hxne : (⟨x, hxM⟩ : MillerBiconnectedSet) ≠ MillerConeBlowUp.basePt hCH := by
    intro heq
    have hlt : dist x q < dist (MillerConeBlowUp.basePt hCH).val q :=
      (Metric.mem_ball.mp hxball).trans_le (min_le_right _ _)
    have hxe : x = (MillerConeBlowUp.basePt hCH).val := congrArg Subtype.val heq
    rw [hxe] at hlt
    exact lt_irrefl _ hlt
  have hdist_pos : 0 < dist x q := dist_pos.mpr fun h ↦ hqnot (by rwa [← h])
  have hdist_lt : dist x q < 1 / (max M 0 + 1) :=
    (Metric.mem_ball.mp hxball).trans_le (min_le_left _ _)
  have hgt : max M 0 + 1 < 1 / dist x q := by
    rw [lt_div_iff₀ hdist_pos]
    have := (lt_div_iff₀ (show (0 : ℝ) < max M 0 + 1 by positivity)).mp hdist_lt
    linarith
  have hle : f (MillerConeBlowUp.graph (hCH := hCH) (D := D) ⟨⟨x, hxM⟩, hxne⟩) ≤ M :=
    hM (mem_range_self _)
  change 1 / dist x q ≤ M at hle
  linarith [le_max_left M 0]

/-- Deleting one point from `MillerCH.seed` preserves local density in a strip. -/
private theorem isLocallyDenseInStrip_seed_sdiff_singleton (p : MillerPlane.carrier) :
    MillerCH.IsLocallyDenseInStrip (MillerCH.seed \ {p}) := by
  refine ⟨⟨0, zero_mem_cantorSet⟩, -1, 1, -1, 1, by norm_num, by norm_num,
    by norm_num, by norm_num, by norm_num, fun q _ ↦ ?_⟩
  rw [mem_closure_iff]
  intro U hUo hqU
  have hdiff_ne : (U \ {p}).Nonempty := by
    by_contra hempty
    rw [Set.not_nonempty_iff_eq_empty, sdiff_eq_empty] at hempty
    have hopen_sing : IsOpen ({p} : Set MillerPlane.carrier) := by
      have hpU : p ∈ U := by
        have := hempty hqU
        rwa [mem_singleton_iff.mp this] at hqU
      have heq : ({p} : Set MillerPlane.carrier) = U :=
        Subset.antisymm (singleton_subset_iff.mpr hpU) hempty
      rw [heq]; exact hUo
    have hclop : IsClopen ({p} : Set MillerPlane.carrier) := ⟨isClosed_singleton, hopen_sing⟩
    have huniv : ({p} : Set MillerPlane.carrier) = univ := hclop.eq_univ (singleton_nonempty p)
    let a : MillerPlane.carrier :=
      MillerPlane.verticalPoint ⟨0, zero_mem_cantorSet⟩ ⟨-1, by norm_num⟩
    let b : MillerPlane.carrier :=
      MillerPlane.verticalPoint ⟨0, zero_mem_cantorSet⟩ ⟨1, by norm_num⟩
    have ha : a = p := mem_singleton_iff.mp (huniv.symm ▸ mem_univ a)
    have hb : b = p := mem_singleton_iff.mp (huniv.symm ▸ mem_univ b)
    have h2 : a.val.2 = b.val.2 :=
      congrArg (fun r : MillerPlane.carrier ↦ r.val.2) (ha.trans hb.symm)
    change (-1 : ℝ) = 1 at h2
    norm_num at h2
  obtain ⟨r, hrU, hrp⟩ := hdiff_ne
  obtain ⟨z, ⟨hzU, hzp⟩, hzS⟩ :=
    mem_closure_iff.mp (MillerCH.seed_dense r) (U \ {p}) (hUo.sdiff isClosed_singleton) ⟨hrU, hrp⟩
  exact ⟨z, hzU, hzS, hzp⟩

/-- `MillerConeBlowUp hCH D` has a countable dispersion set whenever `D` is totally disconnected:
the image of `MillerCH.seed \ {basePt hCH}` on the open graph is countable, and deleting it
leaves a totally disconnected subspace. -/
theorem millerConeBlowUp_hasCountableDispersionSet [TotallyDisconnectedSpace D] :
    HasCountableDispersionSet (MillerConeBlowUp hCH D) := by
  set enumSep := (MillerCH.exists_separator_enumeration hCH).choose
  have hSep : Function.Surjective enumSep :=
    (MillerCH.exists_separator_enumeration hCH).choose_spec
  set enumTrace := (MillerCH.exists_trace_enumeration hCH).choose
  have hTrace : Function.Surjective enumTrace :=
    (MillerCH.exists_trace_enumeration hCH).choose_spec
  have hEq : millerBiconnectedSet = MillerCH.millerSetOf enumSep enumTrace :=
    MillerBiconnectedSet.millerBiconnectedSet_eq hCH
  let e : MillerBiconnectedSet ≃ₜ MillerCH.millerSetOf enumSep enumTrace :=
    Homeomorph.setCongr hEq
  let seed' : Set ({MillerConeBlowUp.basePt hCH}ᶜ : Set MillerBiconnectedSet) :=
    {x | x.val.val ∈ MillerCH.seed}
  let C : Set (MillerConeBlowUp hCH D) := MillerConeBlowUp.graph '' seed'
  have hCcnt : C.Countable := by
    refine Set.Countable.image ?_ _
    have hinj : Function.Injective
        (fun x : ({MillerConeBlowUp.basePt hCH}ᶜ : Set MillerBiconnectedSet) ↦ x.val.val) :=
      fun _ _ h ↦ Subtype.ext (Subtype.ext h)
    exact MillerCH.seed_countable.preimage hinj
  refine ⟨C, hCcnt, fun S hSC hSpc ↦ ?_⟩
  by_contra hSn
  have hproj_nontriv : ¬(MillerConeBlowUp.proj '' S).Subsingleton := by
    intro hsub
    obtain ⟨z₁, hz₁, z₂, hz₂, hne⟩ := Set.not_subsingleton_iff.mp hSn
    have hproj_eq : MillerConeBlowUp.proj z₁ = MillerConeBlowUp.proj z₂ :=
      hsub (mem_image_of_mem _ hz₁) (mem_image_of_mem _ hz₂)
    by_cases hp : MillerConeBlowUp.proj z₁ = MillerConeBlowUp.basePt hCH
    · have hS_sub : S ⊆ range (MillerConeBlowUp.fibre (hCH := hCH) (D := D)) := by
        intro w hw
        rw [MillerConeBlowUp.mem_range_fibre_iff]
        exact (hsub (mem_image_of_mem _ hw) (mem_image_of_mem _ hz₁)).trans hp
      let S₀ : Set D := MillerConeBlowUp.fibre ⁻¹' S
      have hS₀_img : MillerConeBlowUp.fibre '' S₀ = S := by
        ext w
        constructor
        · rintro ⟨d, hd, rfl⟩; exact hd
        · intro hw; obtain ⟨d, rfl⟩ := hS_sub hw; exact ⟨d, hw, rfl⟩
      have hS₀_pc : IsPreconnected S₀ :=
        MillerConeBlowUp.isClosedEmbedding_fibre.isInducing.isPreconnected_image.mp
          (hS₀_img.symm ▸ hSpc)
      obtain ⟨d₁, rfl⟩ := hS_sub hz₁
      obtain ⟨d₂, rfl⟩ := hS_sub hz₂
      exact hne (congrArg MillerConeBlowUp.fibre
        ((isTotallyDisconnected_of_totallyDisconnectedSpace (univ : Set D))
          S₀ (subset_univ _) hS₀_pc hz₁ hz₂))
    · obtain ⟨x₁, rfl⟩ := (MillerConeBlowUp.mem_range_graph_iff z₁).mpr hp
      have hp₂ : z₂.val.1 ≠ MillerConeBlowUp.basePt hCH := by
        change MillerConeBlowUp.proj z₂ ≠ MillerConeBlowUp.basePt hCH
        rw [← hproj_eq]; exact hp
      obtain ⟨x₂, rfl⟩ := (MillerConeBlowUp.mem_range_graph_iff z₂).mpr hp₂
      exact hne (congrArg MillerConeBlowUp.graph (Subtype.ext hproj_eq))
  let T : Set (MillerCH.millerSetOf enumSep enumTrace) := e '' (MillerConeBlowUp.proj '' S)
  have hTpc : IsPreconnected T :=
    (hSpc.image _ MillerConeBlowUp.continuous_proj.continuousOn).image e e.continuous.continuousOn
  have hTn : ¬T.Subsingleton := fun hsub ↦ hproj_nontriv fun x hx y hy ↦
    e.injective (hsub (mem_image_of_mem e hx) (mem_image_of_mem e hy))
  have hMd : Dense (MillerCH.millerSetOf enumSep enumTrace) :=
    MillerCH.dense_millerSetOf enumSep enumTrace
  have hMc : IsPreconnected (MillerCH.millerSetOf enumSep enumTrace) :=
    MillerCH.isPreconnected_millerSetOf enumSep enumTrace hSep
  have hMcomp : ∀ q : MillerPlane.carrier,
      (MillerCH.millerSetOf enumSep enumTrace ∩ composant q).Countable :=
    MillerCH.countable_composant_inter_millerSetOf enumSep enumTrace
  let _ : WidelyConnectedSpace (MillerCH.millerSetOf enumSep enumTrace) :=
    widelyConnectedSpace_of_countable_composant_intersections hMc hMcomp
  have hTd : Dense T := WidelyConnectedSpace.dense_of_preconnected T hTpc hTn
  let δ : Set MillerPlane.carrier := MillerCH.seed \ {(MillerConeBlowUp.basePt hCH).val}
  obtain ⟨a, ha⟩ := hTrace ⟨δ, sdiff_subset, isLocallyDenseInStrip_seed_sdiff_singleton _⟩
  let B : Set (MillerCH.millerSetOf enumSep enumTrace) :=
    (Subtype.val : MillerCH.millerSetOf enumSep enumTrace → MillerPlane.carrier) ⁻¹'
      ((Subtype.val : MillerPlane.carrier → ℝ × ℝ) ⁻¹'
        (MillerCH.stages enumSep enumTrace a).curve.curve)
  have hBsep : MillerTheory.SeparatingSet B :=
    (MillerCH.stages enumSep enumTrace a).curve.separating_carrier.preimage_subtype hMd
  obtain ⟨z, hzB, hzT⟩ := hBsep.inter_nonempty hTpc hTd
  have hzδ : z.val ∈ δ := by
    have h := MillerCH.mem_trace_of_mem_curve enumSep enumTrace a z.property hzB
    rwa [ha] at h
  obtain ⟨w, ⟨s, hsS, rfl⟩, hweq⟩ := hzT
  have hzeq : z.val = (MillerConeBlowUp.proj s).val := by
    have h1 : (e (MillerConeBlowUp.proj s)).val = (MillerConeBlowUp.proj s).val := rfl
    rw [← h1, hweq]
  have hsne : MillerConeBlowUp.proj s ≠ MillerConeBlowUp.basePt hCH := by
    intro heq
    apply hzδ.2
    rw [hzeq, heq]
    rfl
  obtain ⟨x, rfl⟩ := (MillerConeBlowUp.mem_range_graph_iff s).mpr hsne
  have hxseed : x ∈ seed' := by
    change x.val.val ∈ MillerCH.seed
    have h1 : z.val = x.val.val := hzeq
    rw [← h1]
    exact hzδ.1
  exact hSC hsS ⟨x, hxseed, rfl⟩

/-- Regular open neighbourhood base at fibre points of `MillerConeBlowUp hCH D`. -/
private theorem exists_regularOpen_nhds_fibre [SemiregularSpace D]
    {W : Set (MillerConeBlowUp hCH D)} (hWo : IsOpen W) {d : D}
    (hzW : MillerConeBlowUp.fibre (hCH := hCH) d ∈ W) :
    ∃ G : Set (MillerConeBlowUp hCH D), interior (closure G) = G ∧
      MillerConeBlowUp.fibre (hCH := hCH) d ∈ G ∧ G ⊆ W := by
  obtain ⟨O, hOo, hWeq⟩ := isOpen_induced_iff.mp hWo
  have hdO : (MillerConeBlowUp.fibre (hCH := hCH) d).val ∈ O := by
    rw [← hWeq] at hzW; exact hzW
  obtain ⟨U₁, U₂, hU₁o, hU₂o, hpU₁, hbU₂, hprod⟩ := isOpen_prod_iff.mp hOo _ _ hdO
  obtain ⟨r₁, hr₁, hball1⟩ := Metric.isOpen_iff.mp hU₁o (MillerConeBlowUp.basePt hCH) hpU₁
  obtain ⟨V₀, T, hV₀o, hTo, hdV₀, h1T, hVT⟩ :=
    isOpen_prod_iff.mp (hU₂o.preimage UniformCone.continuous_of) d ⟨1, by norm_num, le_rfl⟩ hbU₂
  obtain ⟨T₀, hT₀o, hT₀eq⟩ := isOpen_induced_iff.mp hTo
  have h1T₀ : (1 : ℝ) ∈ T₀ := by
    have : (⟨1, by norm_num, le_rfl⟩ : ConeHeight) ∈ Subtype.val ⁻¹' T₀ := by rwa [hT₀eq]
    exact this
  obtain ⟨r₂, hr₂, hball2⟩ := Metric.isOpen_iff.mp hT₀o 1 h1T₀
  obtain ⟨V, hVreg, hdV, hVV₀⟩ :=
    (SemiregularSpace.isTopologicalBasis (X := D)).exists_subset_of_mem_open hdV₀ hV₀o
  have hVo : IsOpen V := by rw [← hVreg]; exact isOpen_interior
  let ε := min (min r₁ r₂) (1 / 4)
  have hε_pos : 0 < ε := lt_min (lt_min hr₁ hr₂) (by norm_num)
  let C : Set (MillerConeBlowUp hCH D) :=
    { w | dist w.val.1 (MillerConeBlowUp.basePt hCH) < ε / 2 ∧
          ∃ (d' : D) (t' : ConeHeight), w.val.2 = UniformCone.of (d', t') ∧
            d' ∈ V ∧ 1 - ε / 2 < t'.val }
  have hCo : IsOpen C := by
    let W₁ : Set (MillerBiconnectedSet × UniformCone D) :=
      { w | dist w.1 (MillerConeBlowUp.basePt hCH) < ε / 2 }
    let S : Set (D × ConeHeight) := V ×ˢ { t : ConeHeight | 1 - ε / 2 < t.val }
    let W₂ : Set (MillerBiconnectedSet × UniformCone D) := Prod.snd ⁻¹' (UniformCone.of '' S)
    have hW₁ : IsOpen W₁ := isOpen_lt (continuous_fst.dist continuous_const) continuous_const
    have hW₂ : IsOpen W₂ :=
      (UniformCone.isOpen_image_of
        (hVo.prod (isOpen_lt continuous_const continuous_subtypeVal))).preimage continuous_snd
    have heq : C = Subtype.val ⁻¹' (W₁ ∩ W₂) := by
      ext w
      simp only [C, mem_preimage, mem_inter_iff, W₁, W₂, S, mem_image, mem_prod, mem_ofPred_eq]
      constructor
      · rintro ⟨hd1, d', t', h2, hd'V, ht'⟩; exact ⟨hd1, (d', t'), ⟨hd'V, ht'⟩, h2.symm⟩
      · rintro ⟨hd1, ⟨d', t'⟩, ⟨hd'V, ht'⟩, h2⟩; exact ⟨hd1, d', t', h2.symm, hd'V, ht'⟩
    rw [heq]; exact (hW₁.inter hW₂).preimage continuous_subtypeVal
  have hdC : MillerConeBlowUp.fibre (hCH := hCH) d ∈ C :=
    ⟨by simpa [MillerConeBlowUp.fibre, dist_self] using half_pos hε_pos,
     d, ⟨1, by norm_num, le_rfl⟩, rfl, hdV, by linarith⟩
  let G : Set (MillerConeBlowUp hCH D) := interior (closure C)
  refine ⟨G, interior_closure_interior_closure C, interior_maximal subset_closure hCo hdC, ?_⟩
  intro w hwG
  have hwcl : w ∈ closure C := interior_subset hwG
  have hC_dist : C ⊆ { u : MillerConeBlowUp hCH D |
      dist u.val.1 (MillerConeBlowUp.basePt hCH) ≤ ε / 2 } := fun _ hu ↦ hu.1.le
  have hC_ht : C ⊆ { u : MillerConeBlowUp hCH D |
      1 - ε / 2 ≤ UniformCone.height u.val.2 } := by
    rintro u ⟨_, d', t', h2, _, ht'⟩
    change 1 - ε / 2 ≤ UniformCone.height u.val.2
    rw [h2, UniformCone.height_of]; exact ht'.le
  have hw_dist : dist w.val.1 (MillerConeBlowUp.basePt hCH) ≤ ε / 2 :=
    closure_minimal hC_dist
      (isClosed_le (MillerConeBlowUp.continuous_proj.dist continuous_const) continuous_const) hwcl
  have hw_ht : 1 - ε / 2 ≤ UniformCone.height w.val.2 :=
    closure_minimal hC_ht
      (isClosed_le continuous_const
        (UniformCone.continuous_height.comp (continuous_snd.comp continuous_subtypeVal))) hwcl
  have hw_dist_lt : dist w.val.1 (MillerConeBlowUp.basePt hCH) < ε := by linarith
  have hw_ht_gt : 1 - ε < UniformCone.height w.val.2 := by linarith
  have hw_in_W : ∀ (d' : D) (t' : ConeHeight), w.val.2 = UniformCone.of (d', t') →
      d' ∈ V → w ∈ W := by
    intro d' t' h2 hd'V
    rw [← hWeq]
    apply hprod
    refine ⟨hball1 (hw_dist_lt.trans_le ((min_le_left _ _).trans (min_le_left _ _))), ?_⟩
    rw [h2]
    apply hVT
    refine ⟨hVV₀ hd'V, ?_⟩
    rw [← hT₀eq]
    apply hball2
    rw [Metric.mem_ball, Real.dist_eq, abs_lt]
    have hεr₂ : ε ≤ r₂ := (min_le_left _ _).trans (min_le_right _ _)
    have ht'_gt : 1 - ε < t'.val := by simpa only [h2, UniformCone.height_of] using hw_ht_gt
    constructor <;> linarith [t'.property.2]
  by_cases hw1 : w.val.1 = MillerConeBlowUp.basePt hCH
  · obtain ⟨d', rfl⟩ := (MillerConeBlowUp.mem_range_fibre_iff w).mpr hw1
    have hU_open : IsOpen (MillerConeBlowUp.fibre (hCH := hCH) (D := D) ⁻¹' G) :=
      isOpen_interior.preimage MillerConeBlowUp.isClosedEmbedding_fibre.continuous
    have hd'U : d' ∈ MillerConeBlowUp.fibre (hCH := hCH) (D := D) ⁻¹' G := hwG
    have hU_sub : MillerConeBlowUp.fibre (hCH := hCH) (D := D) ⁻¹' G ⊆ closure V := by
      intro d₀ hd₀G
      have hd₀cl : MillerConeBlowUp.fibre (hCH := hCH) (D := D) d₀ ∈ closure C :=
        interior_subset hd₀G
      rw [mem_closure_iff]
      intro A hAo hd₀A
      let N : Set (MillerConeBlowUp hCH D) :=
        Subtype.val ⁻¹' (Prod.snd ⁻¹' (UniformCone.of '' (A ×ˢ (univ : Set ConeHeight))))
      have hNo : IsOpen N :=
        ((UniformCone.isOpen_image_of (hAo.prod isOpen_univ)).preimage continuous_snd).preimage
          continuous_subtypeVal
      have hd₀N : MillerConeBlowUp.fibre (hCH := hCH) (D := D) d₀ ∈ N :=
        ⟨(d₀, ⟨1, by norm_num, le_rfl⟩), ⟨hd₀A, trivial⟩, rfl⟩
      obtain ⟨u, huN, huC⟩ := mem_closure_iff.mp hd₀cl N hNo hd₀N
      obtain ⟨⟨a, ta⟩, ⟨haA, _⟩, hua⟩ := huN
      obtain ⟨_, b, tb, hub, hbV, _⟩ := huC
      have hab : a = b := (Prod.mk.inj (UniformCone.of_injective (hua.trans hub))).1
      exact ⟨a, haA, hab ▸ hbV⟩
    have hd'V : d' ∈ V := by
      rw [← hVreg]
      exact interior_maximal hU_sub hU_open hd'U
    exact hw_in_W d' ⟨1, by norm_num, le_rfl⟩ rfl hd'V
  · obtain ⟨x, rfl⟩ := (MillerConeBlowUp.mem_range_graph_iff w).mpr hw1
    set t := dist x.val (MillerConeBlowUp.basePt hCH)
    have hε4 : ε ≤ 1 / 4 := min_le_right _ _
    have ht_le : t ≤ ε / 2 := hw_dist
    have ht_pos : 0 < t := dist_pos.mpr x.property
    have ht_lt1 : t < 1 := by linarith
    set k := MillerConeBlowUp.slotOf t
    have hIoc := MillerConeBlowUp.mem_Ioc_of_slotOf ht_pos ht_lt1.le
    have ht_lt_right : t < MillerConeBlowUp.rightEnd k := by
      rcases lt_or_eq_of_le hIoc.2 with hlt | heq
      · exact hlt
      · exfalso
        have hg : MillerConeBlowUp.graphMap hCH D x.val = UniformCone.apex := by
          change MillerConeBlowUp.oscCurve (TopologicalSpace.denseSeq D) t = UniformCone.apex
          rw [heq]; exact MillerConeBlowUp.oscCurve_eq_apex_of_rightEnd _ k
        change 1 - ε / 2 ≤ UniformCone.height (MillerConeBlowUp.graphMap hCH D x.val) at hw_ht
        rw [hg, UniformCone.height_apex] at hw_ht
        linarith
    have hosc : MillerConeBlowUp.graphMap hCH D x.val =
        MillerConeBlowUp.rayMap (TopologicalSpace.denseSeq D (MillerConeBlowUp.visitIdx k))
          (MillerConeBlowUp.tent k t) :=
      MillerConeBlowUp.oscCurve_eq_rayMap_of_mem_Ioo _ hIoc.1 ht_lt_right
    have htent_pos : 0 < MillerConeBlowUp.tent k t := by
      by_contra hle
      have hht0 : UniformCone.height (MillerConeBlowUp.graphMap hCH D x.val) = 0 := by
        rw [hosc, MillerConeBlowUp.height_rayMap, ite_eq_right hle]
      change 1 - ε / 2 ≤ UniformCone.height (MillerConeBlowUp.graphMap hCH D x.val) at hw_ht
      linarith
    let N : Set (MillerConeBlowUp hCH D) :=
      { u | MillerConeBlowUp.leftEnd k < dist u.val.1 (MillerConeBlowUp.basePt hCH) } ∩
      { u | dist u.val.1 (MillerConeBlowUp.basePt hCH) < MillerConeBlowUp.rightEnd k } ∩
      { u | 0 < UniformCone.height u.val.2 }
    have hNo : IsOpen N :=
      ((isOpen_lt continuous_const
          (MillerConeBlowUp.continuous_proj.dist continuous_const)).inter
        (isOpen_lt (MillerConeBlowUp.continuous_proj.dist continuous_const)
          continuous_const)).inter
        (isOpen_lt continuous_const
          (UniformCone.continuous_height.comp (continuous_snd.comp continuous_subtypeVal)))
    have hxN : MillerConeBlowUp.graph (hCH := hCH) (D := D) x ∈ N := by
      refine ⟨⟨hIoc.1, ht_lt_right⟩, ?_⟩
      change 0 < UniformCone.height (MillerConeBlowUp.graphMap hCH D x.val)
      change 1 - ε / 2 ≤ UniformCone.height (MillerConeBlowUp.graphMap hCH D x.val) at hw_ht
      linarith
    obtain ⟨u, huN, huC⟩ := mem_closure_iff.mp hwcl N hNo hxN
    have hu_ne : u.val.1 ≠ MillerConeBlowUp.basePt hCH := by
      intro heq
      have h0 : dist u.val.1 (MillerConeBlowUp.basePt hCH) = 0 := by rw [heq, dist_self]
      have hlo : MillerConeBlowUp.leftEnd k < dist u.val.1 (MillerConeBlowUp.basePt hCH) :=
        huN.1.1
      linarith [MillerConeBlowUp.leftEnd_pos k]
    obtain ⟨x', rfl⟩ := (MillerConeBlowUp.mem_range_graph_iff u).mpr hu_ne
    have hosc' : MillerConeBlowUp.graphMap hCH D x'.val =
        MillerConeBlowUp.rayMap (TopologicalSpace.denseSeq D (MillerConeBlowUp.visitIdx k))
          (MillerConeBlowUp.tent k (dist x'.val (MillerConeBlowUp.basePt hCH))) :=
      MillerConeBlowUp.oscCurve_eq_rayMap_of_mem_Ioo _ huN.1.1 huN.1.2
    have htent'_pos :
        0 < MillerConeBlowUp.tent k (dist x'.val (MillerConeBlowUp.basePt hCH)) := by
      by_contra hle
      have hht0 : UniformCone.height (MillerConeBlowUp.graphMap hCH D x'.val) = 0 := by
        rw [hosc', MillerConeBlowUp.height_rayMap, ite_eq_right hle]
      exact not_lt_of_ge hht0.le huN.2
    obtain ⟨_, d', t', h2', hd'V, _⟩ := huC
    have hd'_eq : d' = TopologicalSpace.denseSeq D (MillerConeBlowUp.visitIdx k) := by
      have hof : UniformCone.of (d', t') =
          UniformCone.of (TopologicalSpace.denseSeq D (MillerConeBlowUp.visitIdx k),
            ⟨min (MillerConeBlowUp.tent k (dist x'.val (MillerConeBlowUp.basePt hCH))) 1,
              lt_min htent'_pos zero_lt_one, min_le_right _ _⟩) := by
        rw [← h2']
        change MillerConeBlowUp.graphMap hCH D x'.val = _
        rw [hosc', MillerConeBlowUp.rayMap, dite_eq_left htent'_pos]
      exact (Prod.mk.inj (UniformCone.of_injective hof)).1
    refine hw_in_W (TopologicalSpace.denseSeq D (MillerConeBlowUp.visitIdx k))
      ⟨min (MillerConeBlowUp.tent k t) 1, lt_min htent_pos zero_lt_one, min_le_right _ _⟩
      ?_ (hd'_eq ▸ hd'V)
    change MillerConeBlowUp.graphMap hCH D x.val = _
    rw [hosc, MillerConeBlowUp.rayMap, dite_eq_left htent_pos]

/-- `MillerConeBlowUp hCH D` is semiregular whenever `D` is semiregular. -/
theorem millerConeBlowUp_semiregularSpace [SemiregularSpace D] :
    SemiregularSpace (MillerConeBlowUp hCH D) := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ ?_) fun z W hzW hWo ↦ ?_⟩
  · rw [← hs]; exact isOpen_interior
  · by_cases hz : z.val.1 = MillerConeBlowUp.basePt hCH
    · obtain ⟨d, rfl⟩ := (MillerConeBlowUp.mem_range_fibre_iff z).mpr hz
      exact exists_regularOpen_nhds_fibre hWo hzW
    · obtain ⟨x, rfl⟩ := (MillerConeBlowUp.mem_range_graph_iff z).mpr hz
      let W' : Set ({MillerConeBlowUp.basePt hCH}ᶜ : Set MillerBiconnectedSet) :=
        MillerConeBlowUp.graph ⁻¹' W
      have hW'o : IsOpen W' := hWo.preimage MillerConeBlowUp.isOpenEmbedding_graph.continuous
      let r := dist x.val (MillerConeBlowUp.basePt hCH)
      have hr : 0 < r := dist_pos.mpr x.property
      let B : Set ({MillerConeBlowUp.basePt hCH}ᶜ : Set MillerBiconnectedSet) :=
        {y | r / 2 < dist y.val (MillerConeBlowUp.basePt hCH)}
      have hBo : IsOpen B :=
        isOpen_lt continuous_const (continuous_subtypeVal.dist continuous_const)
      have hxB : x ∈ B := by change r / 2 < r; linarith
      obtain ⟨V, hVnhds, hVclosed, hVsub⟩ :=
        exists_mem_nhds_isClosed_subset ((hW'o.inter hBo).mem_nhds ⟨hzW, hxB⟩)
      obtain ⟨U, hUV, hUo, hxU⟩ := mem_nhds_iff.mp hVnhds
      let G : Set (MillerConeBlowUp hCH D) := interior (closure (MillerConeBlowUp.graph '' U))
      refine ⟨G, interior_closure_interior_closure _,
        interior_maximal subset_closure (MillerConeBlowUp.isOpenEmbedding_graph.isOpenMap U hUo)
          (mem_image_of_mem _ hxU), ?_⟩
      have hcl_sub : closure (MillerConeBlowUp.graph (hCH := hCH) (D := D) '' U) ⊆
          MillerConeBlowUp.graph '' V := by
        have hV_cl : IsClosed (MillerConeBlowUp.graph (hCH := hCH) (D := D) '' V) := by
          rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
          intro w hw
          by_cases hw1 : w.val.1 = MillerConeBlowUp.basePt hCH
          · let N : Set (MillerConeBlowUp hCH D) :=
              { u | dist u.val.1 (MillerConeBlowUp.basePt hCH) < r / 2 }
            have hNo : IsOpen N :=
              isOpen_lt (MillerConeBlowUp.continuous_proj.dist continuous_const) continuous_const
            refine Filter.mem_of_superset
              (hNo.mem_nhds (by change dist w.val.1 _ < _; rw [hw1, dist_self]; positivity)) ?_
            rintro u hu ⟨y, hyV, rfl⟩
            have hyB : r / 2 < dist y.val (MillerConeBlowUp.basePt hCH) := (hVsub hyV).2
            change dist y.val (MillerConeBlowUp.basePt hCH) < r / 2 at hu
            linarith
          · obtain ⟨y, rfl⟩ := (MillerConeBlowUp.mem_range_graph_iff w).mpr hw1
            have hyV : y ∉ V := fun h ↦ hw ⟨y, h, rfl⟩
            refine Filter.mem_of_superset
              ((MillerConeBlowUp.isOpenEmbedding_graph.isOpenMap _ hVclosed.isOpen_compl).mem_nhds
                ⟨y, hyV, rfl⟩) ?_
            rintro _ ⟨y₁, hy₁, rfl⟩ ⟨y₂, hy₂, heq⟩
            exact hy₁ (MillerConeBlowUp.graph_injective heq ▸ hy₂)
        exact closure_minimal (image_mono hUV) hV_cl
      exact interior_subset.trans
        (hcl_sub.trans (image_subset_iff.mpr (hVsub.trans inter_subset_left)))

end MillerConeBlowUp

/-! ### Part 3: General theorems for `DenseFilterExpansion` and `Swingle` -/

section DenseFilterExpansion

variable {X : Type*} [TopologicalSpace X]

/-- Any `DenseFilterExpansion.Data.Space` over a separable space satisfies the countable chain
condition. -/
theorem denseFilterExpansion_ccc [SeparableSpace X] (d : DenseFilterExpansion.Data X) (s : Set X) :
    ∀ S : Set (Set (d.Space s)), (∀ u ∈ S, IsOpen u ∧ u.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  intro S hSo hSdisj
  classical
  have hex : ∀ u : S, ∃ O : Set X, IsOpen O ∧ O.Nonempty ∧ ∃ H ∈ d.filter,
      (d.forget s) ⁻¹' (O ∩ H) ⊆ u.val := fun u ↦ by
    obtain ⟨x, hx⟩ := (hSo u.val u.property).2
    obtain ⟨O, hO, hxO, H, hH, _, _, hsub⟩ := (hSo u.val u.property).1 x hx
    exact ⟨O, hO, ⟨d.forget s x, hxO⟩, H, hH, hsub⟩
  choose O hOo hOne H hH hsub using hex
  have hdisj : Pairwise fun u v : S ↦ Disjoint (O u) (O v) := by
    intro u v huv
    rw [disjoint_left]
    intro y hyu hyv
    obtain ⟨z, ⟨hzHu, hzHv⟩, hzu, hzv⟩ :=
      (d.dense_mem (inter_mem (hH u) (hH v))).exists_mem_open ((hOo u).inter (hOo v)) ⟨y, hyu, hyv⟩
    have h1 : (d.forget s).symm z ∈ u.val := hsub u ⟨hzu, hzHu⟩
    have h2 : (d.forget s).symm z ∈ v.val := hsub v ⟨hzv, hzHv⟩
    exact disjoint_left.mp (hSdisj u.property v.property (Subtype.coe_ne_coe.mpr huv)) h1 h2
  obtain ⟨D, hDcnt, hDdense⟩ := exists_countable_dense X
  have hhit : ∀ u : S, ∃ c : D, c.val ∈ O u := fun u ↦ by
    obtain ⟨c, hcD, hcO⟩ := hDdense.exists_mem_open (hOo u) (hOne u)
    exact ⟨⟨c, hcD⟩, hcO⟩
  choose c hc using hhit
  have hinj : Function.Injective c := by
    intro u v huv
    by_contra hne
    exact disjoint_left.mp (hdisj hne) (hc u) (huv ▸ hc v)
  have : Countable D := hDcnt.to_subtype
  have : Countable S := hinj.countable
  exact Set.countable_coe_iff.mp inferInstance

/-- `DenseFilterExpansion.Data.Space` is not semiregular on any open mask containing the core. -/
theorem denseFilterExpansion_not_semiregular [Nonempty X] (d : DenseFilterExpansion.Data X)
    (s : Set X) (hs : d.core ⊆ s) (hsopen : IsOpen s) : ¬SemiregularSpace (d.Space s) := by
  intro hsr
  have he := d.open_filter_inter s hsopen Subset.rfl (d.mem_tails 1)
  obtain ⟨a, ha⟩ := (d.dense_mem (d.mem_tails 1)).nonempty
  have hsa : a ∈ s := hs (d.tails_subset 1 ha)
  obtain ⟨W, hWreg, haW, hWsub⟩ :=
    (SemiregularSpace.isTopologicalBasis (X := d.Space s)).exists_subset_of_mem_open
      (show (d.forget s).symm a ∈ (d.forget s) ⁻¹' (s ∩ d.tails 1) from ⟨hsa, ha⟩) he
  have hWo : IsOpen W := by rw [← hWreg]; exact isOpen_interior
  obtain ⟨O, hOo, haO, hOcl⟩ := d.support_of_nhds s (hWo.mem_nhds haW)
  have hOint : (d.forget s) ⁻¹' O ⊆ W := by
    rw [← hWreg]
    exact interior_maximal ((preimage_mono subset_closure).trans hOcl)
      (hOo.preimage (d.continuous_forget s))
  obtain ⟨z, hz, hoz⟩ := d.dense_compl_tail.exists_mem_open hOo ⟨a, haO⟩
  exact hz (hWsub (hOint (a := (d.forget s).symm z) hoz)).2

/-- `DenseFilterExpansion.Data.Space` is meagre (not of second category) whenever `d.core ⊆ s`. -/
theorem denseFilterExpansion_isMeagre (d : DenseFilterExpansion.Data X) (s : Set X)
    (hs : d.core ⊆ s) : IsMeagre (univ : Set (d.Space s)) := by
  have hopen : ∀ n, IsOpen ((d.forget s) ⁻¹' d.tails n) := fun n ↦ by
    have heq : d.core ∩ d.tails n = d.tails n := inter_eq_right.mpr (d.tails_subset n)
    rw [← heq]
    exact d.open_filter_inter s d.isOpen_core hs (d.mem_tails n)
  have hdense : ∀ n, Dense ((d.forget s) ⁻¹' d.tails n) := fun n ↦ by
    rw [dense_iff_inter_open]
    rintro W hWo ⟨x, hxW⟩
    obtain ⟨O, hOo, hxO, H, hH, _, _, hsub⟩ := hWo x hxW
    obtain ⟨y, ⟨hyH, hyT⟩, hyO⟩ :=
      (d.dense_mem (inter_mem hH (d.mem_tails n))).exists_mem_open hOo ⟨d.forget s x, hxO⟩
    exact ⟨(d.forget s).symm y, hsub ⟨hyO, hyH⟩, hyT⟩
  have hmeag : ∀ n, IsNowhereDense (((d.forget s) ⁻¹' d.tails n)ᶜ) := fun n ↦ by
    rw [IsNowhereDense, (hopen n).isClosed_compl.closure_eq, interior_compl, (hdense n).closure_eq,
      compl_univ]
  have huniv : (univ : Set (d.Space s)) = ⋃ n : ℕ, ((d.forget s) ⁻¹' d.tails n)ᶜ := by
    rw [← compl_iInter, ← preimage_iInter, d.iInter_tails, preimage_empty, compl_empty]
  rw [huniv, isMeagre_iff_countable_union_isNowhereDense]
  exact ⟨range fun n : ℕ ↦ ((d.forget s) ⁻¹' d.tails n)ᶜ, forall_mem_range.mpr hmeag,
    countable_range _, by rw [sUnion_range]⟩

/-- Failure of pseudocompactness pulls back along `d.forget s`. -/
theorem denseFilterExpansion_not_pseudocompact (d : DenseFilterExpansion.Data X) (s : Set X)
    (h : ¬PseudocompactSpace X) : ¬PseudocompactSpace (d.Space s) := by
  intro hp
  apply h
  refine ⟨fun f ↦ ?_⟩
  let g : C(d.Space s, ℝ) := ⟨f ∘ d.forget s, f.continuous.comp (d.continuous_forget s)⟩
  have hrange : range g = range f := by
    ext y
    constructor
    · rintro ⟨x, rfl⟩; exact ⟨d.forget s x, rfl⟩
    · rintro ⟨x, rfl⟩; exact ⟨(d.forget s).symm x, rfl⟩
  rw [← hrange]
  exact hp.bddAbove_and_bddBelow_range g

/-- In `d.Space univ`, every closed nowhere-dense subset of `X` is discrete. -/
private theorem denseFilterExpansion_isDiscrete_of_isNowhereDense (d : DenseFilterExpansion.Data X)
    {F : Set X} (hF : IsNowhereDense F) : IsDiscrete ((d.forget univ) ⁻¹' F) := by
  rw [isDiscrete_iff_forall_mem_exists_isOpen]
  intro x hx
  have hcompl_dense : Dense (closure F)ᶜ := by
    rw [dense_iff_closure_eq, closure_compl, hF, compl_empty]
  have hmem : (F \ {d.forget univ x})ᶜ ∈ d.filter := by
    apply d.mem_of_inter_dense
    intro H hH
    have hsub : H ∩ (closure F)ᶜ ⊆ H ∩ (F \ {d.forget univ x})ᶜ :=
      inter_subset_inter_right H (compl_subset_compl.mpr (sdiff_subset.trans subset_closure))
    exact (dense_inter_dense_open (d.dense_mem hH) hcompl_dense isClosed_closure.isOpen_compl).mono
      hsub
  refine ⟨(d.forget univ) ⁻¹' (univ ∩ (F \ {d.forget univ x})ᶜ),
    d.open_filter_inter univ isOpen_univ Subset.rfl hmem, ?_⟩
  ext y
  simp only [mem_inter_iff, mem_preimage, mem_univ, true_and, mem_compl_iff, Set.mem_sdiff,
    mem_singleton_iff, not_and, not_not]
  constructor
  · rintro ⟨h1, h2⟩; exact (d.forget univ).injective (h1 h2)
  · rintro rfl; exact ⟨fun _ ↦ rfl, hx⟩

/-- `d.Space univ` is anticompact whenever `X` is Hausdorff. -/
theorem denseFilterExpansion_anticompact [T2Space X] (d : DenseFilterExpansion.Data X) :
    AnticompactSpace (d.Space univ) := by
  refine ⟨fun K hK ↦ ?_⟩
  let F : Set X := d.forget univ '' K
  have hFc : IsClosed F := (hK.image (d.continuous_forget univ)).isClosed
  have hFnwd : IsNowhereDense F := by
    rw [IsNowhereDense, hFc.closure_eq]
    by_contra hne
    obtain ⟨x₀, hx₀⟩ := Set.ne_empty_iff_nonempty.mp hne
    let U : Set X := interior F
    have hUo : IsOpen U := isOpen_interior
    have hUF : U ⊆ F := interior_subset
    have hKdiff : IsCompact (K \ (d.forget univ) ⁻¹' (U ∩ d.tails 1)) :=
      hK.diff (d.open_filter_inter univ hUo (subset_univ _) (d.mem_tails 1))
    have hFdiff_cl : IsClosed (d.forget univ '' (K \ (d.forget univ) ⁻¹' (U ∩ d.tails 1))) :=
      (hKdiff.image (d.continuous_forget univ)).isClosed
    have heq : U ∩ d.tails 1 =
        U \ (d.forget univ '' (K \ (d.forget univ) ⁻¹' (U ∩ d.tails 1))) := by
      ext y
      constructor
      · rintro ⟨hyU, hyT⟩
        refine ⟨hyU, ?_⟩
        rintro ⟨z, ⟨_, hznot⟩, rfl⟩
        exact hznot ⟨hyU, hyT⟩
      · rintro ⟨hyU, hynot⟩
        obtain ⟨z, hzK, rfl⟩ := hUF hyU
        by_contra hnot
        exact hynot ⟨z, ⟨hzK, hnot⟩, rfl⟩
    have hUT_open : IsOpen (U ∩ d.tails 1) := by
      rw [heq]; exact hUo.sdiff hFdiff_cl
    obtain ⟨y, hyT, hyU⟩ := (d.dense_mem (d.mem_tails 1)).exists_mem_open hUo ⟨x₀, hx₀⟩
    obtain ⟨z, hznot, hzUT⟩ := d.dense_compl_tail.exists_mem_open hUT_open ⟨y, hyU, hyT⟩
    exact hznot hzUT.2
  have hKdisc : IsDiscrete K := by
    have hpre : (d.forget univ) ⁻¹' F = K := by
      ext z; simp only [Equiv.preimage_image, F]
    rw [← hpre]
    exact denseFilterExpansion_isDiscrete_of_isNowhereDense d hFnwd
  exact hK.finite hKdisc

/-- If `d.Space univ` is countably paracompact, then `X` is countably metacompact. -/
theorem denseFilterExpansion_not_countablyParacompact (d : DenseFilterExpansion.Data X)
    (h : ¬CountablyMetacompactSpace X) : ¬CountablyParacompactSpace (d.Space univ) := by
  intro hcp
  apply h
  apply countablyMetacompactSpace_of_open_envelopes
  intro F hFc hFanti hFempty
  let F' : ℕ → Set (d.Space univ) := fun n ↦ (d.forget univ) ⁻¹' F n
  have hF'c : ∀ n, IsClosed (F' n) := fun n ↦ (hFc n).preimage (d.continuous_forget univ)
  have hF'anti : Antitone F' := fun _ _ hab ↦ preimage_mono (hFanti hab)
  have hF'empty : ⋂ n, F' n = ∅ := by
    rw [← preimage_iInter, hFempty, preimage_empty]
  obtain ⟨G, hGo, hFG, hGcl⟩ :=
    countablyParacompactSpace_iff_exists_open_iInter_closure_eq_empty.mp hcp F' hF'c hF'anti
      hF'empty
  have hex : ∀ (n : ℕ) (x : X), x ∈ F n →
      ∃ O : Set X, IsOpen O ∧ x ∈ O ∧ (d.forget univ) ⁻¹' closure O ⊆ closure (G n) := by
    intro n x hx
    have hmem : (d.forget univ).symm x ∈ G n :=
      hFG n (show d.forget univ ((d.forget univ).symm x) ∈ F n by simpa using hx)
    obtain ⟨O, hOo, hxO, hOcl⟩ := d.support_of_nhds univ ((hGo n).mem_nhds hmem)
    exact ⟨O, hOo, by simpa using hxO, hOcl⟩
  let P : ℕ → Set X := fun n ↦
    ⋃ (x : X) (hx : x ∈ F n), (hex n x hx).choose
  refine ⟨P, fun n ↦ isOpen_iUnion fun x ↦ isOpen_iUnion fun hx ↦ (hex n x hx).choose_spec.1,
    fun n x hx ↦ mem_iUnion.mpr ⟨x, mem_iUnion.mpr ⟨hx, (hex n x hx).choose_spec.2.1⟩⟩, ?_⟩
  refine eq_empty_of_forall_notMem fun y hy ↦ ?_
  have hycl : (d.forget univ).symm y ∈ ⋂ n, closure (G n) := by
    refine mem_iInter.mpr fun n ↦ ?_
    obtain ⟨x, hx, hyO⟩ := by simpa only [P, mem_iUnion] using mem_iInter.mp hy n
    exact (hex n x hx).choose_spec.2.2 (show d.forget univ ((d.forget univ).symm y) ∈ closure _ by
      simpa using subset_closure hyO)
  rw [hGcl] at hycl
  exact hycl

/-- If `d.coreᶜ` has strictly larger cardinality than `d.core` (times `ℵ₀`), then `d.Space univ`
is not metacompact. -/
theorem denseFilterExpansion_not_metacompact (d : DenseFilterExpansion.Data X)
    (hcard : #(d.core : Set X) * ℵ₀ < #(d.coreᶜ : Set X)) :
    ¬MetacompactSpace (d.Space univ) := by
  intro hmc
  have hUz_open : ∀ z : (d.coreᶜ : Set X), IsOpen ((d.forget univ) ⁻¹' (d.core ∪ {z.val})) := by
    intro z
    have hmem : d.core ∪ {z.val} ∈ d.filter := by
      apply d.mem_of_inter_dense
      intro H hH
      exact (dense_inter_dense_open (d.dense_mem hH) d.dense_core d.isOpen_core).mono
        (inter_subset_inter_right H subset_union_left)
    have heq : univ ∩ (d.core ∪ {z.val}) = d.core ∪ {z.val} := univ_inter _
    rw [← heq]
    exact d.open_filter_inter univ isOpen_univ Subset.rfl hmem
  let U₀ : Set (d.Space univ) := (d.forget univ) ⁻¹' d.core
  let U : Set (Set (d.Space univ)) :=
    insert U₀ (range fun z : (d.coreᶜ : Set X) ↦ (d.forget univ) ⁻¹' (d.core ∪ {z.val}))
  have hUo : ∀ u ∈ U, IsOpen u := by
    rintro u (rfl | ⟨z, rfl⟩)
    · exact d.isOpen_core.preimage (d.continuous_forget univ)
    · exact hUz_open z
  have hUcov : ⋃₀ U = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : d.forget univ x ∈ d.core
    · exact mem_sUnion.mpr ⟨U₀, mem_insert _ _, hx⟩
    · exact mem_sUnion.mpr ⟨(d.forget univ) ⁻¹' (d.core ∪ {d.forget univ x}),
        mem_insert_of_mem _ ⟨⟨d.forget univ x, hx⟩, rfl⟩, Or.inr rfl⟩
  obtain ⟨V, hVo, hVcov, hVpf, hVref⟩ := hmc.pointFinite_refinement U hUo hUcov
  have hpickV : ∀ z : (d.coreᶜ : Set X), ∃ v : V, (d.forget univ).symm z.val ∈ v.val := fun z ↦ by
    obtain ⟨v, hvV, hzv⟩ := mem_sUnion.mp (hVcov ▸ mem_univ ((d.forget univ).symm z.val))
    exact ⟨⟨v, hvV⟩, hzv⟩
  choose v hv_mem using hpickV
  have hv_inj : Function.Injective v := by
    intro z₁ z₂ heq
    obtain ⟨u, huU, hvu⟩ := hVref (v z₁).val (v z₁).property
    have h1 : (d.forget univ).symm z₁.val ∈ u := hvu (hv_mem z₁)
    have h2 : (d.forget univ).symm z₂.val ∈ u := hvu (heq ▸ hv_mem z₂)
    rcases huU with rfl | ⟨w, rfl⟩
    · exact (z₁.property h1).elim
    · rcases h1 with h1c | h1w
      · exact (z₁.property h1c).elim
      · rcases h2 with h2c | h2w
        · exact (z₂.property h2c).elim
        · exact Subtype.ext (h1w.trans h2w.symm)
  have hpickW : ∀ z : (d.coreᶜ : Set X),
      ∃ w : (d.core : Set X), (d.forget univ).symm w.val ∈ (v z).val := by
    intro z
    obtain ⟨O, hOo, hzO, H, hH, _, _, hsub⟩ :=
      hVo (v z).val (v z).property ((d.forget univ).symm z.val) (hv_mem z)
    obtain ⟨y, hyH, hyO, hyC⟩ :=
      (d.dense_mem hH).exists_mem_open (hOo.inter d.isOpen_core)
        (d.dense_core.inter_open_nonempty O hOo ⟨z.val, hzO⟩)
    exact ⟨⟨y, hyC⟩, hsub ⟨hyO, hyH⟩⟩
  choose w hw using hpickW
  have hfin : ∀ y : (d.core : Set X), (w ⁻¹' {y}).Finite := fun y ↦ by
    have hsub : v '' (w ⁻¹' {y}) ⊆
        {u : V | (d.forget univ).symm y.val ∈ (u : Set (d.Space univ))} := by
      rintro _ ⟨z, hzy, rfl⟩
      exact (mem_singleton_iff.mp hzy) ▸ hw z
    exact ((hVpf ((d.forget univ).symm y.val)).subset hsub).of_finite_image hv_inj.injOn
  have hle : #(d.coreᶜ : Set X) ≤ #(d.core : Set X) * ℵ₀ := by
    have h1 : #(d.coreᶜ : Set X) =
        #(Σ y : (d.core : Set X), (w ⁻¹' {y} : Set (d.coreᶜ : Set X))) := by
      refine Cardinal.mk_congr ⟨fun z ↦ ⟨w z, ⟨z, rfl⟩⟩, fun p ↦ p.2.val, fun _ ↦ rfl, ?_⟩
      rintro ⟨y, ⟨z, hzy⟩⟩
      cases hzy
      rfl
    rw [h1, Cardinal.mk_sigma]
    calc
      Cardinal.sum (fun y : (d.core : Set X) ↦ #(w ⁻¹' {y} : Set (d.coreᶜ : Set X)))
          ≤ Cardinal.sum (fun _ : (d.core : Set X) ↦ ℵ₀) := by
            refine Cardinal.sum_le_sum _ _ fun y ↦ ?_
            have : Finite (w ⁻¹' {y} : Set (d.coreᶜ : Set X)) := (hfin y).to_subtype
            exact (Cardinal.mk_lt_aleph0 (α := (w ⁻¹' {y} : Set (d.coreᶜ : Set X)))).le
      _ = #(d.core : Set X) * ℵ₀ := by simp only [Cardinal.sum_const, Cardinal.lift_eq_id, id_eq]
  exact hcard.not_ge hle

end DenseFilterExpansion

/-! ### Part 4: Cardinality and pseudocompactness helpers for `Swingle` -/

section SwingleHelpers

/-- `Swingle.Space` is not all of `MillerPlane.carrier`. -/
private theorem exists_notMem_swingle : ∃ q : MillerPlane.carrier, q ∉ Swingle.underlyingSet := by
  by_contra! hall
  have heq : Swingle.underlyingSet = univ := eq_univ_of_forall hall
  have : CompactSpace MillerPlane.carrier :=
    isCompact_iff_compactSpace.mp MillerPlane.isCompact_carrier
  have hcomp : IsCompact Swingle.underlyingSet := by
    rw [heq]
    exact isCompact_univ
  have hdens : Dense Swingle.underlyingSet := MillerCH.seed_dense.mono subset_union_left
  have : CompactSpace Swingle.Space := isCompact_iff_compactSpace.mp hcomp
  have hnotcm : ¬IsCompletelyMetrizableSpace Swingle.Space := by
    apply MillerPlane.not_isCompletelyMetrizableSpace_of_dense_countable_composant_intersections
      hdens
    intro q
    rw [Swingle.underlyingSet, union_inter_distrib_right]
    refine (MillerCH.seed_countable.mono inter_subset_left).union ?_
    apply Set.Subsingleton.countable
    rintro _ ⟨⟨A, rfl⟩, hA⟩ _ ⟨⟨B, rfl⟩, hB⟩
    have heq' := Quotient.sound (s := MillerPlane.indecomposable_carrier.composantSetoid)
      (MillerPlane.indecomposable_carrier.mem_composant_trans
        (mem_composant_symm hA) hB)
    exact congrArg Swingle.point (Swingle.assignment.injective
      ((Swingle.exists_point A).choose_spec.2.symm.trans
        (heq'.trans (Swingle.exists_point B).choose_spec.2)))
  exact hnotcm inferInstance

/-- `RadialGraph Swingle.basePoint D` is not pseudocompact. -/
theorem radialGraph_swingle_not_pseudocompact {D : Type} [TopologicalSpace D]
    [Nonempty D] [SeparableSpace D] :
    ¬PseudocompactSpace (RadialGraph Swingle.basePoint D) := by
  obtain ⟨q, hqnot⟩ := exists_notMem_swingle
  let f : C(RadialGraph Swingle.basePoint D, ℝ) :=
    ⟨fun z ↦ 1 / dist (RadialGraph.proj z).val q, by
      refine continuous_const.div ?_ fun z ↦ ?_
      · exact (continuous_subtypeVal.comp RadialGraph.continuous_proj).dist continuous_const
      · refine (dist_pos.mpr fun h ↦ hqnot ?_).ne'
        rw [← h]
        exact (RadialGraph.proj z).property⟩
  intro hp
  obtain ⟨M, hM⟩ := (hp.bddAbove_and_bddBelow_range f).1
  have hdens : Dense Swingle.underlyingSet := MillerCH.seed_dense.mono subset_union_left
  let ε : ℝ := min (1 / (max M 0 + 1)) (dist Swingle.basePoint.val q)
  have hε_pos : 0 < ε := lt_min (by positivity)
    (dist_pos.mpr fun h ↦ hqnot (by rw [← h]; exact Swingle.basePoint.property))
  obtain ⟨x, hxball, hxS⟩ := mem_closure_iff.mp (hdens q)
    (Metric.ball q ε) Metric.isOpen_ball (Metric.mem_ball_self hε_pos)
  have hxne : (⟨x, hxS⟩ : Swingle.Space) ≠ Swingle.basePoint := by
    intro heq
    have hlt : dist x q < dist Swingle.basePoint.val q :=
      (Metric.mem_ball.mp hxball).trans_le (min_le_right _ _)
    have hxe : x = Swingle.basePoint.val := congrArg Subtype.val heq
    rw [hxe] at hlt
    exact lt_irrefl _ hlt
  have hdist_pos : 0 < dist x q := dist_pos.mpr fun h ↦ hqnot (by rwa [← h])
  have hdist_lt : dist x q < 1 / (max M 0 + 1) :=
    (Metric.mem_ball.mp hxball).trans_le (min_le_left _ _)
  have hgt : max M 0 + 1 < 1 / dist x q := by
    rw [lt_div_iff₀ hdist_pos]
    have := (lt_div_iff₀ (show (0 : ℝ) < max M 0 + 1 by positivity)).mp hdist_lt
    linarith
  have hle : f (RadialGraph.graph (p := Swingle.basePoint) (D := D) ⟨⟨x, hxS⟩, hxne⟩) ≤ M :=
    hM (mem_range_self _)
  change 1 / dist x q ≤ M at hle
  linarith [le_max_left M 0]

/-- `#Swingle.Space ≤ 𝔠`. -/
private theorem cardinal_swingle_le_continuum : #Swingle.Space ≤ 𝔠 := by
  have h1 : #Swingle.Space ≤ #MillerPlane.carrier :=
    Cardinal.mk_le_of_injective Subtype.val_injective
  have h2 : #MillerPlane.carrier ≤ #(ℝ × ℝ) :=
    Cardinal.mk_le_of_injective Subtype.val_injective
  have h3 : #(ℝ × ℝ) = 𝔠 := by simp only [Cardinal.mk_prod, Cardinal.lift_eq_id, Cardinal.mk_real,
      id_eq, Cardinal.continuum_mul_self]
  exact h1.trans (h2.trans h3.le)

/-- `#(RadialGraph Swingle.basePoint D) ≤ 2 ^ 𝔠` whenever `#D ≤ 2 ^ 𝔠`. -/
private theorem cardinal_radialGraph_le {D : Type} [TopologicalSpace D]
    [Nonempty D] [SeparableSpace D] (hD : #D ≤ 2 ^ 𝔠) :
    #(RadialGraph Swingle.basePoint D) ≤ 2 ^ 𝔠 := by
  let e : RadialGraph Swingle.basePoint D → Swingle.Space ⊕ D := fun z ↦
    if h : z.val.1 = Swingle.basePoint then
      Sum.inr ((RadialGraph.mem_range_fibre_iff z).mpr h).choose
    else Sum.inl z.val.1
  have hinj : Function.Injective e := by
    intro a b hab
    by_cases ha : a.val.1 = Swingle.basePoint <;> by_cases hb : b.val.1 = Swingle.basePoint
    · simp only [e, dite_eq_left ha, dite_eq_left hb, Sum.inr.injEq] at hab
      have hae := ((RadialGraph.mem_range_fibre_iff a).mpr ha).choose_spec
      have hbe := ((RadialGraph.mem_range_fibre_iff b).mpr hb).choose_spec
      rw [← hae, ← hbe, hab]
    · simp only [e, dite_eq_left ha, dite_eq_right hb] at hab; cases hab
    · simp only [e, dite_eq_right ha, dite_eq_left hb] at hab; cases hab
    · simp only [e, dite_eq_right ha, dite_eq_right hb, Sum.inl.injEq] at hab
      obtain ⟨xa, rfl⟩ := (RadialGraph.mem_range_graph_iff a).mpr ha
      obtain ⟨xb, rfl⟩ := (RadialGraph.mem_range_graph_iff b).mpr hb
      exact congrArg RadialGraph.graph (Subtype.ext hab)
  calc
    #(RadialGraph Swingle.basePoint D) ≤ #(Swingle.Space ⊕ D) := Cardinal.mk_le_of_injective hinj
    _ = #Swingle.Space + #D := by simp only [Cardinal.mk_sum, Cardinal.lift_eq_id, id_eq]
    _ ≤ 2 ^ 𝔠 + 2 ^ 𝔠 :=
      add_le_add (cardinal_swingle_le_continuum.trans (Cardinal.cantor 𝔠).le) hD
    _ = 2 ^ 𝔠 := Cardinal.add_eq_left (Cardinal.aleph0_le_continuum.trans (Cardinal.cantor 𝔠).le)
      le_rfl

/-- `2 ^ 𝔠 ≤ #(RadialGraph Swingle.basePoint D)` whenever `2 ^ 𝔠 ≤ #D`. -/
private theorem two_power_continuum_le_radialGraph {D : Type} [TopologicalSpace D]
    [Nonempty D] [SeparableSpace D] (hD : 2 ^ 𝔠 ≤ #D) :
    2 ^ 𝔠 ≤ #(RadialGraph Swingle.basePoint D) :=
  hD.trans (Cardinal.mk_le_of_injective RadialGraph.fibre_injective)

/-- `Swingle.graphCore D` has cardinality at most `𝔠`, while its complement has cardinality at
least `2 ^ 𝔠` whenever `2 ^ 𝔠 ≤ #D`. -/
private theorem cardinal_graphCore_lt_compl {D : Type} [TopologicalSpace D]
    [Nonempty D] [SeparableSpace D] [T2Space D] [TotallyDisconnectedSpace D]
    (hD : 2 ^ 𝔠 ≤ #D) :
    #((Swingle.graphData D).core : Set (RadialGraph Swingle.basePoint D)) * ℵ₀ <
      #((Swingle.graphData D).coreᶜ : Set (RadialGraph Swingle.basePoint D)) := by
  have hcore :
      #((Swingle.graphData D).core : Set (RadialGraph Swingle.basePoint D)) ≤ 𝔠 := by
    have hinj : Function.Injective
        (fun z : ((Swingle.graphData D).core : Set (RadialGraph Swingle.basePoint D)) ↦
          RadialGraph.proj z.val) := by
      rintro ⟨a, ha⟩ ⟨b, hb⟩ hab
      rw [Swingle.graphData_core] at ha hb
      have ha' : a.val.1 ≠ Swingle.basePoint := (RadialGraph.mem_range_graph_iff a).mp ha
      have hb' : b.val.1 ≠ Swingle.basePoint := (RadialGraph.mem_range_graph_iff b).mp hb
      obtain ⟨xa, hxa⟩ := (RadialGraph.mem_range_graph_iff a).mpr ha'
      obtain ⟨xb, hxb⟩ := (RadialGraph.mem_range_graph_iff b).mpr hb'
      have hxab : xa.val = xb.val := by
        change RadialGraph.proj (RadialGraph.graph (p := Swingle.basePoint) (D := D) xa) =
          RadialGraph.proj (RadialGraph.graph (p := Swingle.basePoint) (D := D) xb)
        rw [hxa, hxb]
        exact hab
      apply Subtype.ext
      change a = b
      rw [← hxa, ← hxb]
      exact congrArg RadialGraph.graph (Subtype.ext hxab)
    exact (Cardinal.mk_le_of_injective hinj).trans cardinal_swingle_le_continuum
  have hcompl :
      2 ^ 𝔠 ≤ #((Swingle.graphData D).coreᶜ : Set (RadialGraph Swingle.basePoint D)) := by
    let f : D → ((Swingle.graphData D).coreᶜ : Set (RadialGraph Swingle.basePoint D)) := fun d ↦
      ⟨RadialGraph.fibre d, by
        rw [mem_compl_iff, Swingle.graphData_core, RadialGraph.mem_range_graph_iff]
        exact not_not.mpr rfl⟩
    have hinj : Function.Injective f := fun _ _ h ↦
      RadialGraph.fibre_injective (congrArg Subtype.val h)
    exact hD.trans (Cardinal.mk_le_of_injective hinj)
  calc
    #((Swingle.graphData D).core : Set (RadialGraph Swingle.basePoint D)) * ℵ₀
        ≤ 𝔠 * ℵ₀ := mul_le_mul_of_nonneg_right hcore zero_le
    _ = 𝔠 := Cardinal.mul_eq_left Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum
      (by simp)
    _ < 2 ^ 𝔠 := Cardinal.cantor 𝔠
    _ ≤ #((Swingle.graphData D).coreᶜ : Set (RadialGraph Swingle.basePoint D)) := hcompl

private theorem cardinal_arensSquare_le : #ArensSquare ≤ 2 ^ 𝔠 :=
  (Cardinal.mk_le_aleph0 (α := ArensSquare)).trans
    (Cardinal.aleph0_le_continuum.trans (Cardinal.cantor 𝔠).le)

private theorem cardinal_scottArensSquare_le : #ScottArensSquare ≤ 2 ^ 𝔠 :=
  (Cardinal.mk_le_aleph0 (α := ScottArensSquare)).trans
    (Cardinal.aleph0_le_continuum.trans (Cardinal.cantor 𝔠).le)

private theorem cardinal_sum_naturals_le {Y : Type} (hY : #Y ≤ 2 ^ 𝔠) :
    #(NaturalsContinuumPower ⊕ Y) ≤ 2 ^ 𝔠 := by
  rw [Cardinal.mk_sum, Cardinal.lift_uzero, Cardinal.lift_uzero, NaturalsContinuumPower.cardinality]
  calc
    2 ^ 𝔠 + #Y ≤ 2 ^ 𝔠 + 2 ^ 𝔠 := add_le_add_right hY (2 ^ 𝔠)
    _ = 2 ^ 𝔠 := Cardinal.add_eq_left (Cardinal.aleph0_le_continuum.trans (Cardinal.cantor 𝔠).le)
      le_rfl

private theorem two_power_continuum_le_sum_naturals {Y : Type} :
    2 ^ 𝔠 ≤ #(NaturalsContinuumPower ⊕ Y) := by
  rw [← NaturalsContinuumPower.cardinality]
  exact Cardinal.mk_le_of_injective Sum.inl_injective

private theorem radialGraph_not_countablyMetacompact {D : Type} [TopologicalSpace D]
    [Nonempty D] [SeparableSpace D] (h : ¬CountablyMetacompactSpace D) :
    ¬CountablyMetacompactSpace (RadialGraph Swingle.basePoint D) := fun _ ↦
  h (RadialGraph.isClosedEmbedding_fibre
    (p := Swingle.basePoint) (D := D)).countablyMetacompactSpace

private theorem not_cm_sum_naturals {Y : Type} [TopologicalSpace Y] :
    ¬CountablyMetacompactSpace (NaturalsContinuumPower ⊕ Y) := fun _ ↦
  NaturalsPowerMetacompact.not_countablyMetacompactContinuum
    (IsClosedEmbedding.inl (X := NaturalsContinuumPower) (Y := Y)).countablyMetacompactSpace

private theorem swingle_local_isClosedEmbedding_fibre {D : Type} [TopologicalSpace D]
    [Nonempty D] [SeparableSpace D] [T2Space D] [TotallyDisconnectedSpace D] :
    IsClosedEmbedding (((Swingle.graphData D).forget (Swingle.graphData D).core).symm ∘
      (RadialGraph.fibre (p := Swingle.basePoint) (D := D))) := by
  refine (Swingle.graphData D).isClosedEmbedding_lift (Swingle.graphData D).core
    (RadialGraph.isClosedEmbedding_fibre (p := Swingle.basePoint) (D := D)) fun y hy ↦ ?_
  rw [Swingle.graphData_core] at hy
  exact (RadialGraph.mem_range_graph_iff _).mp hy rfl

end SwingleHelpers

/-! ### Part 5: Concrete declarations for the 8 Miller–Nyikos blow-up spaces -/

-- 1. MillerNyikosBlowUp (3 assertions)
namespace MillerNyikosBlowUp

theorem separableSpace (hdiam : Diamond) : SeparableSpace (MillerNyikosBlowUp hdiam) :=
  millerConeBlowUp_separableSpace

theorem firstCountableTopology (hdiam : Diamond) :
    FirstCountableTopology (MillerNyikosBlowUp hdiam) :=
  millerConeBlowUp_firstCountableTopology

theorem hasCountableDispersionSet (hdiam : Diamond) :
    HasCountableDispersionSet (MillerNyikosBlowUp hdiam) :=
  millerConeBlowUp_hasCountableDispersionSet

end MillerNyikosBlowUp

-- 2. MillerNyikosCantorBlowUp (5 assertions)
namespace MillerNyikosCantorBlowUp

theorem separableSpace (hdiam : Diamond) : SeparableSpace (MillerNyikosCantorBlowUp hdiam) :=
  millerConeBlowUp_separableSpace

theorem not_cardinalityContinuum (hdiam : Diamond) :
    ¬(#(MillerNyikosCantorBlowUp hdiam) = 𝔠) := by
  intro heq
  have hinj : Function.Injective
      (MillerConeBlowUp.fibre (hCH := hdiam.continuum_hypothesis)
        (D := NyikosDowker.Space hdiam ⊕ CantorContinuumCube) ∘ Sum.inr) :=
    MillerConeBlowUp.fibre_injective.comp Sum.inr_injective
  have hle : #CantorContinuumCube ≤ #(MillerNyikosCantorBlowUp hdiam) :=
    Cardinal.mk_le_of_injective hinj
  have hcard : #CantorContinuumCube = 2 ^ 𝔠 := by
    change #(ℝ → Bool) = 2 ^ 𝔠
    simp only [Cardinal.mk_pi, Cardinal.mk_fintype, Fintype.card_bool, Nat.cast_ofNat,
        Cardinal.prod_const, Cardinal.lift_eq_id, id_eq, Cardinal.mk_real]
  rw [hcard, heq] at hle
  exact (Cardinal.cantor 𝔠).not_ge hle

theorem not_sequentiallyDiscreteSpace (hdiam : Diamond) :
    ¬SequentiallyDiscreteSpace (MillerNyikosCantorBlowUp hdiam) :=
  millerConeBlowUp_not_sequentiallyDiscreteSpace

theorem not_countablyTightSpace (hdiam : Diamond) :
    ¬CountablyTightSpace (MillerNyikosCantorBlowUp hdiam) :=
  not_countablyTightSpace_of_isInducing
    (MillerConeBlowUp.isClosedEmbedding_fibre.isEmbedding.comp IsEmbedding.inr).isInducing
    not_countablyTightSpace_cantorContinuumCube

theorem hasCountableDispersionSet (hdiam : Diamond) :
    HasCountableDispersionSet (MillerNyikosCantorBlowUp hdiam) := by
  let _ : TotallyDisconnectedSpace (NyikosDowker.Space hdiam ⊕ CantorContinuumCube) :=
    totallyDisconnectedSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  exact millerConeBlowUp_hasCountableDispersionSet

end MillerNyikosCantorBlowUp

-- 3. MillerNyikosSorgenfreyBlowUp (4 assertions)
namespace MillerNyikosSorgenfreyBlowUp

theorem separableSpace (hdiam : Diamond) : SeparableSpace (MillerNyikosSorgenfreyBlowUp hdiam) :=
  millerConeBlowUp_separableSpace

theorem firstCountableTopology (hdiam : Diamond) :
    FirstCountableTopology (MillerNyikosSorgenfreyBlowUp hdiam) :=
  millerConeBlowUp_firstCountableTopology

theorem hasCountableDispersionSet (hdiam : Diamond) :
    HasCountableDispersionSet (MillerNyikosSorgenfreyBlowUp hdiam) := by
  let _ : TotallyDisconnectedSpace (NyikosDowker.Space hdiam ⊕ (SorgenfreyLine × SorgenfreyLine)) :=
    totallyDisconnectedSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  exact millerConeBlowUp_hasCountableDispersionSet

theorem not_pseudocompactSpace (hdiam : Diamond) :
    ¬PseudocompactSpace (MillerNyikosSorgenfreyBlowUp hdiam) :=
  millerConeBlowUp_not_pseudocompactSpace

end MillerNyikosSorgenfreyBlowUp

-- 4. MillerNyikosDeletedCorkscrewBlowUp (4 assertions)
namespace MillerNyikosDeletedCorkscrewBlowUp

theorem separableSpace (hdiam : Diamond) :
    SeparableSpace (MillerNyikosDeletedCorkscrewBlowUp hdiam) :=
  millerConeBlowUp_separableSpace

theorem firstCountableTopology (hdiam : Diamond) :
    FirstCountableTopology (MillerNyikosDeletedCorkscrewBlowUp hdiam) := by
  let _ : FirstCountableTopology (SorgenfreyCorkscrew hdiam.continuum_hypothesis) :=
    firstCountableTopology_doubleJones _
  exact millerConeBlowUp_firstCountableTopology

theorem hasCountableDispersionSet (hdiam : Diamond) :
    HasCountableDispersionSet (MillerNyikosDeletedCorkscrewBlowUp hdiam) := by
  let _ : TotallyDisconnectedSpace
      (NyikosDowker.Space hdiam ⊕ DeletedSorgenfreyCorkscrew hdiam.continuum_hypothesis) :=
    totallyDisconnectedSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  exact millerConeBlowUp_hasCountableDispersionSet

theorem not_pseudocompactSpace (hdiam : Diamond) :
    ¬PseudocompactSpace (MillerNyikosDeletedCorkscrewBlowUp hdiam) :=
  millerConeBlowUp_not_pseudocompactSpace

end MillerNyikosDeletedCorkscrewBlowUp

-- 5. MillerNyikosCorkscrewBlowUp (4 assertions)
namespace MillerNyikosCorkscrewBlowUp

theorem separableSpace (hdiam : Diamond) :
    SeparableSpace (MillerNyikosCorkscrewBlowUp hdiam) :=
  millerConeBlowUp_separableSpace

theorem firstCountableTopology (hdiam : Diamond) :
    FirstCountableTopology (MillerNyikosCorkscrewBlowUp hdiam) := by
  let _ : FirstCountableTopology (SorgenfreyCorkscrew hdiam.continuum_hypothesis) :=
    firstCountableTopology_doubleJones _
  exact millerConeBlowUp_firstCountableTopology

theorem hasCountableDispersionSet (hdiam : Diamond) :
    HasCountableDispersionSet (MillerNyikosCorkscrewBlowUp hdiam) := by
  let _ : TotallyDisconnectedSpace
      (NyikosDowker.Space hdiam ⊕ SorgenfreyCorkscrew hdiam.continuum_hypothesis) :=
    totallyDisconnectedSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  exact millerConeBlowUp_hasCountableDispersionSet

theorem not_pseudocompactSpace (hdiam : Diamond) :
    ¬PseudocompactSpace (MillerNyikosCorkscrewBlowUp hdiam) :=
  millerConeBlowUp_not_pseudocompactSpace

end MillerNyikosCorkscrewBlowUp

-- 6. MillerNyikosRationalKBlowUp (5 assertions)
namespace MillerNyikosRationalKBlowUp

theorem separableSpace (hdiam : Diamond) :
    SeparableSpace (MillerNyikosRationalKBlowUp hdiam) :=
  millerConeBlowUp_separableSpace

theorem firstCountableTopology (hdiam : Diamond) :
    FirstCountableTopology (MillerNyikosRationalKBlowUp hdiam) := by
  let _ : FirstCountableTopology RationalKSpace := firstCountableTopology_rationalKSpace
  exact millerConeBlowUp_firstCountableTopology

theorem hasCountableDispersionSet (hdiam : Diamond) :
    HasCountableDispersionSet (MillerNyikosRationalKBlowUp hdiam) := by
  let _ : TotallyDisconnectedSpace (NyikosDowker.Space hdiam ⊕ RationalKSpace) :=
    totallyDisconnectedSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  exact millerConeBlowUp_hasCountableDispersionSet

theorem not_pseudocompactSpace (hdiam : Diamond) :
    ¬PseudocompactSpace (MillerNyikosRationalKBlowUp hdiam) :=
  millerConeBlowUp_not_pseudocompactSpace

theorem not_lindelofSpace (hdiam : Diamond) :
    ¬LindelofSpace (MillerNyikosRationalKBlowUp hdiam) :=
  not_lindelofSpace_of_isClosedEmbedding
    (MillerConeBlowUp.isClosedEmbedding_fibre.comp IsClosedEmbedding.inl)
    (not_lindelofSpace_nyikos hdiam)

end MillerNyikosRationalKBlowUp

-- 7. MillerNyikosUrysohnBlowUp (5 assertions)
namespace MillerNyikosUrysohnBlowUp

theorem separableSpace (hdiam : Diamond) :
    SeparableSpace (MillerNyikosUrysohnBlowUp hdiam) :=
  millerConeBlowUp_separableSpace

theorem firstCountableTopology (hdiam : Diamond) :
    FirstCountableTopology (MillerNyikosUrysohnBlowUp hdiam) := by
  let _ : FirstCountableTopology (SorgenfreyCorkscrew hdiam.continuum_hypothesis) :=
    firstCountableTopology_doubleJones _
  let _ : FirstCountableTopology RationalKSpace := firstCountableTopology_rationalKSpace
  exact millerConeBlowUp_firstCountableTopology

theorem hasCountableDispersionSet (hdiam : Diamond) :
    HasCountableDispersionSet (MillerNyikosUrysohnBlowUp hdiam) := by
  let _ : TotallyDisconnectedSpace
      (SorgenfreyCorkscrew hdiam.continuum_hypothesis ⊕ RationalKSpace) :=
    totallyDisconnectedSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  let _ : TotallyDisconnectedSpace
      (NyikosDowker.Space hdiam ⊕
        (SorgenfreyCorkscrew hdiam.continuum_hypothesis ⊕ RationalKSpace)) :=
    totallyDisconnectedSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  exact millerConeBlowUp_hasCountableDispersionSet

theorem not_pseudocompactSpace (hdiam : Diamond) :
    ¬PseudocompactSpace (MillerNyikosUrysohnBlowUp hdiam) :=
  millerConeBlowUp_not_pseudocompactSpace

theorem not_lindelofSpace (hdiam : Diamond) :
    ¬LindelofSpace (MillerNyikosUrysohnBlowUp hdiam) :=
  not_lindelofSpace_of_isClosedEmbedding
    (MillerConeBlowUp.isClosedEmbedding_fibre.comp IsClosedEmbedding.inl)
    (not_lindelofSpace_nyikos hdiam)

end MillerNyikosUrysohnBlowUp

-- 8. MillerNyikosNonUrysohnBlowUp (6 assertions)
namespace MillerNyikosNonUrysohnBlowUp

theorem separableSpace (hdiam : Diamond) :
    SeparableSpace (MillerNyikosNonUrysohnBlowUp hdiam) :=
  millerConeBlowUp_separableSpace

theorem firstCountableTopology (hdiam : Diamond) :
    FirstCountableTopology (MillerNyikosNonUrysohnBlowUp hdiam) :=
  millerConeBlowUp_firstCountableTopology

theorem hasCountableDispersionSet (hdiam : Diamond) :
    HasCountableDispersionSet (MillerNyikosNonUrysohnBlowUp hdiam) := by
  let _ : TotallyDisconnectedSpace (NyikosDowker.Space hdiam ⊕ NonUrysohn) :=
    totallyDisconnectedSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  exact millerConeBlowUp_hasCountableDispersionSet

theorem not_pseudocompactSpace (hdiam : Diamond) :
    ¬PseudocompactSpace (MillerNyikosNonUrysohnBlowUp hdiam) :=
  millerConeBlowUp_not_pseudocompactSpace

theorem not_lindelofSpace (hdiam : Diamond) :
    ¬LindelofSpace (MillerNyikosNonUrysohnBlowUp hdiam) :=
  not_lindelofSpace_of_isClosedEmbedding
    (MillerConeBlowUp.isClosedEmbedding_fibre.comp IsClosedEmbedding.inl)
    (not_lindelofSpace_nyikos hdiam)

theorem semiregularSpace (hdiam : Diamond) :
    SemiregularSpace (MillerNyikosNonUrysohnBlowUp hdiam) := by
  let _ : SemiregularSpace (NyikosDowker.Space hdiam ⊕ NonUrysohn) := semiregularSpace_sum
  exact millerConeBlowUp_semiregularSpace

end MillerNyikosNonUrysohnBlowUp

/-! ### Part 6: Concrete declarations for the 6 Swingle expansion spaces -/

local instance : SeparableSpace NaturalsContinuumPower := NaturalsContinuumPower.separableSpace

private theorem radialGraph_separable {D : Type} [TopologicalSpace D]
    [Nonempty D] [SeparableSpace D] :
    SeparableSpace (RadialGraph Swingle.basePoint D) :=
  RadialGraph.denseRange_graph.separableSpace RadialGraph.isOpenEmbedding_graph.continuous

-- 9. SwinglePowerLocal (9 assertions)
namespace SwinglePowerLocal

theorem countableChainCondition :
    ∀ S : Set (Set SwinglePowerLocal), (∀ u ∈ S, IsOpen u ∧ u.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  let _ : SeparableSpace (RadialGraph Swingle.basePoint NaturalsContinuumPower) :=
    radialGraph_separable
  exact denseFilterExpansion_ccc _ _

theorem not_cardinalityContinuum : ¬(#SwinglePowerLocal = 𝔠) := by
  intro heq
  have hle : 2 ^ 𝔠 ≤ #SwinglePowerLocal :=
    two_power_continuum_le_radialGraph NaturalsContinuumPower.cardinality.ge
  rw [heq] at hle
  exact (Cardinal.cantor 𝔠).not_ge hle

theorem cardinalityAtMostTwoToContinuum : #SwinglePowerLocal ≤ 2 ^ 𝔠 :=
  cardinal_radialGraph_le NaturalsContinuumPower.cardinality.le

theorem not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace SwinglePowerLocal :=
  not_sequentiallyDiscreteSpace_of_continuous_injective
    swingle_local_isClosedEmbedding_fibre.continuous
    swingle_local_isClosedEmbedding_fibre.injective
    NaturalsContinuumPower.not_sequentiallyDiscreteSpace

theorem not_countablyTightSpace : ¬CountablyTightSpace SwinglePowerLocal :=
  not_countablyTightSpace_of_isInducing
    swingle_local_isClosedEmbedding_fibre.isInducing
    not_countablyTightSpace_naturalsContinuumPower

theorem not_lindelofSpace : ¬LindelofSpace SwinglePowerLocal :=
  not_lindelofSpace_of_isClosedEmbedding
    swingle_local_isClosedEmbedding_fibre
    not_lindelofSpace_naturalsContinuumPower

theorem not_pseudocompactSpace : ¬PseudocompactSpace SwinglePowerLocal :=
  denseFilterExpansion_not_pseudocompact _ _ radialGraph_swingle_not_pseudocompact

theorem not_secondCategory : ¬¬IsMeagre (univ : Set SwinglePowerLocal) :=
  not_not.mpr (denseFilterExpansion_isMeagre _ _ Subset.rfl)

theorem not_semiregularSpace : ¬SemiregularSpace SwinglePowerLocal :=
  denseFilterExpansion_not_semiregular _ _ Subset.rfl (Swingle.graphData _).isOpen_core

end SwinglePowerLocal

-- 10. SwinglePowerGlobal (9 assertions)
namespace SwinglePowerGlobal

theorem countableChainCondition :
    ∀ S : Set (Set SwinglePowerGlobal), (∀ u ∈ S, IsOpen u ∧ u.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  let _ : SeparableSpace (RadialGraph Swingle.basePoint NaturalsContinuumPower) :=
    radialGraph_separable
  exact denseFilterExpansion_ccc _ _

theorem not_cardinalityContinuum : ¬(#SwinglePowerGlobal = 𝔠) := by
  intro heq
  have hle : 2 ^ 𝔠 ≤ #SwinglePowerGlobal :=
    two_power_continuum_le_radialGraph NaturalsContinuumPower.cardinality.ge
  rw [heq] at hle
  exact (Cardinal.cantor 𝔠).not_ge hle

theorem cardinalityAtMostTwoToContinuum : #SwinglePowerGlobal ≤ 2 ^ 𝔠 :=
  cardinal_radialGraph_le NaturalsContinuumPower.cardinality.le

theorem anticompactSpace : AnticompactSpace SwinglePowerGlobal :=
  denseFilterExpansion_anticompact _

theorem not_pseudocompactSpace : ¬PseudocompactSpace SwinglePowerGlobal :=
  denseFilterExpansion_not_pseudocompact _ _ radialGraph_swingle_not_pseudocompact

theorem not_secondCategory : ¬¬IsMeagre (univ : Set SwinglePowerGlobal) :=
  not_not.mpr (denseFilterExpansion_isMeagre _ _ (subset_univ _))

theorem not_semiregularSpace : ¬SemiregularSpace SwinglePowerGlobal :=
  denseFilterExpansion_not_semiregular _ _ (subset_univ _) isOpen_univ

theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace SwinglePowerGlobal :=
  denseFilterExpansion_not_countablyParacompact _
    (radialGraph_not_countablyMetacompact
      NaturalsPowerMetacompact.not_countablyMetacompactContinuum)

theorem not_metacompactSpace : ¬MetacompactSpace SwinglePowerGlobal :=
  denseFilterExpansion_not_metacompact _
    (cardinal_graphCore_lt_compl NaturalsContinuumPower.cardinality.ge)

end SwinglePowerGlobal

-- 11. SwingleArensLocal (9 assertions)
namespace SwingleArensLocal

theorem countableChainCondition :
    ∀ S : Set (Set SwingleArensLocal), (∀ u ∈ S, IsOpen u ∧ u.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  let _ : SeparableSpace (RadialGraph Swingle.basePoint (NaturalsContinuumPower ⊕ ArensSquare)) :=
    radialGraph_separable
  exact denseFilterExpansion_ccc _ _

theorem not_cardinalityContinuum : ¬(#SwingleArensLocal = 𝔠) := by
  intro heq
  have hle : 2 ^ 𝔠 ≤ #SwingleArensLocal :=
    two_power_continuum_le_radialGraph two_power_continuum_le_sum_naturals
  rw [heq] at hle
  exact (Cardinal.cantor 𝔠).not_ge hle

theorem cardinalityAtMostTwoToContinuum : #SwingleArensLocal ≤ 2 ^ 𝔠 :=
  cardinal_radialGraph_le (cardinal_sum_naturals_le cardinal_arensSquare_le)

theorem not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace SwingleArensLocal :=
  not_sequentiallyDiscreteSpace_of_continuous_injective
    (swingle_local_isClosedEmbedding_fibre.comp IsClosedEmbedding.inl).continuous
    (swingle_local_isClosedEmbedding_fibre.comp IsClosedEmbedding.inl).injective
    NaturalsContinuumPower.not_sequentiallyDiscreteSpace

theorem not_countablyTightSpace : ¬CountablyTightSpace SwingleArensLocal :=
  not_countablyTightSpace_of_isInducing
    (swingle_local_isClosedEmbedding_fibre.comp IsClosedEmbedding.inl).isInducing
    not_countablyTightSpace_naturalsContinuumPower

theorem not_lindelofSpace : ¬LindelofSpace SwingleArensLocal :=
  not_lindelofSpace_of_isClosedEmbedding
    (swingle_local_isClosedEmbedding_fibre.comp IsClosedEmbedding.inl)
    not_lindelofSpace_naturalsContinuumPower

theorem not_pseudocompactSpace : ¬PseudocompactSpace SwingleArensLocal :=
  denseFilterExpansion_not_pseudocompact _ _ radialGraph_swingle_not_pseudocompact

theorem not_secondCategory : ¬¬IsMeagre (univ : Set SwingleArensLocal) :=
  not_not.mpr (denseFilterExpansion_isMeagre _ _ Subset.rfl)

theorem not_semiregularSpace : ¬SemiregularSpace SwingleArensLocal :=
  denseFilterExpansion_not_semiregular _ _ Subset.rfl (Swingle.graphData _).isOpen_core

end SwingleArensLocal

-- 12. SwingleArensGlobal (9 assertions)
namespace SwingleArensGlobal

theorem countableChainCondition :
    ∀ S : Set (Set SwingleArensGlobal), (∀ u ∈ S, IsOpen u ∧ u.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  let _ : SeparableSpace (RadialGraph Swingle.basePoint (NaturalsContinuumPower ⊕ ArensSquare)) :=
    radialGraph_separable
  exact denseFilterExpansion_ccc _ _

theorem not_cardinalityContinuum : ¬(#SwingleArensGlobal = 𝔠) := by
  intro heq
  have hle : 2 ^ 𝔠 ≤ #SwingleArensGlobal :=
    two_power_continuum_le_radialGraph two_power_continuum_le_sum_naturals
  rw [heq] at hle
  exact (Cardinal.cantor 𝔠).not_ge hle

theorem cardinalityAtMostTwoToContinuum : #SwingleArensGlobal ≤ 2 ^ 𝔠 :=
  cardinal_radialGraph_le (cardinal_sum_naturals_le cardinal_arensSquare_le)

theorem anticompactSpace : AnticompactSpace SwingleArensGlobal :=
  denseFilterExpansion_anticompact _

theorem not_pseudocompactSpace : ¬PseudocompactSpace SwingleArensGlobal :=
  denseFilterExpansion_not_pseudocompact _ _ radialGraph_swingle_not_pseudocompact

theorem not_secondCategory : ¬¬IsMeagre (univ : Set SwingleArensGlobal) :=
  not_not.mpr (denseFilterExpansion_isMeagre _ _ (subset_univ _))

theorem not_semiregularSpace : ¬SemiregularSpace SwingleArensGlobal :=
  denseFilterExpansion_not_semiregular _ _ (subset_univ _) isOpen_univ

theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace SwingleArensGlobal :=
  denseFilterExpansion_not_countablyParacompact _
    (radialGraph_not_countablyMetacompact not_cm_sum_naturals)

theorem not_metacompactSpace : ¬MetacompactSpace SwingleArensGlobal :=
  denseFilterExpansion_not_metacompact _
    (cardinal_graphCore_lt_compl two_power_continuum_le_sum_naturals)

end SwingleArensGlobal

-- 13. SwingleScottLocal (9 assertions)
namespace SwingleScottLocal

theorem countableChainCondition :
    ∀ S : Set (Set SwingleScottLocal), (∀ u ∈ S, IsOpen u ∧ u.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  let _ : SeparableSpace
      (RadialGraph Swingle.basePoint (NaturalsContinuumPower ⊕ ScottArensSquare)) :=
    radialGraph_separable
  exact denseFilterExpansion_ccc _ _

theorem not_cardinalityContinuum : ¬(#SwingleScottLocal = 𝔠) := by
  intro heq
  have hle : 2 ^ 𝔠 ≤ #SwingleScottLocal :=
    two_power_continuum_le_radialGraph two_power_continuum_le_sum_naturals
  rw [heq] at hle
  exact (Cardinal.cantor 𝔠).not_ge hle

theorem cardinalityAtMostTwoToContinuum : #SwingleScottLocal ≤ 2 ^ 𝔠 :=
  cardinal_radialGraph_le (cardinal_sum_naturals_le cardinal_scottArensSquare_le)

theorem not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace SwingleScottLocal :=
  not_sequentiallyDiscreteSpace_of_continuous_injective
    (swingle_local_isClosedEmbedding_fibre.comp IsClosedEmbedding.inl).continuous
    (swingle_local_isClosedEmbedding_fibre.comp IsClosedEmbedding.inl).injective
    NaturalsContinuumPower.not_sequentiallyDiscreteSpace

theorem not_countablyTightSpace : ¬CountablyTightSpace SwingleScottLocal :=
  not_countablyTightSpace_of_isInducing
    (swingle_local_isClosedEmbedding_fibre.comp IsClosedEmbedding.inl).isInducing
    not_countablyTightSpace_naturalsContinuumPower

theorem not_lindelofSpace : ¬LindelofSpace SwingleScottLocal :=
  not_lindelofSpace_of_isClosedEmbedding
    (swingle_local_isClosedEmbedding_fibre.comp IsClosedEmbedding.inl)
    not_lindelofSpace_naturalsContinuumPower

theorem not_pseudocompactSpace : ¬PseudocompactSpace SwingleScottLocal :=
  denseFilterExpansion_not_pseudocompact _ _ radialGraph_swingle_not_pseudocompact

theorem not_secondCategory : ¬¬IsMeagre (univ : Set SwingleScottLocal) :=
  not_not.mpr (denseFilterExpansion_isMeagre _ _ Subset.rfl)

theorem not_semiregularSpace : ¬SemiregularSpace SwingleScottLocal :=
  denseFilterExpansion_not_semiregular _ _ Subset.rfl (Swingle.graphData _).isOpen_core

end SwingleScottLocal

-- 14. SwingleScottGlobal (9 assertions)
namespace SwingleScottGlobal

theorem countableChainCondition :
    ∀ S : Set (Set SwingleScottGlobal), (∀ u ∈ S, IsOpen u ∧ u.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  let _ : SeparableSpace
      (RadialGraph Swingle.basePoint (NaturalsContinuumPower ⊕ ScottArensSquare)) :=
    radialGraph_separable
  exact denseFilterExpansion_ccc _ _

theorem not_cardinalityContinuum : ¬(#SwingleScottGlobal = 𝔠) := by
  intro heq
  have hle : 2 ^ 𝔠 ≤ #SwingleScottGlobal :=
    two_power_continuum_le_radialGraph two_power_continuum_le_sum_naturals
  rw [heq] at hle
  exact (Cardinal.cantor 𝔠).not_ge hle

theorem cardinalityAtMostTwoToContinuum : #SwingleScottGlobal ≤ 2 ^ 𝔠 :=
  cardinal_radialGraph_le (cardinal_sum_naturals_le cardinal_scottArensSquare_le)

theorem anticompactSpace : AnticompactSpace SwingleScottGlobal :=
  denseFilterExpansion_anticompact _

theorem not_pseudocompactSpace : ¬PseudocompactSpace SwingleScottGlobal :=
  denseFilterExpansion_not_pseudocompact _ _ radialGraph_swingle_not_pseudocompact

theorem not_secondCategory : ¬¬IsMeagre (univ : Set SwingleScottGlobal) :=
  not_not.mpr (denseFilterExpansion_isMeagre _ _ (subset_univ _))

theorem not_semiregularSpace : ¬SemiregularSpace SwingleScottGlobal :=
  denseFilterExpansion_not_semiregular _ _ (subset_univ _) isOpen_univ

theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace SwingleScottGlobal :=
  denseFilterExpansion_not_countablyParacompact _
    (radialGraph_not_countablyMetacompact not_cm_sum_naturals)

theorem not_metacompactSpace : ¬MetacompactSpace SwingleScottGlobal :=
  denseFilterExpansion_not_metacompact _
    (cardinal_graphCore_lt_compl two_power_continuum_le_sum_naturals)

end SwingleScottGlobal

end TopologyByExample.SwingleMillerMainClosures

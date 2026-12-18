/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.RealUltrafilters
public import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.Paracompactness
import Mathlib.Tactic.TypeStar

/-!
# The hedgehog (metric-style) cone over a topological space

Given a topological space `Y`, the *hedgehog cone* `HedgehogCone Y` has underlying set
`Option (Y × Set.Ioc (0 : ℝ) 1)`, with `none` as the apex and `some (y, t)` as the point at height
`t ∈ (0, 1]` on the ray over `y`. A set `U` is open iff its preimage in `Y × (0, 1]` is open and,
whenever `none ∈ U`, there exists `ε > 0` such that `some (y, t) ∈ U` for all `y : Y` and
`t < ε`.

Unlike the quotient cone, this topology has a countable neighborhood base at the apex and preserves
`T35Space`, `RealcompactSpace`, and `SubmetrizableSpace`, while embedding `Y` as the closed slice
`Y × {1}` and having the `FixedPointProperty` whenever `Y` is totally disconnected.

## Main statements

* `TopologyByExample.HedgehogCone.isClosedEmbedding_slice`: `y ↦ ray y t₀` is a closed
  embedding of `Y` into `HedgehogCone Y`.
* `TopologyByExample.HedgehogCone.fixedPointProperty`: if `Y` is totally disconnected, then
  `HedgehogCone Y` has the fixed-point property.
* `TopologyByExample.HedgehogCone.t35Space`: if `Y` is `T₃.₅`, then `HedgehogCone Y` is `T₃.₅`.
* `TopologyByExample.HedgehogCone.realcompactSpace`: if `Y` is `T₃.₅` and realcompact, then
  `HedgehogCone Y` is realcompact.
* `TopologyByExample.HedgehogCone.submetrizableSpace`: if `Y` is submetrizable, then
  `HedgehogCone Y` is submetrizable.
* `TopologyByExample.HedgehogCone.not_pseudocompactSpace`: if `Y` admits a continuous real-valued
  function that is not bounded above, then `HedgehogCone Y` is not pseudocompact.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The hedgehog cone over a topological space `Y`: an apex `apex` together with rays
`ray y t` for `y : Y` and `t ∈ (0, 1]`. -/
inductive HedgehogCone (Y : Type*) : Type _
  | apex : HedgehogCone Y
  | ray : Y → Set.Ioc (0 : ℝ) 1 → HedgehogCone Y

namespace HedgehogCone

variable {Y : Type*}

/-- Embed `Y × (0, 1]` into `HedgehogCone Y`. -/
def ofProd (p : Y × Set.Ioc (0 : ℝ) 1) : HedgehogCone Y := ray p.1 p.2

theorem ofProd_injective :
    Function.Injective (ofProd : Y × Set.Ioc (0 : ℝ) 1 → HedgehogCone Y) := by
  rintro ⟨y₁, t₁⟩ ⟨y₂, t₂⟩ h
  cases h
  rfl

/-- The height function `HedgehogCone Y → ℝ`, sending `apex` to `0` and `ray y t` to `t`. -/
def height : HedgehogCone Y → ℝ
  | apex => 0
  | ray _ t => (t : ℝ)

@[simp] theorem height_apex : height (apex : HedgehogCone Y) = 0 := rfl

@[simp] theorem height_ray (y : Y) (t : Set.Ioc (0 : ℝ) 1) : height (ray y t) = (t : ℝ) := rfl

@[simp] theorem height_ofProd (p : Y × Set.Ioc (0 : ℝ) 1) : height (ofProd p) = (p.2 : ℝ) := rfl

theorem height_nonneg (x : HedgehogCone Y) : 0 ≤ height x := by
  cases x with
  | apex => exact le_rfl
  | ray _ t => exact t.property.1.le

theorem height_le_one (x : HedgehogCone Y) : height x ≤ 1 := by
  cases x with
  | apex => exact zero_le_one
  | ray _ t => exact t.property.2

theorem height_eq_zero_iff {x : HedgehogCone Y} : height x = 0 ↔ x = apex := by
  cases x with
  | apex => simp only [height_apex]
  | ray _ t =>
    simp only [height_ray, reduceCtorEq, iff_false]
    exact ne_of_gt t.property.1

instance : Nonempty (HedgehogCone Y) := ⟨apex⟩

/-- The ray map `Icc 0 1 → HedgehogCone Y` over a fixed `y : Y`. -/
noncomputable def rayMap (y : Y) (t : Set.Icc (0 : ℝ) 1) : HedgehogCone Y :=
  if h : 0 < (t : ℝ) then ray y ⟨t, h, t.property.2⟩ else apex

theorem rayMap_zero (y : Y) : rayMap y ⟨0, le_rfl, zero_le_one⟩ = apex := by
  simp only [rayMap, lt_self_iff_false, ↓reduceDIte]

theorem rayMap_of_pos (y : Y) {t : Set.Icc (0 : ℝ) 1} (ht : 0 < (t : ℝ)) :
    rayMap y t = ray y ⟨t, ht, t.property.2⟩ := by
  simp only [rayMap, ht, ↓reduceDIte]

@[simp] theorem height_rayMap (y : Y) (t : Set.Icc (0 : ℝ) 1) : height (rayMap y t) = (t : ℝ) := by
  by_cases h : 0 < (t : ℝ)
  · simp only [rayMap, h, ↓reduceDIte, height_ray]
  · have h0 : (t : ℝ) = 0 := le_antisymm (not_lt.mp h) t.property.1
    simp only [rayMap, h0, lt_self_iff_false, ↓reduceDIte, height_apex]

section Topology

variable [TopologicalSpace Y]

/-- The hedgehog-cone topology on `HedgehogCone Y`. -/
instance instTopologicalSpace : TopologicalSpace (HedgehogCone Y) where
  IsOpen U :=
    IsOpen (ofProd ⁻¹' U : Set (Y × Set.Ioc (0 : ℝ) 1)) ∧
      (apex ∈ U → ∃ ε : ℝ, 0 < ε ∧ ∀ (y : Y) (t : Set.Ioc (0 : ℝ) 1), (t : ℝ) < ε → ray y t ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ ⟨1, one_pos, fun _ _ _ ↦ trivial⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun ⟨hU0, hV0⟩ ↦ ?_⟩
    obtain ⟨ε₁, hε₁, h1⟩ := hU.2 hU0
    obtain ⟨ε₂, hε₂, h2⟩ := hV.2 hV0
    exact ⟨min ε₁ ε₂, lt_min hε₁ hε₂, fun y t ht ↦
      ⟨h1 y t (lt_of_lt_of_le ht (min_le_left _ _)),
       h2 y t (lt_of_lt_of_le ht (min_le_right _ _))⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun h0 ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · obtain ⟨U, hUS, hU0⟩ := mem_sUnion.mp h0
      obtain ⟨ε, hε, h1⟩ := (hS U hUS).2 hU0
      exact ⟨ε, hε, fun y t ht ↦ mem_sUnion.mpr ⟨U, hUS, h1 y t ht⟩⟩

theorem isOpen_iff {U : Set (HedgehogCone Y)} :
    IsOpen U ↔
      IsOpen (ofProd ⁻¹' U : Set (Y × Set.Ioc (0 : ℝ) 1)) ∧
        (apex ∈ U → ∃ ε : ℝ, 0 < ε ∧ ∀ (y : Y) (t : Set.Ioc (0 : ℝ) 1),
          (t : ℝ) < ε → ray y t ∈ U) := Iff.rfl

theorem continuous_ofProd : Continuous (ofProd : Y × Set.Ioc (0 : ℝ) 1 → HedgehogCone Y) :=
  continuous_def.mpr fun _ hU ↦ hU.1

theorem isOpen_image_ofProd {V : Set (Y × Set.Ioc (0 : ℝ) 1)} (hV : IsOpen V) :
    IsOpen (ofProd '' V : Set (HedgehogCone Y)) := by
  rw [isOpen_iff]
  refine ⟨?_, fun h ↦ ?_⟩
  · rwa [preimage_image_eq _ ofProd_injective]
  · obtain ⟨_, _, hne⟩ := h
    cases hne

theorem isOpenEmbedding_ofProd :
    IsOpenEmbedding (ofProd : Y × Set.Ioc (0 : ℝ) 1 → HedgehogCone Y) :=
  .of_continuous_injective_isOpenMap continuous_ofProd ofProd_injective
    fun _ hV ↦ isOpen_image_ofProd hV

theorem continuous_height : Continuous (height : HedgehogCone Y → ℝ) := by
  rw [continuous_def]
  intro U hU
  rw [isOpen_iff]
  refine ⟨?_, fun h0 ↦ ?_⟩
  · exact (continuous_subtypeVal.comp continuous_snd).isOpen_preimage U hU
  · obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hU 0 h0
    refine ⟨ε, hε, fun y t ht ↦ hball ?_⟩
    simp only [height_ray, Metric.mem_ball, dist_zero_right, Real.norm_eq_abs,
        abs_of_pos t.property.1, ht]

/-- A function `f : HedgehogCone Y → Z` is continuous if it is continuous on `Y × (0, 1]` and
locally constant on a neighborhood `{height < ε}` of `apex`. -/
theorem continuous_of_const_near_apex {Z : Type*} [TopologicalSpace Z]
    {f : HedgehogCone Y → Z} (hf : Continuous (f ∘ ofProd))
    {ε : ℝ} (hε : 0 < ε) (hconst : ∀ (y : Y) (t : Set.Ioc (0 : ℝ) 1),
      (t : ℝ) < ε → f (ray y t) = f apex) : Continuous f := by
  rw [continuous_def]
  intro U hU
  rw [isOpen_iff]
  refine ⟨hf.isOpen_preimage U hU, fun h0 ↦ ⟨ε, hε, fun y t ht ↦ ?_⟩⟩
  change f (ray y t) ∈ U
  rw [hconst y t ht]
  exact h0

/-- The horizontal slice `y ↦ ray y t₀` at height `t₀ ∈ (0, 1]`. -/
def slice (t₀ : Set.Ioc (0 : ℝ) 1) (y : Y) : HedgehogCone Y := ray y t₀

theorem isClosedEmbedding_slice (t₀ : Set.Ioc (0 : ℝ) 1) :
    IsClosedEmbedding (slice t₀ : Y → HedgehogCone Y) := by
  have hemb : IsEmbedding (slice t₀ : Y → HedgehogCone Y) := by
    refine ⟨⟨?_⟩, fun y₁ y₂ h ↦ (ray.inj h).1⟩
    ext U
    rw [isOpen_induced_iff]
    constructor
    · intro hU
      refine ⟨ofProd '' (U ×ˢ Set.univ), isOpen_image_ofProd (hU.prod isOpen_univ), ?_⟩
      ext y
      simp only [mem_preimage, mem_image, mem_prod, mem_univ, and_true, slice, ofProd]
      exact ⟨fun ⟨⟨y', _⟩, hy', heq⟩ ↦ (ray.inj heq).1 ▸ hy', fun hy ↦ ⟨(y, t₀), hy, rfl⟩⟩
    · rintro ⟨V, hV, rfl⟩
      exact hV.1.preimage (continuous_id.prodMk continuous_const)
  refine ⟨hemb, ?_⟩
  rw [← isOpen_compl_iff, isOpen_iff]
  refine ⟨?_, fun _ ↦ ⟨(t₀ : ℝ), t₀.property.1, fun y t ht hmem ↦ ?_⟩⟩
  · have hpre : (ofProd : Y × Set.Ioc (0 : ℝ) 1 → HedgehogCone Y) ⁻¹'
        (range (slice t₀ : Y → HedgehogCone Y))ᶜ =
        ((Set.univ : Set Y) ×ˢ ({t₀}ᶜ : Set (Set.Ioc (0 : ℝ) 1))) := by
      ext ⟨y, t⟩
      constructor
      · intro h
        refine ⟨trivial, fun ht ↦ h ⟨y, ?_⟩⟩
        have ht' : t = t₀ := ht
        change ray y t₀ = ray y t
        rw [ht']
      · rintro ⟨_, ht⟩ ⟨y', hy'⟩
        exact ht (ray.inj hy').2.symm
    rw [hpre]
    exact isOpen_univ.prod isClosed_singleton.isOpen_compl
  · obtain ⟨_, hy'⟩ := hmem
    have : t = t₀ := (ray.inj hy').2.symm
    exact (ne_of_lt ht) (congrArg Subtype.val this)

theorem continuous_rayMap (y : Y) : Continuous (rayMap y) := by
  rw [continuous_iff_continuousAt]
  intro t
  by_cases ht : 0 < (t : ℝ)
  · rw [ContinuousAt, tendsto_nhds]
    intro U hU hmem
    rw [rayMap_of_pos y ht] at hmem
    have hopen : IsOpen {s : Set.Ioc (0 : ℝ) 1 | ray y s ∈ U} :=
      hU.1.preimage (continuous_const.prodMk continuous_id)
    obtain ⟨W, hWo, hW⟩ := isOpen_induced_iff.mp hopen
    have hV : IsOpen {s : Set.Icc (0 : ℝ) 1 |
        ∃ h : 0 < (s : ℝ), ray y ⟨s, h, s.property.2⟩ ∈ U} := by
      have heq : {s : Set.Icc (0 : ℝ) 1 |
          ∃ h : 0 < (s : ℝ), ray y ⟨s, h, s.property.2⟩ ∈ U} =
          (Subtype.val ⁻¹' (W ∩ Set.Ioi (0 : ℝ))) := by
        ext s
        simp only [mem_ofPred_eq, mem_preimage, mem_inter_iff, mem_Ioi]
        constructor
        · rintro ⟨hs, hray⟩
          have hmem' : (⟨(s : ℝ), hs, s.property.2⟩ : Set.Ioc (0 : ℝ) 1) ∈ Subtype.val ⁻¹' W := by
            rw [hW]; exact hray
          exact ⟨hmem', hs⟩
        · rintro ⟨hsW, hs⟩
          refine ⟨hs, ?_⟩
          have hmem' : (⟨(s : ℝ), hs, s.property.2⟩ : Set.Ioc (0 : ℝ) 1) ∈ Subtype.val ⁻¹' W := hsW
          rwa [hW] at hmem'
      rw [heq]
      exact (hWo.inter isOpen_Ioi).preimage continuous_subtypeVal
    filter_upwards [hV.mem_nhds ⟨ht, hmem⟩] with s ⟨hs, hray⟩
    change rayMap y s ∈ U
    rwa [rayMap_of_pos y hs]
  · have ht0 : (t : ℝ) = 0 := le_antisymm (not_lt.mp ht) t.property.1
    rw [ContinuousAt, tendsto_nhds]
    intro U hU hmem
    have hapex : apex ∈ U := by
      simpa only [rayMap, ht, ↓reduceDIte] using hmem
    obtain ⟨ε, hε, hball⟩ := hU.2 hapex
    have hV : IsOpen {s : Set.Icc (0 : ℝ) 1 | (s : ℝ) < ε} :=
      isOpen_Iio.preimage continuous_subtypeVal
    have htV : t ∈ {s : Set.Icc (0 : ℝ) 1 | (s : ℝ) < ε} := by
      change (t : ℝ) < ε
      rw [ht0]
      exact hε
    filter_upwards [hV.mem_nhds htV] with s hs
    change rayMap y s ∈ U
    by_cases hspos : 0 < (s : ℝ)
    · rw [rayMap_of_pos y hspos]
      exact hball y ⟨s, hspos, s.property.2⟩ hs
    · simp only [rayMap, hspos, ↓reduceDIte, hapex]

/-! ### Fixed-point property -/

/-- If `Y` is totally disconnected, then `HedgehogCone Y` has the fixed-point property. -/
theorem fixedPointProperty [TotallyDisconnectedSpace Y] :
    FixedPointProperty (HedgehogCone Y) := by
  refine ⟨fun f hf ↦ ?_⟩
  cases h0 : f apex with
  | apex => exact ⟨apex, h0⟩
  | ray y₀ t₀ =>
    let g : Set.Icc (0 : ℝ) 1 → HedgehogCone Y := f ∘ rayMap y₀
    have hg : Continuous g := hf.comp (continuous_rayMap y₀)
    let h : Set.Icc (0 : ℝ) 1 → ℝ := fun t ↦ height (g t) - (t : ℝ)
    have hh : Continuous h := (continuous_height.comp hg).sub continuous_subtypeVal
    have hzero : h ⟨0, le_rfl, zero_le_one⟩ = (t₀ : ℝ) := by
      change height (f (rayMap y₀ ⟨0, le_rfl, zero_le_one⟩)) - 0 = (t₀ : ℝ)
      rw [rayMap_zero, h0, height_ray, sub_zero]
    by_cases hall : ∀ t : Set.Icc (0 : ℝ) 1, g t ≠ apex
    · have hgt : ∀ t : Set.Icc (0 : ℝ) 1, ∃ p : Y × Set.Ioc (0 : ℝ) 1, g t = ofProd p := by
        intro t
        cases ht : g t with
        | apex => exact absurd ht (hall t)
        | ray y s => exact ⟨(y, s), rfl⟩
      choose q hq using hgt
      have hq_cont : Continuous q := by
        rw [isOpenEmbedding_ofProd.isEmbedding.continuous_iff]
        have : ofProd ∘ q = g := funext fun t ↦ (hq t).symm
        rwa [this]
      have hq1_const : ∀ t : Set.Icc (0 : ℝ) 1, (q t).1 = y₀ := by
        have hconn : IsPreconnected (Set.univ : Set (Set.Icc (0 : ℝ) 1)) := isPreconnected_univ
        have hsub : ((Prod.fst ∘ q) '' Set.univ).Subsingleton :=
          TotallyDisconnectedSpace.isTotallyDisconnected_univ (α := Y) _ (subset_univ _)
            (hconn.image _ (continuous_fst.comp hq_cont).continuousOn)
        intro t
        have h0' : (q ⟨0, le_rfl, zero_le_one⟩).1 = y₀ := by
          have hq0 : ofProd (q ⟨0, le_rfl, zero_le_one⟩) = ofProd (y₀, t₀) := by
            rw [← hq]
            change f (rayMap y₀ ⟨0, le_rfl, zero_le_one⟩) = ray y₀ t₀
            rw [rayMap_zero, h0]
          exact congrArg Prod.fst (ofProd_injective hq0)
        rw [← h0']
        exact hsub ⟨t, trivial, rfl⟩ ⟨⟨0, le_rfl, zero_le_one⟩, trivial, rfl⟩
      let hR : ℝ → ℝ := fun x ↦ h ⟨max 0 (min 1 x), le_max_left _ _,
        max_le zero_le_one (min_le_left _ _)⟩
      have hhR : Continuous hR := hh.comp
        (Continuous.subtype_mk (continuous_const.max (continuous_const.min continuous_id)) _)
      have hR0 : hR 0 = (t₀ : ℝ) := by
        have hpt : (⟨max 0 (min 1 (0 : ℝ)), le_max_left _ _,
            max_le zero_le_one (min_le_left _ _)⟩ : Set.Icc (0 : ℝ) 1) =
            ⟨0, le_rfl, zero_le_one⟩ := Subtype.ext (by norm_num)
        change h _ = (t₀ : ℝ)
        rw [hpt, hzero]
      have hR1 : hR 1 ≤ 0 := by
        have hpt : (⟨max 0 (min 1 (1 : ℝ)), le_max_left _ _,
            max_le zero_le_one (min_le_left _ _)⟩ : Set.Icc (0 : ℝ) 1) =
            ⟨1, zero_le_one, le_rfl⟩ := Subtype.ext (by norm_num)
        change h _ ≤ 0
        rw [hpt]
        change height (g ⟨1, zero_le_one, le_rfl⟩) - 1 ≤ 0
        linarith [height_le_one (g ⟨1, zero_le_one, le_rfl⟩)]
      have h0mem : (0 : ℝ) ∈ Set.Icc (hR 1) (hR 0) := ⟨hR1, hR0 ▸ t₀.property.1.le⟩
      obtain ⟨c, hc, hRc⟩ := intermediate_value_Icc' (zero_le_one : (0 : ℝ) ≤ 1)
        hhR.continuousOn h0mem
      let tStar : Set.Icc (0 : ℝ) 1 := ⟨c, hc.1, hc.2⟩
      have hhtStar : height (g tStar) = c := by
        have hclamp : max 0 (min 1 c) = c := by
          rw [min_eq_right hc.2, max_eq_right hc.1]
        have : h tStar = 0 := by
          simpa [hR, tStar, hclamp] using hRc
        exact sub_eq_zero.mp this
      have hcpos : 0 < c := by
        rw [← hhtStar, hq tStar, height_ofProd]
        exact (q tStar).2.property.1
      refine ⟨rayMap y₀ tStar, ?_⟩
      change g tStar = rayMap y₀ tStar
      rw [hq tStar, rayMap_of_pos y₀ hcpos]
      change ray (q tStar).1 (q tStar).2 = ray y₀ ⟨c, hcpos, hc.2⟩
      congr 1
      · exact hq1_const tStar
      · exact Subtype.ext (by simpa [hq tStar] using hhtStar)
    · push Not at hall
      let S : Set ℝ := {x : ℝ | ∃ hx : x ∈ Set.Icc (0 : ℝ) 1, g ⟨x, hx⟩ = apex}
      have hSne : S.Nonempty := by
        obtain ⟨t, ht⟩ := hall
        exact ⟨t.val, t.property, ht⟩
      have hSclosed : IsClosed S := by
        have heq : S = Subtype.val '' {t : Set.Icc (0 : ℝ) 1 | height (g t) = 0} := by
          ext x
          simp only [S, mem_ofPred_eq, mem_image, height_eq_zero_iff]
          constructor
          · rintro ⟨hx, hgx⟩; exact ⟨⟨x, hx⟩, hgx, rfl⟩
          · rintro ⟨⟨y, hy⟩, hgy, rfl⟩; exact ⟨hy, hgy⟩
        rw [heq]
        exact (isClosed_singleton.preimage (continuous_height.comp hg)).isCompact.image
          continuous_subtypeVal |>.isClosed
      have hSbdd : BddBelow S := ⟨0, fun _ ⟨hx, _⟩ ↦ hx.1⟩
      let sStar : ℝ := sInf S
      have hsStar_mem : sStar ∈ S := hSclosed.csInf_mem hSne hSbdd
      obtain ⟨hsStar_Icc, hgsStar⟩ := hsStar_mem
      have hsStar_pos : 0 < sStar := by
        rcases eq_or_lt_of_le hsStar_Icc.1 with hzero' | hpos
        · exfalso
          have hg0 : g ⟨0, le_rfl, zero_le_one⟩ = apex := by
            convert hgsStar using 2
            ext; exact hzero'
          have h1 : height (g ⟨0, le_rfl, zero_le_one⟩) = (t₀ : ℝ) := by
            change height (f (rayMap y₀ ⟨0, le_rfl, zero_le_one⟩)) = (t₀ : ℝ)
            rw [rayMap_zero, h0, height_ray]
          rw [hg0, height_apex] at h1
          exact (ne_of_lt t₀.property.1) h1
        · exact hpos
      have hne_before : ∀ t : Set.Ico (0 : ℝ) sStar,
          g ⟨t.val, t.property.1, t.property.2.le.trans hsStar_Icc.2⟩ ≠ apex := by
        intro t hgt
        have hmemS : (t : ℝ) ∈ S := ⟨⟨t.property.1, t.property.2.le.trans hsStar_Icc.2⟩, hgt⟩
        exact not_le_of_gt t.property.2 (csInf_le hSbdd hmemS)
      have hgt : ∀ t : Set.Ico (0 : ℝ) sStar,
          ∃ p : Y × Set.Ioc (0 : ℝ) 1,
            g ⟨t.val, t.property.1, t.property.2.le.trans hsStar_Icc.2⟩ = ofProd p := by
        intro t
        cases ht : g ⟨t.val, t.property.1, t.property.2.le.trans hsStar_Icc.2⟩ with
        | apex => exact absurd ht (hne_before t)
        | ray y s => exact ⟨(y, s), rfl⟩
      choose q hq using hgt
      have hq_cont : Continuous q := by
        rw [isOpenEmbedding_ofProd.isEmbedding.continuous_iff]
        have : ofProd ∘ q = fun t : Set.Ico (0 : ℝ) sStar ↦
            g ⟨t.val, t.property.1, t.property.2.le.trans hsStar_Icc.2⟩ :=
          funext fun t ↦ (hq t).symm
        rw [this]
        exact hg.comp (Continuous.subtype_mk continuous_subtypeVal _)
      have hq1_const : ∀ t : Set.Ico (0 : ℝ) sStar, (q t).1 = y₀ := by
        have : PreconnectedSpace (Set.Ico (0 : ℝ) sStar) :=
          Subtype.preconnectedSpace isPreconnected_Ico
        have hsub : ((Prod.fst ∘ q) '' Set.univ).Subsingleton :=
          TotallyDisconnectedSpace.isTotallyDisconnected_univ (α := Y) _ (subset_univ _)
            (isPreconnected_univ.image _ (continuous_fst.comp hq_cont).continuousOn)
        intro t
        have h0' : (q ⟨0, le_rfl, hsStar_pos⟩).1 = y₀ := by
          have hq0 : ofProd (q ⟨0, le_rfl, hsStar_pos⟩) = ofProd (y₀, t₀) := by
            rw [← hq]
            change f (rayMap y₀ ⟨0, le_rfl, zero_le_one⟩) = ray y₀ t₀
            rw [rayMap_zero, h0]
          exact congrArg Prod.fst (ofProd_injective hq0)
        rw [← h0']
        exact hsub ⟨t, trivial, rfl⟩ ⟨⟨0, le_rfl, hsStar_pos⟩, trivial, rfl⟩
      let hR : ℝ → ℝ := fun x ↦ h ⟨max 0 (min 1 x), le_max_left _ _,
        max_le zero_le_one (min_le_left _ _)⟩
      have hhR : Continuous hR := hh.comp
        (Continuous.subtype_mk (continuous_const.max (continuous_const.min continuous_id)) _)
      have hR0 : hR 0 = (t₀ : ℝ) := by
        have hpt : (⟨max 0 (min 1 (0 : ℝ)), le_max_left _ _,
            max_le zero_le_one (min_le_left _ _)⟩ : Set.Icc (0 : ℝ) 1) =
            ⟨0, le_rfl, zero_le_one⟩ := Subtype.ext (by norm_num)
        change h _ = (t₀ : ℝ)
        rw [hpt, hzero]
      have hRsStar : hR sStar = -sStar := by
        have hclamp : max 0 (min 1 sStar) = sStar := by
          rw [min_eq_right hsStar_Icc.2, max_eq_right hsStar_Icc.1]
        have hpt : (⟨max 0 (min 1 sStar), le_max_left _ _,
            max_le zero_le_one (min_le_left _ _)⟩ : Set.Icc (0 : ℝ) 1) =
            ⟨sStar, hsStar_Icc⟩ := Subtype.ext hclamp
        change h _ = -sStar
        rw [hpt]
        change height (g ⟨sStar, hsStar_Icc⟩) - sStar = -sStar
        rw [hgsStar, height_apex, zero_sub]
      have h0mem : (0 : ℝ) ∈ Set.Icc (hR sStar) (hR 0) :=
        ⟨by linarith, hR0 ▸ t₀.property.1.le⟩
      obtain ⟨c, hc, hRc⟩ := intermediate_value_Icc' hsStar_Icc.1 hhR.continuousOn h0mem
      have hc_lt : c < sStar := by
        rcases eq_or_lt_of_le hc.2 with rfl | hlt
        · linarith
        · exact hlt
      have hc_Icc : c ∈ Set.Icc (0 : ℝ) 1 := ⟨hc.1, hc.2.trans hsStar_Icc.2⟩
      let tStar : Set.Icc (0 : ℝ) 1 := ⟨c, hc_Icc⟩
      let tIco : Set.Ico (0 : ℝ) sStar := ⟨c, hc.1, hc_lt⟩
      have hhtStar : height (g tStar) = c := by
        have hclamp : max 0 (min 1 c) = c := by
          rw [min_eq_right hc_Icc.2, max_eq_right hc_Icc.1]
        have : h tStar = 0 := by
          simpa [hR, tStar, hclamp] using hRc
        exact sub_eq_zero.mp this
      have hcpos : 0 < c := by
        rw [← hhtStar, show g tStar = ofProd (q tIco) from hq tIco, height_ofProd]
        exact (q tIco).2.property.1
      refine ⟨rayMap y₀ tStar, ?_⟩
      change g tStar = rayMap y₀ tStar
      rw [show g tStar = ofProd (q tIco) from hq tIco, rayMap_of_pos y₀ hcpos]
      change ray (q tIco).1 (q tIco).2 = ray y₀ ⟨c, hcpos, hc_Icc.2⟩
      congr 1
      · exact hq1_const tIco
      · exact Subtype.ext (by simpa [show g tStar = ofProd (q tIco) from hq tIco] using hhtStar)

/-! ### Separation (`T0Space`, `CompletelyRegularSpace`, `T35Space`) -/

theorem t0Space [T0Space Y] : T0Space (HedgehogCone Y) := by
  rw [t0Space_iff_inseparable]
  intro x₁ x₂ hinsep
  have hh : height x₁ = height x₂ :=
    (hinsep.map continuous_height).eq
  cases x₁ with
  | apex =>
    exact (height_eq_zero_iff.mp hh.symm).symm
  | ray y₁ t₁ =>
    cases x₂ with
    | apex =>
      exact height_eq_zero_iff.mp hh
    | ray y₂ t₂ =>
      have ht : t₁ = t₂ := Subtype.ext hh
      have hy : Inseparable y₁ y₂ := by
        rw [inseparable_iff_forall_isOpen]
        intro U hU
        have hopen : IsOpen (ofProd '' (U ×ˢ Set.univ) : Set (HedgehogCone Y)) :=
          isOpen_image_ofProd (hU.prod isOpen_univ)
        have hiff := (inseparable_iff_forall_isOpen.mp hinsep) _ hopen
        have h1 : ray y₁ t₁ ∈ ofProd '' (U ×ˢ Set.univ) ↔ y₁ ∈ U := by
          constructor
          · rintro ⟨⟨y', t'⟩, ⟨hy', _⟩, h⟩
            cases h; exact hy'
          · intro hy'; exact ⟨(y₁, t₁), ⟨hy', trivial⟩, rfl⟩
        have h2 : ray y₂ t₂ ∈ ofProd '' (U ×ˢ Set.univ) ↔ y₂ ∈ U := by
          constructor
          · rintro ⟨⟨y', t'⟩, ⟨hy', _⟩, h⟩
            cases h; exact hy'
          · intro hy'; exact ⟨(y₂, t₂), ⟨hy', trivial⟩, rfl⟩
        exact h1.symm.trans (hiff.trans h2)
      rw [hy.eq, ht]

theorem completelyRegularSpace [CompletelyRegularSpace Y] :
    CompletelyRegularSpace (HedgehogCone Y) := by
  refine ⟨fun x K hK hxK ↦ ?_⟩
  cases x with
  | apex =>
    obtain ⟨ε, hε, hball⟩ := hK.isOpen_compl.2 hxK
    let f : HedgehogCone Y → unitInterval := fun z ↦
      ⟨min 1 (height z / ε), le_min zero_le_one (div_nonneg (height_nonneg z) hε.le),
        min_le_left _ _⟩
    have hf : Continuous f := Continuous.subtype_mk
      (continuous_const.min (continuous_height.div_const ε)) _
    refine ⟨f, hf, ?_, fun z hz ↦ ?_⟩
    · ext; simp only [height_apex, zero_div, zero_le_one, inf_of_le_right, Icc.coe_zero, f]
    · ext
      cases z with
      | apex => exact absurd hz hxK
      | ray y t =>
        have hge : ε ≤ (t : ℝ) := by
          by_contra hlt
          exact hball y t (not_le.mp hlt) hz
        have h1 : 1 ≤ (t : ℝ) / ε := (one_le_div hε).mpr hge
        simp only [height_ray, min_eq_left h1, Pi.one_apply, Icc.coe_one, f]
  | ray y₀ t₀ =>
    have hmem : (y₀, t₀) ∈ ofProd ⁻¹' Kᶜ := hxK
    obtain ⟨U, V, hUo, hVo, hy₀U, ht₀V, hUV⟩ :=
      isOpen_prod_iff.mp hK.isOpen_compl.1 y₀ t₀ hmem
    obtain ⟨δ', hδ', hballV⟩ := Metric.isOpen_iff.mp hVo t₀ ht₀V
    let δ : ℝ := min δ' ((t₀ : ℝ) / 2)
    have hδ : 0 < δ := lt_min hδ' (half_pos t₀.property.1)
    have hδ_le_t₀ : δ ≤ (t₀ : ℝ) / 2 := min_le_right _ _
    obtain ⟨g, hg_cont, hgy₀, hgU⟩ :=
      ‹CompletelyRegularSpace Y›.completely_regular y₀ Uᶜ hUo.isClosed_compl (not_not.mpr hy₀U)
    let bump : ℝ → ℝ := fun t ↦ max 0 (1 - |t - (t₀ : ℝ)| / δ)
    have hbump_cont : Continuous bump :=
      continuous_const.max (continuous_const.sub
        ((continuous_id.sub continuous_const).abs.div_const δ))
    have hbump_nonneg : ∀ t, 0 ≤ bump t := fun _ ↦ le_max_left _ _
    have hbump_le_one : ∀ t, bump t ≤ 1 := fun t ↦
      max_le zero_le_one (sub_le_self 1 (div_nonneg (abs_nonneg _) hδ.le))
    have hbump_zero : ∀ t, δ ≤ |t - (t₀ : ℝ)| → bump t = 0 := fun t ht ↦ by
      simp only [bump, max_eq_left_iff, sub_nonpos]
      exact (one_le_div hδ).mpr ht
    let φ : HedgehogCone Y → ℝ
      | apex => 0
      | ray y t => (1 - (g y : ℝ)) * bump (t : ℝ)
    have hφ_cont : Continuous φ := by
      refine continuous_of_const_near_apex ?_ (ε := (t₀ : ℝ) / 2) (half_pos t₀.property.1) ?_
      · exact ((continuous_const.sub (continuous_subtypeVal.comp hg_cont)).comp
          continuous_fst).mul (hbump_cont.comp (continuous_subtypeVal.comp continuous_snd))
      · intro y t ht
        have habs : δ ≤ |(t : ℝ) - (t₀ : ℝ)| := by
          rw [abs_of_neg (by linarith)]
          linarith
        simp only [hbump_zero _ habs, mul_zero, φ]
    have hφ_nonneg : ∀ z, 0 ≤ φ z := by
      intro z
      cases z with
      | apex => exact le_rfl
      | ray y t => exact mul_nonneg (sub_nonneg.mpr (g y).property.2) (hbump_nonneg _)
    have hφ_le_one : ∀ z, φ z ≤ 1 := by
      intro z
      cases z with
      | apex => exact zero_le_one
      | ray y t =>
        calc (1 - (g y : ℝ)) * bump (t : ℝ)
            ≤ 1 * 1 := mul_le_mul (sub_le_self 1 (g y).property.1) (hbump_le_one _)
              (hbump_nonneg _) zero_le_one
          _ = 1 := one_mul 1
    let f : HedgehogCone Y → unitInterval := fun z ↦
      ⟨1 - φ z, sub_nonneg.mpr (hφ_le_one z), sub_le_self 1 (hφ_nonneg z)⟩
    have hf : Continuous f := Continuous.subtype_mk (continuous_const.sub hφ_cont) _
    refine ⟨f, hf, ?_, fun z hz ↦ ?_⟩
    · ext
      simp only [hgy₀, Icc.coe_zero, sub_zero, sub_self, abs_zero, zero_div, zero_le_one,
          sup_of_le_right, mul_one, φ, bump, f]
    · ext
      change 1 - φ z = 1
      suffices h0 : φ z = 0 by linarith
      cases z with
      | apex => rfl
      | ray y t =>
        by_cases hy : y ∈ U
        · have ht_notV : t ∉ V := fun htV ↦ hUV (mk_mem_prod hy htV) hz
          have habs : δ ≤ |(t : ℝ) - (t₀ : ℝ)| := by
            by_contra hlt
            apply ht_notV
            apply hballV
            rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
            exact (not_le.mp hlt).trans_le (min_le_left _ _)
          simp only [hbump_zero _ habs, mul_zero, φ]
        · have hgy : (g y : ℝ) = 1 := congrArg Subtype.val (hgU hy)
          simp only [hgy, sub_self, zero_mul, φ]

theorem t35Space [T35Space Y] : T35Space (HedgehogCone Y) :=
  letI := t0Space (Y := Y)
  letI := completelyRegularSpace (Y := Y)
  ⟨⟩

/-! ### Realcompactness -/

/-- If `Y` is `T₃.₅` and realcompact, then `HedgehogCone Y` is realcompact. -/
theorem realcompactSpace [T35Space Y] [RealcompactSpace Y] :
    RealcompactSpace (HedgehogCone Y) := by
  have : T35Space (HedgehogCone Y) := t35Space
  refine RealcompactSpace.of_real_ultrafilters fun F hF ↦ ?_
  obtain ⟨t₀, ht₀⟩ := hF ⟨height, continuous_height⟩
  have ht₀_ge : 0 ≤ t₀ :=
    ge_of_tendsto ht₀ (Filter.Eventually.of_forall height_nonneg)
  have ht₀_le : t₀ ≤ 1 :=
    le_of_tendsto ht₀ (Filter.Eventually.of_forall height_le_one)
  rcases eq_or_lt_of_le ht₀_ge with rfl | ht₀_pos
  · refine ⟨apex, ?_⟩
    rw [← tendsto_id', tendsto_nhds]
    intro U hU h0
    obtain ⟨ε, hε, hball⟩ := hU.2 h0
    have hmem : {z : HedgehogCone Y | height z < ε} ∈ (F : Filter (HedgehogCone Y)) :=
      ht₀ (isOpen_Iio.mem_nhds hε)
    exact Filter.mem_of_superset hmem fun z hz ↦ by
      cases z with
      | apex => exact h0
      | ray y t => exact hball y t hz
  · have hS_mem : {z : HedgehogCone Y | t₀ / 2 < height z} ∈ (F : Filter (HedgehogCone Y)) :=
      ht₀ (isOpen_Ioi.mem_nhds (half_lt_self ht₀_pos))
    have hSne : {z : HedgehogCone Y | t₀ / 2 < height z}.Nonempty :=
      Filter.nonempty_of_mem hS_mem
    obtain ⟨z₀, hz₀⟩ := hSne
    have hy₀_ex : Nonempty Y := by
      cases z₀ with
      | apex =>
        have hlt : t₀ / 2 < 0 := hz₀
        linarith
      | ray y _ => exact ⟨y⟩
    obtain ⟨y_def⟩ := hy₀_ex
    let projY : HedgehogCone Y → Y
      | apex => y_def
      | ray y _ => y
    let G : Ultrafilter Y := F.map projY
    let bump : ℝ → ℝ := fun t ↦ max 0 (min 1 ((t - t₀ / 4) / (t₀ / 4)))
    have hbump_cont : Continuous bump :=
      continuous_const.max (continuous_const.min
        ((continuous_id.sub continuous_const).div_const (t₀ / 4)))
    have hbump_zero : ∀ t, t ≤ t₀ / 4 → bump t = 0 := fun t ht ↦ by
      simp only [bump, max_eq_left_iff]
      exact (min_le_right _ _).trans (div_nonpos_of_nonpos_of_nonneg (by linarith) (by linarith))
    have hbump_one : ∀ t, t₀ / 2 ≤ t → bump t = 1 := fun t ht ↦ by
      have hge : 1 ≤ (t - t₀ / 4) / (t₀ / 4) := (one_le_div (by linarith)).mpr (by linarith)
      simp only [min_eq_left hge, zero_le_one, sup_of_le_right, bump]
    have hG_real : RealConvergent (G : Filter Y) := by
      intro g
      let gTilde : HedgehogCone Y → ℝ
        | apex => 0
        | ray y t => bump (t : ℝ) * g y
      have hgTilde_cont : Continuous gTilde := by
        refine continuous_of_const_near_apex ?_ (ε := t₀ / 4) (by linarith) ?_
        · exact (hbump_cont.comp (continuous_subtypeVal.comp continuous_snd)).mul
            (g.continuous.comp continuous_fst)
        · intro y t ht
          simp only [hbump_zero _ ht.le, zero_mul, gTilde]
      obtain ⟨r, hr⟩ := hF ⟨gTilde, hgTilde_cont⟩
      refine ⟨r, ?_⟩
      change Tendsto (g ∘ projY) (F : Filter (HedgehogCone Y)) (𝓝 r)
      refine hr.congr' ?_
      filter_upwards [hS_mem] with z hz
      cases z with
      | apex =>
        have hlt : t₀ / 2 < 0 := hz
        linarith
      | ray y t =>
        have hlt : t₀ / 2 < (t : ℝ) := hz
        simp only [ContinuousMap.coe_mk, hbump_one _ hlt.le, one_mul, Function.comp_apply, gTilde,
            projY]
    have hG_conv : ∃ y : Y, (G : Filter Y) ≤ 𝓝 y := by
      let ev : C(Y, ℝ) → ℝ := fun g ↦ (hG_real g).choose
      have hev : Tendsto realEvaluation (G : Filter Y) (𝓝 ev) :=
        tendsto_pi_nhds.mpr fun g ↦ (hG_real g).choose_spec
      have hev_cl : ev ∈ closure (range (realEvaluation : Y → C(Y, ℝ) → ℝ)) :=
        mem_closure_of_tendsto hev (Filter.Eventually.of_forall fun y ↦ ⟨y, rfl⟩)
      rw [RealcompactSpace.isClosedEmbedding_realEvaluation.isClosed_range.closure_eq] at hev_cl
      obtain ⟨y, hy⟩ := hev_cl
      rw [← hy] at hev
      exact ⟨y, RealcompactSpace.isClosedEmbedding_realEvaluation.isEmbedding.tendsto_nhds_iff.mpr
        hev⟩
    obtain ⟨y, hy⟩ := hG_conv
    let t₀' : Set.Ioc (0 : ℝ) 1 := ⟨t₀, ht₀_pos, ht₀_le⟩
    refine ⟨ray y t₀', ?_⟩
    rw [← tendsto_id', tendsto_nhds]
    intro U hU hmem
    obtain ⟨V, W, hVo, hWo, hyV, ht₀W, hVW⟩ :=
      isOpen_prod_iff.mp hU.1 y t₀' hmem
    have hV_mem : projY ⁻¹' V ∈ (F : Filter (HedgehogCone Y)) := hy (hVo.mem_nhds hyV)
    obtain ⟨W₀, hW₀o, hW₀⟩ := isOpen_induced_iff.mp hWo
    have ht₀W₀ : t₀ ∈ W₀ := by
      have : t₀' ∈ Subtype.val ⁻¹' W₀ := by rw [hW₀]; exact ht₀W
      exact this
    have hW_mem : height ⁻¹' W₀ ∈ (F : Filter (HedgehogCone Y)) := ht₀ (hW₀o.mem_nhds ht₀W₀)
    filter_upwards [hS_mem, hV_mem, hW_mem] with z hzS hzV hzW
    cases z with
    | apex =>
      have hlt : t₀ / 2 < 0 := hzS
      linarith
    | ray y' t' =>
      have hpW : t' ∈ W := by
        rw [← hW₀]; exact hzW
      exact hVW (mk_mem_prod hzV hpW)

/-! ### Non-pseudocompactness and closed-hereditary failures -/

/-- If `Y` has a continuous real-valued function that is not bounded above, then
`HedgehogCone Y` is not pseudocompact. -/
theorem not_pseudocompactSpace (φ : C(Y, ℝ)) (hunb : ¬BddAbove (Set.range φ)) :
    ¬PseudocompactSpace (HedgehogCone Y) := by
  intro hp
  let bump : ℝ → ℝ := fun t ↦ max 0 (2 * t - 1)
  have hbump_cont : Continuous bump :=
    continuous_const.max ((continuous_const.mul continuous_id).sub continuous_const)
  let Φ : HedgehogCone Y → ℝ
    | apex => 0
    | ray y t => bump (t : ℝ) * φ y
  have hΦ_cont : Continuous Φ := by
    refine continuous_of_const_near_apex ?_ (ε := 1 / 2) (by norm_num) ?_
    · exact (hbump_cont.comp (continuous_subtypeVal.comp continuous_snd)).mul
        (φ.continuous.comp continuous_fst)
    · intro y t ht
      have hb : bump (t : ℝ) = 0 := by
        simp only [bump, max_eq_left_iff]; linarith
      simp only [hb, zero_mul, Φ]
  obtain ⟨M, hM⟩ := PseudocompactSpace.bddAbove_range (X := HedgehogCone Y) ⟨Φ, hΦ_cont⟩
  apply hunb
  refine ⟨M, ?_⟩
  rintro _ ⟨y, rfl⟩
  have h1 : Φ (ray y ⟨1, zero_lt_one, le_rfl⟩) = φ y := by
    simp [Φ, bump]; norm_num
  rw [← h1]
  exact hM ⟨ray y ⟨1, zero_lt_one, le_rfl⟩, rfl⟩

/-- `HedgehogCone Y` fails `NormalSpace` if `Y` does. -/
theorem not_normalSpace (h : ¬NormalSpace Y) : ¬NormalSpace (HedgehogCone Y) := fun _ ↦
  h (isClosedEmbedding_slice ⟨1, zero_lt_one, le_rfl⟩).normalSpace

/-- `HedgehogCone Y` fails `FullyT4Space` if `Y` is not normal. -/
theorem not_fullyT4Space_of_not_normalSpace (h : ¬NormalSpace Y) :
    ¬FullyT4Space (HedgehogCone Y) := fun _ ↦
  not_normalSpace h inferInstance

/-- `HedgehogCone Y` fails `CountablyParacompactSpace` if `Y` does. -/
theorem not_countablyParacompactSpace (h : ¬CountablyParacompactSpace Y) :
    ¬CountablyParacompactSpace (HedgehogCone Y) := fun _ ↦
  h (isClosedEmbedding_slice ⟨1, zero_lt_one, le_rfl⟩).countablyParacompactSpace

/-- `HedgehogCone Y` fails `CountablyMetacompactSpace` if `Y` does. -/
theorem not_countablyMetacompactSpace (h : ¬CountablyMetacompactSpace Y) :
    ¬CountablyMetacompactSpace (HedgehogCone Y) := fun _ ↦
  h (isClosedEmbedding_slice ⟨1, zero_lt_one, le_rfl⟩).countablyMetacompactSpace

/-- `HedgehogCone Y` fails `MetacompactSpace` if `Y` does. -/
theorem not_metacompactSpace (h : ¬MetacompactSpace Y) :
    ¬MetacompactSpace (HedgehogCone Y) := fun _ ↦
  h (isClosedEmbedding_slice ⟨1, zero_lt_one, le_rfl⟩).metacompactSpace

/-- `HedgehogCone Y` fails `HereditarilyParacompactSpace` if `Y` is not paracompact. -/
theorem not_hereditarilyParacompactSpace (h : ¬ParacompactSpace Y) :
    ¬HereditarilyParacompactSpace (HedgehogCone Y) := fun hhp ↦ by
  have : ParacompactSpace (Set.univ : Set (HedgehogCone Y)) := hhp.out Set.univ
  have : ParacompactSpace (HedgehogCone Y) :=
    (Homeomorph.Set.univ (HedgehogCone Y)).symm.isClosedEmbedding.paracompactSpace
  exact h (isClosedEmbedding_slice ⟨1, zero_lt_one, le_rfl⟩).paracompactSpace

end Topology

section Submetrizable

/-- The cone metric `d((y₁, t₁), (y₂, t₂)) = |t₁ - t₂| + min(t₁, t₂) * min(1, dist y₁ y₂)`
for a metric space `Y`. -/
private noncomputable def coneDist [MetricSpace Y] : HedgehogCone Y → HedgehogCone Y → ℝ
  | apex, apex => 0
  | apex, ray _ t => (t : ℝ)
  | ray _ t, apex => (t : ℝ)
  | ray y₁ t₁, ray y₂ t₂ =>
      |(t₁ : ℝ) - (t₂ : ℝ)| + min (t₁ : ℝ) (t₂ : ℝ) * min 1 (dist y₁ y₂)

private theorem coneDist_self [MetricSpace Y] (x : HedgehogCone Y) : coneDist x x = 0 := by
  cases x with
  | apex => rfl
  | ray _ _ => simp only [coneDist, sub_self, abs_zero, min_self, dist_self, zero_le_one,
      inf_of_le_right, mul_zero, add_zero]

private theorem coneDist_comm [MetricSpace Y] (x z : HedgehogCone Y) :
    coneDist x z = coneDist z x := by
  cases x <;> cases z <;> simp [coneDist, abs_sub_comm, min_comm, dist_comm]

private theorem coneDist_triangle [MetricSpace Y] (x y z : HedgehogCone Y) :
    coneDist x z ≤ coneDist x y + coneDist y z := by
  cases x with
  | apex =>
    cases y with
    | apex => simp only [coneDist, zero_add, Std.le_refl]
    | ray y₂ t₂ =>
      cases z with
      | apex =>
        simp only [coneDist]
        linarith [t₂.property.1]
      | ray y₃ t₃ =>
        simp only [coneDist]
        have h1 : (t₃ : ℝ) ≤ (t₂ : ℝ) + |(t₂ : ℝ) - (t₃ : ℝ)| := by
          linarith [neg_le_abs ((t₂ : ℝ) - (t₃ : ℝ))]
        have h2 : 0 ≤ min (t₂ : ℝ) (t₃ : ℝ) * min 1 (dist y₂ y₃) :=
          mul_nonneg (le_min t₂.property.1.le t₃.property.1.le) (le_min zero_le_one dist_nonneg)
        linarith
  | ray y₁ t₁ =>
    cases z with
    | apex =>
      cases y with
      | apex =>
        simp only [coneDist, add_zero]
        exact le_rfl
      | ray y₂ t₂ =>
        simp only [coneDist]
        have h1 : (t₁ : ℝ) ≤ |(t₁ : ℝ) - (t₂ : ℝ)| + (t₂ : ℝ) := by
          linarith [le_abs_self ((t₁ : ℝ) - (t₂ : ℝ))]
        have h2 : 0 ≤ min (t₁ : ℝ) (t₂ : ℝ) * min 1 (dist y₁ y₂) :=
          mul_nonneg (le_min t₁.property.1.le t₂.property.1.le) (le_min zero_le_one dist_nonneg)
        linarith
    | ray y₃ t₃ =>
      cases y with
      | apex =>
        simp only [coneDist]
        have hd : min 1 (dist y₁ y₃) ≤ 1 := min_le_left _ _
        have hm : 0 ≤ min (t₁ : ℝ) (t₃ : ℝ) := le_min t₁.property.1.le t₃.property.1.le
        have hmul : min (t₁ : ℝ) (t₃ : ℝ) * min 1 (dist y₁ y₃) ≤
            min (t₁ : ℝ) (t₃ : ℝ) := by
          simpa only [le_inf_iff, mul_one] using mul_le_mul_of_nonneg_left hd hm
        have hmax : |(t₁ : ℝ) - (t₃ : ℝ)| + min (t₁ : ℝ) (t₃ : ℝ) ≤
            (t₁ : ℝ) + (t₃ : ℝ) := by
          rcases le_total (t₁ : ℝ) (t₃ : ℝ) with hle | hle
          · rw [abs_of_nonpos (sub_nonpos.mpr hle), min_eq_left hle]
            linarith [t₁.property.1]
          · rw [abs_of_nonneg (sub_nonneg.mpr hle), min_eq_right hle]
            linarith [t₃.property.1]
        linarith
      | ray y₂ t₂ =>
        simp only [coneDist]
        have hd_tri : min 1 (dist y₁ y₃) ≤
            min 1 (dist y₁ y₂) + min 1 (dist y₂ y₃) := by
          rcases le_or_gt 1 (dist y₁ y₂) with h12 | h12
          · rw [min_eq_left h12]
            exact (min_le_left _ _).trans (le_add_of_nonneg_right (le_min zero_le_one dist_nonneg))
          · rcases le_or_gt 1 (dist y₂ y₃) with h23 | h23
            · rw [min_eq_left h23]
              exact (min_le_left _ _).trans (le_add_of_nonneg_left (le_min zero_le_one dist_nonneg))
            · rw [min_eq_right h12.le, min_eq_right h23.le]
              exact (min_le_right _ _).trans (dist_triangle y₁ y₂ y₃)
        by_cases hmid : min (t₁ : ℝ) (t₃ : ℝ) ≤ (t₂ : ℝ)
        · have h1 : min (t₁ : ℝ) (t₃ : ℝ) ≤ min (t₁ : ℝ) (t₂ : ℝ) :=
            le_min (min_le_left _ _) hmid
          have h2 : min (t₁ : ℝ) (t₃ : ℝ) ≤ min (t₂ : ℝ) (t₃ : ℝ) :=
            le_min hmid (min_le_right _ _)
          have h0 : 0 ≤ min (t₁ : ℝ) (t₃ : ℝ) := le_min t₁.property.1.le t₃.property.1.le
          have hd1 : 0 ≤ min 1 (dist y₁ y₂) := le_min zero_le_one dist_nonneg
          have hd2 : 0 ≤ min 1 (dist y₂ y₃) := le_min zero_le_one dist_nonneg
          have hterm : min (t₁ : ℝ) (t₃ : ℝ) * min 1 (dist y₁ y₃) ≤
              min (t₁ : ℝ) (t₂ : ℝ) * min 1 (dist y₁ y₂) +
              min (t₂ : ℝ) (t₃ : ℝ) * min 1 (dist y₂ y₃) := by
            calc min (t₁ : ℝ) (t₃ : ℝ) * min 1 (dist y₁ y₃)
                ≤ min (t₁ : ℝ) (t₃ : ℝ) * (min 1 (dist y₁ y₂) + min 1 (dist y₂ y₃)) :=
                  mul_le_mul_of_nonneg_left hd_tri h0
              _ = min (t₁ : ℝ) (t₃ : ℝ) * min 1 (dist y₁ y₂) +
                  min (t₁ : ℝ) (t₃ : ℝ) * min 1 (dist y₂ y₃) := mul_add _ _ _
              _ ≤ min (t₁ : ℝ) (t₂ : ℝ) * min 1 (dist y₁ y₂) +
                  min (t₂ : ℝ) (t₃ : ℝ) * min 1 (dist y₂ y₃) :=
                  add_le_add (mul_le_mul_of_nonneg_right h1 hd1)
                    (mul_le_mul_of_nonneg_right h2 hd2)
          have habs : |(t₁ : ℝ) - (t₃ : ℝ)| ≤
              |(t₁ : ℝ) - (t₂ : ℝ)| + |(t₂ : ℝ) - (t₃ : ℝ)| := by
            simpa only [Real.dist_eq] using dist_triangle (t₁ : ℝ) (t₂ : ℝ) (t₃ : ℝ)
          linarith
        · push Not at hmid
          have h21 : (t₂ : ℝ) < (t₁ : ℝ) := lt_of_lt_of_le hmid (min_le_left _ _)
          have h23 : (t₂ : ℝ) < (t₃ : ℝ) := lt_of_lt_of_le hmid (min_le_right _ _)
          rw [min_eq_right h21.le, min_eq_left h23.le]
          have hterm1 : (min (t₁ : ℝ) (t₃ : ℝ) - (t₂ : ℝ)) * min 1 (dist y₁ y₃) ≤
              min (t₁ : ℝ) (t₃ : ℝ) - (t₂ : ℝ) := by
            simpa using mul_le_mul_of_nonneg_left (min_le_left 1 (dist y₁ y₃))
              (sub_nonneg.mpr hmid.le)
          have hterm2 : (t₂ : ℝ) * min 1 (dist y₁ y₃) ≤
              (t₂ : ℝ) * min 1 (dist y₁ y₂) + (t₂ : ℝ) * min 1 (dist y₂ y₃) := by
            calc (t₂ : ℝ) * min 1 (dist y₁ y₃)
                ≤ (t₂ : ℝ) * (min 1 (dist y₁ y₂) + min 1 (dist y₂ y₃)) :=
                  mul_le_mul_of_nonneg_left hd_tri t₂.property.1.le
              _ = _ := mul_add _ _ _
          have habs : |(t₁ : ℝ) - (t₃ : ℝ)| + (min (t₁ : ℝ) (t₃ : ℝ) - (t₂ : ℝ)) ≤
              |(t₁ : ℝ) - (t₂ : ℝ)| + |(t₂ : ℝ) - (t₃ : ℝ)| := by
            rw [abs_of_pos (sub_pos.mpr h21), abs_of_neg (sub_neg.mpr h23)]
            rcases le_total (t₁ : ℝ) (t₃ : ℝ) with hle | hle
            · rw [abs_of_nonpos (sub_nonpos.mpr hle), min_eq_left hle]; linarith
            · rw [abs_of_nonneg (sub_nonneg.mpr hle), min_eq_right hle]; linarith
          linarith

private theorem eq_of_coneDist_eq_zero [MetricSpace Y] {x z : HedgehogCone Y}
    (h : coneDist x z = 0) : x = z := by
  cases x with
  | apex =>
    cases z with
    | apex => rfl
    | ray _ t => exact absurd h (ne_of_gt t.property.1)
  | ray y₁ t₁ =>
    cases z with
    | apex => exact absurd h (ne_of_gt t₁.property.1)
    | ray y₂ t₂ =>
      simp only [coneDist] at h
      have h1 : 0 ≤ |(t₁ : ℝ) - (t₂ : ℝ)| := abs_nonneg _
      have h2 : 0 ≤ min (t₁ : ℝ) (t₂ : ℝ) * min 1 (dist y₁ y₂) :=
        mul_nonneg (le_min t₁.property.1.le t₂.property.1.le) (le_min zero_le_one dist_nonneg)
      have ha : |(t₁ : ℝ) - (t₂ : ℝ)| = 0 := by linarith
      have hb : min (t₁ : ℝ) (t₂ : ℝ) * min 1 (dist y₁ y₂) = 0 := by linarith
      have ht : t₁ = t₂ := Subtype.ext (sub_eq_zero.mp (abs_eq_zero.mp ha))
      have hpos : 0 < min (t₁ : ℝ) (t₂ : ℝ) := lt_min t₁.property.1 t₂.property.1
      have hd : min 1 (dist y₁ y₂) = 0 := (mul_eq_zero.mp hb).resolve_left (ne_of_gt hpos)
      have hdist : dist y₁ y₂ = 0 := by
        rcases min_cases 1 (dist y₁ y₂) with ⟨heq, _⟩ | ⟨heq, _⟩
        · linarith
        · linarith
      rw [dist_eq_zero.mp hdist, ht]

/-- Given a metric space structure on `Y`, build the cone metric space structure on
`HedgehogCone Y`. -/
@[instance_reducible]
private noncomputable def coneMetricSpace [MetricSpace Y] : MetricSpace (HedgehogCone Y) where
  dist := coneDist
  dist_self := coneDist_self
  dist_comm := coneDist_comm
  dist_triangle := coneDist_triangle
  eq_of_dist_eq_zero := eq_of_coneDist_eq_zero

private theorem instTopologicalSpace_mono {t₁ t₂ : TopologicalSpace Y} (hle : t₁ ≤ t₂) :
    @instTopologicalSpace Y t₁ ≤ @instTopologicalSpace Y t₂ := by
  rw [TopologicalSpace.le_def]
  intro U hU
  refine ⟨?_, hU.2⟩
  exact (inf_le_inf (induced_mono hle) le_rfl) _ hU.1

private theorem hedgehogCone_le_coneMetricSpace [MetricSpace Y] :
    (instTopologicalSpace : TopologicalSpace (HedgehogCone Y)) ≤
      (coneMetricSpace (Y := Y)).toUniformSpace.toTopologicalSpace := by
  let mCone := coneMetricSpace (Y := Y)
  rw [TopologicalSpace.le_def]
  intro U hU
  rw [isOpen_iff]
  refine ⟨?_, fun h0 ↦ ?_⟩
  · rw [isOpen_iff_forall_mem_open]
    intro p hp
    obtain ⟨r, hr, hball⟩ := @Metric.isOpen_iff (HedgehogCone Y) mCone.toPseudoMetricSpace U |>.mp
      hU (ofProd p) hp
    have hdist_cont : Continuous (fun q : Y × Set.Ioc (0 : ℝ) 1 ↦
        coneDist (ofProd q) (ofProd p)) := by
      have h1 : Continuous (fun q : Y × Set.Ioc (0 : ℝ) 1 ↦
          |(q.2 : ℝ) - (p.2 : ℝ)|) :=
        ((continuous_subtypeVal.comp continuous_snd).sub continuous_const).abs
      have h2 : Continuous (fun q : Y × Set.Ioc (0 : ℝ) 1 ↦
          min (q.2 : ℝ) (p.2 : ℝ)) :=
        (continuous_subtypeVal.comp continuous_snd).min continuous_const
      have h3 : Continuous (fun q : Y × Set.Ioc (0 : ℝ) 1 ↦
          min (1 : ℝ) (dist q.1 p.1)) :=
        continuous_const.min (continuous_dist.comp (continuous_fst.prodMk continuous_const))
      exact h1.add (h2.mul h3)
    refine ⟨{q | coneDist (ofProd q) (ofProd p) < r}, fun q hq ↦ hball hq,
      isOpen_Iio.preimage hdist_cont, ?_⟩
    change coneDist (ofProd p) (ofProd p) < r
    rwa [coneDist_self]
  · obtain ⟨r, hr, hball⟩ := @Metric.isOpen_iff (HedgehogCone Y) mCone.toPseudoMetricSpace U |>.mp
      hU apex h0
    exact ⟨r, hr, fun y t ht ↦ hball ht⟩

/-- If `Y` is submetrizable, then `HedgehogCone Y` is submetrizable. -/
theorem submetrizableSpace [tY : TopologicalSpace Y] [hsub : SubmetrizableSpace Y] :
    SubmetrizableSpace (HedgehogCone Y) := by
  obtain ⟨tM, hle, hmet⟩ := hsub.exists_metrizable_le
  let mY : MetricSpace Y := @TopologicalSpace.metrizableSpaceMetric Y tM hmet
  let mCone := @coneMetricSpace Y mY
  have hmetCone : @MetrizableSpace (HedgehogCone Y) mCone.toUniformSpace.toTopologicalSpace := by
    let : MetricSpace (HedgehogCone Y) := mCone
    infer_instance
  exact @SubmetrizableSpace.mk (HedgehogCone Y) (@instTopologicalSpace Y tY)
    ⟨mCone.toUniformSpace.toTopologicalSpace,
      (instTopologicalSpace_mono hle).trans (@hedgehogCone_le_coneMetricSpace Y mY),
      hmetCone⟩

end Submetrizable

end HedgehogCone

end TopologyByExample

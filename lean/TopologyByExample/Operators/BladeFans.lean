/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CountableSheets
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SeparableProduct
import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
import TopologyByExample.Theorems.LeafBundle020
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.ProductFactors
import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.SparseTwin044
import TopologyByExample.Theorems.SparseTwin085
import TopologyByExample.Theorems.TinyBundle009
import TopologyByExample.Theorems.TinyBundle039
import TopologyByExample.Theorems.UniformConeCovering
import TopologyByExample.Theorems.UniformConeMetric
import TopologyByExample.Theorems.UniformConeReflections

/-!
# Cones with discrete blades

The uniform cone over `Y` consists of an apex and a half-open interval, its blade, for each point
of `Y`. We refine its topology by an ideal that contains, for each blade, the part above any
positive height. Every blade becomes discrete, so the apex is a dispersion point if `Y` is totally
disconnected. If all members of the ideal are contained in countably many blades and `Y` has no
countable nonempty open set, then the cone stays connected.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

namespace UniformCone

variable {Y : Type*}

/-- The blade of a point of the cone, or `none` for the apex. -/
def blade : UniformCone Y → Option Y := Option.map Prod.fst

/-- The level of the blade of a point. -/
def bladeLevel (ℓ : Y → ℕ) : UniformCone Y → ℕ
  | none => 0
  | some p => ℓ p.1

/-- The part of a blade above a given height. -/
def bladeAbove (y : Y) (ε : ℝ) : Set (UniformCone Y) := {z | blade z = some y ∧ ε ≤ height z}

/-- The ideal of all sets that are contained in finitely many blades and have positive distance
from the apex. -/
def finiteBlades (Y : Type*) : Order.Ideal (Set (UniformCone Y)) :=
  Order.IsIdeal.toIdeal (I := {E | ∃ ε > 0, ∃ F : Set Y, F.Finite ∧
    E ⊆ {z | ε ≤ height z ∧ blade z ∈ some '' F}})
    { IsLowerSet := fun _ _ hFE ⟨ε, hε, F, hF, h⟩ ↦ ⟨ε, hε, F, hF, fun _ hz ↦ h (hFE hz)⟩
      Nonempty := ⟨∅, 1, one_pos, ∅, finite_empty, empty_subset _⟩
      Directed := by
        rintro E ⟨ε, hε, F, hF, h⟩ E' ⟨ε', hε', F', hF', h'⟩
        refine ⟨E ∪ E', ⟨min ε ε', lt_min hε hε', F ∪ F', hF.union hF', ?_⟩, subset_union_left,
          subset_union_right⟩
        rintro z (hz | hz)
        · exact ⟨(min_le_left _ _).trans (h hz).1, image_mono subset_union_left (h hz).2⟩
        · exact ⟨(min_le_right _ _).trans (h' hz).1, image_mono subset_union_right (h' hz).2⟩ }

/-- Membership in the ideal of finitely many blades, unfolded. -/
theorem mem_finiteBlades {E : Set (UniformCone Y)} : E ∈ finiteBlades Y ↔
    ∃ ε > 0, ∃ F : Set Y, F.Finite ∧ E ⊆ {z | ε ≤ height z ∧ blade z ∈ some '' F} := Iff.rfl

/-- Members of the ideal of finitely many blades are in both trace ideals. -/
theorem finiteBlades_le {E : Set (UniformCone Y)} {ℓ : UniformCone Y → ℕ} {b : Bool}
    (hE : E ∈ finiteBlades Y) : E ∈ traceIdeal blade ℓ b := by
  obtain ⟨ε, -, F, hF, h⟩ := mem_finiteBlades.1 hE
  refine mem_traceIdeal_of_countable ((hF.image some).countable.mono ?_)
  rintro _ ⟨z, hz, rfl⟩
  exact (h hz).2

/-- The part of a blade above a positive height is in the ideal. -/
theorem bladeAbove_mem (y : Y) {ε : ℝ} (hε : 0 < ε) : bladeAbove y ε ∈ finiteBlades Y :=
  mem_finiteBlades.2 ⟨ε, hε, {y}, finite_singleton y, fun _ hz ↦ ⟨hz.2, y, rfl, hz.1.symm⟩⟩

/-- The ideal of countably many blades is contained in the layered one. -/
theorem trace_true_of_false {E : Set (UniformCone Y)} {ℓ : UniformCone Y → ℕ}
    (hE : E ∈ traceIdeal blade ℓ false) : E ∈ traceIdeal blade ℓ true :=
  mem_traceIdeal_of_countable (countable_of_mem_traceIdeal hE)

end UniformCone

open UniformCone

namespace BladeFan

variable {Y : Type*} [TopologicalSpace Y]

/-! ### Codensity and connectedness -/

/-- The trace ideals of blades are codense if open sets have uncountable layers. -/
theorem codense {ℓ : Y → ℕ} [Nonempty Y] (hY : ∀ V : Set Y, IsOpen V → V.Nonempty → ∀ n,
    ¬{y ∈ V | n ≤ ℓ y}.Countable) {J : Order.Ideal (Set (UniformCone Y))}
    (hJ : ∀ E ∈ J, E ∈ traceIdeal blade (bladeLevel ℓ) true) : IdealRefinement.Codense J := by
  intro E hE U hU hne
  obtain ⟨n, -, hE⟩ := hJ E hE
  obtain ⟨y, t, hyt⟩ : ∃ y t, of (y, t) ∈ U := by
    obtain ⟨_ | ⟨y, t⟩, hz⟩ := hne
    · obtain ⟨ε, hε, h⟩ := ((isOpen_iff U).1 hU).2 hz
      refine ⟨Classical.arbitrary Y, ⟨min (ε / 2) 1, lt_min (by linarith) one_pos,
        min_le_right _ _⟩, h _ ?_⟩
      exact (min_le_left _ _).trans_lt (by linarith)
    · exact ⟨y, t, hz⟩
  have hc : Continuous fun y : Y ↦ of (y, t) := continuous_of.comp (by fun_prop)
  by_contra hn
  refine hY _ (hU.preimage hc) ⟨y, hyt⟩ n
    ((hE.preimage (Option.some_injective Y)).mono fun x hx ↦ ?_)
  refine ⟨of (x, t), ⟨by_contra fun h ↦ hn ⟨_, hx.1, h⟩, hx.2⟩, rfl⟩

variable {J : Order.Ideal (Set (UniformCone Y))}

/-- Connected sets without the apex have at most one point. -/
theorem isPreconnected_subsingleton [TotallyDisconnectedSpace Y]
    (hB : ∀ y, ∀ ε > 0, bladeAbove y ε ∈ J) {T : Set (IdealRefinement J)} (hT : IsPreconnected T)
    (ha : IdealRefinement.toBase.symm apex ∉ T) : T.Subsingleton := by
  have hrange : ∀ z ∈ T, ∃ p, of p = IdealRefinement.toBase z := fun z hz ↦ by
    rcases h : IdealRefinement.toBase z with _ | p
    · exact absurd (congrArg IdealRefinement.toBase.symm h ▸ hz) ha
    · exact ⟨p, rfl⟩
  have hTY : IsPreconnected (of ⁻¹' (IdealRefinement.toBase '' T)) := by
    refine (hT.image _ IdealRefinement.continuous_toBase.continuousOn).preimage_of_isOpenMap
      of_injective isOpenEmbedding_of.isOpenMap ?_
    rintro _ ⟨z, hz, rfl⟩
    exact hrange z hz
  have hb : ∀ z ∈ T, ∀ w ∈ T, blade (IdealRefinement.toBase z) =
      blade (IdealRefinement.toBase w) := fun z hz w hw ↦ by
    obtain ⟨p, hp⟩ := hrange z hz
    obtain ⟨q, hq⟩ := hrange w hw
    have := (hTY.image _ continuous_fst.continuousOn).subsingleton
      (mem_image_of_mem Prod.fst (show p ∈ of ⁻¹' _ from ⟨z, hz, hp.symm⟩))
      (mem_image_of_mem Prod.fst (show q ∈ of ⁻¹' _ from ⟨w, hw, hq.symm⟩))
    rw [← hp, ← hq]
    exact congrArg some this
  intro z hz w hw
  obtain ⟨⟨y, t⟩, hp⟩ := hrange z hz
  have ht := t.property.1
  have hz' : blade (IdealRefinement.toBase z) = some y := hp ▸ rfl
  have hzt : height (IdealRefinement.toBase z) = t := hp ▸ rfl
  let E := bladeAbove y (t / 2) \ {IdealRefinement.toBase z}
  have hE : E ∈ J := IdealRefinement.mem_mono (hB y _ (half_pos ht)) sdiff_subset
  have hO : IsOpen (IdealRefinement.toBase (J := J) ⁻¹' ({x | (t : ℝ) / 2 < height x} \ E)) :=
    IdealRefinement.isOpen_diff (isOpen_lt continuous_const continuous_height) hE
  have hC : IsClosed ({z} : Set (IdealRefinement J)) := by
    have := IdealRefinement.isClosed_of_mem (IdealRefinement.mem_mono (hB y _ ht)
      (singleton_subset_iff.2 ⟨hz', hzt.ge⟩) : {IdealRefinement.toBase z} ∈ J)
    rwa [← image_singleton, IdealRefinement.toBase.injective.preimage_image] at this
  by_contra hzw
  have hzO : IdealRefinement.toBase z ∈ {x | (t : ℝ) / 2 < height x} \ E :=
    ⟨by rw [mem_ofPred_eq, hzt]; linarith, fun h ↦ h.2 rfl⟩
  have hcov : T ⊆ IdealRefinement.toBase (J := J) ⁻¹' ({x | (t : ℝ) / 2 < height x} \ E) ∪ {z}ᶜ :=
    fun x _ ↦ by
      by_cases h : x = z
      · exact .inl (h ▸ hzO)
      · exact .inr h
  obtain ⟨x, hx, hx1, hx2⟩ := hT _ _ hO hC.isOpen_compl hcov ⟨z, hz, hzO⟩
    ⟨w, hw, fun h ↦ hzw (mem_singleton_iff.1 h).symm⟩
  refine hx1.2 ⟨⟨(hb x hx z hz).trans hz', hx1.1.le⟩, fun h ↦ hx2 ?_⟩
  exact IdealRefinement.toBase.injective h

/-- The apex is a dispersion point. -/
theorem hasDispersionPoint [TotallyDisconnectedSpace Y] (hJ : IdealRefinement.Codense J)
    (hB : ∀ y, ∀ ε > 0, bladeAbove y ε ∈ J) : HasDispersionPoint (IdealRefinement J) where
  toPreconnectedSpace := (hJ.connectedSpace_iff.2 inferInstance).toPreconnectedSpace
  exists_point := ⟨IdealRefinement.toBase.symm apex, fun _ hTa hT ↦
    isPreconnected_subsingleton hB hT fun h ↦ hTa h rfl⟩

/-! ### Sequences in a blade -/

/-- A sequence in a blade that converges to its end point. -/
theorem exists_seq (hB : ∀ y, ∀ ε > 0, bladeAbove y ε ∈ J) (y : Y) :
    ∃ q : ℕ → UniformCone Y, Function.Injective q ∧ range q ∈ J ∧
      (∀ n, base y ∈ closure (q '' Ici n)) ∧ base y ∉ range q := by
  let t : ℕ → ConeHeight := fun n ↦ ⟨1 - 1 / ((n : ℝ) + 2), by
    have : 1 / ((n : ℝ) + 2) ≤ 1 / 2 := one_div_le_one_div_of_le two_pos (by simp)
    constructor
    · linarith
    · have : 0 ≤ 1 / ((n : ℝ) + 2) := by positivity
      linarith⟩
  have hval : ∀ n, (t n : ℝ) = 1 - 1 / ((n : ℝ) + 2) := fun _ ↦ rfl
  have ht : Tendsto t atTop (𝓝 ⟨1, by norm_num, le_rfl⟩) := by
    rw [tendsto_subtype_rng]
    have h1 : Tendsto (fun n : ℕ ↦ 1 / ((n : ℝ) + 2)) atTop (𝓝 0) :=
      tendsto_const_nhds.div_atTop (tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds)
    have h2 := h1.const_sub 1
    rw [sub_zero] at h2
    exact h2
  refine ⟨fun n ↦ of (y, t n), fun m n h ↦ ?_, ?_, fun n ↦ ?_, ?_⟩
  · have h1 := congrArg Subtype.val (Prod.mk.inj (of_injective h)).2
    simp only [hval] at h1
    field_simp at h1
    exact_mod_cast (by linarith : (m : ℝ) = n)
  · refine IdealRefinement.mem_mono (hB y (1 / 2) (by norm_num)) ?_
    rintro _ ⟨n, rfl⟩
    refine ⟨rfl, ?_⟩
    have : 1 / ((n : ℝ) + 2) ≤ 1 / 2 := one_div_le_one_div_of_le two_pos (by simp)
    rw [height_of, hval]
    linarith
  · have hc := (continuous_of.comp (Continuous.prodMk_right y)).continuousAt
      (x := ⟨1, by norm_num, le_rfl⟩)
    exact mem_closure_of_tendsto (hc.tendsto.comp ht)
      ((eventually_ge_atTop n).mono fun k hk ↦ ⟨k, hk, rfl⟩)
  · rintro ⟨n, hn⟩
    have h1 := congrArg Subtype.val (Prod.mk.inj (of_injective hn)).2
    simp only [hval] at h1
    have : 0 < 1 / ((n : ℝ) + 2) := by positivity
    linarith

section

variable [Nonempty Y] (hJ : IdealRefinement.Codense J) (hB : ∀ y, ∀ ε > 0, bladeAbove y ε ∈ J)
include hB

include hJ in
/-- The refined cone is not semiregular. -/
theorem not_semiregularSpace : ¬SemiregularSpace (IdealRefinement J) := by
  obtain ⟨q, -, hr, hx, hn⟩ := exists_seq hB (Classical.arbitrary Y)
  exact hJ.not_semiregularSpace hr fun hc ↦
    hn (hc.closure_eq ▸ closure_mono (image_subset_range q (Ici 0)) (hx 0))

include hJ in
/-- The refined cone is not countably paracompact. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace (IdealRefinement J) := by
  obtain ⟨q, hq, hr, hx, -⟩ := exists_seq hB (Classical.arbitrary Y)
  exact hJ.not_countablyParacompactSpace hq hr hx

/-- The refined cone is not Lindelöf. -/
theorem not_lindelofSpace : ¬LindelofSpace (IdealRefinement J) := by
  let y := Classical.arbitrary Y
  refine IdealRefinement.not_lindelofSpace (hB y (1 / 2) (by norm_num)) fun hc ↦ ?_
  have : (Icc (1 / 2 : ℝ) 1).Countable := (hc.image height).mono fun t ht ↦ by
    exact ⟨of (y, ⟨t, by linarith [ht.1], ht.2⟩), ⟨rfl, ht.1⟩, rfl⟩
  rw [← Cardinal.le_aleph0_iff_set_countable, Cardinal.mk_Icc_real (by norm_num)] at this
  exact Cardinal.aleph0_lt_continuum.not_ge this

end

/-! ### Category -/

/-- The union of a blade and the apex is closed in the cone. -/
theorem isClosed_blade [T1Space Y] (y : Y) :
    IsClosed {z : UniformCone Y | z = apex ∨ blade z = some y} := by
  have : {z : UniformCone Y | z = apex ∨ blade z = some y}ᶜ = of '' ({y}ᶜ ×ˢ univ) := by
    ext z
    rcases z with _ | ⟨x, t⟩
    · refine ⟨fun h ↦ (h (.inl rfl)).elim, fun ⟨p, _, hp⟩ ↦ (of_ne_apex p hp).elim⟩
    · constructor
      · exact fun h ↦ ⟨(x, t), ⟨fun e ↦ h (.inr (congrArg some e)), trivial⟩, rfl⟩
      · rintro ⟨p, hp, he⟩ (h | h)
        · exact of_ne_apex _ h
        · exact hp.1 (congrArg Prod.fst (of_injective he) ▸ Option.some_injective _ h)
  rw [← isOpen_compl_iff, this]
  exact isOpen_image_of (isOpen_compl_singleton.prod isOpen_univ)

/-- The refinement by countably many blades is meagre if and only if the cone is. -/
theorem isMeagre_iff [T1Space Y] [Nonempty Y] {ℓ : Y → ℕ}
    (hY : ∀ V : Set Y, IsOpen V → V.Nonempty → ∀ n, ¬{y ∈ V | n ≤ ℓ y}.Countable)
    (hJ : ∀ E ∈ J, E ∈ traceIdeal blade (bladeLevel ℓ) false) :
    IsMeagre (univ : Set (IdealRefinement J)) ↔ IsMeagre (univ : Set Y) := by
  have hc := codense hY fun E hE ↦ trace_true_of_false (hJ E hE)
  have hc' := codense hY (J := traceIdeal blade (bladeLevel ℓ) false) fun E hE ↦
    trace_true_of_false hE
  have h1 : ∀ y, IsMeagre {z : UniformCone Y | z = apex ∨ blade z = some y} := fun y ↦ by
    refine IsNowhereDense.isMeagre ((isClosed_blade y).isNowhereDense_iff.2 ?_)
    by_contra h
    obtain ⟨z, hz, hz'⟩ := hc' {z : UniformCone Y | z = apex ∨ blade z = some y}
      (mem_traceIdeal_of_countable (((countable_singleton (some y)).insert none).mono (by
        rintro _ ⟨z, rfl | hz, rfl⟩
        · exact .inl rfl
        · exact .inr hz))) _ isOpen_interior (ne_empty_iff_nonempty.1 h)
    exact hz' (interior_subset hz)
  refine ⟨fun h ↦ meagre_base (IdealRefinement.Codense.isMeagre_univ_of (fun E hE ↦ ?_) h),
    fun h ↦ hc.isMeagre_univ (meagre_of_base h)⟩
  have hE' := (countable_of_mem_traceIdeal (hJ E hE)).preimage (Option.some_injective Y)
  refine ((h1 (Classical.arbitrary Y)).union (isMeagre_biUnion hE' fun y _ ↦ h1 y)).mono ?_
  rintro (_ | ⟨y, t⟩) hz
  · exact .inl (.inl rfl)
  · exact .inr (mem_biUnion (x := y) ⟨_, hz, rfl⟩ (.inr rfl))

end BladeFan

end TopologyByExample

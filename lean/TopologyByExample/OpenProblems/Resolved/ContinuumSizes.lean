/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt
public import Mathlib.Topology.Metrizable.Basic
import TopologyByExample.OpenProblems.Resolved.Hyperspaces
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Order.IntermediateValue

/-!
# Sizes of closed sets and neighbourhoods in the hyperspace

The largest value of a continuous function on a closed set depends continuously on the set, for
the Vietoris topology of a compact space. If the space is metrizable, a series of such functions
is a strictly monotone continuous size of closed sets. A strictly monotone continuous function on
the subcontinua between two given subcontinua takes, near each of them, all values which are near
its value there. We also describe the neighbourhoods in the hyperspace by distances.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.ContinuumSizes

open OpenProblems Resolved

variable {X : Type*} [TopologicalSpace X]

theorem bddAbove_image [CompactSpace X] {f : X → ℝ} (hf : Continuous f) (S : Set X) :
    BddAbove (f '' S) := (isCompact_range hf).bddAbove.mono (image_subset_range _ _)

theorem bddBelow_image [CompactSpace X] {f : X → ℝ} (hf : Continuous f) (S : Set X) :
    BddBelow (f '' S) := (isCompact_range hf).bddBelow.mono (image_subset_range _ _)

theorem exists_eq_sSup [CompactSpace X] {f : X → ℝ} (hf : Continuous f)
    (K : VietorisHyperspace X) : ∃ p ∈ K.val, f p = sSup (f '' K.val) :=
  (K.property.1.isCompact.image hf).sSup_mem (K.property.2.image f)

theorem exists_eq_sInf [CompactSpace X] {f : X → ℝ} (hf : Continuous f)
    (K : VietorisHyperspace X) : ∃ p ∈ K.val, f p = sInf (f '' K.val) :=
  (K.property.1.isCompact.image hf).sInf_mem (K.property.2.image f)

/-- The largest value of a function on a closed set is continuous. -/
theorem continuous_sSup [CompactSpace X] {f : X → ℝ} (hf : Continuous f) :
    Continuous fun K : VietorisHyperspace X ↦ sSup (f '' K.val) := by
  refine continuous_iff_continuousAt.mpr fun K ↦ tendsto_order.mpr ⟨fun c hc ↦ ?_, fun c hc ↦ ?_⟩
  · obtain ⟨p, hp, hpe⟩ := exists_eq_sSup hf K
    filter_upwards [(Hyperspaces.isOpen_meets (isOpen_lt continuous_const hf)).mem_nhds
      ⟨p, hp, hc.trans_eq hpe.symm⟩] with L hL
    obtain ⟨q, hq, hcq⟩ := hL
    exact lt_of_lt_of_le hcq (le_csSup (bddAbove_image hf _) (mem_image_of_mem f hq))
  · filter_upwards [(Hyperspaces.isOpen_subset (isOpen_lt hf continuous_const)).mem_nhds
      (fun p hp ↦ (le_csSup (bddAbove_image hf _) (mem_image_of_mem f hp)).trans_lt hc)] with L hL
    obtain ⟨q, hq, hqe⟩ := exists_eq_sSup hf L
    exact hqe ▸ hL hq

/-- The least value of a function on a closed set is continuous. -/
theorem continuous_sInf [CompactSpace X] {f : X → ℝ} (hf : Continuous f) :
    Continuous fun K : VietorisHyperspace X ↦ sInf (f '' K.val) := by
  refine continuous_iff_continuousAt.mpr fun K ↦ tendsto_order.mpr ⟨fun c hc ↦ ?_, fun c hc ↦ ?_⟩
  · filter_upwards [(Hyperspaces.isOpen_subset (isOpen_lt continuous_const hf)).mem_nhds
      (fun p hp ↦ hc.trans_le (csInf_le (bddBelow_image hf _) (mem_image_of_mem f hp)))] with L hL
    obtain ⟨q, hq, hqe⟩ := exists_eq_sInf hf L
    exact hqe ▸ hL hq
  · obtain ⟨p, hp, hpe⟩ := exists_eq_sInf hf K
    filter_upwards [(Hyperspaces.isOpen_meets (isOpen_lt hf continuous_const)).mem_nhds
      ⟨p, hp, hpe.trans_lt hc⟩] with L hL
    obtain ⟨q, hq, hcq⟩ := hL
    exact lt_of_le_of_lt (csInf_le (bddBelow_image hf _) (mem_image_of_mem f hq)) hcq

/-- Finite unions of variable closed sets are continuous. -/
theorem continuous_iUnion {ι W : Type*} [Finite ι] [TopologicalSpace W]
    {f : ι → W → VietorisHyperspace X} (hf : ∀ i, Continuous (f i)) {h : W → VietorisHyperspace X}
    (hh : ∀ a, (h a).val = ⋃ i, (f i a).val) : Continuous h := by
  refine continuous_generateFrom_iff.mpr ?_
  rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
  · have h1 : h ⁻¹' {F | F.val ⊆ U} = ⋂ i, f i ⁻¹' {F | F.val ⊆ U} := by
      ext a
      rw [mem_iInter]
      change (h a).val ⊆ U ↔ ∀ i, (f i a).val ⊆ U
      rw [hh, iUnion_subset_iff]
    rw [h1]
    exact isOpen_iInter_of_finite fun i ↦ (Hyperspaces.isOpen_subset hU).preimage (hf i)
  · have h1 : h ⁻¹' {F | (F.val ∩ U).Nonempty} = ⋃ i, f i ⁻¹' {F | (F.val ∩ U).Nonempty} := by
      ext a
      rw [mem_iUnion]
      change ((h a).val ∩ U).Nonempty ↔ ∃ i, ((f i a).val ∩ U).Nonempty
      rw [hh, iUnion_inter, nonempty_iUnion]
    rw [h1]
    exact isOpen_iUnion fun i ↦ (Hyperspaces.isOpen_meets hU).preimage (hf i)

/-- The union of two variable closed sets is continuous. -/
theorem continuous_union {W : Type*} [TopologicalSpace W] {f g h : W → VietorisHyperspace X}
    (hf : Continuous f) (hg : Continuous g) (hh : ∀ a, (h a).val = (f a).val ∪ (g a).val) :
    Continuous h := by
  refine continuous_iUnion (f := fun b : Bool ↦ if b then f else g)
    (fun b ↦ by cases b; exacts [hg, hf]) fun a ↦ ?_
  rw [hh, union_eq_iUnion]
  exact iUnion_congr fun b ↦ by cases b <;> rfl

/-- The image of a variable interval under a path is continuous. -/
theorem continuous_segment {W : Type*} [TopologicalSpace W] {γ : ℝ → X} (hγ : Continuous γ)
    {f g : W → ℝ} (hf : Continuous f) (hg : Continuous g) (hfg : ∀ a, f a ≤ g a)
    {h : W → VietorisHyperspace X} (hh : ∀ a, (h a).val = γ '' Icc (f a) (g a)) :
    Continuous h := by
  refine Hyperspaces.continuous_image_param (X := unitInterval)
    (κ := fun _ ↦ ⟨univ, isClosed_univ, univ_nonempty⟩) continuous_const
    (g := fun q ↦ γ (f q.1 + q.2 * (g q.1 - f q.1))) (by fun_prop) fun a ↦ ?_
  rw [hh, image_univ]
  ext p
  constructor
  · rintro ⟨s, hs, rfl⟩
    rcases (hfg a).eq_or_lt with h1 | h1
    · refine ⟨0, ?_⟩
      have h2 : s = f a := le_antisymm (hs.2.trans h1.symm.le) hs.1
      simp [h2]
    · refine ⟨⟨(s - f a) / (g a - f a), div_nonneg (by linarith [hs.1]) (by linarith), ?_⟩, ?_⟩
      · rw [div_le_one (by linarith)]
        linarith [hs.2]
      · simp only
        rw [div_mul_cancel₀ _ (by linarith), add_sub_cancel]
  · rintro ⟨x, rfl⟩
    refine ⟨_, ⟨?_, ?_⟩, rfl⟩
    · have := mul_nonneg x.property.1 (sub_nonneg.mpr (hfg a))
      linarith
    · have := mul_le_mul_of_nonneg_right x.property.2 (sub_nonneg.mpr (hfg a))
      linarith

/-- A compact metrizable space has a strictly monotone continuous size of closed sets. -/
theorem exists_size (X : Type*) [TopologicalSpace X] [CompactSpace X]
    [TopologicalSpace.MetrizableSpace X] :
    ∃ w : VietorisHyperspace X → ℝ, Continuous w ∧ ∀ K L, K.val ⊂ L.val → w K < w L := by
  let := TopologicalSpace.metrizableSpaceMetric X
  rcases isEmpty_or_nonempty X with hX | hX
  · refine ⟨fun _ ↦ 0, continuous_const, fun K _ _ ↦ ?_⟩
    obtain ⟨x, -⟩ := K.property.2
    exact hX.elim x
  let φ (n : ℕ) (x : X) : ℝ :=
    max (1 / ((n.unpair.1 : ℝ) + 1) - dist x (TopologicalSpace.denseSeq X n.unpair.2)) 0
  have hφ (n : ℕ) : Continuous (φ n) := by fun_prop
  have hφ0 (n : ℕ) (x : X) : 0 ≤ φ n x := le_max_right _ _
  have hφ1 (n : ℕ) (x : X) : φ n x ≤ 1 := by
    refine max_le ?_ zero_le_one
    have h1 : 1 / ((n.unpair.1 : ℝ) + 1) ≤ 1 := by
      rw [div_le_one (by positivity)]
      linarith [(Nat.cast_nonneg n.unpair.1 : (0 : ℝ) ≤ _)]
    linarith [dist_nonneg (x := x) (y := TopologicalSpace.denseSeq X n.unpair.2)]
  let m (n : ℕ) (K : VietorisHyperspace X) : ℝ := sSup (φ n '' K.val)
  have hm0 (n : ℕ) (K : VietorisHyperspace X) : 0 ≤ m n K := by
    obtain ⟨p, -, hp⟩ := exists_eq_sSup (hφ n) K
    exact (hφ0 n p).trans_eq hp
  have hm1 (n : ℕ) (K : VietorisHyperspace X) : m n K ≤ 1 := by
    obtain ⟨p, -, hp⟩ := exists_eq_sSup (hφ n) K
    exact hp.symm.trans_le (hφ1 n p)
  have hle (n : ℕ) (K : VietorisHyperspace X) : ‖(1 / 2 : ℝ) ^ n * m n K‖ ≤ (1 / 2) ^ n := by
    rw [Real.norm_of_nonneg (mul_nonneg (by positivity) (hm0 n K))]
    exact mul_le_of_le_one_right (by positivity) (hm1 n K)
  have hs (K : VietorisHyperspace X) : Summable fun n ↦ (1 / 2 : ℝ) ^ n * m n K :=
    .of_norm_bounded summable_geometric_two (hle · K)
  refine ⟨fun K ↦ ∑' n, (1 / 2 : ℝ) ^ n * m n K, continuous_tsum
    (fun n ↦ continuous_const.mul (continuous_sSup (hφ n))) summable_geometric_two hle, ?_⟩
  intro K L hKL
  obtain ⟨y, hyL, hyK⟩ := exists_of_ssubset hKL
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp K.property.1.isOpen_compl y hyK
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt (half_pos hε)
  obtain ⟨l, hl⟩ := Metric.denseRange_iff.mp (TopologicalSpace.denseRange_denseSeq X) y
    (1 / ((k : ℝ) + 1)) (by positivity)
  refine Summable.tsum_lt_tsum (i := Nat.pair k l) (fun n ↦ ?_) ?_ (hs K) (hs L)
  · exact mul_le_mul_of_nonneg_left (csSup_le_csSup (bddAbove_image (hφ n) _) (K.property.2.image _)
      (image_mono hKL.subset)) (by positivity)
  · refine mul_lt_mul_of_pos_left ?_ (by positivity)
    have h1 : 0 < φ (Nat.pair k l) y := by
      simp only [φ, Nat.unpair_pair]
      exact lt_max_of_lt_left (by linarith)
    refine lt_of_le_of_lt ?_ (h1.trans_le (le_csSup (bddAbove_image (hφ _) _)
      (mem_image_of_mem _ hyL)))
    obtain ⟨p, hpK, hp⟩ := exists_eq_sSup (hφ (Nat.pair k l)) K
    refine hp.symm.trans_le ?_
    simp only [φ, Nat.unpair_pair]
    refine max_le ?_ le_rfl
    have h2 : ε ≤ dist p y := not_lt.mp fun h ↦ hball h hpK
    linarith [dist_triangle p (TopologicalSpace.denseSeq X l) y,
      dist_comm y (TopologicalSpace.denseSeq X l)]

/-- The neighbourhoods in the hyperspace are locally convex for the inclusion. -/
theorem exists_convex {𝒰 : Set (VietorisHyperspace X)} (h𝒰 : IsOpen 𝒰) :
    ∀ K ∈ 𝒰, ∃ 𝒱 ⊆ 𝒰, IsOpen 𝒱 ∧ K ∈ 𝒱 ∧ ∀ L ∈ 𝒱, ∀ L' ∈ 𝒱, ∀ M : VietorisHyperspace X,
      L.val ⊆ M.val → M.val ⊆ L'.val → M ∈ 𝒱 := by
  induction h𝒰 with
  | basic 𝒰 h =>
    intro K hK
    rcases h with ⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩
    · exact ⟨_, subset_rfl, Hyperspaces.isOpen_subset hU, hK,
        fun L _ L' hL' M _ h2 ↦ h2.trans hL'⟩
    · exact ⟨_, subset_rfl, Hyperspaces.isOpen_meets hU, hK,
        fun L hL L' _ M h1 _ ↦ Set.Nonempty.mono (inter_subset_inter_left _ h1) hL⟩
  | univ =>
    exact fun K _ ↦ ⟨univ, subset_rfl, isOpen_univ, mem_univ _, fun _ _ _ _ _ _ _ ↦ mem_univ _⟩
  | inter 𝒰 𝒰' _ _ h h' =>
    rintro K ⟨hK, hK'⟩
    obtain ⟨𝒱, h1, h2, h3, h4⟩ := h K hK
    obtain ⟨𝒱', h1', h2', h3', h4'⟩ := h' K hK'
    exact ⟨𝒱 ∩ 𝒱', inter_subset_inter h1 h1', h2.inter h2', ⟨h3, h3'⟩, fun L hL L' hL' M h5 h6 ↦
      ⟨h4 L hL.1 L' hL'.1 M h5 h6, h4' L hL.2 L' hL'.2 M h5 h6⟩⟩
  | sUnion S _ h =>
    rintro K ⟨𝒰, h𝒰, hK⟩
    obtain ⟨𝒱, h1, h2, h3, h4⟩ := h 𝒰 h𝒰 K hK
    exact ⟨𝒱, h1.trans (subset_sUnion_of_mem h𝒰), h2, h3, h4⟩

/-- A strictly monotone continuous function on the subcontinua between two given subcontinua takes
all values which are near its value at a subcontinuum in each neighbourhood. -/
theorem eventually_exists_eq [CompactSpace X] [T2Space X] {A B : SubcontinuumHyperspace X}
    {u : SubcontinuumHyperspace X → ℝ}
    (hu : ContinuousOn u {C | A.val.val ⊆ C.val.val ∧ C.val.val ⊆ B.val.val})
    (hmono : ∀ C D : SubcontinuumHyperspace X, A.val.val ⊆ C.val.val → C.val.val ⊂ D.val.val →
      D.val.val ⊆ B.val.val → u C < u D) {K : SubcontinuumHyperspace X}
    (hAK : A.val.val ⊆ K.val.val) (hKB : K.val.val ⊆ B.val.val)
    {𝒩 : Set (SubcontinuumHyperspace X)} (h𝒩 : 𝒩 ∈ 𝓝 K) :
    ∀ᶠ s in 𝓝 (u K), u A ≤ s → s ≤ u B →
      ∃ C ∈ 𝒩, A.val.val ⊆ C.val.val ∧ C.val.val ⊆ B.val.val ∧ u C = s := by
  obtain ⟨𝒰, ⟨𝒰', h𝒰', rfl⟩, h1, h2⟩ : ∃ 𝒰, IsOpen 𝒰 ∧ K ∈ 𝒰 ∧ 𝒰 ⊆ 𝒩 := by
    obtain ⟨𝒰, h1, h2, h3⟩ := mem_nhds_iff.mp h𝒩
    exact ⟨𝒰, h2, h3, h1⟩
  obtain ⟨𝒱, h𝒱𝒰, h𝒱, hK𝒱, hconv⟩ := exists_convex h𝒰' K.val h1
  have h𝒱K : Subtype.val ⁻¹' 𝒱 ∈ 𝓝 K := (h𝒱.preimage continuous_subtypeVal).mem_nhds hK𝒱
  -- two subcontinua, one of which is the given one, are joined by the values between them
  have key (C D : SubcontinuumHyperspace X) (hC : C.val ∈ 𝒱) (hD : D.val ∈ 𝒱)
      (hAC : A.val.val ⊆ C.val.val) (hCD : C.val.val ⊆ D.val.val) (hDB : D.val.val ⊆ B.val.val) :
      ∀ s ∈ Icc (u C) (u D),
        ∃ C ∈ 𝒩, A.val.val ⊆ C.val.val ∧ C.val.val ⊆ B.val.val ∧ u C = s := by
    intro s hs
    obtain ⟨M, ⟨hM1, hM2⟩, hM⟩ := (Hyperspaces.isConnected_between hCD).isPreconnected
      |>.intermediate_value (a := C) (b := D) ⟨subset_rfl, hCD⟩ ⟨hCD, subset_rfl⟩
      (hu.mono fun M hM ↦ ⟨hAC.trans hM.1, hM.2.trans hDB⟩) hs
    exact ⟨M, h2 (h𝒱𝒰 (hconv _ hC _ hD _ hM1 hM2)), hAC.trans hM1, hM2.trans hDB, hM⟩
  -- a proper extension
  have ext_of_ssubset (C D : SubcontinuumHyperspace X) (hCD : C.val.val ⊂ D.val.val)
      (hK : K = C ∨ K = D) : ∃ M : SubcontinuumHyperspace X, M.val ∈ 𝒱 ∧ C.val.val ⊆ M.val.val ∧
        M.val.val ⊆ D.val.val ∧ M ≠ K := by
    have hconn := Hyperspaces.isConnected_between hCD.subset
    have hne : {M : SubcontinuumHyperspace X | C.val.val ⊆ M.val.val ∧
        M.val.val ⊆ D.val.val}.Nontrivial := ⟨C, ⟨subset_rfl, hCD.subset⟩, D,
      ⟨hCD.subset, subset_rfl⟩, fun h ↦ hCD.ne (congrArg (fun M ↦ M.val.val) h)⟩
    have hKm : K ∈ {M : SubcontinuumHyperspace X | C.val.val ⊆ M.val.val ∧
        M.val.val ⊆ D.val.val} := by
      rcases hK with rfl | rfl
      exacts [⟨subset_rfl, hCD.subset⟩, ⟨hCD.subset, subset_rfl⟩]
    have hacc := hconn.isPreconnected.preperfect_of_nontrivial hne K hKm
    obtain ⟨M, ⟨hM1, hM2⟩, hM3⟩ := accPt_iff_nhds.mp hacc _ h𝒱K
    exact ⟨M, hM1, hM2.1, hM2.2, hM3⟩
  have hup : ∀ᶠ s in 𝓝[≥] (u K), u A ≤ s → s ≤ u B →
      ∃ C ∈ 𝒩, A.val.val ⊆ C.val.val ∧ C.val.val ⊆ B.val.val ∧ u C = s := by
    rcases hKB.eq_or_ssubset with h3 | h3
    · obtain rfl : K = B := Subtype.ext (Subtype.ext h3)
      filter_upwards [self_mem_nhdsWithin] with s hs _ hs'
      exact ⟨K, mem_of_mem_nhds h𝒩, hAK, hKB, le_antisymm hs hs'⟩
    · obtain ⟨M, hM1, hM2, hM3, hM4⟩ := ext_of_ssubset K B h3 (.inl rfl)
      have h4 : K.val.val ⊂ M.val.val :=
        hM2.ssubset_of_ne fun h ↦ hM4 (Subtype.ext (Subtype.ext h.symm))
      filter_upwards [Icc_mem_nhdsGE (hmono K M hAK h4 hM3)] with s hs _ _
      exact key K M hK𝒱 hM1 hAK hM2 hM3 s hs
  have hdown : ∀ᶠ s in 𝓝[≤] (u K), u A ≤ s → s ≤ u B →
      ∃ C ∈ 𝒩, A.val.val ⊆ C.val.val ∧ C.val.val ⊆ B.val.val ∧ u C = s := by
    rcases hAK.eq_or_ssubset with h3 | h3
    · obtain rfl : A = K := Subtype.ext (Subtype.ext h3)
      filter_upwards [self_mem_nhdsWithin] with s hs hs' _
      exact ⟨A, mem_of_mem_nhds h𝒩, hAK, hKB, le_antisymm hs' hs⟩
    · obtain ⟨M, hM1, hM2, hM3, hM4⟩ := ext_of_ssubset A K h3 (.inr rfl)
      have h4 : M.val.val ⊂ K.val.val :=
        hM3.ssubset_of_ne fun h ↦ hM4 (Subtype.ext (Subtype.ext h))
      filter_upwards [Icc_mem_nhdsLE (hmono M K hM2 h4 hKB)] with s hs _ _
      exact key M K hM1 hK𝒱 hM2 hM3 hKB s hs
  rw [← nhdsLE_sup_nhdsGE]
  exact eventually_sup.mpr ⟨hdown, hup⟩

/-- A neighbourhood in the hyperspace contains all closed sets with a small distance. -/
theorem exists_close {Y : Type*} [MetricSpace Y] [CompactSpace Y]
    {𝒩 : Set (SubcontinuumHyperspace Y)} {K : SubcontinuumHyperspace Y} (h𝒩 : 𝒩 ∈ 𝓝 K) :
    ∃ δ > 0, ∀ L : SubcontinuumHyperspace Y, (∀ p ∈ K.val.val, ∃ q ∈ L.val.val, dist p q < δ) →
      (∀ q ∈ L.val.val, ∃ p ∈ K.val.val, dist p q < δ) → L ∈ 𝒩 := by
  have key {𝒰 : Set (VietorisHyperspace Y)} (h𝒰 : IsOpen 𝒰) (K : VietorisHyperspace Y)
      (hK : K ∈ 𝒰) : ∃ δ > 0, ∀ L : VietorisHyperspace Y,
        (∀ p ∈ K.val, ∃ q ∈ L.val, dist p q < δ) → (∀ q ∈ L.val, ∃ p ∈ K.val, dist p q < δ) →
          L ∈ 𝒰 := by
    induction h𝒰 generalizing K with
    | basic 𝒰 h =>
      rcases h with ⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩
      · obtain ⟨δ, hδ, h1⟩ := K.property.1.isCompact.exists_thickening_subset_open hU hK
        refine ⟨δ, hδ, fun L _ h2 q hq ↦ h1 ?_⟩
        obtain ⟨p, hp, hpq⟩ := h2 q hq
        exact Metric.mem_thickening_iff.mpr ⟨p, hp, by rwa [dist_comm]⟩
      · obtain ⟨p, hp, hpU⟩ := hK
        obtain ⟨δ, hδ, h1⟩ := Metric.isOpen_iff.mp hU p hpU
        refine ⟨δ, hδ, fun L h2 _ ↦ ?_⟩
        obtain ⟨q, hq, hpq⟩ := h2 p hp
        exact ⟨q, hq, h1 (by rwa [Metric.mem_ball, dist_comm])⟩
    | univ => exact ⟨1, one_pos, fun _ _ _ ↦ mem_univ _⟩
    | inter 𝒰 𝒰' _ _ h h' =>
      obtain ⟨δ, hδ, h1⟩ := h K hK.1
      obtain ⟨δ', hδ', h1'⟩ := h' K hK.2
      refine ⟨min δ δ', lt_min hδ hδ', fun L h2 h3 ↦ ⟨h1 L (fun p hp ↦ ?_) fun q hq ↦ ?_,
        h1' L (fun p hp ↦ ?_) fun q hq ↦ ?_⟩⟩
      · exact (h2 p hp).imp fun q hq ↦ ⟨hq.1, hq.2.trans_le (min_le_left _ _)⟩
      · exact (h3 q hq).imp fun p hp ↦ ⟨hp.1, hp.2.trans_le (min_le_left _ _)⟩
      · exact (h2 p hp).imp fun q hq ↦ ⟨hq.1, hq.2.trans_le (min_le_right _ _)⟩
      · exact (h3 q hq).imp fun p hp ↦ ⟨hp.1, hp.2.trans_le (min_le_right _ _)⟩
    | sUnion S _ h =>
      obtain ⟨𝒰, h𝒰, hK⟩ := hK
      obtain ⟨δ, hδ, h1⟩ := h 𝒰 h𝒰 K hK
      exact ⟨δ, hδ, fun L h2 h3 ↦ ⟨𝒰, h𝒰, h1 L h2 h3⟩⟩
  obtain ⟨𝒰, h1, ⟨𝒰', h𝒰', rfl⟩, h2⟩ := mem_nhds_iff.mp h𝒩
  obtain ⟨δ, hδ, h3⟩ := key h𝒰' K.val h2
  exact ⟨δ, hδ, fun L h4 h5 ↦ h1 (h3 L.val h4 h5)⟩

end TopologyByExample.ContinuumSizes

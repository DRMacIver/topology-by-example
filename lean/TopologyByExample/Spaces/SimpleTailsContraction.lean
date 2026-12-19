/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SimpleTails
import all TopologyByExample.Spaces.SimpleTails
import Mathlib.Data.Nat.Pairing
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Topology.Algebra.Module.LocallyConvex

/-!
# Contracting open neighbourhoods of the common endpoint

At positive times the deformed sequence encodes the starting point and time
in its tail. The set of starting sequences which ever visit a given countable
closed set is therefore countable, and is closed by compactness of the time
interval. This gives continuity at the endpoint throughout the deformation.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

open Topology Set Filter
open scoped unitInterval

namespace TopologyByExample.SimpleTails

open Space

private def label (v : E) (p : I × E) (n : ℕ) : ℝ :=
  match (Nat.unpair n).1 with
  | 0 => v n
  | 1 => p.1
  | i + 2 => p.2 i

private def flow (v : E) (p : I × E) : E := shift (label v p) p.1 p.2

private theorem continuous_flow (v : E) : Continuous (flow v) := by
  apply continuous_pi
  intro n
  have hc : Continuous (fun p : I × E ↦ label v p n) := by
    unfold label
    cases (Nat.unpair n).1 with
    | zero => exact continuous_const
    | succ k =>
      cases k with
      | zero => exact continuous_subtypeVal.comp continuous_fst
      | succ i => exact (continuous_apply i).comp continuous_snd
  unfold flow shift weight
  fun_prop

private theorem flow_zero (v x : E) : flow v (0, x) = x := shift_zero _ _

private theorem encoded (v : E) {p : I × E} (hp : p.1 ≠ 0) (k : ℕ) :
    ∀ᶠ n : ℕ in atTop, flow v p (Nat.pair k n) = label v p (Nat.pair k n) := by
  obtain ⟨m, hm⟩ := eventually_atTop.mp (shift_tail (label v p) p.2 hp)
  exact eventually_atTop.mpr ⟨m, fun n hn ↦ hm _ (hn.trans (Nat.right_le_pair k n))⟩

private theorem flow_inj (v : E) : InjOn (flow v) {p | p.1 ≠ 0} := by
  intro p hp q hq h
  have he (k : ℕ) : ∃ n, label v p (Nat.pair k n) = label v q (Nat.pair k n) := by
    obtain ⟨n, hn, hm⟩ := ((encoded v hp k).and (encoded v hq k)).exists
    rw [h] at hn
    exact ⟨n, hn.symm.trans hm⟩
  refine Prod.ext (Subtype.ext ?_) (funext fun i ↦ ?_)
  · obtain ⟨n, hn⟩ := he 1
    simpa only [label, Nat.unpair_pair] using hn
  · obtain ⟨n, hn⟩ := he (i + 2)
    simpa only [label, Nat.unpair_pair] using hn

private def visits (v : E) (L : Set E) : Set E := Prod.snd '' (flow v ⁻¹' L)

private theorem closed_visits (v : E) {L : Set E} (hL : IsClosed L) :
    IsClosed (visits v L) :=
  isClosedMap_snd_of_compactSpace _ (hL.preimage (continuous_flow v))

private theorem countable_visits (v : E) {L : Set E} (hL : L.Countable) :
    (visits v L).Countable := by
  let A : Set (I × E) := {p | p.1 ≠ 0} ∩ flow v ⁻¹' L
  have ha : A.Countable := (show MapsTo (flow v) A L from fun _ h ↦ h.2).countable_of_injOn
    ((flow_inj v).mono inter_subset_left) hL
  refine (hL.union (ha.image Prod.snd)).mono ?_
  rintro _ ⟨⟨s,x⟩, hm, rfl⟩
  by_cases hs : s = 0
  · subst s
    exact Or.inl (flow_zero v x ▸ (show flow v (0, x) ∈ L from hm))
  exact Or.inr ⟨(s, x), ⟨hs, hm⟩, rfl⟩

variable {v : E} {K : Set E}

private theorem Good.outside (hv : Good v K) {s : I} (hs : s ≠ 0) (x : E) :
    flow v (s, x) ∉ K ∧ flow v (s, x) ∉ finitePart := by
  have he : ∀ᶠ n : ℕ in atTop, flow v (s, x) (Nat.pair 0 n) = v (Nat.pair 0 n) := by
    simpa only [label, Nat.unpair_pair] using (encoded v (p := (s, x)) hs 0)
  constructor
  · obtain ⟨n, hn⟩ := he.exists
    exact fun hm ↦ (hv _).2 _ hm hn.symm
  intro hm
  obtain ⟨m, h⟩ := eventually_atTop.mp hm
  obtain ⟨n, hn, hmn⟩ := (he.and (eventually_ge_atTop m)).exists
  exact (hv _).1 (hn.symm.trans (h _ (hmn.trans (Nat.right_le_pair 0 n))))

private def deform (v : E) : I × Space → Space
  | (_, tip) => tip
  | (s, pt z) => if s = 1 then tip else pt (flow v (s, z.1), z.2 + rise s)

private theorem deform_zero (v : E) (y : Space) : deform v (0, y) = y := by
  cases y <;> simp [deform, flow_zero, rise]

private theorem deform_one (v : E) (y : Space) : deform v (1, y) = tip := by
  cases y <;> simp [deform]

private theorem Good.at_tip (hv : Good v K) (s : I) : ContinuousAt (deform v) (s, tip) := by
  change Tendsto _ _ (𝓝 tip)
  refine tendsto_nhds.mpr fun U hu hm ↦ ?_
  obtain ⟨⟨L, hl, hL, hl'⟩, c, hc⟩ := hu.2 hm
  let D := visits v L ×ˢ Iic c
  have hd : IsClosed (pt '' D) := closed_image
    ((closed_visits v hl).prod isClosed_Iic) (closed_visits v hl)
    (countable_visits v hL) (fun _ h ↦ h.1) (c := c) (fun _ h ↦ h.2)
  have hn : tip ∉ pt '' D := by rintro ⟨_, _, h⟩; cases h
  have ht : Tendsto Prod.snd (𝓝 (s, tip)) (𝓝 tip) := continuous_snd.tendsto _
  filter_upwards [ht.eventually (hu.eventually_mem hm),
    ht.eventually (hd.isOpen_compl.eventually_mem hn)] with p hp hd'
  rcases p with ⟨t, y⟩
  change deform v (t, y) ∈ U
  by_cases ht0 : t = 0
  · rw [ht0, deform_zero]
    exact hp
  cases y with
  | tip => exact hm
  | pt z =>
    rw [deform]
    split
    · exact hm
    rename_i ht1
    by_cases h : flow v (t, z.1) ∈ L
    · have hm' : c < z.2 := lt_of_not_ge fun he ↦
        hd' ⟨z, ⟨⟨(t, z.1), h, rfl⟩, he⟩, rfl⟩
      exact hc _ (hv.outside ht0 _).2 _ (hm'.trans_le (le_add_of_nonneg_right (rise_nonneg ht1)))
    exact hl' _ h _

private theorem Good.at_pt (hv : Good v K) (s : I) (z : E × ℝ) :
    ContinuousAt (deform v) (s, pt z) := by
  have ho := (Homeomorph.refl I).isOpenEmbedding.prodMap embedded
  apply (ho.continuousAt_iff (g := deform v) (x := (s, z))).mp
  change ContinuousAt (fun w : I × E × ℝ ↦ deform v (w.1, pt w.2)) (s, z)
  by_cases hs : s = 1
  · subst s
    change Tendsto _ _ (𝓝 (deform v (1, pt z)))
    rw [deform_one]
    refine tendsto_nhds.mpr fun U hu hm ↦ ?_
    obtain ⟨c, hc⟩ := (hu.2 hm).2
    have hr := eventually_nhdsWithin_iff.mp (rise_top.eventually
      (eventually_gt_atTop (c - (z.2 - 1))))
    have hf : Tendsto Prod.fst (𝓝 ((1 : I), z)) (𝓝 1) := continuous_fst.tendsto _
    have hh : Tendsto (fun w : I × E × ℝ ↦ w.2.2) (𝓝 ((1 : I), z)) (𝓝 z.2) :=
      continuous_snd.snd.tendsto _
    filter_upwards [hf.eventually hr,
      hf.eventually (isOpen_compl_singleton.eventually_mem (one_ne_zero (α := I))),
      hh.eventually (lt_mem_nhds (sub_one_lt z.2))] with w hw h0 h1
    change deform v (w.1, pt w.2) ∈ U
    rw [deform]
    split
    · exact hm
    rename_i hne
    apply hc _ (hv.outside h0 _).2
    have hh' : c - (z.2 - 1) < rise w.1 := hw hne
    change z.2 - 1 < w.2.2 at h1
    linarith
  have hr : ContinuousAt rise s :=
    ((continuousAt_const.sub continuous_subtypeVal.continuousAt).inv₀
      (sub_ne_zero.mpr fun he ↦ hs (Subtype.ext he.symm))).sub continuousAt_const
  have hf : Continuous (fun w : I × E × ℝ ↦ flow v (w.1, w.2.1)) :=
    (continuous_flow v).comp (continuous_fst.prodMk continuous_snd.fst)
  have hh : ContinuousAt (fun w : I × E × ℝ ↦ w.2.2 + rise w.1) (s, z) :=
    continuous_snd.snd.continuousAt.add (hr.tendsto.comp (continuous_fst.tendsto (s, z)))
  apply (continuous_pt.continuousAt.comp (hf.continuousAt.prodMk_nhds hh)).congr
  filter_upwards [(continuous_fst.tendsto (s, z)).eventually
    (isOpen_compl_singleton.eventually_mem hs)] with w hw
  exact (ite_eq_right (show w.1 ≠ 1 from hw)).symm

private theorem Good.continuous (hv : Good v K) : Continuous (deform v) := by
  apply continuous_iff_continuousAt.mpr
  rintro ⟨s, z | _⟩
  · exact hv.at_pt s z
  · exact hv.at_tip s

/-- Every open neighbourhood of the common endpoint contracts to it. -/
theorem contractible_at_tip {U : Set Space} (hu : IsOpen U) (hm : tip ∈ U) :
    ContractibleSpace U := by
  obtain ⟨D, _, hd, hD⟩ := (hu.2 hm).1
  obtain ⟨v, hv⟩ := find_tail hd
  have hmem (w : I × U) : deform v (w.1, w.2.val) ∈ U := by
    by_cases hs : w.1 = 0
    · rw [hs, deform_zero]
      exact w.2.property
    cases w.2.val with
    | tip => exact hm
    | pt z =>
      rw [deform]
      split
      · exact hm
      exact hD _ (hv.outside hs _).1 _
  apply (contractible_iff_id_nullhomotopic U).mpr
  exact ⟨⟨tip, hm⟩, ⟨{
    toFun := fun w ↦ ⟨_, hmem w⟩
    continuous_toFun := (hv.continuous.comp
      (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd))).subtype_mk _
    map_zero_left := fun z ↦ Subtype.ext (deform_zero v z.val)
    map_one_left := fun z ↦ Subtype.ext (deform_one v z.val) }⟩⟩

/-- The whole space contracts to the common endpoint. -/
theorem contractible : ContractibleSpace Space :=
  (Homeomorph.Set.univ Space).contractibleSpace_iff.mp
    (contractible_at_tip isOpen_univ (mem_univ _))

/-- Contractible open sets form a basis. -/
theorem localContractible : LocalHomotopy.LocalContractible Space := by
  rintro (z | _) U hu
  · have hh := continuous_pt.continuousAt.preimage_mem_nhds hu
    obtain ⟨V, hv, hc, hs⟩ := (locallyConvexSpace_iff_exists_convex_subset ℝ (E × ℝ)).mp
      inferInstance z (pt ⁻¹' U) hh
    have hm := mem_interior_iff_mem_nhds.mpr hv
    exact ⟨_, (open_pt _ isOpen_interior).mem_nhds (mem_image_of_mem _ hm),
      open_pt _ isOpen_interior, image_subset_iff.mpr (interior_subset.trans hs),
      (embedded.isEmbedding.homeomorphImage (interior V)).contractibleSpace_iff.mp
        (hc.interior.contractibleSpace ⟨z, hm⟩)⟩
  · obtain ⟨V, hs, hv, hm⟩ := mem_nhds_iff.mp hu
    exact ⟨V, hv.mem_nhds hm, hv, hs, contractible_at_tip hv hm⟩

end TopologyByExample.SimpleTails

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Analysis.Convex.Basic

/-!
# A half-line with a cofinite set of origins

The origins are countably infinite. Initial intervals contract into the ray,
but no injective path can travel from one origin to another.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric
open scoped unitInterval

namespace TopologyByExample.CofiniteOrigins

/-- The positive ray and its origins. -/
inductive Space
  /-- One of the origins. -/
  | origin (n : ℕ)
  /-- The unique point of a given positive height. -/
  | pt (t : Ioi (0 : ℝ))

open Space

instance : Nontrivial Space := ⟨origin 0, origin 1, by simp⟩

/-- Collapse all origins to height zero. -/
def height : Space → ℝ
  | origin _ => 0
  | pt t => t.val

private theorem nonneg (x : Space) : 0 ≤ height x := by
  cases x with
  | origin n => exact le_rfl
  | pt t => exact le_of_lt t.property

instance : TopologicalSpace Space where
  IsOpen U := ((origin ⁻¹' U).Nonempty → (origin ⁻¹' U)ᶜ.Finite) ∧
    ∀ x ∈ U, ∃ V : Set ℝ, IsOpen V ∧ height x ∈ V ∧ ∀ y, 0 < height y → height y ∈ V → y ∈ U
  isOpen_univ := ⟨by simp, fun x _ ↦ ⟨_, isOpen_univ, mem_univ _, fun _ _ _ ↦ trivial⟩⟩
  isOpen_inter U V hu hv := by
    constructor
    · rintro ⟨n, hn, hn'⟩
      rw [preimage_inter, compl_inter]
      exact (hu.1 ⟨n, hn⟩).union (hv.1 ⟨n, hn'⟩)
    rintro x ⟨hx,hx'⟩
    obtain ⟨A,ho,ha,hs⟩ := hu.2 x hx
    obtain ⟨B,hp,hb,ht⟩ := hv.2 x hx'
    exact ⟨_, ho.inter hp, ⟨ha,hb⟩, fun y hy h ↦ ⟨hs y hy h.1, ht y hy h.2⟩⟩
  isOpen_sUnion S hs := by
    constructor
    · rintro ⟨n, U, hu, hn⟩
      exact ((hs U hu).1 ⟨n, hn⟩).subset
        (compl_subset_compl.mpr (preimage_mono (subset_sUnion_of_mem hu)))
    rintro x ⟨U, hu, hx⟩
    obtain ⟨A, ho, ha, hv⟩ := (hs U hu).2 x hx
    exact ⟨A, ho, ha, fun y hy h ↦ mem_sUnion_of_mem (hv y hy h) hu⟩

private theorem continuous_height : Continuous height := by
  refine continuous_def.mpr fun U ho ↦ ⟨?_, fun x hx ↦ ⟨U, ho, hx, fun _ _ h ↦ h⟩⟩
  rintro ⟨n, hn⟩
  exact finite_empty.subset fun i hi ↦ (hi hn).elim

instance : T1Space Space where
  t1 x := by
    rw [← isOpen_compl_iff]
    cases x with
    | origin n =>
      refine ⟨fun _ ↦ (finite_singleton n).subset fun m h ↦
        origin.inj (not_not.mp h), fun y _ ↦ ⟨_, isOpen_univ, mem_univ _, ?_⟩⟩
      rintro _ h _ rfl
      exact lt_irrefl _ h
    | pt a =>
      refine ⟨fun _ ↦ by simp [preimage], ?_⟩
      intro y hy
      refine ⟨{a.val}ᶜ, isClosed_singleton.isOpen_compl, ?_, ?_⟩
      · cases y with
        | origin n => exact ne_of_lt a.property
        | pt b => exact fun h ↦ hy (congrArg pt (Subtype.ext h))
      rintro _ _ h rfl
      exact h rfl

open Cardinal in
private theorem no_injective {f : I → Space} (hf : Continuous f)
    {m n : ℕ} (hm : f 0 = origin m) (hn : f 1 = origin n) :
    ¬Function.Injective f := by
  intro hi
  have hp : ∃ t, 0 < height (f t) := by
    by_contra! h
    have hs : range f ⊆ range origin := by
      rintro _ ⟨t, rfl⟩
      have ht := h t
      cases he : f t with
      | origin i => exact mem_range_self i
      | pt u =>
        rw [he] at ht
        exact (not_le.mpr u.property ht).elim
    have hc := mk_le_aleph0_iff.mpr ((countable_range origin).mono hs)
    rw [mk_range_eq _ hi, mk_unitInterval] at hc
    exact aleph0_lt_continuum.not_ge hc
  obtain ⟨t, ht⟩ := hp
  let r := height (f t) / 2
  have h0 : 0 < r := half_pos ht
  have h1 : r < height (f t) := half_lt_self ht
  have h : ContinuousOn (height ∘ f) (Icc 0 t) := (continuous_height.comp hf).continuousOn
  obtain ⟨s, hs, hsr⟩ := intermediate_value_Icc (unitInterval.nonneg' (t := t)) h
    (show r ∈ Icc (height (f 0)) (height (f t)) from ⟨by rw [hm]; exact h0.le, h1.le⟩)
  obtain ⟨u, hu, hur⟩ := intermediate_value_Icc' (unitInterval.le_one' (t := t))
    (continuous_height.comp hf).continuousOn
    (show r ∈ Icc (height (f 1)) (height (f t)) from ⟨by rw [hn]; exact h0.le, h1.le⟩)
  have eq (x : Space) (hx : height x = r) : x = pt ⟨r, h0⟩ := by
    cases x with
    | origin n => exact (h0.ne hx).elim
    | pt a => exact congrArg pt (Subtype.ext hx)
  have he := hi ((eq _ hsr).trans (eq _ hur).symm)
  have hst : s = t := le_antisymm hs.2 (he.symm ▸ hu.1)
  exact h1.ne (hsr.symm.trans (congrArg (height ∘ f) hst))

/-- Every open set meeting the origins contains a pair that no injective path joins. -/
theorem not_localInjective : ¬LocallyInjectivelyPathConnectedSpace Space := by
  intro h
  obtain ⟨U, hu, hm, _, hc⟩ := h.exists_open (origin 0) _ isOpen_univ (mem_univ _)
  have hs : (origin ⁻¹' U).Infinite := fun hf ↦ infinite_univ (by
    simpa using hf.union (hu.1 ⟨0, hm⟩))
  obtain ⟨m, hm, n, hn, hne⟩ := hs.nontrivial
  obtain ⟨p, hp⟩ := hc.exists_injective_path ⟨origin m, hm⟩ ⟨origin n, hn⟩
    (fun he ↦ hne (origin.inj (congrArg Subtype.val he)))
  exact no_injective (continuous_subtypeVal.comp p.continuous)
    (congrArg Subtype.val p.source) (congrArg Subtype.val p.target)
    (Subtype.val_injective.comp hp)


private def level (c : ℝ) (z : I × Space) : ℝ :=
  (1 - z.1.val) * height z.2 + z.1.val * c

private theorem level_pos {c : ℝ} (hc : 0 < c) {z : I × Space} (hz : z.1 ≠ 0) :
    0 < level c z := by
  have hs : 0 < z.1.val := lt_of_le_of_ne z.1.property.1
    (fun h ↦ hz (Subtype.ext h.symm))
  exact add_pos_of_nonneg_of_pos (mul_nonneg (unitInterval.one_sub_nonneg _) (nonneg _))
    (mul_pos hs hc)

private def move (c : ℝ) (hc : 0 < c) (z : I × Space) : Space :=
  if h : z.1 = 0 then z.2 else pt ⟨level c z, level_pos hc h⟩

private theorem height_move (c : ℝ) (hc : 0 < c) (z : I × Space) :
    height (move c hc z) = level c z := by
  unfold move
  split
  · simp [level, ‹z.1 = 0›]
  rfl

private theorem continuous_move (c : ℝ) (hc : 0 < c) : Continuous (move c hc) := by
  have hl : Continuous (height ∘ move c hc) := by
    rw [show height ∘ move c hc = level c from funext (height_move c hc)]
    unfold level
    exact ((continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).mul
      (continuous_height.comp continuous_snd)).add
      ((continuous_subtypeVal.comp continuous_fst).mul continuous_const)
  refine continuous_iff_continuousAt.mpr fun z ↦ tendsto_nhds.mpr fun U hu hm ↦ ?_
  obtain ⟨W, hw, hh, hs⟩ := hu.2 _ hm
  have hcase : ∀ᶠ w in 𝓝 z, w.1 ≠ 0 ∨ w.2 ∈ U := by
    by_cases hz : z.1 = 0
    · have hz' : z.2 ∈ U := by simpa [move, hz] using hm
      exact mem_of_superset (continuous_snd.continuousAt.preimage_mem_nhds (hu.mem_nhds hz'))
        fun _ h ↦ Or.inr h
    exact mem_of_superset (continuous_fst.continuousAt.preimage_mem_nhds
      (compl_singleton_mem_nhds hz))
      fun _ h ↦ Or.inl h
  filter_upwards [hcase, hl.continuousAt.preimage_mem_nhds (hw.mem_nhds hh)] with w hw' h
  by_cases h0 : w.1 = 0
  · simpa [move, h0] using hw'.resolve_left (not_not.mpr h0)
  exact hs _ ((height_move c hc w).symm ▸ level_pos hc h0) h

private theorem contractible {V : Set Space} {J : Set ℝ} (hJ : Convex ℝ J)
    (hv : ∀ x ∈ V, height x ∈ J) (hs : ∀ y, 0 < height y → height y ∈ J → y ∈ V)
    {c : ℝ} (hc : 0 < c) (hm : c ∈ J) : ContractibleSpace V := by
  have he (z : I × V) : move c hc (z.1, z.2.val) ∈ V := by
    by_cases hz : z.1 = 0
    · simp [move, hz]
    apply hs
    · rw [height_move]
      exact level_pos hc hz
    rw [height_move]
    exact hJ (hv _ z.2.property) hm (unitInterval.one_sub_nonneg z.1) z.1.property.1
      (sub_add_cancel _ _)
  refine (contractible_iff_id_nullhomotopic _).mpr
    ⟨⟨pt ⟨c, hc⟩, hs _ hc hm⟩, ⟨{
      toFun := fun z ↦ ⟨_, he z⟩
      continuous_toFun := ((continuous_move c hc).comp
        (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd))).subtype_mk _
      map_zero_left := ?_
      map_one_left := ?_ }⟩⟩
  · intro p
    apply Subtype.ext
    change move c hc (0, p.val) = p.val
    simp [move]
  intro p
  apply Subtype.ext
  change move c hc (1, p.val) = pt ⟨c, hc⟩
  simp [move, level]

/-- Contract along the height coordinate to a positive level. -/
theorem localContractible : LocalHomotopy.LocalContractible Space := by
  intro x W hw
  obtain ⟨U, hu, ho, hm⟩ := mem_nhds_iff.mp hw
  obtain ⟨J, hj, hx, hs⟩ := ho.2 _ hm
  obtain ⟨δ, hδ, hd⟩ := Metric.isOpen_iff.mp hj _ hx
  let V := U ∩ height ⁻¹' ball (height x) δ
  have hv : IsOpen V := ho.inter (isOpen_ball.preimage continuous_height)
  refine ⟨V, hv.mem_nhds ⟨hm, mem_ball_self hδ⟩, hv, inter_subset_left.trans hu, ?_⟩
  have hc : 0 < height x + δ / 2 := add_pos_of_nonneg_of_pos (nonneg _) (half_pos hδ)
  refine contractible (convex_ball (height x) δ) (fun _ h ↦ h.2)
    (fun y hy h ↦ ⟨hs _ hy (hd h), h⟩) hc ?_
  rw [mem_ball, Real.dist_eq, add_sub_cancel_left, abs_of_pos (half_pos hδ)]
  exact half_lt_self hδ

end TopologyByExample.CofiniteOrigins

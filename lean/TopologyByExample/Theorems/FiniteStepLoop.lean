/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homotopy.Path
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Topology.AlexandrovDiscrete
import Mathlib.Topology.Subpath
import TopologyByExample.Theorems.GenericPoints

/-!
# Step representatives of loops in finite spaces

Subdivide a loop into paths contained in smallest open neighbourhoods.
Within each such neighbourhood a path can be replaced, relative to its
endpoints, by two constant pieces separated by a single exceptional time.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Filter Set Topology unitInterval

namespace TopologyByExample

namespace FiniteStepLoop

variable {X : Type} [TopologicalSpace X] {a b c : X}

private def IsStep (p : Path a b) : Prop :=
  ∃ D : Set ℝ, D.Finite ∧ ∀ t, t ∉ D → ∀ᶠ u in 𝓝 t, p.extend u = p.extend t

private theorem trans {p : Path a b} {q : Path b c} (hp : IsStep p) (hq : IsStep q) :
    IsStep (p.trans q) := by
  obtain ⟨D, hd, hp⟩ := hp
  obtain ⟨E, he, hq⟩ := hq
  have hi : Function.Injective (fun t : ℝ ↦ 2 * t) := fun _ _ h ↦ mul_left_cancel₀ two_ne_zero h
  have hj : Function.Injective (fun t : ℝ ↦ 2 * t - 1) := fun _ _ h ↦ hi (sub_left_inj.mp h)
  refine ⟨_, ((hd.preimage hi.injOn).union (he.preimage hj.injOn)).insert (1 / 2), fun t ht ↦ ?_⟩
  rw [mem_insert_iff, mem_union, not_or, not_or] at ht
  rcases lt_or_gt_of_ne ht.1 with h | h
  · have hc : Continuous (fun t : ℝ ↦ 2 * t) := by fun_prop
    filter_upwards [gt_mem_nhds h, (hc.tendsto t).eventually (hp _ ht.2.1)] with u hu hu'
    rw [p.extend_trans_of_le_half q (le_of_lt hu), p.extend_trans_of_le_half q h.le]
    exact hu'
  · have hc : Continuous (fun t : ℝ ↦ 2 * t - 1) := by fun_prop
    filter_upwards [lt_mem_nhds h, (hc.tendsto t).eventually (hq _ ht.2.2)] with u hu hu'
    rw [p.extend_trans_of_half_le q (le_of_lt hu), p.extend_trans_of_half_le q h.le]
    exact hu'

private theorem within {p q : Path a b} (hp : ∀ t, p t ⤳ c) (hq : ∀ t, q t ⤳ c) :
    p.Homotopic q := by
  let U := {z | z ⤳ c}
  have : HasFocalPoint U :=
    ⟨⟨c, specializes_rfl⟩, fun z ↦ (subtype_specializes_iff _ _).mpr z.property⟩
  have : ContractibleSpace U := HasFocalPoint.contractible
  let x : U := ⟨a, by simpa [U] using hp 0⟩
  let y : U := ⟨b, by simpa [U] using hp 1⟩
  let lift (r : Path a b) (hr : ∀ t, r t ⤳ c) : Path x y :=
    ⟨⟨fun t ↦ ⟨r t, hr t⟩, r.continuous.subtype_mk _⟩,
      Subtype.ext r.source, Subtype.ext r.target⟩
  exact (SimplyConnectedSpace.paths_homotopic (lift p hp) (lift q hq)).map
    ⟨Subtype.val, continuous_subtypeVal⟩

private theorem replace (p : Path a b) (hp : ∀ t, p t ⤳ c) :
    ∃ q : Path a b, p.Homotopic q ∧ IsStep q := by
  let f (t : ℝ) := if t < 1 / 2 then a else if 1 / 2 < t then b else c
  have ha : a ⤳ c := by simpa using hp 0
  have hb : b ⤳ c := by simpa using hp 1
  have hs (t : ℝ) : f t ⤳ c := by
    unfold f
    split_ifs
    · exact ha
    · exact hb
    · exact specializes_rfl
  have hstep (t : ℝ) (ht : t ≠ 1 / 2) : ∀ᶠ u in 𝓝 t, f u = f t := by
    rcases lt_or_gt_of_ne ht with h | h
    · filter_upwards [gt_mem_nhds h] with u hu
      simp only [f, h, hu, ite_true]
    · filter_upwards [lt_mem_nhds h] with u hu
      simp only [f, h, h.not_gt, hu, hu.not_gt, ite_true, ite_false]
  have hc : Continuous f := by
    rw [continuous_iff_continuousAt]
    intro t s h
    change ∀ᶠ u in 𝓝 t, f u ∈ s
    by_cases ht : t = 1 / 2
    · rw [show f t = c by simp [f, ht]] at h
      exact Eventually.of_forall fun u ↦ (hs u).pure_le_nhds h
    · filter_upwards [hstep t ht] with u hu
      exact hu.symm ▸ mem_of_mem_nhds h
  let q : Path a b := Path.ofLine hc.continuousOn (by norm_num [f]) (by norm_num [f])
  have he : ⇑q.extend = f := by
    funext t
    rcases le_or_gt t 0 with ht | ht
    · rw [q.extend_of_le_zero ht, show f t = a from ite_eq_left (by linarith)]
    rcases le_or_gt 1 t with ht' | ht'
    · rw [q.extend_of_one_le ht']
      simp only [f, show ¬t < 1 / 2 by linarith, show 1 / 2 < t by linarith, ite_true, ite_false]
    rw [q.extend_apply ⟨ht.le, ht'.le⟩]
    rfl
  refine ⟨q, within hp (fun t ↦ hs t), {1 / 2}, finite_singleton _, ?_⟩
  rw [he]
  exact hstep

private theorem subdivide [AlexandrovDiscrete X] (p : Path a b) :
    ∃ q : Path a b, p.Homotopic q ∧ IsStep q := by
  obtain ⟨t, ht, hm, ⟨m, hm'⟩, hs⟩ :=
    exists_monotone_Icc_subset_open_cover_unitInterval (c := fun c : X ↦ p ⁻¹' nhdsKer {c})
      (fun _ ↦ isOpen_nhdsKer.preimage p.continuous)
      (fun s _ ↦ mem_iUnion.mpr ⟨p s, mem_nhdsKer_singleton.mpr specializes_rfl⟩)
  have part (n : ℕ) : ∃ q : Path (p 0) (p (t n)), (p.subpath 0 (t n)).Homotopic q ∧ IsStep q := by
    induction n with
    | zero =>
      rw [ht, p.subpath_self]
      exact ⟨_, .refl _, ∅, finite_empty, fun _ _ ↦ Eventually.of_forall fun _ ↦ rfl⟩
    | succ n ih =>
      obtain ⟨q, hq, hstep⟩ := ih
      obtain ⟨c, hc⟩ := hs n
      have hr : range (p.subpath (t n) (t (n + 1))) ⊆ nhdsKer {c} := by
        rw [p.range_subpath_of_le _ _ (hm (Nat.le_succ n))]
        exact image_subset_iff.mpr hc
      obtain ⟨r, hr', hrstep⟩ := replace _ fun s ↦ mem_nhdsKer_singleton.mp (hr (mem_range_self s))
      exact ⟨q.trans r, (Path.Homotopic.subpath_trans_subpath p _ _ _).symm.trans
        (hq.hcomp hr'), trans hstep hrstep⟩
  have h := part m
  rw [hm' m le_rfl, p.subpath_zero_one] at h
  obtain ⟨q, hq, hstep⟩ := h
  exact ⟨q.cast p.source.symm p.target.symm, hq.pathCast p.source.symm p.target.symm, hstep⟩

end FiniteStepLoop

/-- Every loop in a finite space is homotopic relative to its endpoints to a loop
which is locally constant outside a finite set of parameters. -/
public theorem finite_step_loop {X : Type} [TopologicalSpace X] [Finite X] {x : X}
    (p : Path x x) :
    ∃ q : Path x x, p.Homotopic q ∧ ∃ D : Set I, D.Finite ∧
      ∀ t : I, t ∉ D → ∀ᶠ u in 𝓝 t, q u = q t := by
  obtain ⟨q, hq, D, hd, hs⟩ := FiniteStepLoop.subdivide p
  refine ⟨q, hq, _, hd.preimage Subtype.val_injective.injOn, fun t ht ↦ ?_⟩
  filter_upwards [(continuous_subtypeVal.tendsto t).eventually (hs t ht)] with u hu
  simpa only [Path.extend_extends'] using hu

end TopologyByExample

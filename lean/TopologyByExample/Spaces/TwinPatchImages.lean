/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinPatchLimits
public import TopologyByExample.Spaces.TwinPatchProfile

/-!
# Coincidence in second countable Hausdorff images

The label of a point records which basic open sets contain its
image. A pair of limits with matching labels cannot have disjoint
image neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwinPatches.System

open Set Filter Topology TopologicalSpace Cardinal

variable {M : System}

theorem uncountable (M : System) : ¬(univ : Set M.Space).Countable := by
  intro hc
  exact aleph0_lt_continuum.not_ge (M.cardinality.symm.trans_le
    (Cardinal.mk_le_aleph0_iff.mpr (countable_univ_iff.mp hc)))

theorem Rich.image_eq_on (h : M.Rich) {A : Set M.Space} (ha : IsClosed A)
    (hua : ¬A.Countable) {Y : Type*} [TopologicalSpace Y]
    [SecondCountableTopology Y] [T2Space Y] {f : M.Space → Y} (hf : ContinuousOn f A) :
    ∃ a, M.point (a, false) ∈ A ∧ M.point (a, true) ∈ A ∧
      f (M.point (a, false)) = f (M.point (a, true)) := by
  classical
  obtain ⟨U, hu⟩ := exists_seq_basis Y
  let c : M.Space → Code := fun x n ↦ decide (f x ∈ U n)
  obtain ⟨a, t, hs⟩ := h.pair hua c
  obtain ⟨x, hx, -, hx₁, hx₂⟩ := hs false
  obtain ⟨y, hy, -, hy₁, hy₂⟩ := hs true
  have hxa := ha.mem_of_tendsto hx₁ (Eventually.of_forall hx)
  have hya := ha.mem_of_tendsto hy₁ (Eventually.of_forall hy)
  have hx' := (hf _ hxa).tendsto.comp (tendsto_nhdsWithin_iff.mpr ⟨hx₁, Eventually.of_forall hx⟩)
  have hy' := (hf _ hya).tendsto.comp (tendsto_nhdsWithin_iff.mpr ⟨hy₁, Eventually.of_forall hy⟩)
  refine ⟨a, hxa, hya, ?_⟩
  by_contra hn
  obtain ⟨V, W, hv, hw, hp, hq, hd⟩ := t2_separation hn
  obtain ⟨_, ⟨n, rfl⟩, hm, hs⟩ := hu.exists_subset_of_mem_open hp hv
  have hv' := (hu.isOpen (mem_range_self n)).mem_nhds hm
  have hc : {z : Code | z n = t n} ∈ 𝓝 t :=
    mem_of_superset ((cyl_clopen t (n + 1)).2.mem_nhds (PiNat.self_mem_cylinder _ _))
      (fun _ hm ↦ hm n n.lt_succ_self)
  obtain ⟨k, ⟨hk, hl⟩, h₁, h₂⟩ :=
    ((hx'.eventually hv').and
      (hy'.eventually (hw.mem_nhds hq))).and
        ((hx₂.eventually hc).and (hy₂.eventually hc)) |>.exists
  have he : c (x k) n = c (y k) n := (show c (x k) n = t n from h₁).trans
    (show c (y k) n = t n from h₂).symm
  have hh : f (y k) ∈ U n := of_decide_eq_true (he.symm.trans (decide_eq_true hk))
  exact disjoint_left.mp hd (hs hh) hl

theorem Rich.image_eq (h : M.Rich) {Y : Type*} [TopologicalSpace Y]
    [SecondCountableTopology Y] [T2Space Y] {f : M.Space → Y} (hf : Continuous f) :
    ∃ a, f (M.point (a, false)) = f (M.point (a, true)) := by
  obtain ⟨a, _, _, he⟩ := h.image_eq_on isClosed_univ M.uncountable hf.continuousOn
  exact ⟨a, he⟩

end TopologyByExample.TwinPatches.System

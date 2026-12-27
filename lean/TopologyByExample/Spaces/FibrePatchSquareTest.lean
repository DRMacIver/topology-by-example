/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibrePatchFusion
public import TopologyByExample.Spaces.FibrePatchSelection
public import TopologyByExample.Spaces.FibrePatchLabels

/-!
# Limits of paired code samples

One dense sample and one simultaneous injection suffice to use the
paired selection test at two distinct points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches.System

open Set Filter Topology TopologicalSpace Function PiNat
open TwinPatches (cyl_clopen)

variable {Y : Type} [TopologicalSpace Y] [FirstCountableTopology Y] {M : System Y}

theorem sample_target {u : ℕ → Pair} {a : Pair} (ha : a ∈ closure (range u))
    (m : ℕ) : ∃ i, ∀ b, u i b ∈ cylinder (a b) m := by
  let V (b : Bool) : Set Pair := {z | z b ∈ cylinder (a b) m}
  have ho : IsOpen (⋂ b, V b) :=
    isOpen_iInter_of_finite fun b ↦ (cyl_clopen (a b) m).2.preimage (continuous_apply b)
  have hm : a ∈ ⋂ b, V b := mem_iInter.mpr fun b ↦ self_mem_cylinder (a b) m
  obtain ⟨_, h, i, rfl⟩ := mem_closure_iff.mp ha _ ho hm
  exact ⟨i, fun b ↦ mem_iInter.mp h b⟩

theorem Rich.paired (h : M.Rich) {H : Set (M.Space × M.Space)}
    {y : Bool → Y} {S : Set Pair} (hs : ¬S.Countable) (hl : Light S)
    (hh : S ⊆ M.liftPair y ⁻¹' H)
    (hd : ∀ a ∈ closure S, (a false, y false) ≠ (a true, y true)) :
    ∃ z, AccPt z (𝓟 H) := by
  obtain ⟨g, hg, he⟩ := fusion hs hl
  obtain ⟨x, hx, _⟩ := outside hs countable_empty
  obtain ⟨u, hu, hm⟩ := sample_image id (show S.Nonempty from ⟨x, hx⟩)
  rw [image_id, id_comp] at hm
  let r : Table Y := fun _ i b ↦ (u i b, y b)
  have hr : Eligible y r :=
    ⟨g, hg, fun t ↦ ⟨hd _ (he t), fun _ m ↦ sample_target (hm (he t)) m⟩⟩
  obtain ⟨i, a, _, ht⟩ := h ⟨y, r, fun n _ b ↦ base_mem (y b) n, hr⟩
  refine ⟨M.liftPair y a, accumulation (u := fun n ↦ M.liftPair y (u (i n)))
    (fun n ↦ hh (hu _)) (fun n e ↦ ?_) ?_⟩
  · exact (ht false).1 n (congrFun (M.lift_inj y e) false)
  exact (ht false).2.prodMk_nhds (ht true).2

end TopologyByExample.FibrePatches.System

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermSizes
public import TopologyByExample.Spaces.PointwisePermBlocks
public import TopologyByExample.Spaces.PointwisePermTight

/-!
# Large permutations and support bounds

A countable partition into large blocks supplies the lower bound for
the countably supported group. Simultaneous swaps along pairs realise
the largest possible support in the unrestricted group.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

open Cardinal Cardinals

namespace Data

variable (d : Data)

theorem countable_lower (h : d.ContainsCountable) : #d.I ^ ℵ₀ ≤ #d.Space := by
  obtain ⟨a⟩ := (inferInstance : Nonempty d.I)
  obtain ⟨e⟩ : Nonempty (ℕ × d.I ≃ d.I) := by
    rw [← Cardinal.eq, mk_prod, lift_id, lift_id, mk_nat, aleph0_mul_mk_eq]
  let p (f : ℕ → d.I) : d.Space :=
    d.ofPerm _ (h _ (d.blocks_countable e a (f := f) (to_countable _)))
  have hi : Function.LeftInverse (fun g ↦ d.sample e a (d.act g)) p :=
    fun f ↦ d.sample_blocks e a f
  simpa only [← power_def, mk_nat] using mk_le_of_injective hi.injective

theorem restricted_size (hc : d.ContainsCountable) (hs : d.Supported) :
    #d.Space = #d.I ^ ℵ₀ :=
  le_antisymm (d.supported_bound hs) (d.countable_lower hc)

theorem full_mover (h : d.Full) : ∃ g : d.Space, #(moved (d.act g)) = #d.I := by
  obtain ⟨e⟩ : Nonempty (d.I × Bool ≃ d.I) := by simp [← Cardinal.eq, mul_two]
  let f := d.blocks e false (fun _ ↦ true)
  have hf : moved f = Set.univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨⟨j, t⟩, rfl⟩ := e.surjective x
    change d.blocks _ _ _ _ ≠ _
    rw [blocks_apply, e.injective.ne_iff]
    cases t <;> simp
  exact ⟨d.ofPerm _ (h f), by rw [act_ofPerm, hf, mk_univ]⟩

theorem full_tightness (h : d.Full) : tightness d.Space = #d.I := by
  obtain ⟨g, hg⟩ := d.full_mover h
  refine le_antisymm ((d.tightness_iff (aleph0_le_mk _)).mpr
    (fun _ ↦ mk_set_le _)) ?_
  rw [← hg]
  exact (d.tightness_iff (aleph0_le_tightness _)).mp le_rfl g

end Data

end TopologyByExample.PointwisePerm

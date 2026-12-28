/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakMoreLiveBlocks

/-!
# Topology on blocks of a mixed weak power

The tests are clopen, and reading and writing the values are continuous.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct.Switch

namespace LiveBlock

variable {I G : Type} [One G] {L S A : Set I}

theorem live_bit (x : Mixed G L) (i : I) : baseBit (live x) i = active (x.val i) := by
  rw [Bool.eq_iff_iff, baseBit_true]
  rfl

theorem own_pattern (x : Mixed G L) : x ∈ pattern G L S (live x) :=
  fun i _ ↦ (live_bit x i).symm

theorem outside_live (x : Mixed G L) {i : I} (h : i ∉ live x) : x.val i = star :=
  inactive (Bool.eq_false_iff.mpr h)

theorem pattern_disjoint {B : Set I} (ha : A ⊆ S) (hb : B ⊆ S) (hne : A ≠ B) :
    Disjoint (pattern G L S A) (pattern G L S B) := by
  refine disjoint_left.mpr fun x hx hy ↦ hne ?_
  ext i
  by_cases hi : i ∈ S
  · rw [← baseBit_true, ← baseBit_true B, ← hx i hi, ← hy i hi]
  exact iff_of_false (fun hn ↦ hi (ha hn)) (fun hn ↦ hi (hb hn))

variable [TopologicalSpace G]

theorem pattern_clopen (hs : S.Finite) : IsClopen (pattern G L S A) := by
  have he : pattern G L S A = ⋂ i ∈ S,
      (fun x : Mixed G L ↦ active (x.val i)) ⁻¹' {baseBit A i} := by
    ext x
    simp only [pattern, mem_ofPred_eq, mem_iInter, mem_preimage, mem_singleton_iff]
  rw [he]
  exact hs.isClopen_biInter fun i _ ↦
    (isClopen_discrete _).preimage (active_continuous.comp (continuous_coord i))

theorem continuous_read : Continuous (read (G := G) (L := L) A) :=
  continuous_pi fun i ↦ value_continuous.comp (continuous_coord (b := base G L) i.val)

theorem continuous_write {X : Type} [TopologicalSpace X] {v : X → A → G} {f : X → Mixed G L}
    (hs : S.Finite) (hv : Continuous v) (hf : Continuous f) :
    Continuous (fun x ↦ write hs (v x) (f x)) := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro i
  change Continuous (fun x ↦ (write hs (v x) (f x)).val i)
  by_cases hi : i ∈ S
  · by_cases ha : i ∈ A
    · simp only [write_live hs _ _ hi ha]
      exact (continuous_inl : Continuous (Sum.inl : G → Factor G)).comp
        ((continuous_apply (⟨i, ha⟩ : A)).comp hv)
    simp only [write_inactive hs _ _ hi ha]
    exact continuous_const
  simp only [write_off hs _ _ hi]
  exact (continuous_coord i).comp hf

end LiveBlock

end TopologyByExample.WeakProduct.Switch

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointProfiles
public import TopologyByExample.Spaces.IdealPointArray
public import TopologyByExample.Theorems.CantorCopies

/-!
# Cantor copies on infinite small sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.IdealPoint

/-- A small infinite set supplies enough coordinates for a compact binary cube. -/
theorem System.cantor {D : Type} (I : System D) {S : Set D} (hs : I.Small S)
    (hinf : S.Infinite) : ContainsCantorSet I.bits := by
  let q := hinf.natEmbedding
  let f : ℕ → D := fun n ↦ (q n).val
  have hf : Injective f := Subtype.val_injective.comp q.injective
  let z := fun _ : D ↦ false
  have hu (x : ℕ → Bool) : extend f x z ∈ I.bits := by
    apply I.mono _ hs
    intro d hd
    by_cases h : ∃ n, f n = d
    · obtain ⟨n, rfl⟩ := h
      exact (q n).property
    change extend f x z d = true at hd
    rw [extend_apply' x z d h] at hd
    exact absurd hd Bool.false_ne_true
  let e (x : ℕ → Bool) : I.bits := ⟨_, hu x⟩
  have hc : Continuous e := by
    apply Continuous.subtype_mk
    refine continuous_pi fun d ↦ ?_
    by_cases h : ∃ n, f n = d
    · obtain ⟨n, rfl⟩ := h
      simp only [hf.extend_apply]
      exact continuous_apply n
    simp only [extend_apply' _ z d h]
    exact continuous_const
  have hi : Injective e := fun _ _ h ↦ extend_injective hf z (congrArg Subtype.val h)
  exact ⟨e, (hc.isClosedEmbedding hi).isEmbedding⟩

/-- Some row must be infinite, since otherwise the full union would be small. -/
theorem Ranked.cantor (Y : Type) [TopologicalSpace Y] [Nontrivial Y] [T2Space Y] :
    ContainsCantorSet (Ranked.Cp Y) := by
  obtain ⟨r⟩ := Ranked.thin_rows
  have : ∃ n, (r.rows n).Infinite := by
    by_contra! h
    exact r.positive (r.thin _ Subset.rfl fun n ↦ (h n).inter_of_right _)
  obtain ⟨n, hn⟩ := this
  obtain ⟨a, b, hne⟩ := exists_pair_ne Y
  let e : Bool → Y := fun i ↦ if i then b else a
  have hi : Injective e := by
    intro i j
    cases i <;> cases j <;> simp [e, hne, Ne.symm hne]
  exact (Ranked.family.cantor (r.small n) hn).embedding
    (Ranked.family.isEmbedding_indicator e hi)

end TopologyByExample.IdealPoint

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrRetract.Extend

/-!
# Finitely many possible lifts for a bounded index

Suppose a scalar function on a group agrees with a character on a
subgroup. For each index bound there are finitely many lifts of the
character such that, whenever the scalar function vanishes on a subgroup
of at most this index, one of the lifts vanishes on that subgroup too.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrRetract

variable {D : Type} [AddCommGroup D]

theorem overgroups (M : AddSubgroup D) [M.FiniteIndex] : (Ici M).Finite := by
  let π := QuotientAddGroup.mk' M
  have hi : Injective (fun L : Ici M ↦ (L.val.map π : Set (D ⧸ M))) := by
    intro L J he
    have hL : π.ker ≤ L.val := (QuotientAddGroup.ker_mk' M).le.trans L.property
    have hJ : π.ker ≤ J.val := (QuotientAddGroup.ker_mk' M).le.trans J.property
    apply Subtype.ext
    rw [← AddSubgroup.comap_map_eq_self hL, ← AddSubgroup.comap_map_eq_self hJ,
      show L.val.map π = J.val.map π from SetLike.coe_injective he]
  exact Set.finite_coe_iff.mp (Finite.of_injective _ hi)

theorem decrease {A B L : AddSubgroup D} (hab : A ≤ B) (hbl : B < L)
    (ha : 0 < A.relIndex L) : 0 < A.relIndex B ∧ A.relIndex B < A.relIndex L := by
  have he := AddSubgroup.relIndex_mul_relIndex A B L hab hbl.le
  rw [← he] at ha ⊢
  have hp := Nat.pos_of_mul_pos_right ha
  have hq := Nat.pos_of_mul_pos_left ha
  have hn : B.relIndex L ≠ 1 := fun hh ↦ hbl.not_ge (AddSubgroup.relIndex_eq_one.mp hh)
  exact ⟨hp, lt_mul_of_one_lt_right hp (by omega)⟩

theorem lifts_aux (H : AddSubgroup D) (b : Dual H) (f : D → UnitAddCircle)
    (h : ∀ v : H, ∃ M : AddSubgroup D, M.FiniteIndex ∧ ∀ z ∈ M, f (v.val + z) = b v)
    (n : ℕ) (L : AddSubgroup D) :
    ∃ W : Set (Dual D), W.Finite ∧ (∀ w ∈ W, w.comp H.subtype = b) ∧
      ∀ A : AddSubgroup D, A ≤ L → 0 < A.relIndex L → A.relIndex L ≤ n →
        (∀ x ∈ A, f x = 0) → ∃ w ∈ W, A ≤ w.ker := by
  induction n generalizing L with
  | zero =>
    exact ⟨∅, finite_empty, by simp, fun _ _ hp hn ↦ (hp.not_ge hn).elim⟩
  | succ n ih =>
    by_cases he : ∀ v : H, v.val ∈ L → b v = 0
    · obtain ⟨w, hw, hz⟩ := extend_mod H L b he
      refine ⟨{w}, finite_singleton _, ?_, fun _ ha _ _ _ ↦ ⟨w, rfl, ha.trans hz⟩⟩
      simpa using hw
    push Not at he
    obtain ⟨v, hv, hn⟩ := he
    obtain ⟨M, hM, hm⟩ := h v
    choose W hf hw hi using ih
    let V := ⋃ J ∈ Ici M, W (L ⊓ J)
    refine ⟨V, (overgroups M).biUnion fun _ _ ↦ hf _, ?_, ?_⟩
    · intro w hmem
      obtain ⟨J, -, hj⟩ := mem_iUnion₂.mp hmem
      exact hw _ _ hj
    intro A ha hp hle hz
    have hlt : L ⊓ (A ⊔ M) < L := by
      refine lt_of_le_not_ge inf_le_left fun hh ↦ ?_
      obtain ⟨a, ha', m, hm', he⟩ := AddSubgroup.mem_sup.mp (hh hv).2
      apply hn
      rw [← hm (-m) (M.neg_mem hm'), ← he, add_neg_cancel_right, hz _ ha']
    have hsub : A ≤ L ⊓ (A ⊔ M) := le_inf ha le_sup_left
    obtain ⟨hpos, hlt'⟩ := decrease hsub hlt hp
    obtain ⟨w, hw', hA⟩ := hi _ _ hsub hpos (by omega) hz
    exact ⟨w, mem_iUnion₂.mpr ⟨A ⊔ M, mem_Ici.mpr le_sup_right, hw'⟩, hA⟩

end TopologyByExample.OpenProblems.Resolved.BohrRetract

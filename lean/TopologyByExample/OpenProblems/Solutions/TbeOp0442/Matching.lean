/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0442.Transfer
public import TopologyByExample.OpenProblems.Solutions.TbeOp0442.Cardinals

/-!
# Finding an earlier neighbourhood which contains a later function

At each index of cofinality `ω₁` the part of its finite support below the
index has a strict bound below it. Press down these bounds to a common γ.
The rest of the support lies above every prescribed ordinal arbitrarily
often, even after restricting to one of the ℵ₁ possible patterns. Apply
the matrix coloring to these remaining coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0442
open DowkerAlephTwo
noncomputable section

open Order

private theorem small_finset (X : Type) (h : #X ≤ ℵ₁) : #(Finset X) ≤ ℵ₁ := by
  cases finite_or_infinite X
  · exact mk_le_aleph0.trans aleph0_lt_aleph_one.le
  · rwa [mk_finset_of_infinite]

private theorem small_patterns (γ) : #(Σ k, Pattern γ k) ≤ ℵ₁ := by
  have h := aleph0_lt_aleph_one.{0}.le
  rw [mk_sigma]
  refine (sum_le_mk_mul_iSup _).trans (mul_le_of_le h (mk_nat.le.trans h)
    (ciSup_le' fun k ↦ ?_))
  unfold Pattern
  rw [mk_prod, lift_id, lift_id]
  refine mul_le_of_le h (mk_le_aleph0.trans h) (small_finset _ ?_)
  rw [mk_prod, lift_id, lift_id]
  refine mul_le_of_le h ?_ (mk_le_aleph0.trans h)
  unfold Label
  rw [mk_sum, lift_id, lift_id]
  exact add_le_of_le h (mk_Iio_le γ) (mk_le_aleph0.trans h)

/-- The coordinates at and above the current index give a tuple. -/
private theorem tuple (α : Omega2) (s : Finset Omega2) :
    ∃ (k : ℕ) (a : Fin k → Omega2), Function.Injective a ∧
      (∀ j, α ≤ a j) ∧ ∀ y ∈ s, y < α ∨ y ∈ range a := by
  let t := s.filter (α ≤ ·)
  let e := t.equivFin.symm
  refine ⟨t.card, fun j ↦ (e j).val, Subtype.val_injective.comp e.injective,
    fun j ↦ (Finset.mem_filter.mp (e j).property).2, fun y hy ↦ ?_⟩
  rcases lt_or_ge y α with h | h
  · exact Or.inl h
  · let z : t := ⟨y, Finset.mem_filter.mpr ⟨hy, h⟩⟩
    exact Or.inr ⟨e.symm z, congrArg Subtype.val (e.apply_symm_apply z)⟩

variable {c : Omega2 → Omega2 → ℕ} (f : Omega2 → CpSpace (carrier c))
  (U : Omega2 → Set (CpSpace (carrier c)))

private def Valid (γ α : Omega2) (P : Σ k, Pattern γ k) : Prop :=
  γ ≤ α ∧ ∃ a : Fin P.1 → Omega2, Function.Injective a ∧ (∀ j, α ≤ a j) ∧
    Transfers P.2 a (f α) (U α)

private theorem high_patterns (T : ∀ i, Tests (f i) (U i)) :
    ∃ γ, ∀ ξ, ∃ α > ξ, ∃ P, Valid f U γ α P := by
  classical
  have aux (i) (hi : i ∈ E) : ∃ d < i, ∀ x ∈ (T i).s, x < i → x < d := by
    let t := (T i).s.filter (· < i)
    obtain ⟨d, hd, hs⟩ := exists_bound_of_mem_E hi t.finite_toSet.countable
      (fun _ h ↦ (Finset.mem_filter.mp h).2)
    exact ⟨d, hd, fun x hx h ↦ hs x (Finset.mem_filter.mpr ⟨hx, h⟩)⟩
  choose! d hd hs using aux
  obtain ⟨γ, hγ⟩ := exists_cofinal_fiber hd
  refine ⟨γ, fun ξ ↦ ?_⟩
  obtain ⟨α, hα, he, hξ⟩ := hγ ξ
  have hγα : γ ≤ α := he ▸ (hd α hα).le
  obtain ⟨k, a, ha, hb, ht⟩ := tuple α (T α).s
  have h : ∀ j ∈ (T α).s, j < γ ∨ j ∈ range a := by
    intro j hj
    exact (ht j hj).imp_left fun hlt ↦ (hs α hα j hj hlt).trans_eq he
  obtain ⟨P, hp⟩ := transfers_exist (T α) a h (fun j ↦ hγα.trans (hb j))
  exact ⟨α, hξ, ⟨k, P⟩, hγα, a, ha, hb, hp⟩

private theorem repeat_pattern (T : ∀ i, Tests (f i) (U i)) :
    ∃ γ P, ∀ ξ, ∃ α > ξ, Valid f U γ α P := by
  obtain ⟨γ, hγ⟩ := high_patterns f U T
  choose g hg P hP using hγ
  have h : lift.{0} #(Σ k, Pattern γ k) < lift.{0} (cof Omega2) := by
    rw [lift_id, lift_id, cof_omega2]
    exact (small_patterns γ).trans_lt (lt_succ _)
  have hu : IsStationary (⋃ q, P ⁻¹' {q}) :=
    IsStationary.univ.mono fun x _ ↦ mem_iUnion.mpr ⟨P x, rfl⟩
  obtain ⟨q, hq⟩ := (isStationary_iUnion_iff aleph0_lt_cof_omega2.ne' h).mp hu
  refine ⟨γ, q, fun ξ ↦ ?_⟩
  obtain ⟨η, he, hη⟩ := hq.isCofinal ξ
  exact ⟨g η, hη.trans_lt (hg η), (show P η = q from he) ▸ hP η⟩

/-- The matrix coloring rules out a right-separated sequence of scalar
functions of length `ω₂`. -/
theorem hit_of_matrix (hc : MatrixColor c) : Hit (CpSpace (carrier c)) := by
  classical
  intro f U ho hf
  let T := fun i ↦ (tests_exist (f i) (U i) (ho i) (hf i)).some
  obtain ⟨γ, ⟨k, P⟩, h⟩ := repeat_pattern f U T
  let S := {α | Valid f U γ α ⟨k, P⟩}
  choose! a ha hb ht using fun α (hα : α ∈ S) ↦ hα.2
  have high (ξ) : ∃ α ∈ S, ξ < α ∧ ∀ i, ξ < a α i := by
    obtain ⟨α, hξ, hα⟩ := h ξ
    exact ⟨α, hα, hξ, fun i ↦ hξ.trans_le (hb α hα i)⟩
  obtain ⟨α, hα, β, hβ, hlt, hblock, hcol⟩ := hc k S a high ha P.1
  exact ⟨α, β, hlt, (ht α hα).1 _ ((ht β hβ).2 (a α)
    (fun i ↦ hα.1.trans (hb α hα i)) hblock hcol)⟩

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0442

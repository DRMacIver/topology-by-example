/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PseudoExtremal

/-!
# Obtaining a Cantor image by splitting clopen sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ClopenCantor

noncomputable section

variable {X : Type*} [TopologicalSpace X] [PseudocompactSpace X]

/-- If a nonempty clopen set contains no clopen connected subset, the
whole space maps continuously onto Cantor space. -/
theorem surjection {U : Set X} (hu : IsClopen U) (hne : U.Nonempty)
    (hbad : ∀ V : Set X, IsClopen V → V.Nonempty → V ⊆ U → ¬ IsPreconnected V) :
    ∃ f : X → ℕ → Bool, Continuous f ∧ Function.Surjective f := by
  classical
  let C := {s : Set X // IsClopen s ∧ s.Nonempty ∧ s ⊆ U}
  let root : C := ⟨U, hu, hne, Subset.rfl⟩
  have split (s : C) : ∃ a b : C, Disjoint a.val b.val ∧ s.val = a.val ∪ b.val := by
    have h := hbad s.val s.property.1 s.property.2.1 s.property.2.2
    obtain ⟨a, b, ha, hb, na, nb, hd, he⟩ := s.property.1.not_isPreconnected_iff.mp h
    have hone := s.property.2.2
    rw [he] at hone
    exact ⟨⟨a, ha, na, subset_union_left.trans hone⟩,
      ⟨b, hb, nb, subset_union_right.trans hone⟩, hd, he⟩
  choose L R dis part using split
  let digit : ℕ → C → X → Bool := Nat.rec
    (fun s x ↦ if x ∈ (L s).val then true else false)
    (fun _ prev s x ↦ if x ∈ (L s).val then prev (L s) x else prev (R s) x)
  have cont (n : ℕ) (s : C) : Continuous (digit n s) := by
    induction n generalizing s with
    | zero =>
      apply continuous_if
      · simp [(L s).property.1.frontier_eq]
      · exact continuous_const.continuousOn
      · exact continuous_const.continuousOn
    | succ n ih =>
      apply continuous_if
      · simp [(L s).property.1.frontier_eq]
      · exact (ih _).continuousOn
      · exact (ih _).continuousOn
  let f : X → ℕ → Bool := fun x n ↦ digit n root x
  refine ⟨f, continuous_pi fun n ↦ cont n root, ?_⟩
  intro b
  let p : ℕ → C := Nat.rec root fun n s ↦ if b n = true then L s else R s
  have step (n : ℕ) : p (n+1) = if b n = true then L (p n) else R (p n) := rfl
  have dec (n : ℕ) : (p (n+1)).val ⊆ (p n).val := by
    rw [step, part (p n)]
    split
    · exact subset_union_left
    · exact subset_union_right
  obtain ⟨x, hx⟩ := PseudocompactSpace.clopen_intersection (fun n ↦ (p n).val)
    (fun n ↦ (p n).property.1) (fun n ↦ (p n).property.2.1) (antitone_nat_of_succ_le dec)
  have side (n : ℕ) : x ∈ (L (p n)).val ↔ b n = true := by
    have hm : x ∈ (p (n+1)).val := mem_iInter.mp hx (n+1)
    rw [step] at hm
    split at hm
    · exact iff_of_true hm (by assumption)
    · exact iff_of_false (fun h ↦ disjoint_left.mp (dis _) h hm) (by assumption)
  have he (k n : ℕ) : digit k (p n) x = b (n+k) := by
    induction k generalizing n with
    | zero => cases hb : b n <;> simp [digit, side, hb]
    | succ k ih =>
      have h := ih (n+1)
      rw [step, show n + 1 + k = n + (k+1) by omega] at h
      by_cases hb : b n = true <;> simpa [digit, side, hb] using h
  exact ⟨x, funext fun k ↦ by simpa [p, f] using he k 0⟩

end

end TopologyByExample.ClopenCantor

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.CohenRowTraces
public import TopologyByExample.Theorems.AdaptiveSelections

/-!
# A Rothberger play along a cofinal subsequence

Suppose a sequence eventually avoids the intersection of all the members
of a given countable family of open sets containing any one point. ONE can
keep the sequence cofinally outside every finite part of the play. Rothberger
selection gives a play covering the space despite this restriction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Cardinal Ordinal Set Filter

namespace TopologyByExample.CoverGames

open SelectionPrinciples SetTheory.CohenRowTraces

variable {X : Type*} [TopologicalSpace X]

/-- A countable list of indices below ω₂ admits a common upper bound. -/
theorem rowIndices_bounded (b : ℕ → Index) : ∃ γ, ∀ n, b n ≤ γ := by
  have hc : Order.cof Index = ℵ_ 2 := by
    change Order.cof (ω_ 2 : Ordinal.{0}).ToType = _
    rw [cof_toType]
    have h := cof_omega_add_one (1 : Ordinal.{0})
    norm_num at h
    exact h
  have hb : BddAbove (range b) := by
    apply BddAbove.of_not_isCofinal
    intro h
    have ht := Order.cof_le h
    rw [hc] at ht
    exact (aleph0_lt_aleph_one.trans
      (aleph_lt_aleph.mpr (show (1 : Ordinal.{0}) < 2 by norm_num))).not_ge
      (ht.trans (countable_range b).le_aleph0)
  obtain ⟨γ, hγ⟩ := hb
  exact ⟨γ, fun n ↦ hγ (mem_range_self n)⟩

/-- Rothberger selection can preserve cofinal avoidance along every finite
initial part of the resulting cover. -/
theorem exists_cofinal_play (hr : Wins .point .one .sequence X) (hne : Nonempty X)
    (U : ℕ → Set X) (ho : ∀ j, IsOpen (U j)) (p : Index → X)
    (hp : ∀ x, ∃ γ, ∀ i > γ, ∃ j, x ∈ U j ∧ p i ∉ U j)
    (B : Set Index) (hb : ∀ γ, ∃ i > γ, i ∈ B) :
    ∃ y : ℕ → ℕ, (∀ x, ∃ n, x ∈ U (y n)) ∧
      ∀ m, ∃ i ∈ B, ∀ n < m, p i ∉ U (y n) := by
  classical
  let D (F : Finset ℕ) := ∀ γ, ∃ i > γ, i ∈ B ∧ ∀ j ∈ F, p i ∉ U j
  let S := {F // D F}
  have available (s : S) (x : X) : ∃ j, x ∈ U j ∧ D (insert j s.val) := by
    by_contra! h
    obtain ⟨γ, hγ⟩ := hp x
    have bound (n : ℕ) : ∃ β, x ∈ U n → ∀ i > β, i ∈ B →
        (∀ j ∈ s.val, p i ∉ U j) → p i ∈ U n := by
      by_cases hn : x ∈ U n
      · have hf := h n hn
        unfold D at hf
        push Not at hf
        obtain ⟨β, hβ⟩ := hf
        refine ⟨β, fun _ i hi hB hs ↦ ?_⟩
        obtain ⟨j, hj, hj'⟩ := hβ i hi hB
        rcases Finset.mem_insert.mp hj with rfl | hj
        · exact hj'
        exact (hs j hj hj').elim
      exact ⟨γ, fun hx ↦ (hn hx).elim⟩
    choose b hbound using bound
    obtain ⟨δ, hδ⟩ := rowIndices_bounded b
    obtain ⟨i, hi, hB, hs⟩ := s.property (max γ δ)
    obtain ⟨j, hj, hno⟩ := hγ i ((le_max_left _ _).trans_lt hi)
    exact hno (hbound j hj i ((hδ j).trans_lt ((le_max_right _ _).trans_lt hi)) hB hs)
  let J (s : S) := {j : ℕ // D (insert j s.val)}
  have (s : S) : Nonempty (J s) := by
    obtain ⟨j, -, hj⟩ := available s hne.some
    exact ⟨j, hj⟩
  choose y hy using fun s : S ↦ exists_surjective_nat (J s)
  let s₀ : S := ⟨∅, by simpa [D] using hb⟩
  let T (s : S) (n : ℕ) : S := ⟨_, (y s n).property⟩
  have cov (s : S) (x : X) : ∃ n, x ∈ U (y s n).val := by
    obtain ⟨j, hj, hd⟩ := available s x
    obtain ⟨n, hn⟩ := hy s ⟨j, hd⟩
    exact ⟨n, by rw [hn]; exact hj⟩
  obtain ⟨s, k, -, ht, hc⟩ := adaptive_selection hr hne (fun s n ↦ U (y s n).val)
    (fun _ _ ↦ ho _) cov (by simp) s₀ T
  refine ⟨fun n ↦ (y (s n) (k n)).val, hc, fun m ↦ ?_⟩
  obtain ⟨γ, -⟩ := hp hne.some
  obtain ⟨i, -, hi, hmiss⟩ := (s m).property γ
  refine ⟨i, hi, fun n hn ↦ hmiss _ ?_⟩
  clear hmiss
  induction m with
  | zero => omega
  | succ m ih =>
    rw [ht]
    rcases Nat.lt_succ_iff_lt_or_eq.mp hn with hl | rfl
    · exact Finset.mem_insert_of_mem (ih hl)
    exact Finset.mem_insert_self _ _

end TopologyByExample.CoverGames

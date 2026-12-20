/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MixedPowersSpectrum

/-!
# Prescribed antichains and the pure versus mixed example

At a fixed infinite threshold the minimal vectors of a strict increase form
an antichain. Every antichain of nonzero vectors is attained. Already a single
mixed minimum can require both kinds of factors in spite of arbitrarily high
multiplicity of one kind.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal
open TopologyByExample.Cardinals

namespace TopologyByExample.MixedPowers
open OpenProblems OpenProblems.Solutions.TbeOp0838

/-- For every prescribed antichain, the minimal products above the threshold
are exactly the prescribed ones. -/
theorem exists_antichain {I : Type} [Finite I] {A : Set (I → ℕ)}
    (ha : IsAntichain (· ≤ ·) A) (hz : 0 ∉ A) :
    ∃ (Y : I → Type) (_ : ∀ i, AddCommGroup (Y i)) (_ : ∀ i, TopologicalSpace (Y i)),
      (∀ i, IsOmegaBoundedBoolean (Y i)) ∧ ∀ a,
        Minimal (fun b : I → ℕ ↦ b ≠ 0 ∧ M < topTightness ((i : I) → Fin (b i) → Y i)) a ↔
          a ∈ A := by
  classical
  let U := {a | ∃ b ∈ A, b ≤ a}
  have hu : IsUpperSet U := by
    rintro _ _ h ⟨b, hb, hle⟩
    exact ⟨b, hb, hle.trans h⟩
  have hu0 : 0 ∉ U := by
    rintro ⟨b, hb, h⟩
    exact hz ((show b = 0 from le_antisymm h (fun _ ↦ Nat.zero_le _)) ▸ hb)
  obtain ⟨Y, g, t, hy, ht⟩ := exists_groups hu hu0
  refine ⟨Y, g, t, hy, fun a ↦ ?_⟩
  have he : (fun b : I → ℕ ↦ b ≠ 0 ∧ M < topTightness ((i : I) → Fin (b i) → Y i)) =
      (· ∈ U) := by
    funext b
    apply propext
    by_cases h : b = 0
    · simp only [h, ne_eq, not_true_eq_false, false_and, hu0]
    · simp only [h, ne_eq, not_false_eq_true, true_and, ht b h]
      by_cases hb : b ∈ U
      · exact iff_of_true ((Order.lt_succ M).trans_eq (ite_eq_left hb).symm) hb
      · exact iff_of_false (by rw [ite_eq_right hb]; exact lt_irrefl _) hb
  rw [he]
  constructor
  · rintro ⟨⟨b, hb, hle⟩, hm⟩
    exact (le_antisymm hle (hm ⟨b, hb, le_rfl⟩ hle)) ▸ hb
  · intro h
    refine ⟨⟨a, h, le_rfl⟩, ?_⟩
    rintro b ⟨c, hc, hcb⟩ hba
    exact ha.eq hc h (hcb.trans hba) ▸ hcb

private theorem transfer {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {κ : Cardinal.{0}} (e : X ≃ₜ Y) (hκ : ℵ₀ < κ) (h : topTightness X = κ) :
    topTightness Y = κ := by
  have ht : tightness Y = κ :=
    (tightness_homeomorph e).symm.trans (show max ℵ₀ (topTightness X) = κ by
      rw [h, max_eq_right hκ.le])
  have hl := hκ.trans_eq ht.symm
  exact (max_eq_right ((lt_max_iff.mp hl).resolve_left (lt_irrefl _)).le).symm.trans ht

/-- A pair with low tightness in every positive pure finite power and high
tightness in every product containing both factors. -/
theorem exists_pair :
    ∃ (X Y : Type) (_ : AddCommGroup X) (_ : AddCommGroup Y)
        (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
      IsOmegaBoundedBoolean X ∧ IsOmegaBoundedBoolean Y ∧
      (∀ m : ℕ, 0 < m → topTightness (Fin m → X) = M) ∧
      (∀ n : ℕ, 0 < n → topTightness (Fin n → Y) = M) ∧
      ∀ m n : ℕ, 0 < m → 0 < n → topTightness ((Fin m → X) × (Fin n → Y)) = L := by
  classical
  let U := {a : Fin 2 → ℕ | 0 < a 0 ∧ 0 < a 1}
  have hu : IsUpperSet U := fun _ _ h ha ↦ ⟨ha.1.trans_le (h 0), ha.2.trans_le (h 1)⟩
  obtain ⟨Y, g, t, hy, ht⟩ := exists_groups hu (by exact fun h ↦ (lt_irrefl 0) h.1)
  let a (m n : ℕ) (i : Fin 2) := if i = 0 then m else n
  have hp (m n : ℕ) (h : a m n ≠ 0) :
      topTightness ((Fin m → Y 0) × (Fin n → Y 1)) =
        if 0 < m ∧ 0 < n then L else M := by
    have he : (a m n ∈ U) ↔ 0 < m ∧ 0 < n := Iff.rfl
    refine transfer (Homeomorph.piFinTwo fun i ↦ Fin (a m n i) → Y i) ?_ ?_
    · split
      · exact large_L
      · exact large_M
    · rw [ht _ h]
      split
      · exact (ite_eq_left (he.mp ‹_›)).symm
      · exact (ite_eq_right (he.not.mp ‹_›)).symm
  refine ⟨Y 0, Y 1, g 0, g 1, t 0, t 1, hy 0, hy 1, ?_, ?_, ?_⟩
  · intro m hm
    apply transfer (Homeomorph.prodUnique _ (Fin 0 → Y 1)) large_M
    exact (hp m 0 (fun h ↦ hm.ne' (congrFun h 0))).trans
      (ite_eq_right (fun h ↦ (lt_irrefl _) h.2))
  · intro n hn
    apply transfer (Homeomorph.uniqueProd (Fin 0 → Y 0) _) large_M
    exact (hp 0 n (fun h ↦ hn.ne' (congrFun h 1))).trans
      (ite_eq_right (fun h ↦ (lt_irrefl _) h.1))
  · intro m n hm hn
    exact (hp m n (fun h ↦ hm.ne' (congrFun h 0))).trans (ite_eq_left ⟨hm, hn⟩)

end TopologyByExample.MixedPowers

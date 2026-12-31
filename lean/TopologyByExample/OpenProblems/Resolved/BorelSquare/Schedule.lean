/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinPairSelection
public import Mathlib.Data.Nat.Pairing

/-!
# Cofinally repeated families of open sets

Every prescribed open region and finite set of parameters occurs at
arbitrarily late stages. The countable form will index the selection rows.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.TranslatedGamma

open TopologicalSpace

/-- A countable sequence of nonempty open sets refining each nonempty open
set arbitrarily late. -/
theorem repeated_basis (Z : Type) [TopologicalSpace Z] [SecondCountableTopology Z]
    [Nonempty Z] :
    ∃ V : ℕ → Set Z, (∀ n, IsOpen (V n)) ∧ (∀ n, (V n).Nonempty) ∧
      ∀ U : Set Z, IsOpen U → U.Nonempty → ∀ m, ∃ n ≥ m, V n ⊆ U := by
  classical
  obtain ⟨B, hb⟩ := exists_seq_basis Z
  let V (n : ℕ) := if (B n.unpair.1).Nonempty then B n.unpair.1 else univ
  refine ⟨V, fun n ↦ ?_, fun n ↦ ?_, fun U ho ⟨x, hx⟩ m ↦ ?_⟩
  · unfold V
    split
    · exact hb.isOpen (mem_range_self _)
    exact isOpen_univ
  · unfold V
    split
    · assumption
    exact univ_nonempty
  obtain ⟨_, ⟨j, rfl⟩, hxj, hj⟩ := hb.exists_subset_of_mem_open hx ho
  refine ⟨Nat.pair j m, Nat.right_le_pair .., ?_⟩
  simpa [V, show (B j).Nonempty from ⟨x, hxj⟩] using hj

private theorem repeat_pair (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) (R : Set ℝ) :
    ∃ P : OmegaOne → Finset R × ℕ, ∀ u a, ∃ b ≥ a, P b = u := by
  have hw : #OmegaOne = 𝔠 := by
    change #((Ordinal.omega 1 : Ordinal.{0}).ToType) = 𝔠
    rw [mk_toType, Ordinal.card_omega, hCH]
  let j : R ↪ ℝ := ⟨Subtype.val, Subtype.val_injective⟩
  have hR : #(Finset R) ≤ 𝔠 :=
    calc
      _ ≤ #(Finset ℝ) := mk_le_of_injective (Finset.map_injective j)
      _ = _ := by rw [mk_finset_of_infinite, mk_real]
  have hc : #((Finset R × ℕ) × OmegaOne) ≤ #OmegaOne := by
    simp only [mk_prod, lift_id, mk_nat, hw]
    exact (mul_le_mul' (mul_le_mul' hR aleph0_le_continuum) le_rfl).trans_eq (by
      rw [mul_eq_self aleph0_le_continuum, mul_eq_self aleph0_le_continuum])
  obtain ⟨e⟩ := hc
  refine ⟨fun b ↦ (invFun e b).1, fun u a ↦ ?_⟩
  let g (i : OmegaOne) := e (u, i)
  have hg : Injective g := e.injective.comp fun i j h ↦ congrArg Prod.snd h
  have he : ∃ i, a ≤ g i := by
    by_contra! hn
    exact not_countable_univ (α := OmegaOne)
      (((OmegaOne.countable_Iio a).preimage hg).mono fun b _ ↦ hn b)
  obtain ⟨i, hi⟩ := he
  exact ⟨g i, hi, congrArg Prod.fst (leftInverse_invFun e.injective (u, i))⟩

/-- A schedule for the CH recursion. -/
theorem schedule (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) (R : Set ℝ) :
    ∃ (D : OmegaOne → Finset R) (V : OmegaOne → Set ℝ),
      (∀ b, IsOpen (V b)) ∧ (∀ b, (V b).Nonempty) ∧
      ∀ (E : Finset R) (U : Set ℝ), IsOpen U → U.Nonempty →
        ∀ a, ∃ b ≥ a, D b = E ∧ V b ⊆ U := by
  obtain ⟨B, ho, hn, hb⟩ := repeated_basis ℝ
  obtain ⟨P, hp⟩ := repeat_pair hCH R
  refine ⟨fun b ↦ (P b).1, fun b ↦ B (P b).2, fun _ ↦ ho _, fun _ ↦ hn _,
    fun E U hu hU a ↦ ?_⟩
  obtain ⟨n, -, hs⟩ := hb U hu hU 0
  obtain ⟨b, hba, he⟩ := hp (E, n) a
  exact ⟨b, hba, congrArg Prod.fst he, by simpa [he] using hs⟩

end TopologyByExample.OpenProblems.Resolved.TranslatedGamma

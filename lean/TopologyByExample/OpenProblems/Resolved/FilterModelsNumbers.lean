/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FilterModelsSentence
public import TopologyByExample.OpenProblems.Definitions
import TopologyByExample.Axioms.Independence.CardinalCharacteristics
import TopologyByExample.OpenProblems.Resolved.SetTheoryMulti

/-!
# The ultrafilter number and the almost disjointness number in the universe

If the universe has a nonprincipal ultrafilter with a base of size `ℵ₁`, then `𝔲 = ℵ₁`. If no
uncountable almost disjoint family of size `ℵ₁` is maximal, then `ℵ₁ < 𝔞`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.AlmostDisjointness

open Forcing Set Filter Cardinal CardinalCharacteristics SetTheory

private theorem card_aleph1In : ZFSet.card (aleph1In (univ : Set ZFSet.{0})) = ℵ₁ := by
  rw [aleph1In_univ, Ordinal.card_toZFSet, Ordinal.card_omega]

/-- An ultrafilter base of size `ℵ₁` bounds the ultrafilter number. -/
theorem ultrafilterNumber_eq (h : SmallBase (univ : Set ZFSet.{0})) : ultrafilterNumber = ℵ₁ := by
  refine le_antisymm ?_ Solutions.AgySetTheoryCardinalsCh.aleph_one_le_ultrafilterNumber
  obtain ⟨𝒰, -, hc, hi, hd, hu⟩ := h
  let B : Set (Set ℕ) := {X | codeSetNat X ∈ 𝒰}
  have hB : codeSetNatFamily B = 𝒰 := by
    ext a
    rw [codeSetNatFamily, ZFSet.mem_sep, ZFSet.mem_powerset]
    constructor
    · rintro ⟨-, A, hA, rfl⟩
      exact hA
    · intro ha
      have he := codeSetNat_decodeSetNat (hi a ha).1
      exact ⟨(hi a ha).1, decodeSetNat a, show codeSetNat _ ∈ 𝒰 from he.symm ▸ ha, he⟩
  have hcard : #B ≤ ℵ₁ := by
    rw [← card_codeSetNatFamily, hB, ← card_aleph1In]
    exact hasInjectionIn_univ_iff.mp hc
  have hBi : ∀ X ∈ B, X.Infinite := fun X hX ↦ isInfiniteSubOmega_codeSetNat_iff.mp (hi _ hX)
  have hdec {a : ZFSet.{0}} (ha : a ∈ 𝒰) : decodeSetNat a ∈ B :=
    show codeSetNat _ ∈ 𝒰 from (codeSetNat_decodeSetNat (hi a ha).1).symm ▸ ha
  have hsub {a : ZFSet.{0}} {X : Set ℕ} (h : a ⊆ codeSetNat X) : decodeSetNat a ⊆ X :=
    fun n hn ↦ zfNat_mem_codeSetNat_iff.mp (h hn)
  have hBu (X : Set ℕ) : ∃ A ∈ B, A ⊆ X ∨ A ⊆ Xᶜ := by
    obtain ⟨a, ha, h | h⟩ := hu (codeSetNat X) (mem_univ _) (codeSetNat_subset_omega X)
    · exact ⟨_, hdec ha, .inl (hsub h)⟩
    · exact ⟨_, hdec ha, .inr fun n hn hX ↦ h _ hn (zfNat_mem_codeSetNat_iff.mpr hX)⟩
  let F : Filter ℕ :=
    { sets := {X | ∃ A ∈ B, A ⊆ X}
      univ_sets := by
        obtain ⟨A, hA, -⟩ := hBu univ
        exact ⟨A, hA, subset_univ A⟩
      sets_of_superset := fun ⟨A, hA, h⟩ h' ↦ ⟨A, hA, h.trans h'⟩
      inter_sets := fun ⟨A, hA, h⟩ ⟨A', hA', h'⟩ ↦ by
        obtain ⟨c, hc, h1, h2⟩ := hd (codeSetNat A) hA (codeSetNat A') hA'
        exact ⟨_, hdec hc, subset_inter ((hsub h1).trans h) ((hsub h2).trans h')⟩ }
  have hF {X : Set ℕ} : X ∈ F ↔ ∃ A ∈ B, A ⊆ X := Iff.rfl
  have hn {X : Set ℕ} (h : X ∈ F) (h' : Xᶜ ∈ F) : False := by
    obtain ⟨A, hA, hs⟩ := hF.mp (inter_mem h h')
    rw [inter_compl_self] at hs
    exact hBi A hA (finite_empty.subset hs)
  let U : Ultrafilter ℕ := .ofComplNotMemIff F fun X ↦ by
    refine ⟨fun h ↦ ?_, fun h h' ↦ hn h h'⟩
    obtain ⟨A, hA, hs | hs⟩ := hBu X
    exacts [⟨A, hA, hs⟩, (h ⟨A, hA, hs⟩).elim]
  have hU : IsFreeUltrafilter U := fun X hX ↦ by
    obtain ⟨A, hA, hs | hs⟩ := hBu X
    · exact ⟨A, hA, hs⟩
    · exact (hBi A hA ((mem_cofinite.mp hX).subset hs)).elim
  have hmem : #B ∈ {κ : Cardinal.{0} | ∃ (U : Ultrafilter ℕ) (B : Set (Set ℕ)),
      IsFreeUltrafilter U ∧ #B = κ ∧ (∀ b ∈ B, b ∈ U) ∧ ∀ a ∈ U, ∃ b ∈ B, b ⊆ a} :=
    ⟨U, B, hU, rfl, fun A hA ↦ ⟨A, hA, subset_rfl⟩, fun X hX ↦ hX⟩
  exact (csInf_le' hmem).trans hcard

/-- If no uncountable almost disjoint family of size `ℵ₁` is maximal, then the almost
disjointness number is larger than `ℵ₁`. -/
theorem aleph1_lt_almostDisjointNumber (h : NoSmallFamily (univ : Set ZFSet.{0})) :
    ℵ₁ < almostDisjointNumber := by
  refine lt_of_le_of_ne aleph_one_le_almostDisjointNumber fun he ↦ ?_
  obtain ⟨A, ⟨-, ⟨hi, hd⟩, hmax⟩, hA⟩ := almostDisjointNumber_exists_witness
  rw [← he] at hA
  have hm {a : ZFSet.{0}} (ha : a ∈ codeSetNatFamily A) : ∃ X ∈ A, codeSetNat X = a := by
    rw [codeSetNatFamily, ZFSet.mem_sep] at ha
    exact ha.2
  have hfin {X Y : Set ℕ} (h : Thin (codeSetNat X) (codeSetNat Y)) : (X ∩ Y).Finite := by
    obtain ⟨k, hk, h⟩ := h
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact (finite_Iio k).subset fun n ⟨h1, h2⟩ ↦ zfNat_mem_iff.mp
      (h _ (zfNat_mem_codeSetNat_iff.mpr h1) (zfNat_mem_codeSetNat_iff.mpr h2))
  have hthin {X Y : Set ℕ} (h : (X ∩ Y).Finite) : Thin (codeSetNat X) (codeSetNat Y) := by
    obtain ⟨k, hk⟩ := h.bddAbove
    refine ⟨zfNat (k + 1), zfNat_mem_omega _, fun i h1 h2 ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (codeSetNat_subset_omega X h1)
    exact zfNat_mem_iff.mpr (Nat.lt_succ_of_le
      (hk ⟨zfNat_mem_codeSetNat_iff.mp h1, zfNat_mem_codeSetNat_iff.mp h2⟩))
  obtain ⟨x, -, hx, hxA⟩ := h (codeSetNatFamily A) (mem_univ _)
    (hasInjectionIn_univ_iff.mpr (by rw [card_codeSetNatFamily, hA, card_aleph1In]))
    (fun hc ↦ by
      have := hasInjectionIn_univ_iff.mp hc
      rw [card_codeSetNatFamily, hA, card_omega] at this
      exact this.not_gt aleph0_lt_aleph_one)
    (fun a ha ↦ by
      obtain ⟨X, hX, rfl⟩ := hm ha
      exact isInfiniteSubOmega_codeSetNat_iff.mpr (hi X hX))
    fun a ha b hb ↦ by
      obtain ⟨X, hX, rfl⟩ := hm ha
      obtain ⟨Y, hY, rfl⟩ := hm hb
      by_cases hXY : X = Y
      · exact .inl (hXY ▸ rfl)
      · exact .inr (hthin (hd X hX Y hY hXY))
  have hxe := codeSetNat_decodeSetNat hx.1
  rw [← hxe] at hx hxA
  have hxi := isInfiniteSubOmega_codeSetNat_iff.mp hx
  have hxd (Y) (hY : Y ∈ A) : (Y ∩ decodeSetNat x).Finite :=
    hfin (hxA _ (codeSetNat_mem_codeSetNatFamily_iff.mpr hY))
  have hin : decodeSetNat x ∈ A := by
    rw [← hmax (insert (decodeSetNat x) A) ⟨?_, ?_⟩ (subset_insert _ _)]
    · exact mem_insert _ _
    · rintro X (rfl | hX)
      exacts [hxi, hi X hX]
    · rintro X (rfl | hX) Y (rfl | hY) hXY
      · exact (hXY rfl).elim
      · exact (hxd Y hY).subset (inter_comm _ _).subset
      · exact hxd X hX
      · exact hd X hX Y hY hXY
  exact hxi (by simpa using hxd _ hin)

end TopologyByExample.OpenProblems.Resolved.AlmostDisjointness

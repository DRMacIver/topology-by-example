/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CoverRows.Basic
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Baire category for the space of rows

Dependent choice in the ground model suffices to realize all the countably many
requirements for a new row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CoverRows

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The finite pattern q extends p. -/
def Refines (q p : ZFSet.{u}) : Prop := left p ⊆ left q ∧ Hits (right q) p

variable {A B p q t r : ZFSet.{u}}

theorem Refines.refl (p : ZFSet.{u}) : Refines p p := ⟨subset_rfl, EqOn.refl _ _⟩

theorem Refines.trans (h : Refines r q) (k : Refines q p) : Refines r p :=
  ⟨k.1.trans h.1, (EqOn.mono h.2 k.1).trans k.2⟩

theorem baire (ha : A ∈ M) (hb : B ∈ M) (hc : IsCountableIn M B)
    {P : ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable2 M P)
    (h : ∀ z ∈ B, ∀ s ∈ tests M A, ∃ t ∈ tests M A, Refines t s ∧ P z t)
    (hp : p ∈ tests M A) : ∃ r ∈ M, Hits r p ∧ ∀ z ∈ B, ∃ t ∈ tests M A, Hits r t ∧ P z t := by
  rcases (isCountableIn_iff_empty_or_surj hb).mp hc with rfl | ⟨w, hw, hwf, hws⟩
  · exact ⟨right p, right_mem (trans (tests_mem ha) hp), EqOn.refl _ _,
      fun z hz ↦ (notMem_empty z hz).elim⟩
  have ht := tests_mem ha
  obtain ⟨f, hf, h0, hs⟩ := exists_omega_chain_of_step ht hp
    (Step := fun n s t ↦ Refines t s ∧ P (apply w n) t)
    (by unfold Refines Hits EqOn left right; zfdef [hd])
    (fun _ hn ↦ h _ (apply_mem_codomain hwf hn))
  obtain ⟨hf, hff⟩ := (mem_funsIn omega_mem ht).mp hf
  let a (n : ℕ) := apply f (zfNat.{u} n)
  have hm (n : ℕ) : a n ∈ tests M A := apply_mem_codomain hff (zfNat_mem_omega n)
  have hmono {i j : ℕ} (hij : i ≤ j) : Refines (a j) (a i) := by
    induction j, hij using Nat.le_induction with
    | base => exact Refines.refl _
    | succ j _ ih => exact (hs j).1.trans ih
  let r := ZFSet.sep (fun b ↦ ∃ t ∈ ran f, b ∈ left t ∧ b ∈ right t) (bits A)
  have hr : r ∈ M := sep_mem_of_definable (by unfold left right; zfdef) (bits_mem ha)
  have hh (i : ℕ) : Hits r (a i) := by
    intro b hbi
    rw [show r = _ from rfl, mem_sep]
    constructor
    · rintro ⟨_, t, ht, hb, hbt⟩
      obtain ⟨n, hn⟩ := mem_ran.mp ht
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp (pair_mem_prod.mp (hff.1 hn)).1
      have he : a j = t := apply_eq_of_mem (isFunction_of_isFunc hff) hn
      subst t
      rcases le_total i j with e | e
      · exact ((hmono e).2 _ hbi).mp hbt
      exact ((hmono e).2 _ hb).mpr hbt
    exact fun h ↦ ⟨test_sub ha (hm i) hbi, _, apply_mem_ran_of_isFunc hff
      (zfNat_mem_omega i), hbi, h⟩
  refine ⟨r, hr, h0 ▸ hh 0, fun z hz ↦ ?_⟩
  obtain ⟨n, hn, he⟩ := hws _ hz
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hn
  rw [← apply_eq_of_mem (isFunction_of_isFunc hwf) he]
  exact ⟨_, hm (j + 1), hh _, (hs _).2⟩

/-- Override a set of bits on a prescribed region. -/
def patch (s a b : ZFSet.{u}) :=
  ZFSet.sep (fun t ↦ (t ∈ s ∧ t ∈ a) ∨ (t ∉ s ∧ t ∈ b)) (a ∪ b)

theorem patch_mem (hs : t ∈ M) (ha : A ∈ M) (hb : B ∈ M) : patch t A B ∈ M :=
  sep_mem_of_definable (by zfdef) (union_mem ha hb)

theorem patch_in (ht : r ∈ t) : r ∈ patch t A B ↔ r ∈ A := by
  rw [patch, mem_sep]
  exact ⟨fun h ↦ h.2.elim And.right fun e ↦ (e.1 ht).elim,
    fun h ↦ ⟨mem_union.mpr (.inl h), .inl ⟨ht, h⟩⟩⟩

theorem patch_out (ht : r ∉ t) : r ∈ patch t A B ↔ r ∈ B := by
  rw [patch, mem_sep]
  exact ⟨fun h ↦ h.2.elim (fun e ↦ (ht e.1).elim) And.right,
    fun h ↦ ⟨mem_union.mpr (.inr h), .inr ⟨ht, h⟩⟩⟩

theorem patch_test {t : ZFSet.{u}} (ha : A ∈ M) (hp : p ∈ tests M A) (hq : q ∈ tests M A) :
    pair (left p ∪ left q) (patch t (right p) (right q)) ∈ tests M A := by
  have hb := bits_mem ha
  refine pair_mem_prod.mpr ⟨union_mem_finSubsetsIn hb (test_parts hp).1 (test_parts hq).1,
    mem_finSubsetsIn_of_subset hb
      (union_mem_finSubsetsIn hb (test_parts hp).2 (test_parts hq).2) ?_⟩
  exact fun _ he ↦ (mem_sep.mp he).1

end TopologyByExample.Forcing.CoverRows

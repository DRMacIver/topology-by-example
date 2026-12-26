/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.QTest
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Powerset
import Mathlib.Algebra.BigOperators.Fin

/-!
# Homogeneous pieces for array requests

At each parameter one colouring specifies all answers below the level
of the piece. Thus a finite list of parameters costs a fixed number of
steps in the norm. This allows a separate threshold for each list and
does not require a uniform bound on the number of parameters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel


open Trace CreatureQSet CreatureQSet.Params PartitionForcing
open Filter (atTop)

namespace Coding

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {S X B Y a δ z q i j l d e O : ZFSet.{u}} {D : Params M}
  {R T U : ZFSet.{u} → Prop}

variable {w H p α ξ : ZFSet.{u}}
variable {b : ℕ → ℕ} {s t u₀ E : ZFSet.{u}}
  {Γ : ZFSet.{u} → ZFSet.{u} → Prop} {v : ZFSet.{u} → Prop}

/-- The answers of the array at an input do not change between labels
on the first `j` columns. -/
def Stable (E u : ZFSet.{u}) (j : ℕ) (A : Set ℕ) : Prop :=
  ∀ d ∈ A, ∀ d' ∈ A, ∀ i < j, ∀ x ∈ ZFSet.omega,
    entry E u (letter j d) (zfNat i) x → entry E u (letter j d') (zfNat i) x

/-- Thinning does not spoil stability. -/
theorem Stable.mono {j : ℕ} {A A' : Set ℕ} (h : Stable E u₀ j A) (hs : A' ⊆ A) :
    Stable E u₀ j A' := fun _ hd _ hd' ↦ h _ (hs hd) _ (hs hd')

/-- One colour codes the partial array at the given input. -/
theorem stabilize_one (hm : Matrix S B b E) (hu : u₀ ∈ S) {j n : ℕ} {A : Set ℕ}
    (hc : ∏ i ∈ Finset.range j, 2 ^ b i ≤ Num.C j) (hg : D.BigAt j (n + 1) A) :
    ∃ A' ⊆ A, D.BigAt j n A' ∧ Stable E u₀ j A' := by
  classical
  let Z := (i : Fin j) → Set (Fin (b i.val))
  let f (d : ℕ) : Z := fun i ↦ {k | entry E u₀ (letter j d) (zfNat i.val) (zfNat k.val)}
  have hz : Fintype.card Z ≤ Num.C j := by
    dsimp only [Z]
    rw [Fintype.card_pi]
    rw [← Fin.prod_univ_eq_prod_range] at hc
    simpa only [Fintype.card_set, Fintype.card_fin] using hc
  let c (d : ℕ) := (Fintype.equivFin Z (f d)).val
  obtain ⟨k, -, A', hs, hg'⟩ := hg.colour (fun k ↦ {d | c d = k}) fun d _ ↦
    ⟨c d, (Fin.is_lt _).trans_le hz, rfl⟩
  refine ⟨A', fun _ h ↦ (hs h).1, hg', fun d hd d' hd' i hi x hx he ↦ ?_⟩
  have h : c d = c d' := Eq.trans (hs hd).2 (Eq.symm (hs hd').2)
  have heq := congrFun ((Fintype.equivFin Z).injective (Fin.ext h)) (⟨i, hi⟩ : Fin j)
  obtain ⟨x, hx', rfl⟩ := mem_zfNat_nat_iff.mp (hm.bound _ hu _ (letter_mem _ _) _ _ hx he)
  exact (Set.ext_iff.mp heq ⟨x, hx'⟩).mp he

/-- Thinning for a finite list of parameters costs a constant amount of norm. -/
theorem stabilize (hm : Matrix S B b E) (hs : Small S s) :
    ∃ k : ℕ, ∀ j n A, ∏ i ∈ Finset.range j, 2 ^ b i ≤ Num.C j → D.BigAt j (n + k) A →
      ∃ A' ⊆ A, D.BigAt j n A' ∧ ∀ u ∈ s, Stable E u j A' := by
  classical
  suffices h : ∀ t : Set ZFSet.{u}, t.Finite → t ⊆ {u | u ∈ S} →
      ∃ k : ℕ, ∀ j n A, ∏ i ∈ Finset.range j, 2 ^ b i ≤ Num.C j → D.BigAt j (n + k) A →
        ∃ A' ⊆ A, D.BigAt j n A' ∧ ∀ u ∈ t, Stable E u j A' from
    h _ hs.1 (fun _ hu ↦ hs.2 hu)
  intro t ht
  induction t, ht using Set.Finite.induction_on with
  | empty => exact fun _ ↦ ⟨0, fun _ _ A _ hg ↦ ⟨A, subset_rfl, hg, by simp⟩⟩
  | @insert u t _ _ ih =>
    intro hu
    obtain ⟨k, hk⟩ := ih (fun _ he ↦ hu (.inr he))
    refine ⟨k + 1, fun j n A hc hg ↦ ?_⟩
    obtain ⟨A', ha', hg', hu'⟩ := stabilize_one hm (hu (.inl rfl)) hc (n := n + k) hg
    obtain ⟨A'', ha'', hg'', ht⟩ := hk _ _ _ hc hg'
    exact ⟨A'', ha''.trans ha', hg'', fun v hv ↦ hv.elim
      (fun he ↦ he.symm ▸ hu'.mono ha'') (ht v)⟩

/-- The coded version of stability for all parameters in one list. -/
def Agree (E s j O : ZFSet.{u}) : Prop :=
  ∀ u ∈ s, ∀ d ∈ O, ∀ d' ∈ O, ∀ l ∈ ZFSet.omega, ∀ l' ∈ ZFSet.omega,
    Paired j d l → Paired j d' l' → ∀ i ∈ j, ∀ x ∈ ZFSet.omega,
      entry E u l i x → entry E u l' i x

/-- Decoding agreement on the initial columns. -/
theorem agree_iff (ho : O ⊆ ZFSet.omega) (n : ℕ) :
    Agree E s (zfNat n) O ↔ ∀ u ∈ s, Stable E u n (nums O) := by
  constructor
  · intro h u hu d hd d' hd' i hi
    exact h u hu _ hd _ hd' _ (letter_mem n d) _ (letter_mem n d')
      ⟨zfNat_mem_omega _, zfNat_mem_omega _, letter_mem _ _, rfl⟩
      ⟨zfNat_mem_omega _, zfNat_mem_omega _, letter_mem _ _, rfl⟩ _ (zfNat_mem_iff.mpr hi)
  · rintro h u hu d hd d' hd' l - l' - ⟨-, -, -, rfl⟩ ⟨-, -, -, rfl⟩ i hi
    obtain ⟨i, hin, rfl⟩ := mem_zfNat_nat_iff.mp hi
    obtain ⟨d, rfl⟩ := mem_omega_iff.mp (ho hd)
    obtain ⟨d', rfl⟩ := mem_omega_iff.mp (ho hd')
    exact h u hu d hd d' hd' i hin

end Coding

end TopologyByExample.Forcing.Capture

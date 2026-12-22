/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitColour
import Mathlib.Data.Set.Finite.Powerset

/-!
# Simultaneous choices for finite initial segments

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}

/-- A continuation covering b and still admitting approximations for C
when the initial segment is extended from k to l. -/
def Candidate (Q : ForcingPoset V) (D k l r t b C s : ZFSet.{u}) : Prop :=
  Q.Le s r ∧ Q.Le t (restrict s k) ∧
    (∀ i ∈ b, ZFSet.pair s i ∈ D) ∧ App Q D l s C

/-- Some extension below r with prefix extending t covers b. -/
def Possible (Q : ForcingPoset V) (D r t b : ZFSet.{u}) : Prop :=
  ∃ s ∈ Q.P, Q.Le s r ∧ Q.Le s t ∧ ∀ i ∈ b, ZFSet.pair s i ∈ D

/-- A single C works for every realizable pattern below m. -/
def Ready (Q : ForcingPoset V) (W D k l r t m C : ZFSet.{u}) : Prop :=
  ∀ b ∈ W, b ⊆ m → Possible Q D r t b → ∃ s ∈ Q.P, Candidate Q D k l r t b C s

variable {W D₀ k₀ l₀ r₀ t₀ b C C' s₀ m : ZFSet.{u}}

theorem Candidate.mono {t : ZFSet.{u}} (h : Candidate Q D₀ k₀ l₀ r₀ t₀ b C s₀)
    (ht : Q.Le t t₀) (hc : C' ⊆ C) : Candidate Q D₀ k₀ l₀ r₀ t b C' s₀ :=
  ⟨h.1, ht.trans h.2.1, h.2.2.1, h.2.2.2.mono hc⟩

theorem Possible.mono {t : ZFSet.{u}} (h : Possible Q D₀ r₀ t b) (ht : Q.Le t t₀) :
    Possible Q D₀ r₀ t₀ b := by
  obtain ⟨s, hs, hsr, hst, hd⟩ := h
  exact ⟨s, hs, hsr, hst.trans ht, hd⟩

theorem Ready.mono {t : ZFSet.{u}} (h : Ready Q W D₀ k₀ l₀ r₀ t₀ m C)
    (ht : Q.Le t t₀) (hc : C' ⊆ C) : Ready Q W D₀ k₀ l₀ r₀ t m C' := by
  intro b hb hbm hp
  obtain ⟨s, hs, h⟩ := h b hb hbm (hp.mono ht)
  exact ⟨s, hs, h.mono ht hc⟩

private theorem finite_subsets (hm : m ∈ ZFSet.omega) : {b : ZFSet.{u} | b ⊆ m}.Finite := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm
  have hf : Set.Finite {i : ZFSet.{u} | i ∈ zfNat n} := by
    refine ((Set.finite_lt_nat n).image zfNat).subset ?_
    intro i hi
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hi)
    exact ⟨j, zfNat_mem_iff.mp hi, rfl⟩
  refine hf.powerset.of_injOn (f := fun b ↦ {i | i ∈ b}) ?_ ?_
  · exact fun _ h ↦ Set.mem_powerset fun _ hi ↦ h hi
  exact fun _ _ _ _ he ↦ ZFSet.ext (Set.ext_iff.mp he)

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {β k l r s t p q D E U B : ZFSet.{u}}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {hl : l ∈ insert κ κ}

/-- Extend a prefix for all patterns of a given length at once. -/
theorem OneColour.ready (h : OneColour S hβ D U k₀ p) (hu : IsPPointIn M.carrier U)
    (hb : k ⊆ β) (hlβ : l ∈ β) (hl₀ : k₀ ⊆ l) (hr : (P S hβ).Le r p)
    (ht : t ∈ (P S hk).P) (hm : m ∈ ZFSet.omega) :
    ∃ v, (P S hk).Le v t ∧ ∃ C ∈ U, Ready (P S hβ) W D k l r v m C := by
  let R (A : Set ZFSet.{u}) := ∃ v, (P S hk).Le v t ∧ ∃ C ∈ U, ∀ b ∈ A,
    Possible (P S hβ) D r v b → ∃ s ∈ (P S hβ).P, Candidate (P S hβ) D k l r v b C s
  have hfin (A : Set ZFSet.{u}) (ha : A.Finite) : R A := by
    induction A, ha using Set.Finite.induction_on with
    | empty => exact ⟨t, (P S hk).le_refl _ ht, _, hu.omega_mem, fun _ h ↦ h.elim⟩
    | @insert b A _ _ ih =>
      obtain ⟨v, hv, C, hc, ha⟩ := ih
      by_cases hposs : Possible (P S hβ) D r v b
      · obtain ⟨w, -, hwr, hwv, hwd⟩ := hposs
        obtain ⟨s, hsw, C', hc', happ⟩ := h.dense _ hlβ hl₀ _ (hwr.trans hr)
        have hsv := proj_le hk (hsw.trans hwv) hv.mem_left
        refine ⟨_, hsv.trans hv, _, hu.inter hc hc', fun a ha' hp ↦ ?_⟩
        rcases Set.mem_insert_iff.mp ha' with rfl | hmem
        · exact ⟨s, hsw.mem_left, hsw.trans hwr,
            (P S hβ).le_refl _ (lift_le hβ hb hsv).mem_left,
            fun i hi ↦ h.table.mono hsw (hwd i hi),
            happ.mono fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩
        obtain ⟨u, hU, hcu⟩ := ha _ hmem (hp.mono (lift_le hβ hb hsv))
        exact ⟨_, hU, hcu.mono (lift_le hβ hb hsv) fun _ h ↦ (ZFSet.mem_inter.mp h).1⟩
      refine ⟨v, hv, C, hc, fun a ha' hp ↦ ?_⟩
      rcases Set.mem_insert_iff.mp ha' with rfl | hmem
      · exact (hposs hp).elim
      exact ha _ hmem hp
  obtain ⟨v, hv, C, hc, hall⟩ := hfin _ (finite_subsets hm)
  exact ⟨v, hv, C, hc, fun _ _ h ↦ hall _ h⟩

end TopologyByExample.Forcing.PPointLimit

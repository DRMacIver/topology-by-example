/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Finite.Lattice
public import TopologyByExample.Theorems.SquareSequence.Walk

/-!
# Coherence of the step count `ρ₂` along a square sequence

For a square sequence `C` (`IsSquareSeq C`) on `ω₂`, any two ordinals `α, β` satisfy
`|ρ₂(ξ, α) - ρ₂(ξ, β)| ≤ N` for all `ξ ≤ min α β`, for some natural number `N` depending on
`α, β` (`rho2_coherent`). The least such `N` is `d C hC α β`, and it is subadditive
(`d_subadd`) and bounds `ρ₂(α, β)` from above (`rho2_le_d`).

The proof is a direct induction on `β` and does not use a lower trace. For `α < β`, take the
least `λ ≤ α` such that `C β` has no accumulation point in `(λ, α]` (`exists_lambda`). Below `λ`
the walks from `β` and from `λ` agree by coherence, and `C β ∩ [λ, α)` is finite, so the first step
from `β` towards any `ξ ∈ [λ, α)` either lands in this finite set or agrees with the first step
from `α`.

## References

* S. Todorčević, *Walks on ordinals and their characteristics*, Birkhäuser (2007), Lemma 7.1.17
  (the function `d`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

noncomputable section

open Set Cardinal Order TopologyByExample.DowkerAlephTwo

namespace TopologyByExample.SquareSequence

variable {C : Omega2 → Set Omega2}

/-- The least ordinal `λ ≤ α` such that `C β` has no accumulation point in `(λ, α]`: below it the
walk from `β` follows the walk from `λ`, and `C β ∩ [λ, α)` is finite. -/
theorem exists_lambda (hC : IsSquareSeq C) {α β : Omega2} (hαβ : α < β) :
    ∃ l ≤ α, (∀ ξ < l, rho2 C ξ β = rho2 C ξ l) ∧ (C β ∩ Ico l α).Finite := by
  let P : Omega2 → Prop := fun μ ↦ μ ≤ α ∧ ∀ ν, μ < ν → ν ≤ α → ¬ IsAcc (C β) ν
  have hne : {μ | P μ}.Nonempty :=
    ⟨α, le_rfl, fun ν h1 h2 ↦ absurd h2 (not_le.mpr h1)⟩
  obtain ⟨l, hl, hmin⟩ := wellFounded_lt.has_min {μ | P μ} hne
  have hlα : l ≤ α := hl.1
  have hnoacc : ∀ ν, l < ν → ν ≤ α → ¬ IsAcc (C β) ν := hl.2
  -- `l` is an accumulation point of `C β`
  have hacc : IsAcc (C β) l := by
    intro ν' hν'
    have hnP : ¬ P ν' := fun hP ↦ hmin ν' hP hν'
    have hex : ∃ ν, ν' < ν ∧ ν ≤ α ∧ IsAcc (C β) ν := by
      by_contra hcon
      push Not at hcon
      exact hnP ⟨(hν'.trans_le hlα).le, fun ν h1 h2 ↦ hcon ν h1 h2⟩
    obtain ⟨ν, hν'ν, hνα, hν⟩ := hex
    have hνl : ν ≤ l := by
      by_contra hlt
      exact hnoacc ν (not_le.mp hlt) hνα hν
    rcases hνl.lt_or_eq with hlt | rfl
    · obtain ⟨c, hc, h1, h2⟩ := hν ν' hν'ν
      exact ⟨c, hc, h1, h2.trans hlt⟩
    · exact hν ν' hν'ν
  refine ⟨l, hlα, fun ξ hξ ↦ ?_, ?_⟩
  · have hlβ : l < β := hlα.trans_lt hαβ
    have hξβ : ξ < β := hξ.trans hlβ
    obtain ⟨c, hc, hξc, hcl⟩ := hacc ξ hξ
    have hcoh : C l = C β ∩ Iio l := hC.coherent β l hlβ hacc
    have hn : nxt C ξ β = nxt C ξ l := by
      have hmem : nxt C ξ l ∈ C β := (hcoh ▸ nxt_mem hC hξ : nxt C ξ l ∈ C β ∩ Iio l).1
      refine le_antisymm (nxt_le hC hξβ hmem (le_nxt hC hξ)) ?_
      refine nxt_le hC hξ ?_ (le_nxt hC hξβ)
      rw [hcoh]
      exact ⟨nxt_mem hC hξβ, (nxt_le hC hξβ hc hξc.le).trans_lt hcl⟩
    rw [rho2_of_lt C hξβ, rho2_of_lt C hξ, hn]
  · by_contra hinf
    have hT : (C β ∩ Ico l α).Infinite := hinf
    set T := C β ∩ Ico l α with hTdef
    have hαmem : α ∈ {u | (T ∩ Iio u).Infinite} := by
      have : T ∩ Iio α = T := by
        refine inter_eq_left.mpr fun x hx ↦ ?_
        exact hx.2.2
      change (T ∩ Iio α).Infinite
      rw [this]
      exact hT
    obtain ⟨s, hs, hsmin⟩ := wellFounded_lt.has_min _ ⟨α, hαmem⟩
    have hsα : s ≤ α := not_lt.mp (hsmin α hαmem)
    have hs' : (T ∩ Iio s).Infinite := hs
    have hls : l < s := by
      by_contra hsl
      push Not at hsl
      refine hs' ?_
      refine (Set.finite_empty).subset fun x hx ↦ ?_
      exact absurd (hx.1.2.1.trans_lt hx.2) (not_lt.mpr hsl)
    have hTacc : IsAcc T s := by
      intro ν hν
      by_contra hno
      push Not at hno
      have hfin : (T ∩ Iio ν).Finite := by
        by_contra hinf'
        exact hsmin ν hinf' hν
      refine hs' ?_
      refine (hfin.union (Set.finite_singleton ν)).subset fun x hx ↦ ?_
      rcases lt_trichotomy x ν with h | h | h
      · exact Or.inl ⟨hx.1, h⟩
      · exact Or.inr h
      · exact absurd (hno x hx.1 h) (not_le.mpr hx.2)
    exact hnoacc s hls hsα fun ν hν ↦
      let ⟨c, hc, h1, h2⟩ := hTacc ν hν
      ⟨c, hc.1, h1, h2⟩

/-- `ρ₂(ξ, α)` and `ρ₂(ξ, β)` differ by at most `N` for every `ξ ≤ min α β`. -/
def Coh (C : Omega2 → Set Omega2) (α β : Omega2) (N : ℕ) : Prop :=
  ∀ ξ, ξ ≤ α → ξ ≤ β → rho2 C ξ α ≤ rho2 C ξ β + N ∧ rho2 C ξ β ≤ rho2 C ξ α + N

theorem Coh.symm {α β : Omega2} {N : ℕ} (h : Coh C α β N) : Coh C β α N :=
  fun ξ h1 h2 ↦ (h ξ h2 h1).symm

theorem Coh.mono {α β : Omega2} {N N' : ℕ} (h : Coh C α β N) (hN : N ≤ N') : Coh C α β N' :=
  fun ξ h1 h2 ↦ ⟨(h ξ h1 h2).1.trans (by omega), (h ξ h1 h2).2.trans (by omega)⟩

theorem coh_self (α : Omega2) : Coh C α α 0 := fun _ _ _ ↦ ⟨le_rfl, le_rfl⟩

private theorem rho2_coherent_aux (hC : IsSquareSeq C) :
    ∀ β, ∀ α ≤ β, ∃ N, Coh C α β N := by
  intro β
  induction β using WellFoundedLT.induction with
  | _ β IH =>
  intro α hαβ'
  rcases hαβ'.lt_or_eq with hαβ | rfl
  · obtain ⟨l, hlα, hi, hfin⟩ := exists_lambda hC hαβ
    -- the constants
    obtain ⟨Nl, hNl⟩ := IH α hαβ l hlα
    have hf : ∀ f, ∃ N, f ∈ C β ∩ Ico l α → Coh C f α N := by
      intro f
      by_cases hmem : f ∈ C β ∩ Ico l α
      · obtain ⟨N, hN⟩ := IH α hαβ f hmem.2.2.le
        exact ⟨N, fun _ ↦ hN⟩
      · exact ⟨0, fun h ↦ absurd h hmem⟩
    choose Nf hNf using hf
    obtain ⟨NF, hNF⟩ := Set.Finite.bddAbove (hfin.image Nf)
    obtain ⟨N1, hN1⟩ := IH (nxt C α β) (nxt_lt C hαβ) α (le_nxt hC hαβ)
    refine ⟨Nl + NF + N1 + 1 + rho2 C α β, fun ξ hξα _ ↦ ?_⟩
    rcases hξα.lt_or_eq with hξ | rfl
    · have hξβ : ξ < β := hξ.trans hαβ
      by_cases hξl : ξ < l
      · have h1 := hi ξ hξl
        have h2 := hNl ξ hξl.le hξα
        omega
      · push Not at hξl
        set m := nxt C ξ β with hm
        have hξm : ξ ≤ m := le_nxt hC hξβ
        have hrho : rho2 C ξ β = 1 + rho2 C ξ m := rho2_of_lt C hξβ
        by_cases hmα : m < α
        · have hmF : m ∈ C β ∩ Ico l α := ⟨nxt_mem hC hξβ, hξl.trans hξm, hmα⟩
          have h1 := hNf m hmF ξ hξm hξα
          have h2 : Nf m ≤ NF := hNF ⟨m, hmF, rfl⟩
          omega
        · push Not at hmα
          have hmeq : m = nxt C α β := by
            refine nxt_eq_of_empty hC hξα hαβ fun c hc hξc hcα ↦ ?_
            exact absurd ((nxt_le hC hξβ hc hξc).trans_lt hcα) (not_lt.mpr hmα)
          have h1 := hN1 ξ hξα (hξα.trans (le_nxt hC hαβ))
          rw [← hmeq] at h1
          omega
    · simp only [rho2_self]
      omega
  · exact ⟨0, coh_self _⟩

/-- Any two ordinals have a bound on the difference of their step counts. -/
theorem rho2_coherent (hC : IsSquareSeq C) (α β : Omega2) : ∃ N, Coh C α β N := by
  rcases le_total α β with h | h
  · exact rho2_coherent_aux hC β α h
  · obtain ⟨N, hN⟩ := rho2_coherent_aux hC α β h
    exact ⟨N, hN.symm⟩

open Classical in
/-- The least `N` with `Coh C α β N`: the maximal difference `|ρ₂(ξ, α) - ρ₂(ξ, β)|` over
`ξ ≤ min α β`, with bound at most `N`. -/
def d (C : Omega2 → Set Omega2) (hC : IsSquareSeq C) (α β : Omega2) : ℕ :=
  Nat.find (rho2_coherent hC α β)

theorem coh_d (hC : IsSquareSeq C) (α β : Omega2) : Coh C α β (d C hC α β) := by
  classical
  exact Nat.find_spec (rho2_coherent hC α β)

theorem d_le_of_coh (hC : IsSquareSeq C) {α β : Omega2} {N : ℕ} (h : Coh C α β N) :
    d C hC α β ≤ N := by
  classical
  exact Nat.find_min' (rho2_coherent hC α β) h

theorem rho2_le_d (hC : IsSquareSeq C) {α β : Omega2} (h : α ≤ β) :
    rho2 C α β ≤ d C hC α β := by
  have := (coh_d hC α β α le_rfl h).2
  simpa using this

/-- Subadditivity of `d` (`α ≤ β ≤ γ`). -/
theorem d_subadd (hC : IsSquareSeq C) {α β γ : Omega2} (h1 : α ≤ β) (h2 : β ≤ γ) :
    d C hC α β ≤ d C hC α γ + d C hC β γ := by
  refine d_le_of_coh hC fun ξ hξα hξβ ↦ ?_
  have a := coh_d hC α γ ξ hξα (hξα.trans (h1.trans h2))
  have b := coh_d hC β γ ξ hξβ (hξβ.trans h2)
  omega

end TopologyByExample.SquareSequence

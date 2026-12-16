/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Finite.Lattice
public import Mathlib.Topology.Constructions.SumProd
public import TopologyByExample.Theorems.DowkerAlephTwo.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle01

/-!
# `TopologyByExample.Theorems.SquareSequence.Bundle01`

Consolidated from 4 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.SquareSequence.Walk
section _Consolidated_001

/-!
# A closure-free square sequence on `ω₂` and its walks

`SquareOmegaOne` is a closure-free variant of Jensen's principle `□_{ω₁}`: a `C`-sequence
`⟨C_β : β < ω₂⟩` with `C_β` a cofinal subset of `β`, every proper initial segment of every `C_β`
countable (so `C_β` has order type at most `ω₁`), and coherent at accumulation points:
`C_μ = C_β ∩ μ` whenever `μ < β` is an accumulation point of `C_β`. Unlike `□_{ω₁}`, the sets
`C_β` are not required to be closed. No equivalence with `□_{ω₁}` is claimed or used.

For a `C`-sequence `C`, the walk from `η` down to `ξ ≤ η` repeatedly moves to the least element
of `C_η` that is `≥ ξ` (`nxt C ξ η`). `rho2 C ξ η` is the number of steps of this walk. The file
develops the basic properties of `nxt` and `rho2` for a square sequence.

## References

* S. Todorčević, *Walks on ordinals and their characteristics*, Birkhäuser (2007), Chapter 7
  (the function `ρ₂`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

noncomputable section

open Set Cardinal Order TopologyByExample.DowkerAlephTwo

namespace TopologyByExample.SquareSequence

/-- `μ` is an accumulation point of `S` (the least element is vacuously one). -/
def IsAcc (S : Set Omega2) (μ : Omega2) : Prop := ∀ ν < μ, ∃ c ∈ S, ν < c ∧ c < μ

/-- A closure-free square sequence on `ω₂`: each `C β` is a cofinal subset of `β` whose proper
initial segments are countable, and `C μ = C β ∩ μ` at every accumulation point `μ < β` of
`C β`. -/
structure IsSquareSeq (C : Omega2 → Set Omega2) : Prop where
  /-- `C β` lies below `β`. -/
  subset : ∀ β, C β ⊆ Iio β
  /-- `C β` is cofinal in `β`. -/
  cofinal : ∀ ξ β, ξ < β → ∃ c ∈ C β, ξ ≤ c
  /-- Proper initial segments of `C β` are countable. -/
  countable : ∀ β, ∀ c ∈ C β, (C β ∩ Iio c).Countable
  /-- Coherence at accumulation points. -/
  coherent : ∀ β μ, μ < β → IsAcc (C β) μ → C μ = C β ∩ Iio μ

/-- The principle `□_{ω₁}`, in a closure-free form: some `C`-sequence on `ω₂` is a square
sequence (`IsSquareSeq`). This is a variant of Jensen's `□_{ω₁}`, not literally the same
statement: the sets `C β` are not required to be closed. -/
def SquareOmegaOne : Prop := ∃ C : Omega2 → Set Omega2, IsSquareSeq C

/-- Unbounded subsets of `ω₂` have the same cardinality-bound property as countable ones: a set
of size at most `ℵ₁` is bounded. -/
theorem exists_gt_of_mk_le_aleph1 {S : Set Omega2} (hS : #S ≤ ℵ₁) : ∃ b, ∀ s ∈ S, s < b := by
  by_contra h
  have hcof : IsCofinal S := by
    intro x
    by_contra hx
    push Not at hx
    exact h ⟨x, hx⟩
  have h1 := Order.cof_le hcof
  rw [cof_omega2] at h1
  exact (lt_succ ℵ₁).not_ge (h1.trans hS)

/-! ### The step function -/

/-- The first step of the walk from `η` towards `ξ`: the least element of `C η` in `[ξ, η)`
(and `ξ` itself when there is none). -/
def nxt (C : Omega2 → Set Omega2) (ξ η : Omega2) : Omega2 :=
  open Classical in
  if h : (C η ∩ Ico ξ η).Nonempty then wellFounded_lt.min _ h else ξ

theorem nxt_lt (C : Omega2 → Set Omega2) {ξ η : Omega2} (h : ξ < η) : nxt C ξ η < η := by
  unfold nxt
  split_ifs with h'
  · exact (wellFounded_lt.min_mem _ h').2.2
  · exact h

section Square

variable {C : Omega2 → Set Omega2}

theorem nonempty_inter_Ico (hC : IsSquareSeq C) {ξ η : Omega2} (h : ξ < η) :
    (C η ∩ Ico ξ η).Nonempty := by
  obtain ⟨c, hc, hξc⟩ := hC.cofinal ξ η h
  exact ⟨c, hc, hξc, hC.subset η hc⟩

theorem nxt_mem (hC : IsSquareSeq C) {ξ η : Omega2} (h : ξ < η) : nxt C ξ η ∈ C η := by
  have h' := nonempty_inter_Ico hC h
  simp only [nxt, h', ↓reduceDIte]
  exact (wellFounded_lt.min_mem _ h').1

theorem le_nxt (hC : IsSquareSeq C) {ξ η : Omega2} (h : ξ < η) : ξ ≤ nxt C ξ η := by
  have h' := nonempty_inter_Ico hC h
  simp only [nxt, h', ↓reduceDIte]
  exact (wellFounded_lt.min_mem _ h').2.1

theorem nxt_le (hC : IsSquareSeq C) {ξ η c : Omega2} (h : ξ < η) (hc : c ∈ C η) (hξc : ξ ≤ c) :
    nxt C ξ η ≤ c := by
  have h' := nonempty_inter_Ico hC h
  simp only [nxt, h', ↓reduceDIte]
  exact not_lt.mp (wellFounded_lt.not_lt_min (C η ∩ Ico ξ η) (x := c) ⟨hc, hξc, hC.subset η hc⟩)

/-- If no point of `C η` lies in `[ξ, ξ')`, the first steps from `ξ` and `ξ'` agree. -/
theorem nxt_eq_of_empty (hC : IsSquareSeq C) {ξ ξ' η : Omega2} (hξ : ξ ≤ ξ') (hη : ξ' < η)
    (hempty : ∀ c ∈ C η, ξ ≤ c → ¬ c < ξ') : nxt C ξ η = nxt C ξ' η := by
  have hξη : ξ < η := hξ.trans_lt hη
  refine le_antisymm (nxt_le hC hξη (nxt_mem hC hη) ?_) ?_
  · exact hξ.trans (le_nxt hC hη)
  · refine nxt_le hC hη (nxt_mem hC hξη) ?_
    by_contra hlt
    push Not at hlt
    exact hempty _ (nxt_mem hC hξη) (le_nxt hC hξη) hlt

end Square

/-! ### Number of steps -/

/-- `rho2 C ξ η` is the number of steps of the walk from `η` down to `ξ` along `nxt C`
(and `0` when `η ≤ ξ`). -/
def rho2 (C : Omega2 → Set Omega2) (ξ : Omega2) : Omega2 → ℕ :=
  wellFounded_lt.fix fun η IH ↦ if h : ξ < η then 1 + IH (nxt C ξ η) (nxt_lt C h) else 0

theorem rho2_eq (C : Omega2 → Set Omega2) (ξ η : Omega2) :
    rho2 C ξ η = if ξ < η then 1 + rho2 C ξ (nxt C ξ η) else 0 := by
  rw [rho2, WellFounded.fix_eq]
  split_ifs <;> rfl

theorem rho2_of_lt (C : Omega2 → Set Omega2) {ξ η : Omega2} (h : ξ < η) :
    rho2 C ξ η = 1 + rho2 C ξ (nxt C ξ η) := by
  rw [rho2_eq]
  split_ifs
  rfl

theorem rho2_of_le (C : Omega2 → Set Omega2) {ξ η : Omega2} (h : η ≤ ξ) : rho2 C ξ η = 0 := by
  rw [rho2_eq]
  split_ifs with h'
  · exact absurd h' (not_lt.mpr h)
  · rfl

@[simp]
theorem rho2_self (C : Omega2 → Set Omega2) (ξ : Omega2) : rho2 C ξ ξ = 0 :=
  rho2_of_le C le_rfl

theorem one_le_rho2 (C : Omega2 → Set Omega2) {ξ η : Omega2} (h : ξ < η) : 1 ≤ rho2 C ξ η := by
  rw [rho2_of_lt C h]
  omega

end TopologyByExample.SquareSequence

end
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.SquareSequence.Coherence
section _Consolidated_002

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

end
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.SquareSequence.Unbounded
section _Consolidated_003

/-!
# Unboundedness of the step count `ρ₂` along a square sequence

For a square sequence `C` on `ω₂` (`IsSquareSeq C`), every unbounded `Γ ⊆ ω₂` contains
`α < β` with `ρ₂(α, β)` arbitrarily large (`exists_rho2_gt`), and hence with `d(α, β)`
arbitrarily large (`exists_d_ge`). Only the properties of `IsSquareSeq C` that concern each
`C β` separately are used, not coherence.

The proof is a double induction in the style of Todorčević's Theorem 6.3.6, with Fodor's lemma on
the set `E` of points of cofinality `ω₁` (`exists_gamma`) replacing an elementary-submodel
argument: the main statement (`unbounded_family`) produces, from any unbounded family of
countable sets indexed by an unbounded set, an unbounded subset along which all the sets are
pairwise far apart in the sense of `ρ₂`.

## References

* S. Todorčević, *Walks on ordinals and their characteristics*, Birkhäuser (2007), Theorem 6.3.6
  and Lemma 7.1.19.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

noncomputable section

open Set Cardinal Order TopologyByExample.DowkerAlephTwo

namespace TopologyByExample.SquareSequence

/-- A subset of `ω₂` is unbounded. -/
def Unb (H : Set Omega2) : Prop := ∀ θ, ∃ x ∈ H, θ < x

/-! ### Thinning -/

/-- A greedy thinning of an unbounded set so that each element is bounded by `b` of the
earlier ones. -/
theorem exists_thin {H : Set Omega2} (hH : Unb H) (b : Omega2 → Omega2) :
    ∃ H' ⊆ H, Unb H' ∧ ∀ η ∈ H', ∀ ζ ∈ H', η < ζ → b η ≤ ζ := by
  let good : Omega2 → Prop :=
    wellFounded_lt.fix fun ζ IH ↦ ζ ∈ H ∧ ∀ η (h : η < ζ), IH η h → b η ≤ ζ
  have hgood : ∀ ζ, good ζ ↔ ζ ∈ H ∧ ∀ η, η < ζ → good η → b η ≤ ζ := by
    intro ζ
    have := WellFounded.fix_eq (wellFounded_lt (α := Omega2))
      (fun ζ (IH : ∀ y, y < ζ → Prop) ↦ ζ ∈ H ∧ ∀ η (h : η < ζ), IH η h → b η ≤ ζ) ζ
    exact this ▸ Iff.rfl
  refine ⟨{ζ | good ζ}, fun ζ hζ ↦ ((hgood ζ).1 hζ).1, ?_, ?_⟩
  · intro θ
    by_contra hθ
    push Not at hθ
    obtain ⟨θ', hθ'⟩ := exists_gt θ
    have hsub : {ζ | good ζ} ⊆ Iio θ' := fun ζ hζ ↦ (hθ ζ hζ).trans_lt hθ'
    have hcard : #({ζ | good ζ} : Set Omega2) ≤ ℵ₁ :=
      (Cardinal.mk_le_mk_of_subset hsub).trans (mk_Iio_le θ')
    have himg : #(b '' {ζ | good ζ}) ≤ ℵ₁ := (Cardinal.mk_image_le).trans hcard
    obtain ⟨s, hs⟩ := exists_gt_of_mk_le_aleph1 himg
    obtain ⟨ζ, hζH, hζ⟩ := hH (max θ s)
    have hgζ : good ζ := by
      refine (hgood ζ).2 ⟨hζH, fun η hηζ hη ↦ ?_⟩
      exact ((hs _ ⟨η, hη, rfl⟩).trans_le ((le_max_right _ _).trans hζ.le)).le
    exact absurd (hθ ζ hgζ) (not_le.mpr ((le_max_left _ _).trans_lt hζ))
  · intro η hη ζ hζ hηζ
    exact ((hgood ζ).1 hζ).2 η hηζ hη

/-! ### Fodor's lemma step -/

variable {C : Omega2 → Set Omega2}

/-- Given an unbounded `H` and countable sets `a ζ ⊆ [ζ, ω₂)` for `ζ ∈ H`, there is a single bound
`γ` such that, for arbitrarily large `η`, some `ζ ∈ H` above `η` has all the `C β` (`β ∈ a ζ`)
meeting `[0, η)` inside `[0, γ)`. -/
theorem exists_gamma (hC : IsSquareSeq C) {H : Set Omega2} (hH : Unb H) (a : Omega2 → Set Omega2)
    (ha : ∀ ζ ∈ H, (a ζ).Countable ∧ a ζ ⊆ Ici ζ) :
    ∃ γ, ∀ η, ∃ ζ ∈ H, η < ζ ∧ ∀ β ∈ a ζ, ∀ c ∈ C β, c < η → c < γ := by
  choose z hzH hz using hH
  let S : Omega2 → Set Omega2 := fun ξ ↦ ⋃ β ∈ a (z ξ), (C β ∩ Iio ξ)
  have hg : ∀ ξ, ∃ g, ξ ∈ E → g < ξ ∧ ∀ s ∈ S ξ, s < g := by
    intro ξ
    by_cases hξ : ξ ∈ E
    · have hcount : (S ξ).Countable := by
        have hpiece : ∀ β ∈ a (z ξ), (C β ∩ Iio ξ).Countable := by
          intro β hβ
          have hβ' : z ξ ≤ β := (ha _ (hzH ξ)).2 hβ
          obtain ⟨c₀, hc₀, hξc₀⟩ := hC.cofinal ξ β ((hz ξ).trans_le hβ')
          have hsub : C β ∩ Iio ξ ⊆ C β ∩ Iio c₀ := fun x hx ↦ ⟨hx.1, hx.2.trans_le hξc₀⟩
          exact (hC.countable β c₀ hc₀).mono hsub
        exact ((ha _ (hzH ξ)).1).biUnion hpiece
      have hlt : ∀ s ∈ S ξ, s < ξ := by
        intro s hs
        simp only [S, mem_iUnion] at hs
        obtain ⟨β, _, _, hsξ⟩ := hs
        exact hsξ
      obtain ⟨γ, hγ, hγs⟩ := exists_bound_of_mem_E hξ hcount hlt
      exact ⟨γ, fun _ ↦ ⟨hγ, hγs⟩⟩
    · exact ⟨ξ, fun h ↦ absurd h hξ⟩
  choose g hg using hg
  obtain ⟨γ, hγ⟩ := exists_cofinal_fiber (h := g) fun x hx ↦ (hg x hx).1
  refine ⟨γ, fun η ↦ ?_⟩
  obtain ⟨ξ, hξE, hgξ, hηξ⟩ := hγ η
  refine ⟨z ξ, hzH ξ, hηξ.trans (hz ξ), fun β hβ c hc hcη ↦ ?_⟩
  have hcS : c ∈ S ξ := by
    simp only [S, mem_iUnion]
    exact ⟨β, hβ, hc, hcη.trans hηξ⟩
  rw [← hgξ]
  exact (hg ξ hξE).2 c hcS

/-! ### The main induction -/

/-- The main combinatorial statement: from an unbounded set `H` and countable sets `a η ⊆ [η, ω₂)`
(`η ∈ H`), one extracts an unbounded `H' ⊆ H` such that, for `η < η'` in `H'`, the set `a η` lies
below `η'` and every step count `ρ₂(x, y)` with `x ∈ a η`, `y ∈ a η'` exceeds `n`. -/
theorem unbounded_family (hC : IsSquareSeq C) (n : ℕ) :
    ∀ (H : Set Omega2) (a : Omega2 → Set Omega2), Unb H →
      (∀ η ∈ H, (a η).Countable ∧ a η ⊆ Ici η) →
      ∃ H' ⊆ H, Unb H' ∧ ∀ η ∈ H', ∀ η' ∈ H', η < η' →
        (∀ x ∈ a η, x < η') ∧ ∀ x ∈ a η, ∀ y ∈ a η', n < rho2 C x y := by
  induction n with
  | zero =>
    intro H a hH ha
    have hb : ∀ η, ∃ b, η ∈ H → ∀ x ∈ a η, x < b := by
      intro η
      by_cases hη : η ∈ H
      · obtain ⟨b, hb⟩ := exists_gt_of_countable (ha η hη).1
        exact ⟨b, fun _ ↦ hb⟩
      · exact ⟨η, fun h ↦ absurd h hη⟩
    choose b hb using hb
    obtain ⟨H', hH'H, hH', hthin⟩ := exists_thin hH b
    refine ⟨H', hH'H, hH', fun η hη η' hη' hlt ↦ ?_⟩
    have h1 : ∀ x ∈ a η, x < η' := fun x hx ↦
      (hb η (hH'H hη) x hx).trans_le (hthin η hη η' hη' hlt)
    refine ⟨h1, fun x hx y hy ↦ ?_⟩
    have hy' : η' ≤ y := (ha η' (hH'H hη')).2 hy
    have := one_le_rho2 C ((h1 x hx).trans_le hy')
    omega
  | succ n IH =>
    intro H a hH ha
    obtain ⟨γ, hγ⟩ := exists_gamma hC hH a ha
    choose ζ hζH hηζ hζ using hγ
    let H₀ : Set Omega2 := Ioi γ
    have hH₀ : Unb H₀ := fun θ ↦ by
      obtain ⟨x, hx⟩ := exists_gt (max θ γ)
      exact ⟨x, (le_max_right _ _).trans_lt hx, (le_max_left _ _).trans_lt hx⟩
    let a' : Omega2 → Set Omega2 := fun η ↦
      {ζ η} ∪ a (ζ η) ∪ (fun β ↦ nxt C η β) '' a (ζ η)
    have ha' : ∀ η ∈ H₀, (a' η).Countable ∧ a' η ⊆ Ici η := by
      intro η _
      refine ⟨((countable_singleton _).union (ha _ (hζH η)).1).union
        ((ha _ (hζH η)).1.image _), ?_⟩
      rintro x ((rfl | hx) | ⟨β, hβ, rfl⟩)
      · exact (hηζ η).le
      · exact ((hηζ η).trans_le ((ha _ (hζH η)).2 hx)).le
      · exact le_nxt hC ((hηζ η).trans_le ((ha _ (hζH η)).2 hβ))
    obtain ⟨H₁, hH₁H₀, hH₁, hstep⟩ := IH H₀ a' hH₀ ha'
    have hmono : ∀ η ∈ H₁, ∀ η' ∈ H₁, η < η' → ζ η < ζ η' := by
      intro η hη η' hη' hlt
      have : ζ η ∈ a' η := Or.inl (Or.inl rfl)
      exact ((hstep η hη η' hη' hlt).1 _ this).trans (hηζ η')
    have hmono' : ∀ η₁ ∈ H₁, ∀ η₂ ∈ H₁, ζ η₁ < ζ η₂ → η₁ < η₂ := by
      intro η₁ h₁ η₂ h₂ hlt
      rcases lt_trichotomy η₁ η₂ with h | rfl | h
      · exact h
      · exact absurd hlt (lt_irrefl _)
      · exact absurd (hmono η₂ h₂ η₁ h₁ h) (not_lt.mpr hlt.le)
    refine ⟨ζ '' H₁, ?_, ?_, ?_⟩
    · rintro _ ⟨η, _, rfl⟩
      exact hζH η
    · intro θ
      obtain ⟨η, hη, hθη⟩ := hH₁ θ
      exact ⟨ζ η, ⟨η, hη, rfl⟩, hθη.trans (hηζ η)⟩
    · rintro _ ⟨η₁, h₁, rfl⟩ _ ⟨η₂, h₂, rfl⟩ hlt
      have hη : η₁ < η₂ := hmono' η₁ h₁ η₂ h₂ hlt
      obtain ⟨hs1, hs2⟩ := hstep η₁ h₁ η₂ h₂ hη
      have hx1 : ∀ x ∈ a (ζ η₁), x < ζ η₂ := fun x hx ↦
        (hs1 x (Or.inl (Or.inr hx))).trans (hηζ η₂)
      refine ⟨hx1, fun x hx y hy ↦ ?_⟩
      have hγx : γ < x :=
        (hH₁H₀ h₁ : γ < η₁).trans ((hηζ η₁).trans_le ((ha _ (hζH η₁)).2 hx))
      have hxη₂ : x < η₂ := hs1 x (Or.inl (Or.inr hx))
      have hη₂y : η₂ < y := (hηζ η₂).trans_le ((ha _ (hζH η₂)).2 hy)
      have hnx : nxt C x y = nxt C η₂ y := by
        refine nxt_eq_of_empty hC hxη₂.le hη₂y fun c hc hxc hcη ↦ ?_
        exact absurd (hζ η₂ y hy c hc hcη) (not_lt.mpr (hγx.le.trans hxc))
      have h3 := hs2 x (Or.inl (Or.inr hx)) (nxt C η₂ y) (Or.inr ⟨y, hy, rfl⟩)
      rw [rho2_of_lt C (hxη₂.trans hη₂y), hnx]
      omega

/-! ### Corollaries -/

/-- Every unbounded set contains `α < β` with `ρ₂(α, β) > n`. -/
theorem exists_rho2_gt (hC : IsSquareSeq C) {Γ : Set Omega2} (hΓ : Unb Γ) (n : ℕ) :
    ∃ α ∈ Γ, ∃ β ∈ Γ, α < β ∧ n < rho2 C α β := by
  obtain ⟨H', hH'Γ, hH', hstep⟩ := unbounded_family hC n Γ (fun η ↦ {η}) hΓ
    (fun η _ ↦ ⟨countable_singleton _, by simp⟩)
  obtain ⟨x, hx, -⟩ := hH' (Classical.arbitrary Omega2)
  obtain ⟨y, hy, hxy⟩ := hH' x
  refine ⟨x, hH'Γ hx, y, hH'Γ hy, hxy, ?_⟩
  exact (hstep x hx y hy hxy).2 x rfl y rfl

/-- Every unbounded set contains `α < β` with `d(α, β) ≥ n`. -/
theorem exists_d_ge (hC : IsSquareSeq C) {Γ : Set Omega2} (hΓ : Unb Γ) (n : ℕ) :
    ∃ α ∈ Γ, ∃ β ∈ Γ, α < β ∧ n ≤ d C hC α β := by
  obtain ⟨α, hα, β, hβ, hαβ, h⟩ := exists_rho2_gt hC hΓ n
  exact ⟨α, hα, β, hβ, hαβ, h.le.trans (rho2_le_d hC hαβ.le)⟩

/-- A function `Ω → ℕ` is constant on an unbounded set. -/
theorem exists_unbounded_fiber (f : Omega2 → ℕ) : ∃ k, ∀ θ, ∃ x, f x = k ∧ θ < x := by
  by_contra h
  push Not at h
  choose b hb using h
  obtain ⟨b₀, hb₀⟩ := exists_gt_of_countable (Set.countable_range b)
  have h1 := hb (f b₀) b₀ rfl
  exact absurd (hb₀ _ ⟨f b₀, rfl⟩) (not_lt.mpr h1)

end TopologyByExample.SquareSequence

end
end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.SquareSequence.FanTightness
section _Consolidated_004

/-!
# The square of the sequential fan with `ℵ₂` spines has tightness above `ℵ₁`

`fanTopology I` is the topology on `Option (I × ℕ)` of the sequential fan with spines indexed by
`I`: the point `none` is the vertex, the point `some (i, n)` is the `n`-th point of the `i`-th
spine, the points `some (i, n)` are isolated, and a neighbourhood of the vertex contains all but
finitely many points of each spine.

Assuming `SquareOmegaOne` (the closure-free variant of `□_{ω₁}` of `Walk.lean`), every such fan with
`ℵ₂` spines has a square of tightness strictly greater than `ℵ₁`
(`aleph_one_lt_topTightness_fan_sq`). The vertex of the square is in the closure of the set
`{(some (α, d(α, β)), some (β, d(α, β))) : α < β}` of pairs on the "diagonal" of the step count
distance `d` (Todorčević's argument), but not in the closure of any subset of this set of size at
most `ℵ₁`.

## References

* S. Todorčević, *Walks on ordinals and their characteristics*, Birkhäuser (2007), Lemma 7.1.19 and
  Theorem 7.1.15.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

noncomputable section

open Set Cardinal Order TopologyByExample.DowkerAlephTwo TopologyByExample.OpenProblems

namespace TopologyByExample.SquareSequence

/-- The topology of the sequential fan with spines indexed by `I` on `Option (I × ℕ)`: a set is
open when it contains all but finitely many points of each spine as soon as it contains the vertex
`none`. -/
@[instance_reducible]
def fanTopology (I : Type) : TopologicalSpace (Option (I × ℕ)) :=
  { IsOpen := fun U => none ∈ U → ∀ i : I, {n : ℕ | some (i, n) ∉ U}.Finite
    isOpen_univ := fun _ _ => by simp
    isOpen_inter := fun U V hU hV h => fun i => by
      have h1 := hU h.1 i
      have h2 := hV h.2 i
      refine (h1.union h2).subset (fun n hn => ?_)
      by_contra hnot
      exact hn ⟨by_contra fun hu => hnot (Or.inl hu), by_contra fun hv => hnot (Or.inr hv)⟩
    isOpen_sUnion := fun 𝒮 h𝒮 ⟨U, hU𝒮, hU⟩ i =>
      (h𝒮 U hU𝒮 hU i).subset (fun n hn hmem => hn ⟨U, hU𝒮, hmem⟩) }

theorem fan_isOpen_iff (I : Type) (U : Set (Option (I × ℕ))) :
    @IsOpen _ (fanTopology I) U ↔ (none ∈ U → ∀ i : I, {n : ℕ | some (i, n) ∉ U}.Finite) :=
  Iff.rfl

theorem aleph_two_eq_succ_aleph_one : (Cardinal.aleph 2 : Cardinal.{0}) = succ ℵ₁ := by
  rw [show (2 : Ordinal) = 1 + 1 from one_add_one_eq_two.symm, ← succ_aleph]

variable {C : Omega2 → Set Omega2}

section Core

/-- The points `(some (α, d(α, β)), some (β, d(α, β)))` of the square of the fan. -/
def wPt {C : Omega2 → Set Omega2} {I : Type} (hC : IsSquareSeq C) (e : I ≃ Omega2) (α β : Omega2) :
    Option (I × ℕ) × Option (I × ℕ) :=
  (some (e.symm α, d C hC α β), some (e.symm β, d C hC α β))

/-- The set of all the points `wPt α β`, `α < β`. -/
def wSet {C : Omega2 → Set Omega2} {I : Type} (hC : IsSquareSeq C) (e : I ≃ Omega2) :
    Set (Option (I × ℕ) × Option (I × ℕ)) :=
  {p | ∃ α β, α < β ∧ p = wPt hC e α β}

/-- The vertex of the square of the fan is in the closure of `wSet`. -/
theorem vertex_mem_closure_wSet (hC : IsSquareSeq C) (I : Type) (e : I ≃ Omega2) :
    letI := fanTopology I
    ((none, none) : Option (I × ℕ) × Option (I × ℕ)) ∈ closure (wSet hC e) := by
  let _ : TopologicalSpace (Option (I × ℕ)) := fanTopology I
  rw [mem_closure_iff]
  intro o ho hxo
  obtain ⟨u, v, hu, hv, hxu, hxv, huvo⟩ := isOpen_prod_iff.mp ho none none hxo
  have hf : ∀ i : I, ∃ m : ℕ, ∀ n, m ≤ n → some (i, n) ∈ u ∧ some (i, n) ∈ v := by
    intro i
    obtain ⟨M1, hM1⟩ := Set.Finite.bddAbove ((fan_isOpen_iff I u).1 hu hxu i)
    obtain ⟨M2, hM2⟩ := Set.Finite.bddAbove ((fan_isOpen_iff I v).1 hv hxv i)
    refine ⟨M1 + M2 + 1, fun n hn ↦ ⟨?_, ?_⟩⟩
    · by_contra hnot
      have := hM1 (show n ∈ {n : ℕ | some (i, n) ∉ u} from hnot)
      omega
    · by_contra hnot
      have := hM2 (show n ∈ {n : ℕ | some (i, n) ∉ v} from hnot)
      omega
  choose f hf using hf
  obtain ⟨k, hk⟩ := exists_unbounded_fiber (fun α ↦ f (e.symm α))
  obtain ⟨α, hα, β, hβ, hαβ, hkd⟩ := exists_d_ge hC (Γ := {α | f (e.symm α) = k}) hk k
  refine ⟨wPt hC e α β, huvo ⟨?_, ?_⟩, α, β, hαβ, rfl⟩
  · exact (hf (e.symm α) _ (by rw [show f (e.symm α) = k from hα]; exact hkd)).1
  · exact (hf (e.symm β) _ (by rw [show f (e.symm β) = k from hβ]; exact hkd)).2

/-- The vertex of the square of the fan is not in the closure of a subset of `wSet` of size at
most `ℵ₁`. -/
theorem vertex_notMem_closure_of_mk_le (hC : IsSquareSeq C) (I : Type) (e : I ≃ Omega2)
    {B : Set (Option (I × ℕ) × Option (I × ℕ))}
    (hB : B ⊆ wSet hC e) (hcard : #B ≤ ℵ₁) :
    letI := fanTopology I
    ((none, none) : Option (I × ℕ) × Option (I × ℕ)) ∉ closure B := by
  let _ : TopologicalSpace (Option (I × ℕ)) := fanTopology I
  have hBW : ∀ p, p ∈ B → ∃ α β, α < β ∧ p = wPt hC e α β := fun p hp ↦ hB hp
  choose! α β hαβ hp using hBW
  obtain ⟨γ, hγ⟩ := exists_gt_of_mk_le_aleph1
    ((Cardinal.mk_image_le (f := β) (s := B)).trans hcard)
  let g : I → ℕ := fun i ↦ 2 * d C hC (e i) γ + 1
  let U : Set (Option (I × ℕ)) := {x | ∀ i n, x = some (i, n) → g i ≤ n}
  have hU : IsOpen U := by
    refine (fan_isOpen_iff I U).2 fun _ i ↦ ?_
    refine (Set.finite_lt_nat (g i)).subset fun n hn ↦ ?_
    by_contra hlt
    exact hn fun i' n' h ↦ by
      obtain ⟨rfl, rfl⟩ := Option.some.inj h |> Prod.mk.inj
      exact not_lt.mp hlt
  rw [mem_closure_iff]
  intro hmem
  have := hmem (U ×ˢ U) (hU.prod hU)
    ⟨fun i n h ↦ absurd h (by simp), fun i n h ↦ absurd h (by simp)⟩
  obtain ⟨p, ⟨hp1, hp2⟩, hpB⟩ := this
  have hpe := hp p hpB
  have hlt := hαβ p hpB
  have hγp : β p < γ := hγ _ ⟨p, hpB, rfl⟩
  rw [hpe] at hp1 hp2
  have h1 : g (e.symm (α p)) ≤ d C hC (α p) (β p) := hp1 _ _ rfl
  have h2 : g (e.symm (β p)) ≤ d C hC (α p) (β p) := hp2 _ _ rfl
  simp only [g, Equiv.apply_symm_apply] at h1 h2
  have h3 := d_subadd hC hlt.le hγp.le
  omega

end Core

/-- **Todorčević.** If `SquareOmegaOne` holds then the square of the sequential fan with `ℵ₂`
spines has tightness greater than `ℵ₁`. -/
theorem aleph_one_lt_topTightness_fan_sq (hS : SquareOmegaOne) (I : Type)
    (hI : #I = (Cardinal.aleph 2 : Cardinal.{0})) :
    ℵ₁ < @topTightness (Option (I × ℕ) × Option (I × ℕ))
      (@instTopologicalSpaceProd _ _ (fanTopology I) (fanTopology I)) := by
  obtain ⟨C, hC⟩ := hS
  obtain ⟨e⟩ : Nonempty (I ≃ Omega2) :=
    Cardinal.eq.1 (hI.trans (aleph_two_eq_succ_aleph_one.trans mk_omega2.symm))
  let _ : TopologicalSpace (Option (I × ℕ)) := fanTopology I
  change ℵ₁ < topTightness (Option (I × ℕ) × Option (I × ℕ))
  let T : Set Cardinal.{0} := {κ | ∀ (A : Set (Option (I × ℕ) × Option (I × ℕ)))
    (x : Option (I × ℕ) × Option (I × ℕ)), x ∈ closure A →
      ∃ B ⊆ A, #B ≤ κ ∧ x ∈ closure B}
  have hTne : T.Nonempty :=
    ⟨#(Option (I × ℕ) × Option (I × ℕ)), fun A x hx ↦ ⟨A, subset_rfl, mk_set_le A, hx⟩⟩
  have hmem : sInf T ∈ T := csInf_mem hTne
  change ℵ₁ < sInf T
  by_contra hle
  push Not at hle
  obtain ⟨B, hBW, hBc, hxB⟩ :=
    hmem _ _ (vertex_mem_closure_wSet hC I e)
  exact vertex_notMem_closure_of_mk_le hC I e hBW (hBc.trans hle) hxB

/-- Under `SquareOmegaOne`, not every fan with `ℵ₂` spines has a square of tightness `ℵ₁`. -/
theorem not_forall_topTightness_fan_sq_eq_aleph_one (hS : SquareOmegaOne) :
    ¬ ∀ I : Type, #I = (Cardinal.aleph 2 : Cardinal.{0}) →
      @topTightness (Option (I × ℕ) × Option (I × ℕ))
        (@instTopologicalSpaceProd _ _ (fanTopology I) (fanTopology I)) = ℵ₁ :=
  fun h ↦ by
    obtain ⟨C, hC⟩ := hS
    have hexists : ∃ I : Type, #I = (Cardinal.aleph 2 : Cardinal.{0}) :=
      ⟨Omega2, mk_omega2.trans aleph_two_eq_succ_aleph_one.symm⟩
    obtain ⟨I, hI⟩ := hexists
    exact (aleph_one_lt_topTightness_fan_sq ⟨C, hC⟩ I hI).ne' (h I hI)

/-- Under `SquareOmegaOne`, no fan with `ℵ₂` spines has a square of tightness below `ℵ₂`. -/
theorem not_exists_topTightness_fan_sq_lt_aleph_two (hS : SquareOmegaOne) :
    ¬ ∃ I : Type, #I = (Cardinal.aleph 2 : Cardinal.{0}) ∧
      @topTightness (Option (I × ℕ) × Option (I × ℕ))
        (@instTopologicalSpaceProd _ _ (fanTopology I) (fanTopology I)) <
          (Cardinal.aleph 2 : Cardinal.{0}) := by
  rintro ⟨I, hI, hlt⟩
  have h := aleph_one_lt_topTightness_fan_sq hS I hI
  rw [aleph_two_eq_succ_aleph_one] at hlt
  exact (Order.succ_le_of_lt h).not_gt hlt

end TopologyByExample.SquareSequence

end
end

end _Consolidated_004

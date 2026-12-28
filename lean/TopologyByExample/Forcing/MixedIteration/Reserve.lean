/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MixedIteration.Rule

/-!
# Scheduling a forcing axiom alongside reserved stages

At successor stages, interleave two rules. The first follows a given rule
unconditionally. The second, when enabled, keeps the listed name if it has a
specified property and otherwise follows the same rule as the first. Reserve
the remaining stages for another rule, for example a fixed order in the ground
model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Book

open TransitiveModel

variable {M : CTM.{u}} {B : Book M} {L : Rule M}
  {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} {p : ZFSet.{u}}

/-- The book follows `L` for every listed name arbitrarily late. -/
def Visits (B : Book M) (L : Rule M) : Prop :=
  ∀ F ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier, ∃ α,
    ∃ hα : α ∈ aleph2In M.carrier, α₀ ∈ α ∧ L B F (apply B.f α) α hα

/-- Each name respecting `Φ` at all sufficiently late stages is used beyond
any prescribed starting point. -/
def SchedulesNames (B : Book M) (Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop)
    (p : ZFSet.{u}) : Prop :=
  ∀ F ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
    (∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α →
      FSBook.Always M B.mem B.func Φ p F hα) →
    ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ apply B.f α = F

/-- Visiting a rule which tries to keep a name ensures its use whenever the
test always succeeds from some point on. -/
theorem Visits.returns {U : Rule M} (h : B.Visits (U.keep L))
    (F) (hF : F ∈ fsNicePreorders M.carrier) (α₀) (hα₀ : α₀ ∈ aleph2In M.carrier)
    (hall : ∀ α, ∀ hα : α ∈ aleph2In M.carrier, α₀ ∈ α → U B F F α hα) :
    ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ apply B.f α = F := by
  obtain ⟨α, hα, h0, ⟨-, he⟩ | ⟨hn, -⟩⟩ := h F hF α₀ hα₀
  · exact ⟨α, hα, h0, he⟩
  · exact (hn (hall α hα h0)).elim

theorem SchedulesNames.of_keep (h : B.Visits ((Has Φ p).keep L)) :
    B.SchedulesNames Φ p := h.returns

/-- A fixed ground-model relation can always be scheduled. -/
theorem followable_constant {R : ZFSet.{u}} (hR : R ∈ M.carrier)
    (hRs : R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) :
    Rule.Followable (M := M) fun B _ F _ hα ↦ ∀ K : Set ZFSet.{u},
      IsGeneric (B.poset (B.index_lt hα)) K → B.listed (B.index_lt hα) F K = R :=
  followable_has (PureDelta0.eq 0 2).toPureFormula hR fun _ _ _ _ hK ↦
    ⟨R, subset_genericExtension _ hK.one_mem hR, hRs, rfl⟩

/-- Interleave a given rule and an optional test for retaining the proposed
name. The test may refer to the ordinal or to the earlier order. -/
theorem exists_keeping_reserved_rule (hpow : HasInjectionIn M.carrier
      (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier))
    {T : Rule M} (hT : T.Followable) {rst : ZFSet.{u}} (hr : rst ∈ M.carrier)
    (hrf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) rst)
    (hL : L.Followable) {U : Rule M} (hU : IsRule U) (s : Bool) :
    ∃ B : Book M, B.Visits L ∧ (s → B.Visits (U.keep L)) ∧
      (∀ α, ∀ hα : α ∈ aleph2In M.carrier, (∀ γ ∈ α, α ≠ insert γ γ) →
        T B (apply rst α) (apply B.f α) α hα) ∧
      ∀ α, ∀ hα : α ∈ aleph2In M.carrier, ¬ (∀ γ ∈ α, α ≠ insert γ γ) →
        ∃ F ∈ fsNicePreorders M.carrier,
          (s ∧ U B F (apply B.f α) α hα) ∨ L B F (apply B.f α) α hα := by
  let K : Fin 2 → Rule M := fun i ↦ if i = 0 ∧ s then U.keep L else L
  have hK (i : Fin 2) : (K i).Followable := by
    unfold K
    split
    · exact hL.keep hU
    · exact hL
  obtain ⟨B, hl, hs, hv⟩ := exists_kinds_book_reserved hpow hK hT hr hrf
  refine ⟨B, ?_, fun he ↦ ?_, hl, fun α hα hn ↦ ?_⟩
  · have h : B.Visits (K 1) := hv 1
    simpa [K] using h
  · have h : B.Visits (K 0) := hv 0
    simpa [K, he] using h
  obtain ⟨i, F, hF, h⟩ := hs α hα hn
  refine ⟨F, hF, ?_⟩
  unfold K at h
  split at h
  · rename_i he
    exact (Rule.keep_or h).imp_left fun h ↦ ⟨he.2, h⟩
  · exact .inr h

/-- Specialisation to a first-order property of the given name. -/
theorem exists_keeping_reserved (hpow : HasInjectionIn M.carrier
      (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier))
    {T : Rule M} (hT : T.Followable) {rst : ZFSet.{u}} (hr : rst ∈ M.carrier)
    (hrf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) rst)
    (hL : L.Followable) (hΦ : PureFormula Φ) (hp : p ∈ M.carrier) (s : Bool) :
    ∃ B : Book M, B.Visits L ∧ (s → B.SchedulesNames Φ p) ∧
      (∀ α, ∀ hα : α ∈ aleph2In M.carrier, (∀ γ ∈ α, α ≠ insert γ γ) →
        T B (apply rst α) (apply B.f α) α hα) ∧
      ∀ α, ∀ hα : α ∈ aleph2In M.carrier, ¬ (∀ γ ∈ α, α ≠ insert γ γ) →
        (s ∧ FSBook.Always M B.mem B.func Φ p (apply B.f α) hα) ∨
        ∃ F ∈ fsNicePreorders M.carrier, L B F (apply B.f α) α hα := by
  obtain ⟨B, hv, hu, hl, hs⟩ :=
    exists_keeping_reserved_rule hpow hT hr hrf hL (isRule_has hΦ hp) s
  refine ⟨B, hv, fun h ↦ SchedulesNames.of_keep (hu h), hl, fun α hα hn ↦ ?_⟩
  obtain ⟨F, hF, h⟩ := hs α hα hn
  exact h.imp_right fun h ↦ ⟨F, hF, h⟩

end TopologyByExample.Forcing.Book

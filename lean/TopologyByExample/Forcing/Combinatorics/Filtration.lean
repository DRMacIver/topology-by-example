/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Club
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.RandomSouslin.Unbounded

/-!
# Closure under relations on pairs and finite subsets

The same club argument works for any family filtered by countable sets, provided that
membership below a countable ordinal is definable in the larger model. The two examples are
pairs and finite subsets of countable ordinals. In particular the ground model may supply
the sets, while the relation only appears in the final model of an iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]

/-- A family `D ω₁` with countable initial segments, continuous at nonzero limits.
Membership in an initial segment can be tested in any larger transitive model. -/
structure CountableFiltration (M : Set ZFSet.{u}) [TransitiveModel M]
    (D : ZFSet.{u} → ZFSet.{u}) : Prop where
  top : D (aleph1In M) ∈ M
  stage : ∀ x ∈ aleph1In M, D x ∈ M ∧ IsCountableIn M (D x) ∧ D x ⊆ D (aleph1In M)
  test : ∃ R, (∀ N : Set ZFSet.{u}, ∀ [TransitiveModel N], Definable2 N R) ∧
    ∀ x ∈ aleph1In M, ∀ p ∈ D (aleph1In M), R x p ↔ p ∈ D x
  continuous : ∀ x ∈ aleph1In M, ∅ ∈ x → (∀ w ∈ x, ∃ t ∈ x, w ∈ t) →
    ∀ p ∈ D x, ∃ y ∈ x, p ∈ D y

namespace CountableFiltration

theorem pairs : CountableFiltration M (fun x ↦ ZFSet.prod x x) := by
  have h := aleph1In_mem (M := M)
  refine ⟨prod_mem h h, fun x hx ↦ ?_, ⟨fun x p ↦ ∃ w ∈ x, ∃ t ∈ x, p = ZFSet.pair w t,
    fun _ _ ↦ by tvdef, fun _ _ _ _ ↦ ZFSet.mem_prod.symm⟩, fun x hx h0 hl p hp ↦ ?_⟩
  · have hm := trans h hx
    have hc := isCountableIn_of_mem_aleph1In hx
    refine ⟨prod_mem hm hm, isCountableIn_prod hm hm hc hc, fun p hp ↦ ?_⟩
    obtain ⟨w, hw, t, ht, rfl⟩ := ZFSet.mem_prod.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨mem_aleph1_trans hw hx, mem_aleph1_trans ht hx⟩
  · obtain ⟨w, hw, t, ht, rfl⟩ := ZFSet.mem_prod.mp hp
    obtain ⟨y, hy, hsub⟩ := exists_bound_of_finite (K := {w, t})
      (by
        simp only [ZFSet.mem_insert_iff, ZFSet.mem_singleton]
        exact (Set.finite_singleton t).insert w)
      (by
        intro z hz
        simp only [ZFSet.mem_insert_iff, ZFSet.mem_singleton] at hz
        rcases hz with rfl | rfl <;> assumption) hx h0 hl
    exact ⟨y, hy, ZFSet.pair_mem_prod.mpr ⟨hsub (by simp), hsub (by simp)⟩⟩

theorem finite : CountableFiltration M (finSubsetsIn M) := by
  have h := aleph1In_mem (M := M)
  refine ⟨finSubsetsIn_mem h, fun x hx ↦ ?_, ⟨fun x p ↦ p ⊆ x,
    fun _ _ ↦ by tvdef, fun x hx p hp ↦ ?_⟩, fun x hx h0 hl p hp ↦ ?_⟩
  · have hm := trans h hx
    refine ⟨finSubsetsIn_mem hm, hasInjectionIn_finSubsetsIn hm omega_mem
      (isCardinalIn_alephNatIn 0) (fun _ h ↦ h) (isCountableIn_of_mem_aleph1In hx), fun p hp ↦ ?_⟩
    obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff hm).mp hp
    exact (mem_finSubsetsIn_iff h).mpr ⟨fun _ hz ↦ mem_aleph1_trans (hs hz) hx, hf⟩
  · rw [mem_finSubsetsIn_iff (trans h hx), and_iff_left ((mem_finSubsetsIn_iff h).mp hp).2]
  · obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff (trans h hx)).mp hp
    obtain ⟨y, hy, hp⟩ := exists_bound_of_finite hf hs hx h0 hl
    exact ⟨y, hy, (mem_finSubsetsIn_iff (trans (trans h hx) hy)).mpr ⟨hp, hf⟩⟩

/-- On a club every object below the given ordinal has a witness below the same ordinal. -/
theorem exists_club {D : ZFSet.{u} → ZFSet.{u}} (hD : CountableFiltration M D)
    (hN : M ⊆ N) (h1 : aleph1In N = aleph1In M) {Q : ZFSet.{u} → ZFSet.{u} → Prop}
    (hQ : Definable2 N Q) (h : ∀ p ∈ D (aleph1In M), ∃ v ∈ aleph1In N, Q p v) :
    ∃ C ∈ N, IsClubIn N C ∧ ∀ x ∈ C, ∀ p ∈ D x, ∃ v ∈ x, Q p v := by
  obtain ⟨R, hR, he⟩ := hD.test
  have ht := hN hD.top
  obtain ⟨C, hC, hCc, hc⟩ := exists_club_closed (M := N) (R := fun γ β ↦
    ∀ p ∈ D (aleph1In M), R γ p → ∃ v ∈ β, Q p v) (by
      generalize D (aleph1In M) = A at *
      tvdef [hR N, hQ]) fun γ hγ ↦ by
    have hγ' : γ ∈ aleph1In M := h1 ▸ hγ
    obtain ⟨hm, ⟨f, hf, hi⟩, hs⟩ := hD.stage γ hγ'
    obtain ⟨β, hβ, hb⟩ := Forcing.exists_countable_bound (hN hm) ⟨f, hN hf, hi⟩ hQ
      fun p hp ↦ h p (hs hp)
    exact ⟨β, hβ, fun p hp h' ↦ hb p ((he γ hγ' p hp).mp h')⟩
  refine ⟨C, hC, hCc, fun x hx p hp ↦ ?_⟩
  have hxO : x ∈ aleph1In M := h1 ▸ hCc.1 hx
  obtain ⟨h0, hcl⟩ := hc x hx
  obtain ⟨y, hy, hpy⟩ := hD.continuous x hxO h0
    (fun w hw ↦ let ⟨t, ht, hw, _⟩ := hcl w hw; ⟨t, ht, hw⟩) p hp
  obtain ⟨β, hβ, -, β', hβ', hb⟩ := hcl y hy
  have hp' := (hD.stage x hxO).2.2 hp
  obtain ⟨v, hv, hq⟩ := hb _ hp' ((he _ (mem_aleph1_trans hy hxO) p hp').mpr hpy)
  exact ⟨v, mem_aleph1In_trans hxO hv (mem_aleph1In_trans hxO hβ' hβ), hq⟩

end CountableFiltration

open CccPrecaliber

/-- On a club, a relation on countable ordinals has earlier witnesses for all earlier
arguments in its domain. -/
theorem exists_club_select {N : Set ZFSet.{u}} [TransitiveModel N] {A : ZFSet.{u}}
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hA : A ∈ N) (hR : Definable2 N R)
    (h : ∀ w ∈ A, ∃ t ∈ aleph1In N, R w t) :
    ∃ C ∈ N, IsClubIn N C ∧ ∀ x ∈ C, ∀ w ∈ x, w ∈ A → ∃ t ∈ x, R w t := by
  obtain ⟨C, hC, hCc, hc⟩ := exists_club_closed (M := N) (R := fun w t ↦ w ∈ A → R w t)
    (by tvdef [hR]) fun w _ ↦ by
      by_cases hw : w ∈ A
      · obtain ⟨t, ht, h⟩ := h w hw
        exact ⟨t, ht, fun _ ↦ h⟩
      exact ⟨∅, zero_mem_aleph1, fun hw' ↦ (hw hw').elim⟩
  refine ⟨C, hC, hCc, fun x hx w hw hwA ↦ ?_⟩
  obtain ⟨z, hz, -, t, ht, h⟩ := (hc x hx).2 w hw
  exact ⟨t, mem_aleph1In_trans (hCc.1 hx) ht hz, h hwA⟩

end TopologyByExample.Forcing

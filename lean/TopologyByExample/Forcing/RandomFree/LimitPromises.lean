/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomFree.Thinning
public import TopologyByExample.Forcing.RandomFree.Approximations

/-!
# Limit promises for a thinned family

Take a limit separately for each promise number. The limit promise
exempts the common root and requires the remaining points to use late
slots. Adding these promises to the root gives a condition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomFree

open TransitiveModel FarRelationRows Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V]

local notation "W" => aleph1In V

variable {T θ q K a m n e U i : ZFSet.{u}} {𝒰 : Ultrafilter ZFSet.{u}}

/-- The limiting relation for one promise number. Each assignment for it
eventually works for the corresponding relation at the individual indices. -/
theorem Uniform.limit (h : Uniform V T q K a m n e) (ht : T ∈ V) (hq : q ∈ V)
    (hf : ZFSet.IsFunc W (conditions V T θ) q) (hu : IsUniformUltrafilterIn V U)
    (he : ∀ X ∈ U, ∀ᶠ ξ in 𝒰, ξ ∈ X) (hk : K ∈ U) (hi : i ∈ n) :
    ∃ d, Approximated V T d ∧ ∀ s ∈ finSubsetsIn V W, Fits s d a m ZFSet.omega →
      ∀ᶠ ξ in 𝒰, ∀ z ∈ snd (apply q ξ), ZFSet.pair i z ∈ apply e ξ →
        Fits s (fst z) a m ZFSet.omega := by
  let P (ξ x : ZFSet.{u}) := ∃ z ∈ snd (apply q ξ), ZFSet.pair i z ∈ apply e ξ ∧ x ∈ fst z
  have hiv : i ∈ V := trans (trans omega_mem h.length) hi
  have hp : Definable2 V P := by
    refine DefinablePred.bex' (P := fun z ρ ↦ ZFSet.pair i z ∈ apply e (ρ 0) ∧ ρ 1 ∈ fst z)
      (defTerm_snd (.apply (.const hq) (.var 0))) ?_
    exact DefinablePred.and (.mem' (.pair (.const hiv) (.var 0))
      (.apply (.const h.mem) (.var 1))) (.mem' (.var 2) (defTerm_fst (.var 0)))
  obtain ⟨d, hd, hlim⟩ := exists_limit (T := T) hu he hk hp fun ξ hξ ↦ by
    by_cases hx : ∃ z ∈ snd (apply q ξ), ZFSet.pair i z ∈ apply e ξ
    · obtain ⟨z, hz, hzi⟩ := hx
      have hc := (decode (apply_mem_codomain hf (hu.subset K hk hξ))).1
      refine ⟨_, (hc.read ht hz).1, ?_⟩
      rintro x _ ⟨w, hw, hwi, hx⟩
      rwa [(h.numbers ξ hξ).2 i hi z hz w hw hzi hwi]
    · refine ⟨_, approximated_empty, ?_⟩
      rintro x _ ⟨z, hz, hzi, -⟩
      exact (hx ⟨z, hz, hzi⟩).elim
  refine ⟨d, hd, fun s hs hfit ↦ ?_⟩
  exact (hfit.eventually hs hlim).mono fun ξ hx z hz hi ↦
    hx _ fun _ h ↦ ⟨z, hz, hi, h⟩

/-- Impose finitely many limit promises on the common root. -/
theorem Uniform.mark (h : Uniform V T q K a m n e) (ht : T ∈ V)
    (hf : ZFSet.IsFunc W (conditions V T θ) q) (hs : K ⊆ W) (hc : IsCofinalAleph1In V K)
    (f : ZFSet.{u} → ZFSet.{u}) (hh : ∀ i ∈ n, Approximated V T (f i)) :
    ∃ F, Condition V T θ a F ∧ ∀ i ∈ n, ZFSet.pair (f i) (ZFSet.pair a m) ∈ F := by
  obtain ⟨ξ, hξ, -⟩ := hc _ omega_mem_aleph1In
  have b := (decode (apply_mem_codomain hf (hs hξ))).1
  have hr := h.root ξ hξ
  have ha := mem_finSubsetsIn_of_subset aleph1In_mem b.points hr
  have hp := promises_mem ht
  obtain ⟨G, hg, he⟩ := exists_mem_finSubsetsIn hp
    ((finite_of_mem_omega h.length).image fun i ↦ ZFSet.pair (f i) (ZFSet.pair a m))
    fun _ ⟨i, hi, he⟩ ↦ he ▸ mem_promises.mpr ⟨hh i hi, ha, h.slots⟩
  refine ⟨snd (apply q ξ) ∪ G, ⟨ha, fun _ hx ↦ b.above _ (hr hx),
    union_mem_finSubsetsIn hp b.tasks hg,
    fun _ hx ↦ ZFSet.mem_union.mpr (.inl (b.columns _ (hr hx))), ?_⟩, fun i hi ↦
      ZFSet.mem_union.mpr (.inr ((he _).mpr ⟨i, hi, rfl⟩))⟩
  intro d t k hz
  rcases ZFSet.mem_union.mp hz with hz | hz
  · exact (b.fits d t k hz).mono hr
  obtain ⟨i, -, eq⟩ := (he _).mp hz
  obtain ⟨et, -⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp eq).2
  exact ⟨fun _ ↦ 0, fun _ hx hn ↦ (hn (et ▸ hx)).elim⟩

end TopologyByExample.Forcing.RandomFree

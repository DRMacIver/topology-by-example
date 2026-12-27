/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOne
public import TopologyByExample.Forcing.Definability.Pure
public import TopologyByExample.Forcing.Preservation.CCC
import TopologyByExample.Forcing.Combinatorics.Club
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Preorders on `ω₁` with bounded antichains

* `BoundedPreorder`: a relation on `ω₁` is a preorder with the largest element `∅` and its
  antichains are bounded.
* `pureFormula_boundedPreorder`: this is given by a formula.
* `boundedPreorder_prod`: the full relation is an example.
* `boundedPreorder_pullback`: the preorder induced by a map onto a poset with the countable chain
  condition is an example.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

/-- A relation on `ω₁` is a preorder with largest element `∅` and its antichains in `N` are
bounded. -/
structure BoundedPreorder (N : Set ZFSet.{u}) (W R : ZFSet.{u}) : Prop where
  refl : ∀ ξ ∈ W, ZFSet.pair ξ ξ ∈ R
  top : ∀ ξ ∈ W, ZFSet.pair ξ ∅ ∈ R
  trans : ∀ ξ ∈ W, ∀ η ∈ W, ∀ ζ ∈ W, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R
  bounded : ∀ A ∈ N, (∀ p ∈ A, p ∈ W ∧ ∀ q ∈ A, p ≠ q →
    ¬ ∃ ρ ∈ W, ZFSet.pair ρ p ∈ R ∧ ZFSet.pair ρ q ∈ R) → ∃ α ∈ W, ∀ ξ ∈ A, α ∉ ξ

/-- Being a preorder with bounded antichains is given by a formula. -/
theorem pureFormula_preorder : PureFormula (fun (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) ↦
    (∀ ξ ∈ ρ 3, ZFSet.pair ξ ξ ∈ ρ 0) ∧ (∀ ξ ∈ ρ 3, ZFSet.pair ξ (ρ 9) ∈ ρ 0) ∧
    (∀ ξ ∈ ρ 3, ∀ η ∈ ρ 3, ∀ ζ ∈ ρ 3, ZFSet.pair ξ η ∈ ρ 0 → ZFSet.pair η ζ ∈ ρ 0 →
      ZFSet.pair ξ ζ ∈ ρ 0) ∧
    ∀ A ∈ T, (∀ p ∈ A, p ∈ ρ 3 ∧ ∀ q ∈ A, p ≠ q →
      ¬ ∃ r ∈ ρ 3, ZFSet.pair r p ∈ ρ 0 ∧ ZFSet.pair r q ∈ ρ 0) → ∃ α ∈ ρ 3, ∀ ξ ∈ A, α ∉ ξ) :=
  (PureDelta0.ball 3 (PureDelta0.pair_mem 0 0 1)).toPureFormula.and
    ((PureDelta0.ball 3 (PureDelta0.pair_mem 0 10 1)).toPureFormula.and
      ((PureDelta0.ball 3 (PureDelta0.ball 4 (PureDelta0.ball 5 ((PureDelta0.pair_mem 2 1 3).imp
        ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.pair_mem 2 0 3)))))).toPureFormula.and
      (PureFormula.all ((PureDelta0.ball 0 ((PureDelta0.mem 0 5).and (PureDelta0.ball 1
        ((PureDelta0.eq 1 0).not.imp (PureDelta0.bex 6 ((PureDelta0.pair_mem 0 2 4).and
          (PureDelta0.pair_mem 0 1 4))).not)))).imp
            (PureDelta0.bex 4 (PureDelta0.ball 1 (PureDelta0.mem 1 0).not))).toPureFormula)))

/-- Preorders with bounded antichains are given by a formula. -/
theorem pureFormula_boundedPreorder (r w e : ℕ) : PureFormula.{u} fun N ρ ↦
    ρ e = ∅ → BoundedPreorder N (ρ w) (ρ r) :=
  ((PureDelta0.isEmpty e).toPureFormula.imp (pureFormula_preorder.reindex
    (fun | 0 => r | 3 => w | _ => e))).of_iff fun N _ ρ _ ↦ forall_congr' fun he ↦ by
      have (ξ : ZFSet.{u}) : ZFSet.pair ξ ∅ ∈ ρ r ↔ ZFSet.pair ξ (ρ e) ∈ ρ r := by rw [he]
      exact ⟨fun h ↦ ⟨h.1, fun ξ hξ ↦ (this ξ).mpr (h.2.1 ξ hξ), h.2.2.1, h.2.2.2⟩,
        fun h ↦ ⟨h.refl, fun ξ hξ ↦ (this ξ).mp (h.top ξ hξ), h.trans, h.bounded⟩⟩

/-- The full relation is a preorder with bounded antichains. -/
theorem boundedPreorder_prod {N : Set ZFSet.{u}} {W : ZFSet.{u}} (h0 : ∅ ∈ W) :
    BoundedPreorder N W (ZFSet.prod W W) where
  refl _ h := ZFSet.pair_mem_prod.mpr ⟨h, h⟩
  top _ h := ZFSet.pair_mem_prod.mpr ⟨h, h0⟩
  trans _ h _ _ _ h' _ _ := ZFSet.pair_mem_prod.mpr ⟨h, h'⟩
  bounded A _ hA := by
    by_cases h : ∃ p, p ∈ A
    · obtain ⟨p, hp⟩ := h
      refine ⟨p, (hA p hp).1, fun ξ hξ hpξ ↦ ?_⟩
      have hW := (hA p hp).1
      have hξW := (hA ξ hξ).1
      by_cases he : p = ξ
      · exact ZFSet.mem_irrefl _ (he ▸ hpξ)
      · exact (hA p hp).2 ξ hξ he ⟨p, hW, ZFSet.pair_mem_prod.mpr ⟨hW, hW⟩,
          ZFSet.pair_mem_prod.mpr ⟨hW, hξW⟩⟩
    · exact ⟨∅, h0, fun ξ hξ ↦ (h ⟨ξ, hξ⟩).elim⟩

/-- The preorder on `ω₁` induced by a map onto a poset with the countable chain condition has
bounded antichains. -/
theorem boundedPreorder_pullback {N : Set ZFSet.{u}} [TransitiveModel N] (Q : ForcingPoset N)
    (hQ : HasCCC N Q) {π : ZFSet.{u}} (hπ : π ∈ N) (hπf : ZFSet.IsFunc (aleph1In N) Q.P π)
    (hπ0 : apply π ∅ = Q.one) (hπs : ∀ p ∈ Q.P, ∃ ξ ∈ aleph1In N, apply π ξ = p) :
    BoundedPreorder N (aleph1In N) (ZFSet.pairSep (fun ξ η ↦ Q.Le (apply π ξ) (apply π η))
      (aleph1In N) (aleph1In N)) := by
  have hw : aleph1In N ∈ N := aleph1In_mem
  have h0 : ∅ ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  have hπP {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In N) : apply π ξ ∈ Q.P := apply_mem_codomain hπf hξ
  have hl {ξ η : ZFSet.{u}} (hξ : ξ ∈ aleph1In N) (hη : η ∈ aleph1In N) : ZFSet.pair ξ η ∈
      ZFSet.pairSep (fun ξ η ↦ Q.Le (apply π ξ) (apply π η)) (aleph1In N) (aleph1In N) ↔
        Q.Le (apply π ξ) (apply π η) := by
    rw [ZFSet.mem_pairSep]
    exact ⟨fun ⟨a, _, b, _, he, h⟩ ↦ by obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; exact h,
      fun h ↦ ⟨ξ, hξ, η, hη, rfl, h⟩⟩
  refine ⟨fun ξ hξ ↦ (hl hξ hξ).mpr (Q.le_refl _ (hπP hξ)),
    fun ξ hξ ↦ (hl hξ h0).mpr (hπ0 ▸ Q.le_one _ (hπP hξ)),
    fun ξ hξ η hη ζ hζ h1 h2 ↦ (hl hξ hζ).mpr (Q.le_trans ((hl hξ hη).mp h1) ((hl hη hζ).mp h2)),
    fun A hA hanti ↦ ?_⟩
  have hinj {ξ η : ZFSet.{u}} (hξ : ξ ∈ A) (hη : η ∈ A)
      (h : Q.Compat (apply π ξ) (apply π η)) : ξ = η := by
    by_contra hne
    obtain ⟨r, hr, h1, h2⟩ := h
    obtain ⟨ρ, hρ, rfl⟩ := hπs r hr
    exact (hanti ξ hξ).2 η hη hne ⟨ρ, hρ, (hl hρ (hanti ξ hξ).1).mpr h1,
      (hl hρ (hanti η hη).1).mpr h2⟩
  -- the image of an antichain is an antichain of the same size
  have hB : ZFSet.sep (fun p ↦ ∃ ξ ∈ A, p = apply π ξ) Q.P ∈ N :=
    sep_mem_of_definable (by zfdef) Q.P_mem
  have hBc := hQ _ hB ⟨ZFSet.sep_subset, fun p hp q hq hpq h ↦ by
    obtain ⟨-, ξ, hξ, rfl⟩ := ZFSet.mem_sep.mp hp
    obtain ⟨-, η, hη, rfl⟩ := ZFSet.mem_sep.mp hq
    exact hpq (by rw [hinj hξ hη h])⟩
  have hAc : IsCountableIn N A := by
    refine hasInjectionIn_trans hA hB omega_mem ⟨_, pairSep_mem (P := fun ξ p ↦ p = apply π ξ)
      (by zfdef) hA hB, ⟨fun z hz ↦ ?_, fun ξ hξ ↦ ⟨apply π ξ, ZFSet.mem_pairSep.mpr ⟨ξ, hξ, _,
        ZFSet.mem_sep.mpr ⟨hπP (hanti ξ hξ).1, ξ, hξ, rfl⟩, rfl, rfl⟩, fun y hy ↦ ?_⟩⟩,
          fun ξ hξ η hη p _ h1 h2 ↦ ?_⟩ hBc
    · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
    · obtain ⟨a, -, b, -, he, rfl⟩ := ZFSet.mem_pairSep.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rfl
    · obtain ⟨a, -, b, -, he, rfl⟩ := ZFSet.mem_pairSep.mp h1
      obtain ⟨a', -, b', -, he', h⟩ := ZFSet.mem_pairSep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      have hP := hπP (hanti ξ hξ).1
      exact hinj hξ hη ⟨_, hP, Q.le_refl _ hP, h ▸ Q.le_refl _ hP⟩
  obtain ⟨β, hβ, hb⟩ := exists_bound_of_isCountableIn_aleph1 hA (fun ξ hξ ↦ (hanti ξ hξ).1) hAc
  exact ⟨β, hβ, fun ξ hξ hβξ ↦ ZFSet.mem_irrefl β
    ((isOrdinal_aleph1In.mem hβ).isTransitive _ (hb ξ hξ) hβξ)⟩

end TopologyByExample.Forcing

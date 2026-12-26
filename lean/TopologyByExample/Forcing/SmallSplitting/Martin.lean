/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PowerCollapse.Sequences
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Layer027
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.Examples.LargeMAModel

/-!
# Martin's axiom at `ℵ₁` in extensions with no new `ω₁`-sequences

Let `M ⊆ N` be transitive models such that `N` has no new functions from `ω₁` into members of `M`.
If Martin's axiom at `ℵ₁` holds in `M` then it holds in `N`: a ccc poset of size at most `ℵ₁` in `N`
together with `ℵ₁` dense sets is described by two relations on `ω₁`, and these belong to `M`.

The description of a poset by relations on `ω₁` and the way back follow the proof of
`lmaIter_satisfies_MA_aleph1`, which was written by Gemini (Google's AI model).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

section Preorder

variable {M : Set ZFSet.{u}} [TransitiveModel M] {le E : ZFSet.{u}}

/-- The preorder `le` on `ω₁` with largest element `∅`, as a forcing poset. -/
private noncomputable def preorderPoset (hle : le ∈ M)
    (hsub : le ⊆ ZFSet.prod (aleph1In M) (aleph1In M))
    (hr : ∀ ξ ∈ aleph1In M, ZFSet.pair ξ ξ ∈ le) (ht : ∀ ξ ∈ aleph1In M, ZFSet.pair ξ ∅ ∈ le)
    (hT : ∀ ξ η ζ, ZFSet.pair ξ η ∈ le → ZFSet.pair η ζ ∈ le → ZFSet.pair ξ ζ ∈ le) :
    ForcingPoset M where
  P := aleph1In M
  le := le
  one := ∅
  P_mem := aleph1In_mem
  le_mem := hle
  one_mem := empty_mem M
  one_mem_P := omega_subset_aleph1In (zfNat_mem_omega 0)
  le_subset := hsub
  le_refl := hr
  le_trans := hT
  le_one := ht

/-- The sections of a relation on `ω₁` form a family of size at most `ℵ₁`. -/
private theorem exists_sections (hE : E ∈ M) : ∃ 𝒟 ∈ M, HasInjectionIn M 𝒟 (aleph1In M) ∧
    (∀ X ∈ 𝒟, ∃ γ ∈ aleph1In M, ∀ ξ, ξ ∈ X ↔ ξ ∈ aleph1In M ∧ ZFSet.pair γ ξ ∈ E) ∧
    ∀ γ ∈ aleph1In M, ∃ X ∈ 𝒟, ∀ ξ, ξ ∈ X ↔ ξ ∈ aleph1In M ∧ ZFSet.pair γ ξ ∈ E := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hP := powersetIn_mem h1
  let R (X γ : ZFSet.{u}) := ∀ ξ ∈ aleph1In M, ξ ∈ X ↔ ZFSet.pair γ ξ ∈ E
  have hR : Definable2 M R := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
        ∀ ξ ∈ ρ 2, ξ ∈ ρ 0 ↔ ZFSet.pair (ρ 1) ξ ∈ ρ 3) :=
      PureDelta0.ball 2 ((PureDelta0.mem 0 1).iff (PureDelta0.pair_mem 2 0 4))
    exact (h.toDefinable2 (M := M) [aleph1In M, E] (by simp [h1, hE])).of_iff fun _ _ ↦ Iff.rfl
  let 𝒟 := ZFSet.sep (fun X ↦ ∃ γ ∈ aleph1In M, R X γ) (powersetIn M (aleph1In M))
  have h𝒟 : 𝒟 ∈ M := sep_mem_of_definable ((DefinablePred.bex_const trans h1
    (hR.reindex (fun | 0 => 1 | _ => 0))).of_iff fun _ _ ↦ Iff.rfl) hP
  have hiff {X γ : ZFSet.{u}} (hX : X ⊆ aleph1In M) (h : R X γ) (ξ : ZFSet.{u}) :
      ξ ∈ X ↔ ξ ∈ aleph1In M ∧ ZFSet.pair γ ξ ∈ E :=
    ⟨fun hξ ↦ ⟨hX hξ, (h ξ (hX hξ)).mp hξ⟩, fun ⟨h1, h2⟩ ↦ (h ξ h1).mpr h2⟩
  have hsub {X : ZFSet.{u}} (hX : X ∈ 𝒟) : X ⊆ aleph1In M :=
    ((mem_powersetIn h1).mp (ZFSet.mem_sep.mp hX).1).2
  refine ⟨𝒟, h𝒟, ?_, fun X hX ↦ ?_, fun γ hγ ↦ ?_⟩
  · obtain ⟨F, hF, hFf, h⟩ :=
      exists_selector_of_definable h𝒟 h1 hR fun X hX ↦ (ZFSet.mem_sep.mp hX).2
    refine ⟨F, hF, hFf, fun X hX Y hY γ _ hXγ hYγ ↦ ZFSet.ext fun ξ ↦ ?_⟩
    have h' := h X hX
    have h'' := h Y hY
    rw [apply_eq_of_mem (isFunction_of_isFunc hFf) hXγ] at h'
    rw [apply_eq_of_mem (isFunction_of_isFunc hFf) hYγ] at h''
    exact (hiff (hsub hX) h' ξ).trans (hiff (hsub hY) h'' ξ).symm
  · obtain ⟨γ, hγ, h⟩ := (ZFSet.mem_sep.mp hX).2
    exact ⟨γ, hγ, hiff (hsub hX) h⟩
  · have hX : ZFSet.sep (fun ξ ↦ ZFSet.pair γ ξ ∈ E) (aleph1In M) ∈ M :=
      sep_mem_of_definable (((PureDelta0.pair_mem 1 0 2).toDefinable1 (M := M) [γ, E]
        (by simp [hE, trans h1 hγ])).of_iff fun _ _ ↦ Iff.rfl) h1
    exact ⟨_, ZFSet.mem_sep.mpr ⟨(mem_powersetIn h1).mpr ⟨hX, ZFSet.sep_subset⟩, γ, hγ,
      fun ξ hξ ↦ by rw [ZFSet.mem_sep, and_iff_right hξ]⟩, fun ξ ↦ ZFSet.mem_sep⟩

end Preorder

/-- A filter on `ω₁` meeting the sections of `E` gives a filter on a poset described by `le`, `π`
and `E`. -/
private theorem push_filter {N : Set ZFSet.{u}} [TransitiveModel N] (P : ForcingPoset N)
    {w le π H : ZFSet.{u}} (hπ : π ∈ N) (hπf : ZFSet.IsFunc w P.P π) (hπ0 : apply π ∅ = P.one)
    (hiff : ∀ ξ ∈ w, ∀ η ∈ w, ZFSet.pair ξ η ∈ le ↔ P.Le (apply π ξ) (apply π η))
    (hH : H ∈ N) (hHw : H ⊆ w) (h0 : ∅ ∈ H)
    (hdir : ∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, ZFSet.pair r p ∈ le ∧ ZFSet.pair r q ∈ le) :
    ∃ K ∈ N, K ⊆ P.P ∧ P.one ∈ K ∧ (∀ p ∈ K, ∀ q ∈ P.P, P.Le p q → q ∈ K) ∧
      (∀ p ∈ K, ∀ q ∈ K, ∃ r ∈ K, P.Le r p ∧ P.Le r q) ∧ ∀ ξ ∈ H, apply π ξ ∈ K := by
  have hm {ξ : ZFSet.{u}} (hξ : ξ ∈ H) : apply π ξ ∈ P.P := apply_mem_codomain hπf (hHw hξ)
  have hp {ξ : ZFSet.{u}} (hξ : ξ ∈ H) : ZFSet.pair ξ (apply π ξ) ∈ π :=
    pair_apply_mem (isFunction_of_isFunc hπf) ((dom_eq_of_isFunc hπf).symm ▸ hHw hξ)
  let K := ZFSet.sep (fun q ↦ ∃ ξ ∈ H, ∃ p ∈ P.P, ZFSet.pair ξ p ∈ π ∧ ZFSet.pair p q ∈ P.le) P.P
  have hK : K ∈ N := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
        ∃ ξ ∈ ρ 1, ∃ p ∈ ρ 2, ZFSet.pair ξ p ∈ ρ 3 ∧ ZFSet.pair p (ρ 0) ∈ ρ 4) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.pair_mem 1 0 5).and
        (PureDelta0.pair_mem 0 2 6)))
    exact sep_mem_of_definable ((h.toDefinable1 (M := N) [H, P.P, π, P.le]
      (by simp [hH, P.P_mem, hπ, P.le_mem])).of_iff fun _ _ ↦ Iff.rfl) P.P_mem
  have hK' {q : ZFSet.{u}} : q ∈ K ↔ q ∈ P.P ∧ ∃ ξ ∈ H, P.Le (apply π ξ) q := by
    rw [ZFSet.mem_sep]
    refine and_congr_right fun _ ↦ exists_congr fun ξ ↦ and_congr_right fun hξ ↦ ⟨?_, fun h ↦
      ⟨_, hm hξ, hp hξ, h⟩⟩
    rintro ⟨p, -, hξp, h⟩
    rwa [apply_eq_of_mem (isFunction_of_isFunc hπf) hξp]
  refine ⟨K, hK, ZFSet.sep_subset, hK'.mpr ⟨P.one_mem_P, ∅, h0, by
      rw [hπ0]; exact P.le_refl _ P.one_mem_P⟩,
    fun p hp q hq hpq ↦ ?_, fun p hp q hq ↦ ?_, fun ξ hξ ↦
      hK'.mpr ⟨hm hξ, ξ, hξ, P.le_refl _ (hm hξ)⟩⟩
  · obtain ⟨-, ξ, hξ, h⟩ := hK'.mp hp
    exact hK'.mpr ⟨hq, ξ, hξ, P.le_trans h hpq⟩
  · obtain ⟨-, ξ, hξ, hξp⟩ := hK'.mp hp
    obtain ⟨-, η, hη, hηq⟩ := hK'.mp hq
    obtain ⟨ζ, hζ, h1, h2⟩ := hdir ξ hξ η hη
    exact ⟨apply π ζ, hK'.mpr ⟨hm hζ, ζ, hζ, P.le_refl _ (hm hζ)⟩,
      P.le_trans ((hiff ζ (hHw hζ) ξ (hHw hξ)).mp h1) hξp,
      P.le_trans ((hiff ζ (hHw hζ) η (hHw hη)).mp h2) hηq⟩

/-- **Martin's axiom at `ℵ₁` passes to extensions with no new `ω₁`-sequences.** -/
theorem NoNewAleph1Sequences.martinAxiomAleph1In {M N : Set ZFSet.{u}} [TransitiveModel M]
    [TransitiveModel N] (h : NoNewAleph1Sequences M N) (hMA : MartinAxiomAleph1In M) :
    MartinAxiomAleph1In N := by
  intro P hccc hP 𝒟 h𝒟 h𝒟1 hd
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have h11 := prod_mem h1 h1
  have hs : HasInjectionIn N (ZFSet.prod (aleph1In M) (aleph1In M)) (aleph1In N) :=
    h.aleph1In_eq.symm ▸ h.up (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In
      omega_subset_aleph1In)
  have hmem {X : ZFSet.{u}} (hX : X ∈ N) (hs' : X ⊆ ZFSet.prod (aleph1In M) (aleph1In M)) :
      X ∈ M := by
    have hX' := (mem_powersetIn (h.subset h11)).mpr ⟨hX, hs'⟩
    rw [h.powersetIn_eq h11 hs] at hX'
    exact ((mem_powersetIn h11).mp hX').1
  obtain ⟨le, π, E, hle, hsub, hr, ht, hT, hc, hπ, hπf, hπ0, hiff, hE, hEs, hEd, hcov⟩ :=
    lmaIter_transfer_poset P hccc hP (insert_mem P.P_mem h𝒟) (ZFSet.mem_insert _ _)
      (smallIn_insert P.P_mem h𝒟 h𝒟1) fun D hD ↦ by
        rcases ZFSet.mem_insert_iff.mp hD with rfl | hD
        · exact fun p hp ↦ ⟨p, hp, P.le_refl p hp⟩
        · exact hd D hD
  rw [h.aleph1In_eq] at hsub hr ht hc hπf hiff hEs hEd hcov
  let Q := preorderPoset (hmem hle hsub) hsub hr ht hT
  have hQ : HasCCC M Q := fun A hA hAa ↦ (h.countable_mem (h.subset hA) hA (fun _ hx ↦ hx)
    (hc A (h.subset hA) hAa.1 fun ξ hξ η hη hne ζ hζ hh ↦ hAa.2 ξ hξ η hη hne ⟨ζ, hζ, hh⟩)).2
  obtain ⟨𝒮, h𝒮, h𝒮1, h𝒮E, h𝒮s⟩ := exists_sections (hmem hE hEs)
  obtain ⟨H, hH, hHw, h0, -, hdir, hmeet⟩ := hMA Q hQ (hasInjectionIn_refl h1) 𝒮 h𝒮 h𝒮1
    fun X hX ξ hξ ↦ by
      obtain ⟨γ, hγ, hX'⟩ := h𝒮E X hX
      obtain ⟨η, hη, hγη, hηξ⟩ := hEd γ hγ ξ hξ
      exact ⟨η, (hX' η).mpr ⟨hη, hγη⟩, hηξ⟩
  obtain ⟨K, hK, hKP, hK1, hKu, hKd, hKπ⟩ :=
    push_filter P hπ hπf hπ0 hiff (h.subset hH) hHw h0 hdir
  refine ⟨K, hK, hKP, hK1, hKu, hKd, fun D hD ↦ ?_⟩
  obtain ⟨γ, hγ, hγD⟩ := hcov D (ZFSet.mem_insert_of_mem _ hD)
  obtain ⟨X, hX, hX'⟩ := h𝒮s γ hγ
  obtain ⟨ξ, hξ, hξX⟩ := hmeet X hX
  exact ⟨apply π ξ, hKπ ξ hξ, hγD ξ (hHw hξ) ((hX' ξ).mp hξX).2⟩

end TopologyByExample.Forcing

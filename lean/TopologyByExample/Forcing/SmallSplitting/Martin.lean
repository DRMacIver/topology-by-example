/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PowerCollapse.Sequences
import TopologyByExample.Forcing.AddOmegaTwo.Poset
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Iteration.FiniteSupport.BoundedPreorder
import TopologyByExample.Forcing.Iteration.FiniteSupport.Transfer

/-!
# Martin's axiom at `ℵ₁` in extensions with no new `ω₁`-sequences

Let `M ⊆ N` be transitive models such that `N` has no new functions from `ω₁` into members of `M`.
If Martin's axiom at `ℵ₁` holds in `M` then it holds in `N`: a ccc poset of size at most `ℵ₁` in `N`
together with `ℵ₁` dense sets is described by two relations on `ω₁`, and these belong to `M`.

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

/-- **Martin's axiom at `ℵ₁` passes to extensions with no new `ω₁`-sequences.** -/
theorem NoNewAleph1Sequences.martinAxiomAleph1In {M N : Set ZFSet.{u}} [TransitiveModel M]
    [TransitiveModel N] (h : NoNewAleph1Sequences M N) (hMA : MartinAxiomAleph1In M) :
    MartinAxiomAleph1In N := by
  intro P hccc hP 𝒟 h𝒟 h𝒟1 hd
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have h1N := h.subset h1
  have h11 := prod_mem h1 h1
  have h0 : ∅ ∈ aleph1In M := omega_subset_aleph1In ZFSet.omega_zero
  have he := h.aleph1In_eq
  have hs : HasInjectionIn N (ZFSet.prod (aleph1In M) (aleph1In M)) (aleph1In N) :=
    he.symm ▸ h.up (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In omega_subset_aleph1In)
  have hmem {X : ZFSet.{u}} (hX : X ∈ N) (hs' : X ⊆ ZFSet.prod (aleph1In M) (aleph1In M)) :
      X ∈ M := by
    have hX' := (mem_powersetIn (h.subset h11)).mpr ⟨hX, hs'⟩
    rw [h.powersetIn_eq h11 hs] at hX'
    exact ((mem_powersetIn h11).mp hX').1
  rw [he] at hP h𝒟1
  obtain ⟨π, hπ, hπf, hπ0, hπs⟩ := exists_surjection_map_empty P h1N h0 hP
  have hl := boundedPreorder_pullback P hccc hπ (he.symm ▸ hπf) hπ0 (he.symm ▸ hπs)
  obtain ⟨E, hE, hEs, hEd, hcov⟩ := exists_dense_relation P h1N hπ hπf hπs h𝒟 h𝒟1 hd
  rw [he] at hl
  have hls : ZFSet.pairSep (fun ξ η ↦ P.Le (apply π ξ) (apply π η)) (aleph1In M) (aleph1In M) ⊆
      ZFSet.prod (aleph1In M) (aleph1In M) := fun z hz ↦ by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  have hin {ξ η : ZFSet.{u}} (h : ZFSet.pair ξ η ∈ ZFSet.pairSep (fun ξ η ↦
      P.Le (apply π ξ) (apply π η)) (aleph1In M) (aleph1In M)) := ZFSet.pair_mem_prod.mp (hls h)
  let Q := preorderPoset (hmem (pullback_le_mem P h1N hπ) hls) hls hl.refl hl.top
    fun ξ η ζ h1 h2 ↦ hl.trans ξ (hin h1).1 η (hin h1).2 ζ (hin h2).2 h1 h2
  have hQ : HasCCC M Q := fun A hA hAa ↦ by
    obtain ⟨α, hα, hαA⟩ := hl.bounded A (h.subset hA) fun p hp ↦ ⟨hAa.1 hp,
      fun q hq hne ⟨r, hr, h⟩ ↦ hAa.2 p hp q hq hne ⟨r, hr, h⟩⟩
    have hα' : insert α α ∈ aleph1In M := isLimitOrdinal_aleph1In.2.2 α hα
    refine isCountableIn_of_subset hA (trans h1 hα') (fun ξ hξ ↦ ?_)
      (isCountableIn_of_mem_aleph1In hα')
    rcases (isOrdinal_aleph1In.mem (hAa.1 hξ)).mem_trichotomous (isOrdinal_aleph1In.mem hα) with
      h | rfl | h
    · exact ZFSet.mem_insert_of_mem _ h
    · exact ZFSet.mem_insert _ _
    · exact (hαA ξ hξ h).elim
  obtain ⟨𝒮, h𝒮, h𝒮1, h𝒮E, h𝒮s⟩ := exists_sections (hmem hE hEs)
  obtain ⟨H, hH, hHw, h0, -, hdir, hmeet⟩ := hMA Q hQ (hasInjectionIn_refl h1) 𝒮 h𝒮 h𝒮1
    fun X hX ξ hξ ↦ by
      obtain ⟨γ, hγ, hX'⟩ := h𝒮E X hX
      obtain ⟨η, hη, hγη, hηξ⟩ := hEd γ hγ ξ hξ
      exact ⟨η, (hX' η).mpr ⟨hη, hγη⟩, ZFSet.mem_pairSep.mpr ⟨η, hη, ξ, hξ, rfl, hηξ⟩⟩
  obtain ⟨K, hK, hKP, hK1, hKu, hKd, hKπ⟩ := exists_filter_of_pullback P hπ hπf
    (fun ξ _ η _ h ↦ (ZFSet.mem_pairSep.mp h).elim fun a h ↦ by
      obtain ⟨_, b, _, he, h⟩ := h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h) (h.subset hH) hHw ⟨_, h0⟩ hdir
  refine ⟨K, hK, hKP, hK1, hKu, hKd, fun D hD ↦ ?_⟩
  obtain ⟨γ, hγ, hγD⟩ := hcov D hD
  obtain ⟨X, hX, hX'⟩ := h𝒮s γ hγ
  obtain ⟨ξ, hξ, hξX⟩ := hmeet X hX
  exact ⟨apply π ξ, hKπ ξ hξ, hγD ξ ((hX' ξ).mp hξX).2⟩

end TopologyByExample.Forcing

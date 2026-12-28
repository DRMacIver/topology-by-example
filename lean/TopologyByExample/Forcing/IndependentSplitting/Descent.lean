/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.IndependentSplitting.StageBook
import TopologyByExample.Forcing.SouslinExtension.Basic

/-!
# Reflection along a finite support iteration

At a limit stage of size at most `ℵ₁`, a stationary family of conditions in the generic filter
has a stationary subfamily whose supports begin late over some earlier stage. The conditions can
be specified by any relation definable in the last model.

A property of a stage descends to any earlier stage if it descends one step at successors and
arbitrarily far up the iteration below limits.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing TransitiveModel Book CccPrecaliber

variable {M : CTM.{u}} {U : BookFrame M} {B : Book M U} {G : Set ZFSet.{u}} {α β ζ A : ZFSet.{u}}

/-- Extract a stationary family of witnesses with late supports in the quotient.
The ground stage `ξ` of the quotient may be required to exceed any given `ζ < α`. -/
theorem exists_late_quot [Book.Ccc B] (hG : IsGeneric (B.poset B.index_top) G)
    (hα : α ∈ aleph2In M.carrier) (hl : IsLim α) (hζ : ζ ∈ α)
    (hA : A ∈ St hG B.index_top) (hAs : IsStationaryIn (St hG B.index_top) A)
    {Φ : ZFSet.{u} → ZFSet.{u} → Prop} (hΦ : Definable2 (St hG B.index_top) Φ)
    (h : ∀ u ∈ A, ∃ p ∈ B.res G α, Φ p u) :
    ∃ ξ, ∃ hξ : ξ ∈ α, ζ ∈ ξ ∧ ∃ σ,
      let hξ' := B.index_of_mem (B.index_lt hα) hξ
      HasSupports (St hG hξ') (quot G hξ' α) (U.frame.le B.f α) σ ∧
      ∃ A' ∈ St hG B.index_top, A' ⊆ A ∧ IsStationaryIn (St hG B.index_top) A' ∧
        ∀ u ∈ A', ∃ p ∈ quot G hξ' α, (∀ η ∈ u, ZFSet.pair p η ∉ σ) ∧ Φ p u := by
  have hα' := B.index_lt hα
  have ht := B.index_top
  have hN := ground_subset hG ht
  obtain ⟨i, hi, hif, hii⟩ := exists_stage_injection hα
  have hi' := hN hi
  have hαN := hN (B.index_mem hα')
  have hO := hN U.frame.W_mem
  have hg := st_mono hG ht hα' (B.index_subset hα') (gs_mem hG hα')
  have hiF := isFunction_of_isFunc hif
  let Ψ (K p u : ZFSet.{u}) : Prop := Φ p u ∧
    ∀ β ∈ α, ∀ η ∈ u, ZFSet.pair β η ∈ i → (∃ ξ ∈ U.frame.W, ZFSet.pair β ξ ∈ p) → η ∈ K
  have hΨ : Definable3 (St hG ht) Ψ := by
    unfold Ψ
    tvdef [hΦ]
  obtain ⟨K, hK, hs⟩ := hAs.press_finite hA (R := fun K u ↦ ∃ p ∈ gs (G := G) hα', Ψ K p u)
    (by tvdef [hΨ]) fun u hu ↦ by
    obtain ⟨p, hp, h₃⟩ := h u hu
    obtain ⟨K, hK, hKm⟩ := exists_mem_finSubsetsIn (M := St hG ht) aleph1In_mem
      (S := {η | η ∈ u ∧ ∃ β ∈ dom p, ZFSet.pair β η ∈ i})
      (((dom_finite hα' hp.2).image (apply i)).subset fun η ⟨_, β, hβ, h⟩ ↦
        ⟨β, hβ, apply_eq_of_mem hiF h⟩) fun η hη ↦ mem_aleph1_trans hη.1 (hAs.1 hu)
    exact ⟨K, hK, fun η hη ↦ ((hKm η).mp hη).1, p, (mem_gs hG hα').mpr hp, h₃,
      fun β _ η hη h3 ⟨ξ, _, h4⟩ ↦ (hKm η).mpr ⟨hη, β, mem_dom.mpr ⟨ξ, h4⟩, h3⟩⟩
  obtain ⟨ξ, hξ, hζξ, hb⟩ := exists_bound_lim hα' hl hζ
    (A := {β | β ∈ α ∧ ∃ η ∈ K, ZFSet.pair β η ∈ i}) (by
      refine Set.Finite.of_finite_image (f := apply i)
        ((finite_of_mem_finSubsetsIn aleph1In_mem hK).subset ?_) fun β ⟨hβ, _⟩ γ ⟨hγ, _⟩ he ↦ ?_
      · rintro _ ⟨β, ⟨-, η, hη, h⟩, rfl⟩
        exact (apply_eq_of_mem hiF h).symm ▸ hη
      · have h2 {β : ZFSet.{u}} (hβ : β ∈ α) := pair_apply_mem hiF
          ((dom_eq_of_isFunc hif).symm ▸ hβ)
        exact hii _ _ _ (h2 hβ) (he.symm ▸ h2 hγ)) fun β h ↦ h.1
  have hξ' := B.index_of_mem hα' hξ
  have hsub := B.subset_of_mem hα' hξ
  have hK' := trans (finSubsetsIn_mem (aleph1In_mem (M := St hG ht))) hK
  refine ⟨ξ, hξ, hζξ, _, hasSupports_quot hG hξ' hα' hsub hi hif, _,
    sep_mem_of_definable (P := fun u ↦ ∃ p ∈ gs (G := G) hα', Ψ K p u)
      (by tvdef [hΨ]) hA, ZFSet.sep_subset, hs, fun u hu ↦ ?_⟩
  obtain ⟨_, p, hp, hΦp, h3⟩ := ZFSet.mem_sep.mp hu
  obtain ⟨hpG, hpd⟩ := (mem_gs hG hα').mp hp
  refine ⟨p, (mem_quot hG hξ' hα' hsub).mpr ⟨hpd,
    (restrict_mem_res hα' hξ' hsub (res_gen hG hα') ⟨hpG, hpd⟩).1.1⟩, fun η hη hsup ↦ ?_, hΦp⟩
  obtain ⟨-, -, β, hβ, h4, h5⟩ := pair_mem_pairSep.mp hsup
  have hβα := dom_subset hα' hpd h5
  have h6 := dom_apply_label hα' hpd h5
  exact hβ (hb β ⟨hβα, η, h3 β hβα η hη h4 ⟨_, h6.1, h6.2⟩, h4⟩)

/-- A stage property descends if it descends at successors and reflects cofinally at limits. -/
theorem descend_stages (Q : ∀ α, B.Index α → Prop) (hζ : B.Index ζ)
    (hsucc : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, ζ ⊆ β →
      Q (insert β β) (B.index_succ hβ) → Q β (B.index_lt hβ))
    (hlim : ∀ α, ∀ hα : α ∈ aleph2In M.carrier, IsLim α → ζ ∈ α → Q α (B.index_lt hα) →
      ∃ ξ, ∃ hξ : ξ ∈ α, ζ ∈ ξ ∧ Q ξ (B.index_of_mem (B.index_lt hα) hξ))
    (hα : α ∈ aleph2In M.carrier) (hs : ζ ⊆ α) (h : Q α (B.index_lt hα)) : Q ζ hζ := by
  induction α using ZFSet.inductionOn with
  | _ α ih =>
  by_cases he : ζ = α
  · subst he
    exact h
  have hα' := B.index_lt hα
  have ho := B.index_ordinal hα'
  have hoζ := B.index_ordinal hζ
  have hζα : ζ ∈ α := by
    rcases hoζ.mem_trichotomous ho with h | h | h
    · exact h
    · exact (he h).elim
    · exact (ZFSet.mem_irrefl _ (hs h)).elim
  rcases isLim_or_succ ho with hl | ⟨β, hβ, rfl⟩
  · obtain ⟨ξ, hξ, hζξ, hξ'⟩ := hlim α hα hl hζα h
    exact ih ξ hξ (B.index_subset hα' hξ)
      ((B.index_ordinal (B.index_of_mem hα' hξ)).isTransitive _ hζξ) hξ'
  · have hβ' := B.index_of_mem hα' hβ
    have hβ2 := B.index_subset hα' hβ
    have hζβ : ζ ⊆ β := by
      rcases ZFSet.mem_insert_iff.mp hζα with h | h
      · exact h ▸ fun _ h ↦ h
      · exact (B.index_ordinal hβ').isTransitive _ h
    exact ih β hβ hβ2 hζβ (hsucc β hβ2 hζβ h)

end TopologyByExample.IndependentSplitting

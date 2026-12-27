/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.EfimovTree.Reflect
public import TopologyByExample.Forcing.IndependentSplitting.StageBook
import TopologyByExample.Forcing.SouslinExtension.Basic

/-!
# Reflection of families along the iteration

The reflection of families of `TopologyByExample.Forcing.EfimovTree.Reflect` is applied repeatedly.
A family which belongs to a stage `α` and obeys a relation from an earlier stage `ζ` is replaced by
a family from the stage `ζ`. At a limit stage the members of the family are given by conditions
whose supports begin late over some earlier stage, by the pressing-down lemma. At a successor stage
the reflection is a hypothesis, `StepAt`, which is proved for `σ`-centred iterands.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.EfimovTree

open TransitiveModel Book CccPrecaliber IndependentSplitting

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {α β ζ p x A E F f : ZFSet.{u}}

/-- The conclusion of the reflection of a family to the stage `ζ`. -/
def Reflects (hG : IsGeneric (B.poset B.index_top) G) (hζ : B.Index ζ) (E f A : ZFSet.{u}) : Prop :=
  ∃ F ∈ St hG hζ, F ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧ Obeys E F ∧
    ∃ A' ∈ St hG B.index_top, A' ⊆ A ∧ IsStationaryIn (St hG B.index_top) A' ∧ Follows F f A'

variable (hG : IsGeneric (B.poset B.index_top) G)

/-- Reflection from a limit stage to some earlier stage. -/
theorem exists_reflects_limit (hα : α ∈ aleph2In M.carrier) (hl : IsLim α) (hζ : ζ ∈ α)
    (hE : E ∈ St hG (B.index_of_mem (B.index_lt hα) hζ)) (hF : F ∈ St hG (B.index_lt hα))
    (hFs : F ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) (hFE : Obeys E F)
    (hf : f ∈ St hG B.index_top) (hA : A ∈ St hG B.index_top)
    (hAs : IsStationaryIn (St hG B.index_top) A) (hFA : Follows F f A) :
    ∃ ξ, ∃ hξ : ξ ∈ α, ζ ∈ ξ ∧ Reflects hG (B.index_of_mem (B.index_lt hα) hξ) E f A := by
  have hα' := B.index_lt hα
  have ht := B.index_top
  have hN := ground_subset hG ht
  obtain ⟨i, hi, hif, hii⟩ := exists_stage_injection hα
  have hi' := hN hi
  have hαN := hN (B.index_mem hα')
  have hO := hN (aleph1In_mem (M := M.carrier))
  have hg := st_mono hG ht hα' (B.index_subset hα') (gs_mem hG hα')
  have h1 := aleph1_st hG ht
  have hiF := isFunction_of_isFunc hif
  obtain ⟨Y, hY, hmono, hYm⟩ := exists_decisions M _ (res_gen hG hα') hF
    (prod_mem (aleph1In_mem (M := M.carrier)) aleph1In_mem)
  have hY' := hN hY
  have hT (P : ZFSet.{u}) : IsTable P (fsIterLe M.carrier B.f α) (B.res G α)
      (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) F Y :=
    ⟨fun p _ q _ i h h' ↦ hmono p q i h h', hYm⟩
  let Ψ (K p u : ZFSet.{u}) : Prop := (∃ t ∈ aleph1In M.carrier, ZFSet.pair u t ∈ f ∧
    ZFSet.pair p (ZFSet.pair u t) ∈ Y) ∧ ∀ β ∈ α, ∀ η ∈ u, ZFSet.pair β η ∈ i →
      (∃ ξ ∈ aleph1In M.carrier, ZFSet.pair β ξ ∈ p) → η ∈ K
  have hΨ : Definable3 (St hG ht) Ψ := by
    unfold Ψ
    tvdef
  obtain ⟨K, hK, hs⟩ := hAs.press_finite hA (R := fun K u ↦ ∃ p ∈ gs (G := G) hα', Ψ K p u)
    (by tvdef [hΨ]) fun u hu ↦ by
    obtain ⟨t, h₁, h₂⟩ := hFA u hu
    obtain ⟨p, hp, h₃⟩ := (hYm _ (hFs h₁)).mp h₁
    have hpd := hp.2
    obtain ⟨K, hK, hKm⟩ := exists_mem_finSubsetsIn (M := St hG ht) aleph1In_mem
      (S := {η | η ∈ u ∧ ∃ β ∈ dom p, ZFSet.pair β η ∈ i})
      (((dom_finite hα' hpd).image (apply i)).subset fun η ⟨_, β, hβ, h⟩ ↦
        ⟨β, hβ, apply_eq_of_mem hiF h⟩) fun η hη ↦ mem_aleph1_trans hη.1 (hAs.1 hu)
    exact ⟨K, hK, fun η hη ↦ ((hKm η).mp hη).1, p, (mem_gs hG hα').mpr hp,
      ⟨t, (ZFSet.pair_mem_prod.mp (hFs h₁)).2, h₂, h₃⟩,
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
  have h1ξ := aleph1_st hG hξ'
  have hE' := st_mono hG hξ' (B.index_of_mem hα' hζ)
    ((B.index_ordinal hξ').isTransitive _ hζξ) hE
  obtain ⟨F', hF', hF's, hF'E, A', hA', hA's, hA'st, hfol⟩ :=
    reflect_supports (T := St hG ht) (f := f) (F := F)
      (isGenExt_quot hG hξ' hα' hsub) (hasSupports_quot hG hξ' hα' hsub hi hif)
      (st_mono hG ht hα' (B.index_subset hα')) (h1.trans h1ξ.symm) hE'
      (ground_subset hG hξ' hY) (h1ξ.symm ▸ hT _) hFE
      (sep_mem_of_definable (P := fun u ↦ ∃ p ∈ gs (G := G) hα', Ψ K p u)
        (by have := trans (finSubsetsIn_mem (aleph1In_mem (M := St hG ht))) hK; tvdef [hΨ]) hA)
      hs fun u hu ↦ by
        obtain ⟨huA, p, hp, ⟨t, ht', htf, hpY⟩, h3⟩ := ZFSet.mem_sep.mp hu
        obtain ⟨hpG, hpd⟩ := (mem_gs hG hα').mp hp
        refine ⟨t, h1ξ.symm ▸ ht', htf, p, (mem_quot hG hξ' hα' hsub).mpr ⟨hpd,
          (restrict_mem_res hα' hξ' hsub (res_gen hG hα') ⟨hpG, hpd⟩).1.1⟩, hpY, fun η hη hsup ↦ ?_⟩
        obtain ⟨-, -, β, hβ, h4, h5⟩ := pair_mem_pairSep.mp hsup
        have hβα := dom_subset hα' hpd h5
        have h6 := dom_apply hα' hpd h5
        exact hβ (hb β ⟨hβα, η, h3 β hβα η hη h4 ⟨_, h6.1, h6.2⟩, h4⟩)
  exact ⟨ξ, hξ, hζξ, F', hF', h1ξ ▸ hF's, hF'E, A', hA', fun z hz ↦
    (ZFSet.mem_sep.mp (hA's hz)).1, hA'st, hfol⟩

/-- Families reflect from the stage after `β` to the stage `β`. The kind of the iterands is used
only in this property, which is proved for `σ`-centred iterands in `stepAt_of_centredAt`. -/
def StepAt (hβ : β ∈ aleph2In M.carrier) : Prop :=
  ∀ E ∈ St hG (B.index_lt hβ), ∀ F ∈ St hG (B.index_succ hβ),
    F ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) → Obeys E F →
      ∀ f ∈ St hG B.index_top, ∀ A ∈ St hG B.index_top, IsStationaryIn (St hG B.index_top) A →
        Follows F f A → Reflects hG (B.index_lt hβ) E f A

theorem stepAt_of_centredAt (hβ : β ∈ aleph2In M.carrier) (hg : B.Good β)
    (hc : CentredAt hG hβ) : StepAt hG hβ := by
  intro E hE F hF hFs hFE f hf A hA hAs hFA
  obtain ⟨c, hcβ, hcP, hcc⟩ := hc
  have h2 := aleph1_st hG (B.index_lt hβ)
  have ht := B.index_top
  have hs := B.index_succ hβ
  obtain ⟨F', hF', hF's, h⟩ := reflect_centred (T := St hG ht) (isGenExt_succ hG hβ hg)
    (st_mono hG ht hs (B.index_subset hs)) ((aleph1_st hG ht).trans h2.symm) hcβ hcP hcc
      (exists_filter_succ hG hβ) hE hF (h2.symm ▸ hFs) hFE hf hA hAs hFA
  exact ⟨F', hF', h2 ▸ hF's, h⟩

/-- **Reflection of families to earlier stages.** -/
theorem exists_reflects (hc : ∀ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier), StepAt hG hβ)
    (hα : α ∈ aleph2In M.carrier) (hζ : B.Index ζ) (hs : ζ ⊆ α)
    (hE : E ∈ St hG hζ) (hF : F ∈ St hG (B.index_lt hα))
    (hFs : F ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) (hFE : Obeys E F)
    (hf : f ∈ St hG B.index_top) (hA : A ∈ St hG B.index_top)
    (hAs : IsStationaryIn (St hG B.index_top) A) (hFA : Follows F f A) :
    Reflects hG hζ E f A := by
  induction α using ZFSet.inductionOn generalizing F A with
  | _ α ih =>
  have hα' := B.index_lt hα
  have ho := B.index_ordinal hα'
  have hoζ := B.index_ordinal hζ
  have next {ξ : ZFSet.{u}} (hξ : ξ ∈ α) (hζξ : ζ ⊆ ξ)
      (h : Reflects hG (B.index_of_mem hα' hξ) E f A) : Reflects hG hζ E f A := by
    obtain ⟨F', hF', hF's, hF'E, A', hA', hA's, hA'st, hfol⟩ := h
    obtain ⟨F'', h₁, h₂, h₃, A'', h₄, h₅, h₆⟩ :=
      ih ξ hξ (B.index_subset hα' hξ) hζξ hF' hF's hF'E hA' hA'st hfol
    exact ⟨F'', h₁, h₂, h₃, A'', h₄, fun z hz ↦ hA's (h₅ hz), h₆⟩
  by_cases hne : ζ = α
  · subst hne
    exact ⟨F, hF, hFs, hFE, A, hA, fun _ h ↦ h, hAs, hFA⟩
  by_cases hl : IsLim α
  · have hζα : ζ ∈ α := by
      rcases hoζ.mem_trichotomous ho with h | h | h
      · exact h
      · exact (hne h).elim
      · exact (ZFSet.mem_irrefl _ (hs h)).elim
    obtain ⟨ξ, hξ, hζξ, h⟩ := exists_reflects_limit hG hα hl hζα hE hF hFs hFE hf hA hAs hFA
    exact next hξ ((B.index_ordinal (B.index_of_mem hα' hξ)).isTransitive _ hζξ) h
  · obtain ⟨β, hβ, rfl⟩ := (isLim_or_succ ho).resolve_left hl
    have hβ' := B.index_of_mem hα' hβ
    have hβ2 := B.index_subset hα' hβ
    have hζβ : ζ ⊆ β := by
      rcases hoζ.mem_trichotomous (B.index_ordinal hβ') with h1 | h1 | h1
      · exact (B.index_ordinal hβ').isTransitive _ h1
      · exact h1 ▸ fun _ h ↦ h
      · refine (hne ?_).elim
        ext z
        refine ⟨fun h ↦ hs h, fun h ↦ ?_⟩
        rcases ZFSet.mem_insert_iff.mp h with rfl | h
        exacts [h1, hoζ.isTransitive _ h1 h]
    exact next hβ hζβ (hc β hβ2 E (st_mono hG hβ' hζ hζβ hE) F hF hFs hFE f hf A hA hAs hFA)

end TopologyByExample.Forcing.EfimovTree

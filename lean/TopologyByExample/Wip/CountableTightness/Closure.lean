/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.QSetIteration.SeparatingPoset
import TopologyByExample.Forcing.IndependentSplitting.Stationary
import TopologyByExample.Forcing.Layer010
import TopologyByExample.Forcing.Layer020
import TopologyByExample.Forcing.Precaliber.Toolkit

/-!
# Ordinals closed under a relation with finite sets

Let `Q` be a definable relation between finite sets of countable ordinals and countable ordinals. If
each finite set is related to some ordinal, then there are uncountably many `δ < ω₁` such that each
finite subset of `δ` is related to some ordinal below `δ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel IndependentSplitting

variable {V : Set ZFSet.{u}} [TransitiveModel V] {B : ZFSet.{u}}

/-- A nonempty finite set of countable ordinals has a greatest element. -/
theorem exists_greatest (hB : B ⊆ aleph1In V) (hf : {x | x ∈ B}.Finite) (hne : ∃ x, x ∈ B) :
    ∃ b ∈ B, ∀ c ∈ B, c = b ∨ c ∈ b := by
  obtain ⟨b, hb, h⟩ := Set.exists_max_image {x | x ∈ B} ZFSet.rank hf hne
  refine ⟨b, hb, fun c hc ↦ ?_⟩
  rcases lt_trichotomy_aleph1 (hB hc) (hB hb) with h' | h' | h'
  exacts [.inr h', .inl h', ((h c hc).not_gt (ZFSet.rank_lt_of_mem h')).elim]

/-- A nonempty finite set of countable ordinals has a least element. -/
theorem exists_least (hB : B ⊆ aleph1In V) (hf : {x | x ∈ B}.Finite) (hne : ∃ x, x ∈ B) :
    ∃ b ∈ B, ∀ c ∈ B, c = b ∨ b ∈ c := by
  obtain ⟨b, hb, h⟩ := Set.exists_min_image {x | x ∈ B} ZFSet.rank hf hne
  refine ⟨b, hb, fun c hc ↦ ?_⟩
  rcases lt_trichotomy_aleph1 (hB hc) (hB hb) with h' | h' | h'
  exacts [((h c hc).not_gt (ZFSet.rank_lt_of_mem h')).elim, .inl h', .inr h']

/-- **Closure points.** If each finite set of countable ordinals is related to a countable ordinal,
then there are uncountably many ordinals which are closed under the relation. -/
theorem exists_closure_points {Q : ZFSet.{u} → ZFSet.{u} → Prop} (hQ : Definable2 V Q)
    (h : ∀ a ∈ b3FinSubsetsIn V (aleph1In V), ∃ η ∈ aleph1In V, Q a η) :
    ∃ C ∈ V, C ⊆ aleph1In V ∧ (∀ α ∈ aleph1In V, ∃ δ ∈ C, α ∈ δ) ∧
      ∀ δ ∈ C, ∀ a ∈ b3FinSubsetsIn V (aleph1In V), a ⊆ δ → ∃ η ∈ δ, Q a η := by
  have h1 := aleph1In_mem (M := V)
  have hF := b3FinSubsetsIn_mem (M := V) h1
  obtain ⟨C, hC, hCc, hCl⟩ := exists_club_closed (M := V)
    (R := fun γ β ↦ ∀ a ∈ b3FinSubsetsIn V (aleph1In V), a ⊆ γ → ∃ η ∈ β, Q a η)
    (by zfdef [hQ]) fun γ hγ ↦ by
      have hγV := trans h1 hγ
      have hG := b3FinSubsetsIn_mem (M := V) hγV
      have hGF {a} (ha : a ∈ b3FinSubsetsIn V γ) : a ∈ b3FinSubsetsIn V (aleph1In V) := by
        obtain ⟨h2, h3⟩ := (mem_finSubsetsIn_iff hγV).mp ha
        exact (mem_finSubsetsIn_iff h1).mpr ⟨fun x hx ↦ mem_aleph1_trans (h2 hx) hγ, h3⟩
      have hGc : IsCountableIn V (b3FinSubsetsIn V γ) :=
        b3_hasInjectionIn_finSubsetsIn hγV omega_mem (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
          (isCountableIn_of_mem_aleph1In hγ)
      obtain ⟨f, hf, hff, hfQ⟩ := exists_selector_of_definable hG h1 hQ fun a ha ↦ h a (hGF ha)
      have hR : Definable2 V fun a η ↦ ZFSet.pair a η ∈ f := by zfdef
      have hD : ZFSet.sep (fun η ↦ ∃ a ∈ b3FinSubsetsIn V γ, ZFSet.pair a η ∈ f)
          (aleph1In V) ∈ V := sep_mem_of_definable (by zfdef) h1
      obtain ⟨β, hβ, hb⟩ := exists_bound_of_isCountableIn_aleph1 hD ZFSet.sep_subset
        (CccPrecaliber.isCountableIn_biUnion hG h1 hGc hR fun a ha ↦ by
          have haV := trans hG ha
          refine CccPrecaliber.isCountableIn_of_finite (sep_mem_of_definable (by zfdef) h1)
            ((Set.finite_singleton (apply f a)).subset fun η hη ↦ ?_)
          exact (apply_eq_of_mem (isFunction_of_isFunc hff) (ZFSet.mem_sep.mp hη).2).symm)
      refine ⟨β, hβ, fun a ha haγ ↦ ?_⟩
      have ha' : a ∈ b3FinSubsetsIn V γ :=
        (mem_finSubsetsIn_iff hγV).mpr ⟨haγ, ((mem_finSubsetsIn_iff h1).mp ha).2⟩
      exact ⟨_, hb _ (ZFSet.mem_sep.mpr ⟨apply_mem_codomain hff ha', a, ha',
        pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ ha')⟩),
        hfQ a ha'⟩
  refine ⟨C, hC, hCc.1, hCc.2.1, fun δ hδ a ha haδ ↦ ?_⟩
  have hδ1 := hCc.1 hδ
  obtain ⟨h0, hl⟩ := hCl δ hδ
  obtain ⟨γ, hγ, haγ⟩ : ∃ γ ∈ δ, a ⊆ γ := by
    obtain ⟨ha1, haf⟩ := (mem_finSubsetsIn_iff h1).mp ha
    by_cases hne : ∃ x, x ∈ a
    · obtain ⟨b, hb, hm⟩ := exists_greatest ha1 haf hne
      obtain ⟨γ, hγ, hbγ, -⟩ := hl b (haδ hb)
      refine ⟨γ, hγ, fun c hc ↦ ?_⟩
      rcases hm c hc with rfl | h'
      exacts [hbγ, mem_trans_aleph1 (mem_aleph1_trans hγ hδ1) h' hbγ]
    · exact ⟨∅, h0, fun x hx ↦ (hne ⟨x, hx⟩).elim⟩
  obtain ⟨β, hβ, -, β', hβ', hr⟩ := hl γ hγ
  obtain ⟨η, hη, hq⟩ := hr a ha haγ
  exact ⟨η, mem_trans_aleph1 hδ1 (mem_trans_aleph1 (mem_aleph1_trans hβ hδ1) hη hβ') hβ, hq⟩

end TopologyByExample.Forcing

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.IndependentSplitting.StageFormula
public import TopologyByExample.Forcing.Iteration.FiniteSupport.CountableTraces
import TopologyByExample.Forcing.IndependentSplitting.Reals
import TopologyByExample.Forcing.IndependentSplitting.StageBook

/-!
# Countable traces of the coded Cohen order

The domains of the conditions in a countable initial segment have a
common countable bound. Restricting a finite partial function to that
bound preserves compatibility with each of those conditions. This
calculation is independent of the companion orders in the iteration.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EfimovSpace

open TransitiveModel IndependentSplitting

variable {M : CTM.{u}} {S : Setup M}

/-- Compatibility of coded finite partial functions. -/
private theorem meets_iff {R κ ζ p q : ZFSet.{u}} (h : IsCohenOrder M S.c R)
    (hκ : κ ∈ aleph1In M.carrier) (hζ : ζ ∈ aleph1In M.carrier) (hp : p ∈ cohen M.carrier)
    (hq : q ∈ cohen M.carrier) (h1 : ZFSet.pair κ p ∈ S.c) (h2 : ZFSet.pair ζ q ∈ S.c) :
    Meets (aleph1In M.carrier) R κ ζ ↔ ∃ r ∈ cohen M.carrier, p ⊆ r ∧ q ⊆ r := by
  constructor
  · rintro ⟨ρ, hρ, h3, h4⟩
    obtain ⟨r, hr, h5⟩ := S.code.total ρ hρ
    exact ⟨r, hr, (h.le_iff hρ hκ hr hp h5 h1).mp h3, (h.le_iff hρ hζ hr hq h5 h2).mp h4⟩
  · rintro ⟨r, hr, h3, h4⟩
    obtain ⟨ρ, hρ, h5⟩ := S.code.surj r hr
    exact ⟨ρ, hρ, (h.le_iff hρ hκ hr hp h5 h1).mpr h3, (h.le_iff hρ hζ hr hq h5 h2).mpr h4⟩

/-- The order of the finite partial functions has countable traces. -/
theorem countableTraces_cohen {R : ZFSet.{u}} (h : IsCohenOrder M S.c R) :
    CountableTraces (aleph1In M.carrier) R := by
  intro δ hδ
  have hO := aleph1In_mem (M := M.carrier)
  have hOo := isOrdinal_aleph1In (M := M.carrier)
  have hc := S.code.mem
  have hQ := cohen_mem (N := M.carrier)
  have h2 := two_mem M.carrier
  -- a bound for the domains of the functions coded below `δ`
  obtain ⟨α, hα, hb⟩ := exists_countable_bound (trans hO hδ) (isCountableIn_of_mem_aleph1In hδ)
    (R := fun κ γ ↦ ∀ p ∈ cohen M.carrier, ZFSet.pair κ p ∈ S.c → ∀ ξ ∈ aleph1In M.carrier,
      ∀ i ∈ two, ZFSet.pair ξ i ∈ p → ξ ∈ γ) (by
        generalize cohen M.carrier = Q, aleph1In M.carrier = O, S.c = c, two = t at *
        zfdef) fun κ hκ ↦ by
    obtain ⟨p, hp, h1⟩ := S.code.total κ (hOo.isTransitive _ hδ hκ)
    obtain ⟨γ, hγ, h3⟩ := exists_aleph1In_above_finite (M := M.carrier)
      (S := {ξ | ξ ∈ aleph1In M.carrier ∧ ∃ i ∈ two, ZFSet.pair ξ i ∈ p}) (by
        refine ((mem_cohen.mp hp).1.biUnion fun z _ ↦ (Set.Subsingleton.finite
          (s := {ξ | ∃ i, z = ZFSet.pair ξ i}) fun ξ ⟨i, h⟩ η ⟨j, h'⟩ ↦
            (ZFSet.pair_inj.mp (h.symm.trans h')).1)).subset ?_
        rintro ξ ⟨-, i, -, h⟩
        exact Set.mem_biUnion h ⟨i, rfl⟩) fun ξ h ↦ h.1
    refine ⟨γ, hγ, fun p' _ h1' ξ hξ i hi h4 ↦ h3 ξ ⟨hξ, i, hi, ?_⟩⟩
    exact S.code_unique _ _ _ h1 h1' ▸ h4
  have hb' {κ p : ZFSet.{u}} (hκ : κ ∈ δ) (hp : p ∈ cohen M.carrier) (h1 : ZFSet.pair κ p ∈ S.c)
      {ξ i : ZFSet.{u}} (h3 : ZFSet.pair ξ i ∈ p) : ξ ∈ α := by
    obtain ⟨γ, hγ, h4⟩ := hb κ hκ
    obtain ⟨hξ, hi⟩ := ZFSet.pair_mem_prod.mp ((mem_cohen.mp hp).2.1 h3)
    exact (hOo.mem hα).isTransitive _ hγ (h4 p hp h1 ξ hξ i hi h3)
  -- a bound for codes of the functions on subsets of `α`
  have hαt := prod_mem (trans hO hα) h2
  have hct : IsCountableIn M.carrier (finSubsetsIn M.carrier (ZFSet.prod α two)) :=
    hasInjectionIn_finSubsetsIn hαt omega_mem (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
      (isCountableIn_prod (trans hO hα) h2 (isCountableIn_of_mem_aleph1In hα)
        (isCountableIn_of_finite h2 (((Set.finite_singleton _).insert _).subset
          fun x hx ↦ mem_two.mp hx)))
  obtain ⟨δ', hδ', hb₁⟩ := exists_countable_bound (finSubsetsIn_mem hαt) hct
    (R := fun q γ ↦ q ∈ cohen M.carrier → ZFSet.pair γ q ∈ S.c) (by
      generalize cohen M.carrier = Q, S.c = c at *
      zfdef) fun q _ ↦ by
    by_cases hq : q ∈ cohen M.carrier
    · obtain ⟨γ, hγ, h1⟩ := S.code.surj q hq
      exact ⟨γ, hγ, fun _ ↦ h1⟩
    · exact ⟨α, hα, fun h ↦ (hq h).elim⟩
  refine ⟨δ', hδ', fun ζ hζ ↦ ?_⟩
  obtain ⟨q, hq, h1⟩ := S.code.total ζ hζ
  obtain ⟨hqf, hqs, hqu⟩ := mem_cohen.mp hq
  have hqq : q ∩ ZFSet.prod α two ⊆ q := fun z hz ↦ (ZFSet.mem_inter.mp hz).1
  have hq' : q ∩ ZFSet.prod α two ∈ cohen M.carrier := mem_cohen.mpr
    ⟨hqf.subset fun z hz ↦ hqq hz, fun z hz ↦ hqs (hqq hz), fun ξ h3 h4 ↦ hqu ξ (hqq h3) (hqq h4)⟩
  obtain ⟨ζ', hζ', h3⟩ := hb₁ _ (fin_of_subset hαt (hqf.subset fun z hz ↦ hqq hz)
    fun z hz ↦ (ZFSet.mem_inter.mp hz).2)
  replace h3 := h3 hq'
  refine ⟨ζ', hζ', fun κ hκ ↦ ?_⟩
  have hκO := hOo.isTransitive _ hδ hκ
  obtain ⟨p, hp, h4⟩ := S.code.total κ hκO
  rw [meets_iff h hκO hζ hp hq h4 h1,
    meets_iff h hκO (hOo.isTransitive _ hδ' hζ') hp hq' h4 h3]
  refine ⟨fun ⟨r, hr, h5, h6⟩ ↦ ⟨r, hr, h5, fun z hz ↦ h6 (hqq hz)⟩, fun ⟨r, hr, h5, h6⟩ ↦
    ⟨_, union_mem_cohen hp hq fun ξ j hj l hl h7 h8 ↦ ?_, fun z hz ↦ ZFSet.mem_union.mpr (.inl hz),
      fun z hz ↦ ZFSet.mem_union.mpr (.inr hz)⟩⟩
  have h9 := h5 h7
  have h10 := h6 (ZFSet.mem_inter.mpr ⟨h8, ZFSet.pair_mem_prod.mpr ⟨hb' hκ hp h4 h7, hl⟩⟩)
  have hru := (mem_cohen.mp hr).2.2 ξ
  rcases mem_two.mp hj with rfl | rfl <;> rcases mem_two.mp hl with rfl | rfl
  exacts [rfl, (hru h9 h10).elim, (hru h10 h9).elim, rfl]

end TopologyByExample.Forcing.EfimovSpace

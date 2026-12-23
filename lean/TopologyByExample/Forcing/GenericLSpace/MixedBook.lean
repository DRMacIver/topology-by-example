/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSouslin.Book
public import TopologyByExample.Forcing.QSetIteration.Stage
import all TopologyByExample.Forcing.HechlerSouslin.Book
import all TopologyByExample.Forcing.HechlerIteration.Book
import all TopologyByExample.Forcing.HechlerIteration.Poset
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# Iterations which mix two first-order properties

Let `Ψ` and `Φ` be first-order properties of relations on `ω₁`, such that the empty relation does
not have property `Ψ` and each stage has a relation with property `Φ`. Under GCH there is a finite
support iteration of length `ω₂` whose relations have property `Ψ` or property `Φ`. It uses each
name which has property `Ψ` at all late stages, and it uses property `Φ` at arbitrarily late stages.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Book

open TransitiveModel ZFFormula

/-- The relation of the iteration at stage `α` has property `Φ` in all generic extensions. -/
@[expose] def Uses {M : CTM.{u}} (B : Book M) (Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop)
    (p : ZFSet.{u}) {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) : Prop :=
  ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
    Φ (M.extend _ hK).carrier (FSBook.env (B.rel hα K) (aleph1In M.carrier) p)

/-- **Iterations with a default property.** -/
theorem exists_mixed (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {Ψ Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΨ : PureFormula Ψ) (hΦ : PureFormula Φ)
    {p q : ZFSet.{u}} (hp : p ∈ M.carrier) (hq : q ∈ M.carrier)
    (h0 : ∀ T O, ¬ Ψ T (FSBook.env ∅ O p))
    (hex : ∀ (B : Book M) (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (B.poset (B.index_lt hα)) K), ∃ R ∈ (M.extend _ hK).carrier,
        R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
        Φ (M.extend _ hK).carrier (FSBook.env R (aleph1In M.carrier) q)) :
    ∃ B : Book M,
      (∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), B.Uses Ψ p hα ∨ B.Uses Φ q hα) ∧
      (∀ F ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
        (∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α →
          FSBook.Always M B.mem B.func Ψ p F hα) →
        ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ apply B.f α = F) ∧
      ∀ α₀ ∈ aleph2In M.carrier, ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α ∧
        B.Uses Φ q hα := by
  obtain ⟨raw, hr, hrf, hrh⟩ := exists_fsBookkeeping_of_gch (M := M.carrier) hGCH
  obtain ⟨φ, hφ⟩ := FSBook.exists_formula hΦ
  obtain ⟨ψ, hψ⟩ := FSBook.exists_formula hΨ
  have hri := isFunction_of_isFunc hrf
  have hNM : fsNicePreorders M.carrier ∈ M.carrier := fsNicePreorders_mem
  let P₁ (α l F : ZFSet.{u}) := ZFSet.pair α F ∈ raw ∧ FSBook.Loc M.carrier ψ p α l ∅ F
  let P₂ (α l F : ZFSet.{u}) := FSBook.Loc M.carrier φ q α l ∅ F
  have h₁ : Definable3 M.carrier P₁ :=
    ((Delta0Pred.pair_mem_const trans nonempty hr 0 2).toDefinable.and
      ((FSBook.definable_loc ψ hp 1 2 0 3).spec (empty_mem M.carrier))).of_iff fun _ _ ↦ Iff.rfl
  have h₂ : Definable3 M.carrier P₂ :=
    ((FSBook.definable_loc φ hq 1 2 0 3).spec (empty_mem M.carrier)).of_iff fun _ _ ↦ Iff.rfl
  let P (α l F : ZFSet.{u}) :=
    P₁ α l F ∨ (¬ ∃ F' ∈ fsNicePreorders M.carrier, P₁ α l F') ∧ P₂ α l F
  have hP : Definable3 M.carrier P := by
    refine (DefinablePred.or h₁ ((DefinablePred.bex_const trans hNM
      (DefinablePred.reindex h₁ (fun | 0 => 1 | 1 => 2 | _ => 0))).not.and h₂)).of_iff
        fun _ _ ↦ ?_
    simp only [P, Function.comp_apply, envCons_zero, envCons_succ]
  obtain ⟨C, hC, hu, hs⟩ := FSBook.exists_choice (M := M.carrier) hNM FSBook.empty_nice hP
  obtain ⟨book, hb, hbf, hbC⟩ := b3_exists_dynamic_fsBook hC hu
  let B : Book M := ⟨book, hb, hbf⟩
  have hdef {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
      (h : P₂ α (fsIterLe M.carrier book α) (apply book α)) : B.Uses Φ q hα := fun K hK ↦
    (FSBook.loc_iff M hb hbf hφ hq (apply_mem_codomain hbf hα) hα).mp h K hK
  have hbP (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) :
      P α (fsIterLe M.carrier book α) (apply book α) := by
    refine hs _ _ _ (hbC α hα) ?_
    by_cases h : ∃ F' ∈ fsNicePreorders M.carrier, P₁ α (fsIterLe M.carrier book α) F'
    · obtain ⟨F, hF, h⟩ := h
      exact ⟨F, hF, .inl h⟩
    · obtain ⟨F, hF, hl⟩ := FSBook.exists_loc M hφ hq hb hbf hα (hex B α hα)
      exact ⟨F, hF, .inr ⟨h, hl⟩⟩
  have hraw {α F : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) (h : apply raw α = F) :
      ZFSet.pair α F ∈ raw := h ▸ pair_apply_mem hri ((dom_eq_of_isFunc hrf).symm ▸ hα)
  refine ⟨B, fun α hα ↦ ?_, fun F hF α₀ hα₀ h ↦ ?_, fun α₀ hα₀ ↦ ?_⟩
  · have hF := apply_mem_codomain hbf hα
    rcases hbP α hα with h | h
    · exact .inl ((FSBook.loc_iff M hb hbf hψ hp hF hα).mp h.2)
    · exact .inr (hdef hα h.2)
  · obtain ⟨α, hα, hα₀α, hrα⟩ := hrh F hF α₀ hα₀
    have hF' : P₁ α (fsIterLe M.carrier book α) F :=
      ⟨hraw hα hrα, (FSBook.loc_iff M hb hbf hψ hp hF hα).mpr (h α hα hα₀α)⟩
    refine ⟨α, hα, hα₀α, ?_⟩
    rcases hbP α hα with h' | ⟨h', -⟩
    · exact hri.2 _ _ _ h'.1 hF'.1
    · exact (h' ⟨F, hF, hF'⟩).elim
  · have hB : b3FBad M.carrier ∈ fsNicePreorders M.carrier := b3FBad_mem_fsNicePreorders
    obtain ⟨α, hα, hα₀α, hrα⟩ := hrh _ hB α₀ hα₀
    refine ⟨α, hα, hα₀α, ?_⟩
    rcases hbP α hα with h' | h'
    · rw [hri.2 _ _ _ h'.1 (hraw hα hrα)] at h'
      obtain ⟨K, hK⟩ := exists_generic M (FSBook.before M hb hbf hα)
        (FSBook.before M hb hbf hα).one_mem_P
      have := (FSBook.loc_iff M hb hbf hψ hp hB hα).mp h'.2 K hK.1
      have he : fsEvalRel M.carrier (b3FBad M.carrier)
          (genericSet (FSBook.before M hb hbf hα) K) = ∅ := by
        refine (ZFSet.eq_empty _).mpr fun z hz ↦ ?_
        obtain ⟨hz, t, ht, -⟩ := ZFSet.mem_sep.mp hz
        have hf := ((mem_funsIn (prod_mem aleph1In_mem aleph1In_mem)
          (cntSubsetsIn_mem (fsDomain_mem aleph2In_mem))).mp hB).2
        rw [apply_eq_of_mem (isFunction_of_isFunc hf)
          (ZFSet.pair_mem_prod.mpr ⟨hz, ZFSet.mem_singleton.mpr rfl⟩)] at ht
        exact ZFSet.notMem_empty _ ht
      exact (h0 _ _ (he ▸ this)).elim
    · exact hdef hα h'.2

end TopologyByExample.Forcing.Book

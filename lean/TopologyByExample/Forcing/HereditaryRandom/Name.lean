/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HereditaryRows.Principle
public import TopologyByExample.Forcing.RandomSouslin.Free
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.CoherentTree.Truth

/-!
# Names for relations on the countable ordinals

A relation on `ω₁` in a generic extension is given by the set of pairs of a condition and a pair of
ordinals which it forces into the relation. If the principle `FreeOrBoundedIn` fails in a ccc
extension, some condition forces such a relation to have no uncountable free set and no uncountable
bounded set.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing

open TransitiveModel PureDelta0

/-- The condition forces that no uncountable set of countable ordinals is free for the relation, or
has bounds for all its finite subsets. -/
@[expose] def ForcesNoLarge (M : CTM.{u}) (P : ForcingPoset M.carrier) (p₀ E : ZFSet.{u}) : Prop :=
  ∀ G (hG : IsGeneric P G), p₀ ∈ G → ∀ A ∈ (M.extend P hG).carrier, A ⊆ aleph1In M.carrier →
    ¬ IsCountableIn (M.extend P hG).carrier A →
      (¬ ∀ a ∈ A, ∀ b ∈ A, a ∈ b → ¬ ∃ p ∈ G, ZFSet.pair p (ZFSet.pair a b) ∈ E) ∧
      ∃ c ∈ (M.extend P hG).carrier, c ⊆ A ∧ {x | x ∈ c}.Finite ∧
        ¬ ∃ b ∈ aleph1In M.carrier, ∀ a ∈ c, a ∈ b ∧
          ∃ p ∈ G, ZFSet.pair p (ZFSet.pair a b) ∈ E

/-- An unbounded set of countable ordinals is uncountable. -/
theorem not_isCountableIn_of_isCofinalAleph1In {N : Set ZFSet.{u}} [TransitiveModel N]
    {Y : ZFSet.{u}} (hY : Y ∈ N) (hYs : Y ⊆ aleph1In N) (hu : IsCofinalAleph1In N Y) :
    ¬ IsCountableIn N Y := fun hc ↦ by
  obtain ⟨δ, hδ, h⟩ := exists_countable_bound hY hc (R := fun y δ ↦ δ = y)
    ((PureDelta0.eq 1 0).toDefinablePred.of_iff fun _ _ ↦ Iff.rfl) fun y hy ↦ ⟨y, hYs hy, rfl⟩
  obtain ⟨y, hy, hδy⟩ := hu δ hδ
  obtain ⟨_, h, rfl⟩ := h y hy
  exact ZFSet.mem_asymm h hδy

/-- No uncountable subset of `a` is free for `R` or has bounds for its finite subsets. -/
private def NoLarge (T : Set ZFSet.{u}) (a w R : ZFSet.{u}) : Prop :=
  ∀ A ∈ T, A ⊆ a → ¬ HasInjectionIn T A w →
    ¬ ((∀ α ∈ A, ∀ β ∈ A, α ∈ β → ZFSet.pair α β ∉ R) ∨ (w = ZFSet.omega → BoundedSetIn T a R A))

private theorem noLarge_def : PureFormula fun (T : Set ZFSet.{u}) ρ ↦
    NoLarge T (ρ 1) (ρ 2) (ρ 0) :=
  PureFormula.all ((subset 0 2).toPureFormula.imp ((PureFormula.hasInjectionIn 0 3).not.imp
    ((ball 0 (ball 1 ((mem 1 0).imp (pair_mem 1 0 3).not))).toPureFormula.or
      (BoundedSetIn.pureFormula 2 3 1 0)).not))

/-- **A name for a relation without large sets.** If the principle fails in a ccc extension, some
condition of the generic filter forces a relation given by a set of the model to have no uncountable
free set and no uncountable bounded set. -/
theorem exists_relationName {M : CTM.{u}} {P : ForcingPoset M.carrier} (hP : HasCCC M.carrier P)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) (h : ¬ FreeOrBoundedIn (M.extend P hG).carrier) :
    ∃ p₀ ∈ G, ∃ E, IsRelationName M P p₀ E ∧ ForcesNoLarge M P p₀ E := by
  let W := aleph1In M.carrier
  have hW : W ∈ M.carrier := aleph1In_mem
  have hWW : ZFSet.prod W W ∈ M.carrier := prod_mem hW hW
  simp only [FreeOrBoundedIn, not_forall, not_exists, not_and] at h
  obtain ⟨_, ⟨σ, hσ, hσn, rfl⟩, hR⟩ := h
  let Q (p z : ZFSet.{u}) := z ∈ ZFSet.prod W W ∧ ForcesMem P p (check P.one z) σ
  have hQ : Definable2 M.carrier Q :=
    (((definable3_forcesMem_check M P hWW).reindex
      (fun | 0 => 1 | 1 => 0 | n => n)).spec hσ).of_iff fun _ _ ↦ Iff.rfl
  have hE := pairSep_mem hQ P.P_mem hWW
  have hmem (p z : ZFSet.{u}) : ZFSet.pair p z ∈ ZFSet.pairSep Q P.P (ZFSet.prod W W) ↔
      z ∈ ZFSet.prod W W ∧ ForcesMem P p (check P.one z) σ := by
    rw [pair_mem_pairSep]
    exact ⟨fun h ↦ h.2.2, fun h ↦ ⟨h.2.1, h.1, h⟩⟩
  let ρ : ℕ → ZFSet.{u} := fun
    | 0 => σ | 1 => check P.one W | _ => check P.one ZFSet.omega
  have hρ : ∀ i, ρ i ∈ M.carrier := by
    rintro (_ | _ | _)
    exacts [hσ, check_mem P.one_mem hW, check_mem P.one_mem omega_mem]
  have hρn : ∀ i, IsName P.P (ρ i) := by
    rintro (_ | _ | _)
    exacts [hσn, isName_check P.one_mem_P _, isName_check P.one_mem_P _]
  have hv (G' : Set ZFSet.{u}) (hG' : IsGeneric P G') :
      NoLarge (M.extend P hG').carrier ((val G' ∘ ρ) 1) ((val G' ∘ ρ) 2) ((val G' ∘ ρ) 0) ↔
        NoLarge (M.extend P hG').carrier W ZFSet.omega (val G' σ) := by
    simp only [ρ, Function.comp_apply, val_check hG'.one_mem]
  have hw := ccc_aleph1In_eq M P hP hG
  obtain ⟨p₀, hp₀, hf⟩ := noLarge_def.exists_forcing M P hG hρ hρn ((hv G hG).mpr
    fun A hA hAs hAu hAl ↦ hR A hA (hw.symm ▸ hAs) hAu
      (hAl.imp id fun h ↦ hw.symm ▸ h rfl))
  refine ⟨p₀, hp₀, _, ⟨hG.subset hp₀, hE, fun z ↦ ⟨?_, fun p q hqp h ↦ ?_, fun p hp h ↦ ?_⟩⟩,
    fun G' hG' hp A hA hAs hAu ↦ ?_⟩
  · by_cases hz : z ∈ ZFSet.prod W W
    · exact ((Delta0Pred.pair_mem_const trans nonempty hE 1 0).toDefinable.spec
        (trans hWW hz)).of_iff fun _ _ ↦ Iff.rfl
    · exact (DefinablePred.mem_const (empty_mem M.carrier) 0).of_iff fun ρ _ ↦
        ⟨fun h ↦ (ZFSet.notMem_empty _ h).elim, fun h ↦ (hz ((hmem _ _).mp h).1).elim⟩
  · obtain ⟨hz, h⟩ := (hmem p z).mp h
    exact (hmem q z).mpr ⟨hz, h.mono hqp⟩
  · obtain ⟨r, -, hr⟩ := h p (.refl hp)
    exact (hmem p z).mpr ⟨((hmem r z).mp hr).1, .of_dense hp fun q _ hqp ↦ by
      obtain ⟨r, hrq, hr⟩ := h q hqp
      exact ⟨r, hrq.mem_left, hrq, ((hmem r z).mp hr).2⟩⟩
  · have hiff (a : ZFSet.{u}) (ha : a ∈ W) (b : ZFSet.{u}) (hb : b ∈ W) :
        ZFSet.pair a b ∈ val G' σ ↔
          ∃ p ∈ G', ZFSet.pair p (ZFSet.pair a b) ∈ ZFSet.pairSep Q P.P (ZFSet.prod W W) := by
      have hz := ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
      have ht := truth_mem hG' (check_mem P.one_mem (trans hWW hz)) hσ
        (isName_check P.one_mem_P _) hσn
      rw [val_check hG'.one_mem] at ht
      exact ht.trans (exists_congr fun p ↦ and_congr_right fun _ ↦
        ((hmem _ _).trans (and_iff_right hz)).symm)
    obtain ⟨h1, h2⟩ := not_or.mp ((hv G' hG').mp (hf G' hG' hp) A hA hAs hAu)
    refine ⟨fun h ↦ h1 fun a ha b hb hab hr ↦
      h a ha b hb hab ((hiff a (hAs ha) b (hAs hb)).mp hr), ?_⟩
    simp only [BoundedSetIn, forall_const, not_forall] at h2
    obtain ⟨c, hc, hcA, hno⟩ := h2
    obtain ⟨hcs, hcf⟩ := (finitePartIn_iff hc).mp hcA
    exact ⟨c, hc, hcs, hcf, fun ⟨b, hb, h⟩ ↦ hno ⟨b, hb, fun a ha ↦
      ⟨(h a ha).1, (hiff a (hAs (hcs ha)) b hb).mpr (h a ha).2⟩⟩⟩

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (m : MeasureRep.{u, v} M.carrier P)
include m

/-- **No free sets.** If the principle fails in a generic extension of a model of Martin's axiom by
a ccc poset represented by sets of positive measure, then some condition forces a relation without
uncountable free or bounded sets, and its acceptable sequences have an uncountable family without
acceptable common extensions. -/
theorem MeasureRep.exists_not_acceptableCCC (hP : HasCCC M.carrier P)
    (hMA : MartinAxiomAleph1In M.carrier) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (h : ¬ FreeOrBoundedIn (M.extend P hG).carrier) :
    ∃ p₀ ∈ G, ∃ E, IsRelationName M P p₀ E ∧ ForcesNoLarge M P p₀ E ∧ ¬ AcceptableCCC m p₀ E := by
  obtain ⟨p₀, hp₀, E, h₀, hE⟩ := exists_relationName hP hG h
  refine ⟨p₀, hp₀, E, h₀, hE, fun hC ↦ ?_⟩
  obtain ⟨H, hH, hpH, Y, hY, hYs, hYu, hfree⟩ := h₀.exists_free m hP hC hMA
  have hw := ccc_aleph1In_eq M P hP hH
  exact (hE H hH hpH Y hY hYs (not_isCountableIn_of_isCofinalAleph1In hY
    (hw.symm ▸ hYs) hYu)).1 hfree

assert_standard_axioms MeasureRep.exists_not_acceptableCCC

end TopologyByExample.Forcing

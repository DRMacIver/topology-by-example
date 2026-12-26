/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetIteration.Stage
import all TopologyByExample.Forcing.HechlerIteration.Book
import all TopologyByExample.Forcing.HechlerQSet.Book
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# Iterations whose iterands are defined from the generic filter

A finite support iteration of length `ω₂` can use at each stage `α` a relation on `ω₁` which is
defined by a fixed first-order formula from the generic filter of the stage `α`, the ordinal `α` and
a parameter in the ground model, if such a relation always exists.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel Forcing.ZFFormula

/-- The assignment `R, G, O, p, p, …`. -/
@[expose] def stageEnv (R G O p : ZFSet.{u}) : ℕ → ZFSet.{u} :=
  envCons R (envCons G (envCons O fun _ ↦ p))

/-- The set `R` is the value of the name `F` of a relation on `O` in the filter `G`. -/
def ValueRaw (R F G O : ZFSet.{u}) : Prop :=
  (∀ z ∈ R, (∃ a ∈ O, ∃ b ∈ O, z = ZFSet.pair a b) ∧
    ∃ A ∈ ran F, ZFSet.pair z A ∈ F ∧ ∃ t ∈ A, t ∈ G) ∧
  ∀ z ∈ dom F, (∃ a ∈ O, ∃ b ∈ O, z = ZFSet.pair a b) →
    (∃ A ∈ ran F, ZFSet.pair z A ∈ F ∧ ∃ t ∈ A, t ∈ G) → z ∈ R

theorem valueRaw_def (R F G O : ℕ) : PureFormula (fun (_ : Set ZFSet.{u}) ρ ↦
    ValueRaw (ρ R) (ρ F) (ρ G) (ρ O)) := by
  have h1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ a ∈ ρ (O + 1), ∃ b ∈ ρ (O + 1),
      ρ 0 = ZFSet.pair a b) :=
    PureDelta0.bex (O + 1) (PureDelta0.bex (O + 2) (PureDelta0.isPair 1 0 2))
  have h2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ A ∈ ran (ρ (F + 1)),
      ZFSet.pair (ρ 0) A ∈ ρ (F + 1) ∧ ∃ t ∈ A, t ∈ ρ (G + 1)) :=
    PureDelta0.bex_ran (F + 1) ((PureDelta0.pair_mem 1 0 (F + 2)).and
      (PureDelta0.bex 0 (PureDelta0.mem 0 (G + 3))))
  exact ((PureDelta0.ball R (h1.and h2)).and
    (PureDelta0.ball_dom F (h1.imp (h2.imp (PureDelta0.mem 0 (R + 1)))))).toPureFormula

theorem valueRaw_iff {M : Set ZFSet.{u}} [TransitiveModel M] {R F G : ZFSet.{u}}
    (hF : F ∈ fsNicePreorders M) : ValueRaw R F G (aleph1In M) ↔ R = fsEvalRel M F G := by
  have hs := FSBook.mem_evalRel_iff (G := G) hF
  constructor
  · rintro ⟨h1, h2⟩
    ext z
    refine Iff.trans ?_ (hs z).symm
    exact ⟨h1 z, fun ⟨h3, A, hA, h4, h5⟩ ↦ h2 z (mem_dom.mpr ⟨A, h4⟩) h3 ⟨A, hA, h4, h5⟩⟩
  · rintro rfl
    exact ⟨fun z hz ↦ (hs z).mp hz, fun z _ h1 h2 ↦ (hs z).mpr ⟨h1, h2⟩⟩

private theorem exists_formula_filter {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hΦ : PureFormula Φ) : ∃ φ : ZFFormula, ∀ (M : Set ZFSet.{u}) [TransitiveModel M]
      (T : Set ZFSet.{u}), IsTransitiveClass T → ∀ F ∈ T, F ∈ fsNicePreorders M → ∀ G ∈ T,
        aleph1In M ∈ T → ∀ p ∈ T, fsEvalRel M F G ∈ T →
          (Realize T φ (FSBook.env' F G (aleph1In M) p) ↔
            Φ T (stageEnv (fsEvalRel M F G) G (aleph1In M) p)) := by
  obtain ⟨φ, h⟩ := ((valueRaw_def.{u} 0 1 2 3).and
    (hΦ.reindex (fun | 0 => 0 | 1 => 2 | 2 => 3 | _ => 4))).ex
  refine ⟨φ, fun M _ T hT F hF hFn G hG hO p hp hR ↦ ?_⟩
  rw [h T hT _ (FSBook.env'_mem hF hG hO hp)]
  have he (S : ZFSet.{u}) : (envCons S (FSBook.env' F G (aleph1In M) p)) ∘
      (fun | 0 => 0 | 1 => 2 | 2 => 3 | _ => 4 : ℕ → ℕ) = stageEnv S G (aleph1In M) p := by
    funext i
    match i with
    | 0 => rfl
    | 1 => rfl
    | 2 => rfl
    | _ + 3 => rfl
  constructor
  · rintro ⟨S, -, hS, hc⟩
    rw [he] at hc
    exact (valueRaw_iff hFn).mp hS ▸ hc
  · exact fun hc ↦ ⟨_, hR, (valueRaw_iff hFn).mpr rfl, by rwa [he]⟩

/-- If in every iteration each stage has a relation on `ω₁` with a first-order property of the
generic filter, the ordinal of the stage and a parameter, then some iteration uses relations with
this property. -/
theorem exists_generic_book (M : CTM.{u}) {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hΦ : PureFormula Φ) {c : ZFSet.{u}} (hc : c ∈ M.carrier)
    (hex : ∀ (B : Book M) (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (B.poset (B.index_lt hα)) K), ∃ R ∈ (M.extend _ hK).carrier,
        R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
        Φ (M.extend _ hK).carrier (stageEnv R (genericSet (B.poset (B.index_lt hα)) K)
          (aleph1In M.carrier) (ZFSet.pair α c))) :
    ∃ B : Book M, ∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (B.poset (B.index_lt hα)) K),
        Φ (M.extend _ hK).carrier (stageEnv (B.rel hα K) (genericSet (B.poset (B.index_lt hα)) K)
          (aleph1In M.carrier) (ZFSet.pair α c)) := by
  obtain ⟨φ, hφ⟩ := exists_formula_filter hΦ
  have hNM : fsNicePreorders M.carrier ∈ M.carrier := fsNicePreorders_mem
  have hP : Definable3 M.carrier (fun α l F ↦
      FSBook.Loc M.carrier φ (ZFSet.pair α c) α l ∅ F) :=
    (FSBook.definable_loc_pair (M := M.carrier) φ hc 0 1 2 0).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨C, hC, hu, hs⟩ := FSBook.exists_choice (M := M.carrier) hNM FSBook.empty_nice hP
  obtain ⟨book, hb, hbf, hbC⟩ := b3_exists_dynamic_fsBook hC hu
  let B : Book M := ⟨book, hb, hbf⟩
  refine ⟨B, fun α hα ↦ ?_⟩
  have hpM := pair_mem (trans aleph2In_mem hα) hc
  have hreal (K : Set ZFSet.{u}) (hK : IsGeneric (B.poset (B.index_lt hα)) K) (F : ZFSet.{u})
      (hF : F ∈ fsNicePreorders M.carrier) : Realize (M.extend _ hK).carrier φ
        (FSBook.env' F (genericSet (B.poset (B.index_lt hα)) K) (aleph1In M.carrier)
          (ZFSet.pair α c)) ↔ Φ (M.extend _ hK).carrier (stageEnv (fsEvalRel M.carrier F
            (genericSet (B.poset (B.index_lt hα)) K)) (genericSet (B.poset (B.index_lt hα)) K)
              (aleph1In M.carrier) (ZFSet.pair α c)) := by
    have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have hG : genericSet (B.poset (B.index_lt hα)) K ∈ (M.extend _ hK).carrier :=
      genericSet_mem_genericExtension _ hK.toIsFilter
    exact hφ M.carrier _ (trans (M := (M.extend _ hK).carrier)) F (hs (trans hNM hF)) hF _ hG
      (hs aleph1In_mem) _ (hs hpM) (fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hs hF hG)
  have hF := apply_mem_codomain hbf hα
  have hl := hs _ _ _ (hbC α hα) (FSBook.exists_loc_of_realize M φ hpM hb hbf hα
    (Q := fun K hK R ↦ Φ (M.extend _ hK).carrier (stageEnv R
      (genericSet (B.poset (B.index_lt hα)) K) (aleph1In M.carrier) (ZFSet.pair α c)))
        hreal (hex B α hα))
  exact fun K hK ↦ (hreal K hK _ hF).mp ((FSBook.loc_iff_realize M hb hbf hpM hF hα).mp hl K hK)

end TopologyByExample.IndependentSplitting

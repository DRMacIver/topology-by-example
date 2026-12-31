/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerIteration.Book
public import TopologyByExample.Forcing.MixedIteration.Rule
public import TopologyByExample.Forcing.QSetIteration.Stage
import TopologyByExample.Forcing.Definability.Choice

/-!
# Iterations whose iterands are defined from the generic filter

A finite support iteration of length `ω₂` can use at each stage `α` a relation on `ω₁` which is
defined by a fixed first-order formula from the generic filter of the stage `α`, the ordinal `α` and
a parameter in the ground model, if such a relation always exists.

This file was written by Claude (Anthropic's AI model) and extended by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel Forcing.ZFFormula

/-- The assignment `R, G, O, p, p, …`. -/
def stageEnv (R G O p : ZFSet.{u}) : ℕ → ZFSet.{u} :=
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

theorem exists_formula_filter {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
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

end TopologyByExample.IndependentSplitting

namespace TopologyByExample.Forcing.Book

open TransitiveModel IndependentSplitting

variable {M : CTM.{u}}

/-- A rule specifying the order in terms of the earlier generic filter. -/
def FilterRule (Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop) (c : ZFSet.{u}) :
    Rule M := fun B _ F α hα ↦
  ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K, Φ (M.extend _ hK).carrier
    (stageEnv (B.listed (B.index_lt hα) F K)
      (genericSet (B.poset (B.index_lt hα)) K) (aleph1In M.carrier) (ZFSet.pair α c))

/-- If the description has a solution at each stage then its rule is followable. -/
theorem followable_filter {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hΦ : PureFormula Φ) {c : ZFSet.{u}} (hc : c ∈ M.carrier)
    (hex : ∀ (B : Book M) (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (B.poset (B.index_lt hα)) K), ∃ R ∈ (M.extend _ hK).carrier,
        R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
        Φ (M.extend _ hK).carrier (stageEnv R (genericSet (B.poset (B.index_lt hα)) K)
          (aleph1In M.carrier) (ZFSet.pair α c))) :
    (FilterRule (M := M) Φ c).Followable := by
  obtain ⟨φ, hφ⟩ := exists_formula_filter hΦ
  have real (B : Book M) (α) (hα : α ∈ aleph2In M.carrier) K
      (hK : IsGeneric (B.poset (B.index_lt hα)) K) F (hF : F ∈ fsNicePreorders M.carrier) :=
    have hm : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    hφ M.carrier _ (trans (M := (M.extend _ hK).carrier)) F (hm (trans fsNicePreorders_mem hF))
      hF _ (genericSet_mem_genericExtension _ hK.toIsFilter) (hm aleph1In_mem)
      _ (hm (pair_mem (trans aleph2In_mem hα) hc)) (B.listed_mem (B.index_lt hα) hF hK)
  have loc (B : Book M) (F) (hF : F ∈ fsNicePreorders M.carrier) α
      (hα : α ∈ aleph2In M.carrier) :=
    (FSBook.loc_iff_realize (φ := φ) M B.mem B.func
      (pair_mem (trans aleph2In_mem hα) hc) hF hα).trans
        (forall₂_congr fun K hK ↦ real B α hα K hK F hF)
  refine ⟨⟨fun _ α l F ↦ FSBook.Loc M.carrier φ (ZFSet.pair α c) α l ∅ F,
    FSBook.definable_loc_pair φ hc 1 2 3 1, fun B _ _ F hF α hα ↦ loc B F hF α hα⟩,
    fun B _ _ α hα ↦ ?_⟩
  obtain ⟨F, hF, h⟩ := FSBook.exists_loc_of_realize M φ (pair_mem (trans aleph2In_mem hα) hc)
    B.mem B.func hα (Q := fun K hK R ↦ Φ (M.extend _ hK).carrier (stageEnv R
      (genericSet (B.poset (B.index_lt hα)) K) (aleph1In M.carrier) (ZFSet.pair α c)))
    (real B α hα) (hex B α hα)
  exact ⟨F, hF, (loc B F hF α hα).mp h⟩

/-- Reserve a given set of stages for one rule and use another rule elsewhere. -/
theorem Rule.Followable.on_stages {T L : Rule M} (hT : T.Followable) (hL : L.Followable)
    {D : ZFSet.{u}} (hd : D ∈ M.carrier) :
    Rule.Followable fun B F₀ F α hα ↦
      (α ∈ D → T B F₀ F α hα) ∧ (α ∉ D → L B F₀ F α hα) := by
  have h := isRule_stage (M := M) (D := fun α ↦ α ∈ D) (by zfdef)
  refine ⟨(h.imp hT.isRule).and (h.not.imp hL.isRule), fun B F₀ hF₀ α hα ↦ ?_⟩
  by_cases he : α ∈ D
  · obtain ⟨F, hF, h⟩ := hT.exists_name B F₀ hF₀ α hα
    exact ⟨F, hF, fun _ ↦ h, fun hn ↦ (hn he).elim⟩
  obtain ⟨F, hF, h⟩ := hL.exists_name B F₀ hF₀ α hα
  exact ⟨F, hF, fun hn ↦ (he hn).elim, fun _ ↦ h⟩

/-- A list of names for the stages where the rule ignores its input. -/
theorem exists_list (M : CTM.{u}) : ∃ raw ∈ M.carrier,
    ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) raw := by
  obtain ⟨raw, hr, hrf, -⟩ := exists_selector_of_definable (M := M.carrier) aleph2In_mem
    fsNicePreorders_mem (P := fun _ _ ↦ True) (by zfdef) fun _ _ ↦ ⟨_, FSBook.empty_nice, trivial⟩
  exact ⟨raw, hr, hrf⟩

/-- Follow a rule without bookkeeping. -/
theorem Rule.Followable.exists_book {L : Rule M} (h : L.Followable) :
    ∃ B : Book M, ∀ α, ∀ hα : α ∈ aleph2In M.carrier, ∃ F₀ ∈ fsNicePreorders M.carrier,
      L B F₀ (apply B.f α) α hα := by
  obtain ⟨raw, hr, hrf⟩ := exists_list M
  obtain ⟨B, hb⟩ := exists_ruled_book h.isRule hr hrf
  exact ⟨B, fun α hα ↦
    let hF := apply_mem_codomain hrf hα
    ⟨_, hF, hb α hα (h.exists_name B _ hF α hα)⟩⟩

end TopologyByExample.Forcing.Book

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel

/-- Use the filter rule at all stages. -/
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
  obtain ⟨B, hB⟩ := (Book.followable_filter hΦ hc hex).exists_book
  exact ⟨B, fun α hα ↦ (hB α hα).choose_spec.2⟩

end TopologyByExample.IndependentSplitting

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerIteration.Book
public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.QSetIteration.Stage
import TopologyByExample.Forcing.Iteration.FiniteSupport.SouslinTree
import TopologyByExample.Forcing.Iteration.Listing
import TopologyByExample.Forcing.TestSystems.Tables

/-!
# Iterations which follow rules

A finite support iteration of length `ω₂` is often built from a list of names for relations on
`ω₁`: at each stage the iterand is chosen by a rule which depends on the listed name and on the
earlier stages. Here a rule is a relation between the listed name and the name for the iterand
which the ground model can define from the order of the earlier stages (`Book.IsRule`). First-order
properties of the two relations give rules (`Book.isRule_companion`, `Book.isRule_has`), and the
rules are closed under propositional connectives.

There is an iteration which follows a given rule at each stage at which this is possible
(`Book.exists_ruled_book`). If `ω₁` has at most `ℵ₂` subsets and finitely many rules can always be
followed, then there is an iteration which follows one of the rules at each stage, and which follows
each of them for each listed name at arbitrarily late stages (`Book.exists_kinds_book`).

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The continuum hypothesis holds at each proper stage of a finite support iteration of length `ω₂`
over a model of it. -/
theorem FSBook.stage_ch (M : CTM.{u}) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hCH : CHIn M.carrier) {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (FSBook.before M hb hbf hα) K) :
    aleph1In (M.extend _ hK).carrier = aleph1In M.carrier ∧ CHIn (M.extend _ hK).carrier := by
  exact ⟨ccc_aleph1In_eq M _ (fsIter_hasCCC M hb hbf α (ZFSet.mem_insert_of_mem _ hα)) hK,
    fsIter_chIn M hb hbf hα hCH hK⟩

namespace Book

variable {M : CTM.{u}}

/-- The relation on `ω₁` which the name `F` denotes in the extension by the first `α` stages. -/
@[expose] noncomputable def listed (B : Book M) {α : ZFSet.{u}} (hα : B.Index α)
    (F : ZFSet.{u}) (K : Set ZFSet.{u}) : ZFSet.{u} :=
  fsEvalRel M.carrier F (genericSet (B.poset hα) K)

/-- A name denotes a relation of the extension. -/
theorem listed_mem (B : Book M) {α F : ZFSet.{u}} (hα : B.Index α)
    (hF : F ∈ fsNicePreorders M.carrier) {K : Set ZFSet.{u}} (hK : IsGeneric (B.poset hα) K) :
    B.listed hα F K ∈ (M.extend _ hK).carrier :=
  fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) (subset_genericExtension _ hK.one_mem) hF
    (genericSet_mem_genericExtension _ hK.toIsFilter)

theorem listed_subset (B : Book M) {α : ZFSet.{u}} (hα : B.Index α) (F : ZFSet.{u})
    (K : Set ZFSet.{u}) :
    B.listed hα F K ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) := by
  unfold listed fsEvalRel
  exact ZFSet.sep_subset

/-- A relation between a listed name `F₀` and a name `F` for the iterand at the stage `α` of an
iteration. The arguments are the iteration, `F₀`, `F` and `α`. -/
abbrev Rule (M : CTM.{u}) :=
  ∀ (_ : Book M) (_ _ α : ZFSet.{u}), α ∈ aleph2In M.carrier → Prop

/-- The ground model can define the rule from the order of the earlier stages. -/
@[expose] def IsRule (L : Rule M) : Prop :=
  ∃ P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop,
    DefinablePred M.carrier (fun ρ ↦ P (ρ 0) (ρ 1) (ρ 2) (ρ 3)) ∧
    ∀ B : Book M, ∀ F₀ ∈ fsNicePreorders M.carrier, ∀ F ∈ fsNicePreorders M.carrier,
      ∀ α, ∀ hα : α ∈ aleph2In M.carrier, P F₀ α (fsIterLe M.carrier B.f α) F ↔ L B F₀ F α hα

namespace IsRule

variable {L T : Rule M}

theorem and (h : IsRule L) (h' : IsRule T) :
    IsRule fun B F₀ F α hα ↦ L B F₀ F α hα ∧ T B F₀ F α hα :=
  let ⟨P, hP, h⟩ := h
  let ⟨P', hP', h'⟩ := h'
  ⟨fun F₀ α l F ↦ P F₀ α l F ∧ P' F₀ α l F, hP.and hP',
    fun B F₀ hF₀ F hF α hα ↦ and_congr (h B F₀ hF₀ F hF α hα) (h' B F₀ hF₀ F hF α hα)⟩

theorem not (h : IsRule L) : IsRule fun B F₀ F α hα ↦ ¬ L B F₀ F α hα :=
  let ⟨P, hP, h⟩ := h
  ⟨fun F₀ α l F ↦ ¬ P F₀ α l F, hP.not, fun B F₀ hF₀ F hF α hα ↦ not_congr (h B F₀ hF₀ F hF α hα)⟩

theorem congr (h : IsRule L) (h' : ∀ B : Book M, ∀ F₀ ∈ fsNicePreorders M.carrier,
    ∀ F ∈ fsNicePreorders M.carrier, ∀ α hα, L B F₀ F α hα ↔ T B F₀ F α hα) : IsRule T :=
  let ⟨_, hP, h⟩ := h
  ⟨_, hP, fun B F₀ hF₀ F hF α hα ↦ (h B F₀ hF₀ F hF α hα).trans (h' B F₀ hF₀ F hF α hα)⟩

theorem imp (h : IsRule L) (h' : IsRule T) :
    IsRule fun B F₀ F α hα ↦ L B F₀ F α hα → T B F₀ F α hα :=
  (h.and h'.not).not.congr fun _ _ _ _ _ _ _ ↦ by tauto

theorem or (h : IsRule L) (h' : IsRule T) :
    IsRule fun B F₀ F α hα ↦ L B F₀ F α hα ∨ T B F₀ F α hα :=
  (h.not.imp h').congr fun _ _ _ _ _ _ _ ↦ by tauto

/-- A condition on the iterand gives a condition on the listed name. -/
theorem self (h : IsRule L) : IsRule fun B F₀ _ α hα ↦ L B F₀ F₀ α hα :=
  let ⟨P, hP, h⟩ := h
  ⟨fun F₀ α l _ ↦ P F₀ α l F₀, hP.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | _ => 0),
    fun B F₀ hF₀ _ _ α hα ↦ h B F₀ hF₀ F₀ hF₀ α hα⟩

theorem forall_fin : ∀ {n : ℕ} {L : Fin n → Rule M}, (∀ i, IsRule (L i)) →
    IsRule fun B F₀ F α hα ↦ ∀ i, L i B F₀ F α hα
  | 0, _, _ => ⟨fun F₀ _ _ _ ↦ F₀ = F₀, DefinablePred.eq nonempty 0 0, fun _ _ _ _ _ _ _ ↦
      ⟨fun _ i ↦ i.elim0, fun _ ↦ rfl⟩⟩
  | _ + 1, L, h => ((h 0).and (forall_fin fun i ↦ h i.succ)).congr fun B F₀ _ F _ α hα ↦
      (Fin.forall_fin_succ (P := fun i ↦ L i B F₀ F α hα)).symm

/-- A rule depends only on the order of the earlier stages. -/
theorem of_eq (h : IsRule L) {B B' : Book M} {F₀ F α : ZFSet.{u}}
    (he : fsIterLe M.carrier B'.f α = fsIterLe M.carrier B.f α)
    (hF₀ : F₀ ∈ fsNicePreorders M.carrier) (hF : F ∈ fsNicePreorders M.carrier)
    (hα : α ∈ aleph2In M.carrier) (hL : L B' F₀ F α hα) : L B F₀ F α hα :=
  let ⟨_, _, h⟩ := h
  (h B F₀ hF₀ F hF α hα).mp (he ▸ (h B' F₀ hF₀ F hF α hα).mpr hL)

end IsRule

theorem isRule_eq : IsRule fun (_ : Book M) F₀ F _ _ ↦ F = F₀ :=
  ⟨fun F₀ _ _ F ↦ F = F₀, DefinablePred.eq nonempty 3 0, fun _ _ _ _ _ _ _ ↦ Iff.rfl⟩

/-- A definable condition on the stage. -/
theorem isRule_stage {D : ZFSet.{u} → Prop} (hD : Definable1 M.carrier D) :
    IsRule fun (_ : Book M) _ _ α _ ↦ D α :=
  ⟨fun _ α _ _ ↦ D α, DefinablePred.reindex hD (fun _ ↦ 1), fun _ _ _ _ _ _ _ ↦ Iff.rfl⟩

private theorem realize_pair {Θ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΘ : PureFormula Θ) :
    ∃ θ : ZFFormula, ∀ (B : Book M) {F₀ F α c : ZFSet.{u}}, F₀ ∈ fsNicePreorders M.carrier →
      F ∈ fsNicePreorders M.carrier → c ∈ M.carrier → ∀ (hα : B.Index α) (K : Set ZFSet.{u})
        (hK : IsGeneric (B.poset hα) K), Realize (M.extend _ hK).carrier θ (env4 F
          (genericSet (B.poset hα) K) (aleph1In M.carrier) (ZFSet.pair F₀ c)) ↔
            Θ (M.extend _ hK).carrier (env4 (B.listed hα F K) (B.listed hα F₀ K)
              (aleph1In M.carrier) c) := by
  obtain ⟨θ, hθ⟩ := FSBook.exists_formula_pair hΘ
  refine ⟨θ, fun B F₀ F α c hF₀ hF hc hα K hK ↦ ?_⟩
  have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hN {F : ZFSet.{u}} (hF : F ∈ fsNicePreorders M.carrier) := trans fsNicePreorders_mem hF
  exact hθ _ (trans (M := (M.extend _ hK).carrier)) F (hs (hN hF)) F₀ (hs (hN hF₀)) _
    (genericSet_mem_genericExtension _ hK.toIsFilter) _ (hs aleph1In_mem) c (hs hc)
    (hs (pair_mem (hN hF₀) hc)) _ (B.listed_mem hα hF hK) _ (B.listed_mem hα hF₀ hK)
    (FSBook.mem_evalRel_iff hF) (FSBook.mem_evalRel_iff hF₀)

/-- The relation `F` at the stage is a companion of the listed relation in the sense of `Θ`. -/
@[expose] def CompanionRule (Θ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop) (c : ZFSet.{u}) :
    Rule M :=
  fun B F₀ F _ hα ↦ ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K, Θ (M.extend _ hK).carrier
    (env4 (B.listed (B.index_lt hα) F K) (B.listed (B.index_lt hα) F₀ K) (aleph1In M.carrier)
      c)

/-- The relation `F` at the stage has the property `Φ`. -/
@[expose] def Has (Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop) (p : ZFSet.{u}) : Rule M :=
  fun B _ F _ hα ↦ FSBook.Always M B.mem B.func Φ p F hα

/-- The rule is definable, and it can be followed at each stage of each iteration. -/
structure Rule.Followable (L : Rule M) : Prop where
  isRule : IsRule L
  exists_name : ∀ B : Book M, ∀ F₀ ∈ fsNicePreorders M.carrier, ∀ α,
    ∀ hα : α ∈ aleph2In M.carrier, ∃ F ∈ fsNicePreorders M.carrier, L B F₀ F α hα

theorem Rule.Followable.congr {L T : Rule M} (h : L.Followable) (h' : ∀ B : Book M,
    ∀ F₀ ∈ fsNicePreorders M.carrier, ∀ F ∈ fsNicePreorders M.carrier, ∀ α hα,
      L B F₀ F α hα ↔ T B F₀ F α hα) : T.Followable :=
  ⟨h.isRule.congr h', fun B F₀ hF₀ α hα ↦
    let ⟨F, hF, hL⟩ := h.exists_name B F₀ hF₀ α hα
    ⟨F, hF, (h' B F₀ hF₀ F hF α hα).mp hL⟩⟩

variable {Θ Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} {c p : ZFSet.{u}}

theorem isRule_companion (hΘ : PureFormula Θ) (hc : c ∈ M.carrier) :
    IsRule (CompanionRule (M := M) Θ c) :=
  let ⟨θ, hθ⟩ := realize_pair (M := M) hΘ
  ⟨fun F₀ α l F ↦ FSBook.Loc M.carrier θ (ZFSet.pair F₀ c) α l ∅ F,
    FSBook.definable_loc_pair θ hc 1 2 3 0, fun B _ hF₀ _ hF _ hα ↦
      (FSBook.loc_iff_realize M B.mem B.func (pair_mem (trans fsNicePreorders_mem hF₀) hc) hF
        hα).trans (forall₂_congr fun K hK ↦ hθ B hF₀ hF hc (B.index_lt hα) K hK)⟩

theorem isRule_has (hΦ : PureFormula Φ) (hp : p ∈ M.carrier) : IsRule (Has (M := M) Φ p) :=
  let ⟨φ, hφ⟩ := FSBook.exists_formula hΦ
  ⟨fun _ α l F ↦ FSBook.Loc M.carrier φ p α l ∅ F,
    ((FSBook.definable_loc φ hp 2 3 0 4).spec (empty_mem M.carrier)).of_iff fun _ _ ↦ Iff.rfl,
    fun B _ _ _ hF _ hα ↦ FSBook.loc_iff M B.mem B.func hφ hp hF hα⟩

/-- If each relation of each intermediate model has a companion, then there are names for
companions. -/
theorem followable_companion (hΘ : PureFormula Θ) (hc : c ∈ M.carrier)
    (hex : ∀ (B : Book M) (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (B.poset (B.index_lt hα)) K), ∀ S ∈ (M.extend _ hK).carrier,
        S ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) →
        ∃ R ∈ (M.extend _ hK).carrier, R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
          Θ (M.extend _ hK).carrier (env4 R S (aleph1In M.carrier) c)) :
    (CompanionRule (M := M) Θ c).Followable := by
  refine ⟨isRule_companion hΘ hc, fun B F₀ hF₀ α hα ↦ ?_⟩
  obtain ⟨θ, hθ⟩ := realize_pair (M := M) hΘ
  have hcM := pair_mem (trans fsNicePreorders_mem hF₀) hc
  obtain ⟨F, hF, h⟩ := FSBook.exists_loc_of_realize M θ hcM B.mem B.func hα
    (Q := fun K hK R ↦ Θ (M.extend _ hK).carrier
      (env4 R (B.listed (B.index_lt hα) F₀ K) (aleph1In M.carrier) c))
    (fun K hK F hF ↦ hθ B hF₀ hF hc (B.index_lt hα) K hK) fun K hK ↦
      hex B α hα K hK _ (B.listed_mem _ hF₀ hK) (B.listed_subset _ _ _)
  exact ⟨F, hF, fun K hK ↦ (hθ B hF₀ hF hc (B.index_lt hα) K hK).mp
    ((FSBook.loc_iff_realize M B.mem B.func hcM hF hα).mp h K hK)⟩

/-- If each intermediate model has a relation with the property `Φ`, then there are names for such
relations. -/
theorem followable_has (hΦ : PureFormula Φ) (hp : p ∈ M.carrier)
    (hex : ∀ (B : Book M) (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (B.poset (B.index_lt hα)) K), ∃ R ∈ (M.extend _ hK).carrier,
        R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
          Φ (M.extend _ hK).carrier (FSBook.env R (aleph1In M.carrier) p)) :
    (Has (M := M) Φ p).Followable :=
  ⟨isRule_has hΦ hp, fun B _ _ α hα ↦
    let ⟨_, hφ⟩ := FSBook.exists_formula hΦ
    let ⟨F, hF, h⟩ := FSBook.exists_loc M hφ hp B.mem B.func hα (hex B α hα)
    ⟨F, hF, (FSBook.loc_iff M B.mem B.func hφ hp hF hα).mp h⟩⟩

/-- The rule which uses the listed name itself if this satisfies `T`, and follows `L` otherwise. -/
@[expose] def Rule.keep (T L : Rule M) : Rule M := fun B F₀ F α hα ↦
  (T B F₀ F₀ α hα ∧ F = F₀) ∨ (¬ T B F₀ F₀ α hα ∧ L B F₀ F α hα)

theorem Rule.keep_or {T L : Rule M} {B : Book M} {F₀ F α : ZFSet.{u}}
    {hα : α ∈ aleph2In M.carrier} (h : T.keep L B F₀ F α hα) :
    T B F₀ F α hα ∨ L B F₀ F α hα := by
  obtain ⟨h, rfl⟩ | ⟨-, h⟩ := h
  exacts [.inl h, .inr h]

theorem Rule.Followable.keep {T L : Rule M} (hL : L.Followable) (hT : IsRule T) :
    (T.keep L).Followable := by
  refine ⟨(hT.self.and isRule_eq).or (hT.self.not.and hL.isRule), fun B F₀ hF₀ α hα ↦ ?_⟩
  by_cases h : T B F₀ F₀ α hα
  · exact ⟨F₀, hF₀, .inl ⟨h, rfl⟩⟩
  · obtain ⟨F, hF, h'⟩ := hL.exists_name B F₀ hF₀ α hα
    exact ⟨F, hF, .inr ⟨h, h'⟩⟩

/-- **Iterations which follow a rule.** For each list of names there is an iteration which follows
the rule at each stage at which this is possible. -/
theorem exists_ruled_book {L : Rule M} (h : IsRule L) {raw : ZFSet.{u}} (hr : raw ∈ M.carrier)
    (hrf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) raw) :
    ∃ B : Book M, ∀ α, ∀ hα : α ∈ aleph2In M.carrier,
      (∃ F ∈ fsNicePreorders M.carrier, L B (apply raw α) F α hα) →
        L B (apply raw α) (apply B.f α) α hα := by
  obtain ⟨P, hP, hL⟩ := h
  have hGood : Definable3 M.carrier fun α l F ↦ ∃ F₀ ∈ fsNicePreorders M.carrier,
      ZFSet.pair α F₀ ∈ raw ∧ P F₀ α l F :=
    (DefinablePred.bex_const trans fsNicePreorders_mem
      ((Delta0Pred.pair_mem_const trans nonempty hr 1 0).toDefinable.and hP)).of_iff
        fun _ _ ↦ Iff.rfl
  obtain ⟨C, hC, hu, hs⟩ := FSBook.exists_choice fsNicePreorders_mem FSBook.empty_nice hGood
  obtain ⟨f, hf, hff, hfC⟩ := exists_dynamic_fsBook hC hu
  have hri := isFunction_of_isFunc hrf
  refine ⟨⟨f, hf, hff⟩, fun α hα ⟨F, hF, h⟩ ↦ ?_⟩
  have hF₀ := apply_mem_codomain hrf hα
  have hraw := pair_apply_mem hri ((dom_eq_of_isFunc hrf).symm ▸ hα)
  obtain ⟨F₀, -, hr₀, h'⟩ := hs _ _ _ (hfC α hα)
    ⟨F, hF, _, hF₀, hraw, (hL ⟨f, hf, hff⟩ _ hF₀ F hF α hα).mpr h⟩
  obtain rfl := hri.2 _ _ _ hr₀ hraw
  exact (hL ⟨f, hf, hff⟩ _ hF₀ _ (apply_mem_codomain hff hα) α hα).mp h'

/-- A list which is given at the successors by `a` and elsewhere by `b`. -/
private theorem exists_shifted_listing {N : Set ZFSet.{u}} [TransitiveModel N]
    {X a b : ZFSet.{u}} (hX : X ∈ N) (ha : a ∈ N) (haf : ZFSet.IsFunc (aleph2In N) X a)
    (hb : b ∈ N) (hbf : ZFSet.IsFunc (aleph2In N) X b) :
    ∃ f ∈ N, ZFSet.IsFunc (aleph2In N) X f ∧
      (∀ γ, insert γ γ ∈ aleph2In N → apply f (insert γ γ) = apply a γ) ∧
      ∀ α ∈ aleph2In N, (∀ γ ∈ α, α ≠ insert γ γ) → apply f α = apply b α := by
  obtain ⟨f, hf, hff, h⟩ := exists_selector_of_definable (aleph2In_mem (M := N)) hX
    (P := fun α x ↦ (∃ γ ∈ α, α = insert γ γ ∧ ZFSet.pair γ x ∈ a) ∨
      ((∀ γ ∈ α, α ≠ insert γ γ) ∧ ZFSet.pair α x ∈ b))
    ((((PureDelta0.bex 0 ((PureDelta0.isSucc 0 1).and (PureDelta0.pair_mem 0 2 3))).or
      ((PureDelta0.ball 0 (PureDelta0.isSucc 0 1).not).and
        (PureDelta0.pair_mem 0 1 3))).toDefinable2 (M := N) [a, b] (by simpa using ⟨ha, hb⟩)).of_iff
          fun _ _ ↦ Iff.rfl) fun α hα ↦ by
    by_cases hs : ∃ γ ∈ α, α = insert γ γ
    · obtain ⟨γ, hγ, he⟩ := hs
      have hγ2 := isOrdinal_aleph2In.isTransitive _ hα hγ
      exact ⟨_, apply_mem_codomain haf hγ2, .inl ⟨γ, hγ, he, pair_apply_mem_of_isFunc haf hγ2⟩⟩
    · exact ⟨_, apply_mem_codomain hbf hα,
        .inr ⟨fun γ hγ he ↦ hs ⟨γ, hγ, he⟩, pair_apply_mem_of_isFunc hbf hα⟩⟩
  refine ⟨f, hf, hff, fun γ hγ ↦ ?_, fun α hα hn ↦ ?_⟩
  · obtain ⟨δ, -, hδ, h⟩ | ⟨hn, -⟩ := h _ hγ
    · exact (apply_eq_of_mem (isFunction_of_isFunc haf) (eq_of_insert_self_eq hδ ▸ h)).symm
    · exact (hn γ (ZFSet.mem_insert _ _) rfl).elim
  · obtain ⟨γ, hγ, he, -⟩ | ⟨-, h⟩ := h α hα
    · exact (hn γ hγ he).elim
    · exact (apply_eq_of_mem (isFunction_of_isFunc hbf) h).symm

/-- **Iterations with several kinds of iterands and reserved pairs of stages.**
Use `T` at every limit and `L 0` at its successor with the same input. All the rules
`L i` receive all inputs cofinally often. -/
theorem exists_kinds_book_reserved_pair (hpow : HasInjectionIn M.carrier
      (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier))
    {n : ℕ} [NeZero n] {L : Fin n → Rule M} (h : ∀ i, (L i).Followable) {T : Rule M}
    (hT : T.Followable) {rst : ZFSet.{u}} (hs : rst ∈ M.carrier)
    (hsf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) rst) :
    ∃ B : Book M,
      (∀ α, ∀ hα : α ∈ aleph2In M.carrier, (∀ γ ∈ α, α ≠ insert γ γ) →
        T B (apply rst α) (apply B.f α) α hα) ∧
      (∀ α, ∀ hα : α ∈ aleph2In M.carrier, (∀ γ ∈ α, α ≠ insert γ γ) →
        L 0 B (apply rst α) (apply B.f (insert α α)) _ (isLimitOrdinal_aleph2In.2.2 α hα)) ∧
      (∀ α, ∀ hα : α ∈ aleph2In M.carrier, ¬ (∀ γ ∈ α, α ≠ insert γ γ) → ∃ i,
        ∃ F₀ ∈ fsNicePreorders M.carrier, L i B F₀ (apply B.f α) α hα) ∧
      ∀ i, ∀ F₀ ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier, ∃ α,
        ∃ hα : α ∈ aleph2In M.carrier, α₀ ∈ α ∧ L i B F₀ (apply B.f α) α hα := by
  have hn : zfNat.{u} n ⊆ ZFSet.omega := fun x hx ↦
    let ⟨m, _, h⟩ := mem_zfNat_nat_iff.mp hx
    h ▸ zfNat_mem_omega m
  have hN : zfNat.{u} n ∈ M.carrier := trans omega_mem (zfNat_mem_omega n)
  obtain ⟨a, ha, t, ht, haf, htf, hh⟩ := exists_tagged_listing fsNicePreorders_mem
    FSBook.empty_nice (hasInjectionIn_fsNicePreorders_aleph2_of_pow1To2 hpow) hN
    (zfNat_mem_iff.mpr (NeZero.pos n))
    (hasInjectionIn_of_subset hN fun _ h ↦ omega_subset_alephNatIn 2 (hn h))
  obtain ⟨z, hz, hzf, hz0⟩ := exists_selector_of_definable aleph2In_mem hN
    (P := fun _ x ↦ x = zfNat 0) (((PureDelta0.eq 1 2).toDefinable2 (M := M.carrier)
      [zfNat 0] (by simp [trans (M := M.carrier) omega_mem (zfNat_mem_omega 0)])).of_iff
        fun _ _ ↦ Iff.rfl) fun _ _ ↦ ⟨_, zfNat_mem_iff.mpr (NeZero.pos n), rfl⟩
  obtain ⟨tag, ht, htf, hts, htl⟩ := exists_shifted_listing hN ht htf hz hzf
  obtain ⟨raw, hr, hrf, hrs, hrl⟩ := exists_shifted_listing fsNicePreorders_mem ha haf hs hsf
  obtain ⟨lst, hl, hlf, hls, hlt⟩ := exists_shifted_listing fsNicePreorders_mem hr hrf hs hsf
  have htu := isFunction_of_isFunc htf
  obtain ⟨B, hB⟩ := exists_ruled_book (((isRule_stage (D := fun α ↦ ∀ γ ∈ α, α ≠ insert γ γ)
    (((PureDelta0.ball 0 (PureDelta0.isSucc 0 1).not).toDefinable1 (M := M.carrier) []
      (by simp)).of_iff fun _ _ ↦ Iff.rfl)).imp hT.isRule).and (.forall_fin fun i ↦
        (isRule_stage (D := fun α ↦ ∃ γ ∈ α, α = insert γ γ ∧ ZFSet.pair γ (zfNat i) ∈ tag)
          (((PureDelta0.bex 0 ((PureDelta0.isSucc 0 1).and
            (PureDelta0.pair_mem 0 2 3))).toDefinable1 (M := M.carrier) [zfNat i, tag]
              (by simpa using ⟨trans omega_mem (zfNat_mem_omega i), ht⟩)).of_iff
                fun _ _ ↦ Iff.rfl)).imp (h i).isRule)) hl hlf
  have hsuc {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) (hα : insert γ γ ∈ aleph2In M.carrier)
      (i : Fin n) (hi : apply tag γ = zfNat i) :
      L i B (apply raw γ) (apply B.f (insert γ γ)) _ hα := by
    rw [← hls γ hα]
    have hi : ZFSet.pair γ (zfNat i) ∈ tag := hi ▸ pair_apply_mem_of_isFunc htf hγ
    obtain ⟨F, hF, hL⟩ := (h i).exists_name B _ (apply_mem_codomain hlf hα) _ hα
    refine (hB _ hα ⟨F, hF, fun hn ↦ (hn γ (ZFSet.mem_insert _ _) rfl).elim, ?_⟩).2 i
      ⟨γ, ZFSet.mem_insert _ _, rfl, hi⟩
    rintro j ⟨δ, -, he, hj⟩
    obtain rfl := eq_of_insert_self_eq he
    obtain rfl : i = j := Fin.ext (zfNat_injective (htu.2 _ _ _ hi hj))
    exact hL
  refine ⟨B, fun α hα hn ↦ ?_, fun α hα hn ↦ ?_, fun α hα hn ↦ ?_, fun i F₀ hF₀ α₀ hα₀ ↦ ?_⟩
  · obtain ⟨F, hF, hL⟩ := hT.exists_name B _ (apply_mem_codomain hlf hα) _ hα
    exact hlt α hα hn ▸ (hB α hα ⟨F, hF, fun _ ↦ hL,
      fun i ⟨γ, hγ, he, _⟩ ↦ (hn γ hγ he).elim⟩).1 hn
  · rw [← hrl α hα hn]
    exact hsuc hα _ 0 ((htl α hα hn).trans (hz0 α hα))
  · push Not at hn
    obtain ⟨γ, hγ, rfl⟩ := hn
    have hγ2 := isOrdinal_aleph2In.isTransitive _ hα hγ
    obtain ⟨i, hi, he⟩ := mem_zfNat_nat_iff.mp (apply_mem_codomain htf hγ2)
    exact ⟨⟨i, hi⟩, _, apply_mem_codomain hrf hγ2, hsuc hγ2 hα _ he⟩
  · obtain ⟨γ, hγ, hαγ, rfl, he⟩ := hh F₀ hF₀ _ (zfNat_mem_iff.mpr i.isLt) α₀ hα₀
    have hδ := isLimitOrdinal_aleph2In.2.2 γ hγ
    rw [← hrs γ hδ]
    exact ⟨_, isLimitOrdinal_aleph2In.2.2 _ hδ,
      ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hαγ), hsuc hδ _ i ((hts γ hδ).trans he)⟩

/-- **Iterations with several kinds of iterands and reserved stages.** Let `ω₁` have at most `ℵ₂`
subsets, and let finitely many rules be given which can always be followed. Then there is an
iteration which follows each of them for each name at arbitrarily late stages, and which follows
a further rule for a given list of names at each stage which is not a successor. -/
theorem exists_kinds_book_reserved (hpow : HasInjectionIn M.carrier
      (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier))
    {n : ℕ} [NeZero n] {L : Fin n → Rule M} (h : ∀ i, (L i).Followable) {T : Rule M}
    (hT : T.Followable) {rst : ZFSet.{u}} (hs : rst ∈ M.carrier)
    (hsf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) rst) :
    ∃ B : Book M,
      (∀ α, ∀ hα : α ∈ aleph2In M.carrier, (∀ γ ∈ α, α ≠ insert γ γ) →
        T B (apply rst α) (apply B.f α) α hα) ∧
      (∀ α, ∀ hα : α ∈ aleph2In M.carrier, ¬ (∀ γ ∈ α, α ≠ insert γ γ) → ∃ i,
        ∃ F₀ ∈ fsNicePreorders M.carrier, L i B F₀ (apply B.f α) α hα) ∧
      ∀ i, ∀ F₀ ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier, ∃ α,
        ∃ hα : α ∈ aleph2In M.carrier, α₀ ∈ α ∧ L i B F₀ (apply B.f α) α hα := by
  obtain ⟨B, hl, -, hs, hv⟩ := exists_kinds_book_reserved_pair hpow h hT hs hsf
  exact ⟨B, hl, hs, hv⟩

/-- **Iterations with several kinds of iterands.** Let `ω₁` have at most `ℵ₂` subsets, and let
finitely many rules be given which can always be followed. Then there is an iteration which follows
one of the rules at each stage, and which follows each of them for each name at arbitrarily late
stages. -/
theorem exists_kinds_book (hpow : HasInjectionIn M.carrier
      (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier))
    {n : ℕ} [NeZero n] {L : Fin n → Rule M} (h : ∀ i, (L i).Followable) :
    ∃ B : Book M,
      (∀ α, ∀ hα : α ∈ aleph2In M.carrier, ∃ i, ∃ F₀ ∈ fsNicePreorders M.carrier,
        L i B F₀ (apply B.f α) α hα) ∧
      ∀ i, ∀ F₀ ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier, ∃ α,
        ∃ hα : α ∈ aleph2In M.carrier, α₀ ∈ α ∧ L i B F₀ (apply B.f α) α hα := by
  obtain ⟨raw, hr, hrf, -⟩ := exists_cofinal_listing fsNicePreorders_mem FSBook.empty_nice
    (hasInjectionIn_fsNicePreorders_aleph2_of_pow1To2 hpow)
  obtain ⟨B, h0, h1, h2⟩ := exists_kinds_book_reserved hpow h (h 0) hr hrf
  refine ⟨B, fun α hα ↦ ?_, h2⟩
  by_cases hn : ∀ γ ∈ α, α ≠ insert γ γ
  exacts [⟨0, _, apply_mem_codomain hrf hα, h0 α hα hn⟩, h1 α hα hn]

/-- **Iterations which keep suitable names.** Suppose that the rule `L₀` and finitely many rules
`L i` can always be followed. Then there is an iteration which at each stage uses a name with the
definable property `T`, or follows one of the rules. If a name has the property `T` at all late
stages, then the iteration uses this name at arbitrarily late stages. If a name does not have the
property `T` at any late stage, then the iteration follows `L₀` for this name at arbitrarily late
stages. It follows each rule `L i` for each name at arbitrarily late stages. -/
theorem exists_keeping_book (hpow : HasInjectionIn M.carrier
      (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier))
    {T L₀ : Rule M} (hT : IsRule T) (h₀ : L₀.Followable) {n : ℕ} {L : Fin n → Rule M}
    (h : ∀ i, (L i).Followable) :
    ∃ B : Book M,
      (∀ α, ∀ hα : α ∈ aleph2In M.carrier, ∃ F₀ ∈ fsNicePreorders M.carrier,
        T B F₀ (apply B.f α) α hα ∨ L₀ B F₀ (apply B.f α) α hα ∨
          ∃ i, L i B F₀ (apply B.f α) α hα) ∧
      (∀ F ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
        (∀ α, ∀ hα : α ∈ aleph2In M.carrier, α₀ ∈ α → T B F F α hα) →
          ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ apply B.f α = F) ∧
      (∀ F₀ ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
        (∀ α, ∀ hα : α ∈ aleph2In M.carrier, α₀ ∈ α → ¬ T B F₀ F₀ α hα) →
          ∃ α, ∃ hα : α ∈ aleph2In M.carrier, α₀ ∈ α ∧ L₀ B F₀ (apply B.f α) α hα) ∧
      ∀ i, ∀ F₀ ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier, ∃ α,
        ∃ hα : α ∈ aleph2In M.carrier, α₀ ∈ α ∧ L i B F₀ (apply B.f α) α hα := by
  obtain ⟨B, h1, h2⟩ := exists_kinds_book hpow (L := Fin.cons (T.keep L₀) L)
    (Fin.cases (h₀.keep hT) h)
  refine ⟨B, fun α hα ↦ ?_, fun F hF α₀ hα₀ hF' ↦ ?_, fun F₀ hF₀ α₀ hα₀ hF' ↦ ?_,
    fun i ↦ h2 i.succ⟩
  · obtain ⟨i, F₀, hF₀, h⟩ := h1 α hα
    refine ⟨F₀, hF₀, ?_⟩
    cases i using Fin.cases with
    | zero => exact (Rule.keep_or h).imp_right .inl
    | succ i => exact .inr (.inr ⟨i, h⟩)
  · obtain ⟨α, hα, hα₀α, h⟩ := h2 0 F hF α₀ hα₀
    exact ⟨α, hα, hα₀α, (h.resolve_right fun h ↦ h.1 (hF' α hα hα₀α)).2⟩
  · obtain ⟨α, hα, hα₀α, h⟩ := h2 0 F₀ hF₀ α₀ hα₀
    exact ⟨α, hα, hα₀α, (h.resolve_left fun h ↦ hF' α hα hα₀α h.1).2⟩

end Book

end TopologyByExample.Forcing

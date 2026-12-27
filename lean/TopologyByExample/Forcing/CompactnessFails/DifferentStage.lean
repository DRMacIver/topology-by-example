/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarIteration.Promise
public import TopologyByExample.Forcing.CantorSpace.Basic
public import TopologyByExample.Forcing.CantorSpace.Category
public import TopologyByExample.Forcing.CantorSpace.CountableForcing
public import TopologyByExample.Forcing.CompactnessFails.WideBook
public import TopologyByExample.Forcing.Definability.Choice
public import TopologyByExample.Forcing.Iteration.FiniteSupport.Unbounded
import TopologyByExample.Forcing.Sequence.Binary

/-!
# Stages which add an eventually different relation

A stage is a σ-centred preorder which adds a relation on the natural numbers, which meets every
relation of the model with large sections, and which is almost disjoint from the graphs of the
functions of the model, and a sequence of zeros and ones avoiding every nowhere dense tree of the
model, and which keeps a given family of functions unbounded.

* `DifferentStage`: the properties of the preorder.
* `FSFrame.exists_different_book`: iterations of such stages, given their existence.
* `FSFrame.IsDifferentBook.unbounded`: these iterations keep the family unbounded.
* `DifferentStage.exists_different`, `DifferentStage.exists_cohen`: the reals which are added.

The proofs are adapted from `TopologyByExample.Forcing.CanjarIteration`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CanjarIteration

/-- The preorder `R` on `O` is a union of countably many sets each of which is directed. -/
@[expose] def HasColours (N : Set ZFSet.{u}) (O W R : ZFSet.{u}) : Prop :=
  ∃ c ∈ N, (∀ ξ ∈ O, ∃ k ∈ W, ZFSet.pair ξ k ∈ c) ∧ ∀ k ∈ W, ∀ ξ ∈ O, ∀ η ∈ O,
    ZFSet.pair ξ k ∈ c → ZFSet.pair η k ∈ c → ∃ ζ ∈ O, ZFSet.pair ζ k ∈ c ∧
      ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R

/-- The properties of the preorder used at a stage. -/
structure DifferentStage (N : Set ZFSet.{u}) (O W Q B R : ZFSet.{u}) : Prop where
  /-- The relation is reflexive. -/
  refl : ∀ ξ ∈ O, ZFSet.pair ξ ξ ∈ R
  /-- The first condition is the largest. -/
  top : ∀ ξ ∈ O, ∀ z ∈ O, z = ∅ → ZFSet.pair ξ z ∈ R
  /-- The relation is transitive. -/
  trans : ∀ ξ ∈ O, ∀ η ∈ O, ∀ ζ ∈ O, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R →
    ZFSet.pair ξ ζ ∈ R
  /-- Conditions of the same colour have a common extension of that colour. -/
  colour : HasColours N O W R
  /-- The family of functions stays unbounded. -/
  keep : ∀ D ∈ N, (∀ ξ ∈ O, ∀ n ∈ W, ∃ η ∈ O, ZFSet.pair η ξ ∈ R ∧ ∃ v ∈ W,
      ZFSet.pair η (ZFSet.pair n v) ∈ D) →
    ∃ ρ ∈ O, ∀ ξ ∈ O, ∀ m ∈ W, ∃ n ∈ W, m ⊆ n ∧ ∃ η ∈ O, ∃ v ∈ W,
      ZFSet.pair η (ZFSet.pair n v) ∈ D ∧ ZFSet.pair ρ (ZFSet.pair n v) ∈ B ∧
        ∃ ζ ∈ O, ZFSet.pair ζ η ∈ R ∧ ZFSet.pair ζ ξ ∈ R
  /-- The conditions build a relation almost disjoint from the functions of the model. It meets
  every relation of the model in which some section with large index is not covered by any `m`
  numbers. -/
  real : ∃ e ∈ N, (∀ ξ ∈ O, ∀ η ∈ O, ZFSet.pair η ξ ∈ R → ∀ a ∈ W, ∀ k ∈ W,
      ZFSet.pair ξ (ZFSet.pair a k) ∈ e → ZFSet.pair η (ZFSet.pair a k) ∈ e) ∧
    (∀ L ∈ N, (∀ m ∈ W, ∃ a ∈ W, m ⊆ a ∧ ∀ p ∈ N, (∀ i ∈ W, ∀ k ∈ W, ∀ l ∈ W, ZFSet.pair i k ∈ p →
      ZFSet.pair i l ∈ p → k = l) → ∃ k ∈ W, ZFSet.pair a k ∈ L ∧ ∀ i ∈ m, ¬ ZFSet.pair i k ∈ p) →
      ∀ ξ ∈ O, ∃ η ∈ O, ZFSet.pair η ξ ∈ R ∧ ∃ a ∈ W, ∃ k ∈ W, ZFSet.pair a k ∈ L ∧
        ZFSet.pair η (ZFSet.pair a k) ∈ e) ∧
    ∀ f ∈ N, (∀ a ∈ W, ∀ k ∈ W, ∀ l ∈ W, ZFSet.pair a k ∈ f → ZFSet.pair a l ∈ f → k = l) →
      ∀ ξ ∈ O, ∃ η ∈ O, ZFSet.pair η ξ ∈ R ∧ ∃ n ∈ W, ∀ ζ ∈ O, ZFSet.pair ζ η ∈ R →
        ∀ a ∈ W, n ⊆ a → ∀ k ∈ W, ZFSet.pair ζ (ZFSet.pair a k) ∈ e → ¬ ZFSet.pair a k ∈ f
  /-- The conditions build a sequence avoiding the nowhere dense trees of the model. -/
  cohen : ∃ c ∈ N, (∀ ξ ∈ O, ∀ η ∈ O, ZFSet.pair η ξ ∈ R → ∀ s ∈ Q, ∀ t ∈ Q,
      ZFSet.pair ξ s ∈ c → ZFSet.pair η t ∈ c → s ⊆ t) ∧
    ∀ T ∈ N, (∀ s ∈ Q, ∃ t ∈ Q, s ⊆ t ∧ ¬ t ∈ T) → ∀ ξ ∈ O, ∃ η ∈ O, ZFSet.pair η ξ ∈ R ∧
      ∃ t ∈ Q, ZFSet.pair η t ∈ c ∧ ¬ t ∈ T

/-- The statement that a relation is a stage is uniform in the model. The variables are the
relation, the length, the set of natural numbers, the set of sequences and the family. -/
private theorem pure_stage : PureFormula.{u} (fun T ρ ↦
    DifferentStage T (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 0)) := by
  have h₁ : PureFormula.{u} (fun T ρ ↦
      (∀ ξ ∈ ρ 1, ZFSet.pair ξ ξ ∈ ρ 0) ∧
      (∀ ξ ∈ ρ 1, ∀ z ∈ ρ 1, z = ∅ → ZFSet.pair ξ z ∈ ρ 0) ∧
      (∀ ξ ∈ ρ 1, ∀ η ∈ ρ 1, ∀ ζ ∈ ρ 1, ZFSet.pair ξ η ∈ ρ 0 → ZFSet.pair η ζ ∈ ρ 0 →
        ZFSet.pair ξ ζ ∈ ρ 0) ∧
      (∃ c ∈ T, (∀ ξ ∈ ρ 1, ∃ k ∈ ρ 2, ZFSet.pair ξ k ∈ c) ∧ ∀ k ∈ ρ 2, ∀ ξ ∈ ρ 1, ∀ η ∈ ρ 1,
        ZFSet.pair ξ k ∈ c → ZFSet.pair η k ∈ c → ∃ ζ ∈ ρ 1, ZFSet.pair ζ k ∈ c ∧
          ZFSet.pair ζ ξ ∈ ρ 0 ∧ ZFSet.pair ζ η ∈ ρ 0)) := by
    pure_terms
  have h₂ : PureFormula.{u} (fun T ρ ↦
      ∀ D ∈ T, (∀ ξ ∈ ρ 1, ∀ n ∈ ρ 2, ∃ η ∈ ρ 1, ZFSet.pair η ξ ∈ ρ 0 ∧ ∃ v ∈ ρ 2,
        ZFSet.pair η (ZFSet.pair n v) ∈ D) →
      ∃ r ∈ ρ 1, ∀ ξ ∈ ρ 1, ∀ m ∈ ρ 2, ∃ n ∈ ρ 2, m ⊆ n ∧ ∃ η ∈ ρ 1, ∃ v ∈ ρ 2,
        ZFSet.pair η (ZFSet.pair n v) ∈ D ∧ ZFSet.pair r (ZFSet.pair n v) ∈ ρ 4 ∧
          ∃ ζ ∈ ρ 1, ZFSet.pair ζ η ∈ ρ 0 ∧ ZFSet.pair ζ ξ ∈ ρ 0) := by
    pure_terms
  have h₃ : PureFormula.{u} (fun T ρ ↦
      ∃ e ∈ T, (∀ ξ ∈ ρ 1, ∀ η ∈ ρ 1, ZFSet.pair η ξ ∈ ρ 0 → ∀ a ∈ ρ 2, ∀ k ∈ ρ 2,
        ZFSet.pair ξ (ZFSet.pair a k) ∈ e → ZFSet.pair η (ZFSet.pair a k) ∈ e) ∧
      (∀ L ∈ T, (∀ m ∈ ρ 2, ∃ a ∈ ρ 2, m ⊆ a ∧ ∀ p ∈ T, (∀ i ∈ ρ 2, ∀ k ∈ ρ 2, ∀ l ∈ ρ 2,
        ZFSet.pair i k ∈ p → ZFSet.pair i l ∈ p → k = l) → ∃ k ∈ ρ 2, ZFSet.pair a k ∈ L ∧
          ∀ i ∈ m, ¬ ZFSet.pair i k ∈ p) →
        ∀ ξ ∈ ρ 1, ∃ η ∈ ρ 1, ZFSet.pair η ξ ∈ ρ 0 ∧ ∃ a ∈ ρ 2, ∃ k ∈ ρ 2, ZFSet.pair a k ∈ L ∧
          ZFSet.pair η (ZFSet.pair a k) ∈ e) ∧
      ∀ f ∈ T, (∀ a ∈ ρ 2, ∀ k ∈ ρ 2, ∀ l ∈ ρ 2, ZFSet.pair a k ∈ f → ZFSet.pair a l ∈ f →
        k = l) → ∀ ξ ∈ ρ 1, ∃ η ∈ ρ 1, ZFSet.pair η ξ ∈ ρ 0 ∧ ∃ n ∈ ρ 2, ∀ ζ ∈ ρ 1,
          ZFSet.pair ζ η ∈ ρ 0 → ∀ a ∈ ρ 2, n ⊆ a → ∀ k ∈ ρ 2,
            ZFSet.pair ζ (ZFSet.pair a k) ∈ e → ¬ ZFSet.pair a k ∈ f) := by
    repeat' first
      | with_reducible exact (PureDelta0.eq _ _).toPureFormula
      | pure_terms
  have h₄ : PureFormula.{u} (fun T ρ ↦
      ∃ c ∈ T, (∀ ξ ∈ ρ 1, ∀ η ∈ ρ 1, ZFSet.pair η ξ ∈ ρ 0 → ∀ s ∈ ρ 3, ∀ t ∈ ρ 3,
        ZFSet.pair ξ s ∈ c → ZFSet.pair η t ∈ c → s ⊆ t) ∧
      ∀ X ∈ T, (∀ s ∈ ρ 3, ∃ t ∈ ρ 3, s ⊆ t ∧ ¬ t ∈ X) → ∀ ξ ∈ ρ 1, ∃ η ∈ ρ 1,
        ZFSet.pair η ξ ∈ ρ 0 ∧ ∃ t ∈ ρ 3, ZFSet.pair η t ∈ c ∧ ¬ t ∈ X) := by
    pure_terms
  exact (h₁.and (h₂.and (h₃.and h₄))).of_iff fun T _ ρ _ ↦
    ⟨fun ⟨⟨a, b, c, d⟩, e, f, g⟩ ↦ ⟨a, b, c, d, e, f, g⟩,
      fun ⟨a, b, c, d, e, f, g⟩ ↦ ⟨⟨a, b, c, d⟩, e, f, g⟩⟩

/-- The property handed to the bookkeeping theorem. If the family is not unbounded, then all
conditions are equivalent. -/
private def Property (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ W ∈ T, ∃ Q ∈ T, ∃ B ∈ T, ∃ q ∈ T, q = ZFSet.pair Q B ∧ ρ 2 = ZFSet.pair W q ∧
    (((∀ D ∈ T, (∀ n ∈ W, ∃ v ∈ W, ZFSet.pair n v ∈ D) →
      ∃ ξ ∈ ρ 1, ∀ m ∈ W, ∃ n ∈ W, m ⊆ n ∧ ∃ v ∈ W,
        ZFSet.pair n v ∈ D ∧ ZFSet.pair ξ (ZFSet.pair n v) ∈ B) ∧
      DifferentStage T (ρ 1) W Q B (ρ 0)) ∨
    ((¬ ∀ D ∈ T, (∀ n ∈ W, ∃ v ∈ W, ZFSet.pair n v ∈ D) →
      ∃ ξ ∈ ρ 1, ∀ m ∈ W, ∃ n ∈ W, m ⊆ n ∧ ∃ v ∈ W,
        ZFSet.pair n v ∈ D ∧ ZFSet.pair ξ (ZFSet.pair n v) ∈ B) ∧
      ∀ ξ ∈ ρ 1, ∀ η ∈ ρ 1, ZFSet.pair ξ η ∈ ρ 0))

private theorem pure_property : PureFormula (Property.{u}) := by
  have h := pure_stage.{u}.reindex (fun | 0 => 4 | 1 => 5 | 2 => 3 | 3 => 2 | _ => 1)
  unfold Property
  refine pure_ex (pure_ex (pure_ex (pure_ex (PureFormula.and ?_ (PureFormula.and ?_
    (PureFormula.or (PureFormula.and ?_ ?_) (PureFormula.and ?_ ?_)))))))
  · exact (PureDelta0.isPair 2 1 0).toPureFormula
  · exact (PureDelta0.isPair 3 0 6).toPureFormula
  · pure_terms
  · exact h.of_iff fun _ _ _ _ ↦ Iff.rfl
  · pure_terms
  · pure_terms

private theorem property_iff {T : Set ZFSet.{u}} [TransitiveModel T] {R O Q B : ZFSet.{u}}
    {a : ZFSet.{u}} (hQ : Q ∈ T) (hB : B ∈ T) :
    Property T (FSFrame.env R O (ZFSet.pair ZFSet.omega (ZFSet.pair Q B)) a) ↔
      (Unbounded T O B ∧ DifferentStage T O ZFSet.omega Q B R) ∨
      (¬ Unbounded T O B ∧ ∀ ξ ∈ O, ∀ η ∈ O, ZFSet.pair ξ η ∈ R) := by
  constructor
  · rintro ⟨W, _, Q', _, B', _, q, _, hq, hp, h⟩
    subst hq
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp (show ZFSet.pair ZFSet.omega (ZFSet.pair Q B) = _ from hp)
    obtain ⟨h₂, h₃⟩ := ZFSet.pair_inj.mp h₂
    subst h₁ h₂ h₃
    exact h
  · exact fun h ↦ ⟨_, omega_mem, Q, hQ, B, hB, _, pair_mem hQ hB, rfl, rfl, h⟩

/-- The sets of one colour show that a preorder is σ-centred. -/
private theorem isSigmaCentredIn_of_hasColours {N : Set ZFSet.{u}} [TransitiveModel N]
    {P : ForcingPoset N} (hr : ∀ ξ ∈ P.P, ZFSet.pair ξ ξ ∈ P.le)
    (h : HasColours N P.P ZFSet.omega P.le) : IsSigmaCentredIn N P := by
  obtain ⟨c, hc, htot, hcol⟩ := h
  have hωN : ZFSet.omega.{u} ∈ N := omega_mem
  have hP := P.P_mem
  have hPP := powersetIn_mem hP
  let 𝒞 := ZFSet.sep (fun X ↦ ∃ k ∈ ZFSet.omega, ∀ ξ ∈ P.P, ξ ∈ X ↔ ZFSet.pair ξ k ∈ c)
    (powersetIn N P.P)
  have h𝒞 : 𝒞 ∈ N := by
    refine sep_mem' hPP ?_
    zfdef
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable (I := 𝒞) (B := ZFSet.omega)
    (P := fun X k ↦ ∀ ξ ∈ P.P, ξ ∈ X ↔ ZFSet.pair ξ k ∈ c) h𝒞 hωN (by
      unfold Definable2
      zfdef) (fun X hX ↦ (ZFSet.mem_sep.mp hX).2)
  refine ⟨𝒞, h𝒞, ⟨F, hF, isInjection_of_apply_inj hFf fun X hX Y hY he ↦ ?_⟩, fun X hX ↦ ?_,
    fun ξ hξ ↦ ?_⟩
  · have hXP := ((mem_powersetIn hP).mp (ZFSet.mem_sep.mp hX).1).2
    have hYP := ((mem_powersetIn hP).mp (ZFSet.mem_sep.mp hY).1).2
    have h₁ := hFs X hX
    have h₂ := hFs Y hY
    rw [← he] at h₂
    ext ξ
    exact ⟨fun h ↦ (h₂ ξ (hXP h)).mpr ((h₁ ξ (hXP h)).mp h),
      fun h ↦ (h₁ ξ (hYP h)).mpr ((h₂ ξ (hYP h)).mp h)⟩
  · obtain ⟨hXm, k, hk, hXk⟩ := ZFSet.mem_sep.mp hX
    have hXP := ((mem_powersetIn hP).mp hXm).2
    refine ⟨hXP, fun A hA hAX ⟨n, f, hf, hfb⟩ ↦ ?_⟩
    have aux (n : ℕ) : ∀ A ∈ N, A ⊆ X → ∀ g ∈ N, IsBijection (zfNat n) A g →
        A = ∅ ∨ ∃ ζ ∈ P.P, ZFSet.pair ζ k ∈ c ∧ ∀ η ∈ A, ZFSet.pair ζ η ∈ P.le := by
      induction n with
      | zero =>
        intro A _ _ g _ hg
        refine .inl ((ZFSet.eq_empty _).mpr fun η hη ↦ ?_)
        obtain ⟨i, hi, _⟩ := hg.2.2 η hη
        exact ZFSet.notMem_empty _ hi
      | succ n ih =>
        intro A hA hAX g hg hgb
        obtain ⟨η, hη, h1, h2, h3⟩ := isBijection_sdiff_singleton hA hg hgb
        have hηP := hXP (hAX hη)
        have hηk := (hXk η hηP).mp (hAX hη)
        have hcase {x : ZFSet.{u}} (hx : x ∈ A) : x = η ∨ x ∈ A \ {η} := by
          by_cases hxη : x = η
          · exact .inl hxη
          · exact .inr (ZFSet.mem_sdiff.mpr ⟨hx, fun h ↦ hxη (ZFSet.mem_singleton.mp h)⟩)
        have hs : A \ {η} ⊆ X := fun x hx ↦ hAX (ZFSet.mem_sdiff.mp hx).1
        rcases ih _ h1 hs _ h2 h3 with h0 | ⟨ζ, hζ, hζk, hle⟩
        · refine .inr ⟨η, hηP, hηk, fun x hx ↦ ?_⟩
          rcases hcase hx with rfl | hx
          · exact hr _ hηP
          · exact (ZFSet.notMem_empty x (h0 ▸ hx)).elim
        · obtain ⟨θ, hθ, hθk, h₁, h₂⟩ := hcol k hk ζ hζ η hηP hζk hηk
          refine .inr ⟨θ, hθ, hθk, fun x hx ↦ ?_⟩
          rcases hcase hx with rfl | hx
          · exact h₂
          · exact P.le_trans h₁ (hle x hx)
    rcases aux n A hA hAX f hf hfb with rfl | ⟨ζ, hζ, -, hle⟩
    · exact ⟨P.one, P.one_mem_P, fun p hp ↦ (ZFSet.notMem_empty _ hp).elim⟩
    · exact ⟨ζ, hζ, hle⟩
  · obtain ⟨k, hk, hξk⟩ := htot ξ hξ
    have hkN := TransitiveModel.trans hωN hk
    refine ⟨ZFSet.sep (fun ξ ↦ ZFSet.pair ξ k ∈ c) P.P, ZFSet.mem_sep.mpr
      ⟨(mem_powersetIn hP).mpr ⟨?_, ZFSet.sep_subset⟩, k, hk, fun ξ hξ ↦
        ZFSet.mem_sep.trans (and_iff_right hξ)⟩, ZFSet.mem_sep.mpr ⟨hξ, hξk⟩⟩
    refine sep_mem' hP ?_
    zfdef

namespace FSFrame

variable {M : CTM.{u}} (I : FSFrame M.carrier)

/-- The iterand at `β` is a stage as long as the family `B` is unbounded. -/
@[expose] def IsDifferentBook (B : ZFSet.{u}) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
    (hbf : ZFSet.IsFunc I.L I.names book) : Prop :=
  ∀ (β : ZFSet.{u}) (hβ : β ∈ I.L), I.Good β (I.le book β) (apply book β) ∧
    (∀ T : ForcingPoset M.carrier, I.StageCCC hb hbf T hβ) ∧
    ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hβ) K),
      Unbounded (M.extend _ hK).carrier I.W B →
        DifferentStage (M.extend _ hK).carrier I.W ZFSet.omega rndBinSeqs B
          (I.eval (apply book β) (genericSet (I.before hb hbf hβ) K))

/-- An iterand which is a stage or trivial. -/
private theorem different_stage [I.AllPreorders] {B Q book : ZFSet.{u}} (hb : book ∈ M.carrier)
    (hbf : ZFSet.IsFunc I.L I.names book) {β : ZFSet.{u}} (hβ : β ∈ I.L)
    (hc : ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hβ) K),
      (Unbounded (M.extend _ hK).carrier I.W B ∧
        DifferentStage (M.extend _ hK).carrier I.W ZFSet.omega Q B
          (I.eval (apply book β) (genericSet (I.before hb hbf hβ) K))) ∨
      (¬ Unbounded (M.extend _ hK).carrier I.W B ∧ ∀ ξ ∈ I.W, ∀ η ∈ I.W, ZFSet.pair ξ η ∈
        I.eval (apply book β) (genericSet (I.before hb hbf hβ) K))) :
    I.Good β (I.le book β) (apply book β) ∧
      ∀ T : ForcingPoset M.carrier, I.StageCCC hb hbf T hβ := by
  refine ⟨AllPreorders.good <| (I.iter_isPreorder_iff hb hbf (ZFSet.mem_insert_of_mem _ hβ)
    (apply_mem_codomain hbf hβ)).mpr fun K hK ↦ ?_, fun T ↦
      I.stageCCC_of_sigmaCentred hb hbf T hβ fun hg K hK ↦ ?_⟩
  · rcases hc K hK with ⟨-, h⟩ | ⟨-, h⟩
    · refine ⟨h.refl, fun ξ hξ ↦ h.top ξ hξ _ I.zero rfl, fun ξ η ζ h1 h2 ↦ ?_⟩
      obtain ⟨hξ, hη, -⟩ := I.mem_eval.mp h1
      exact h.trans ξ hξ η hη ζ (I.mem_eval.mp h2).2.1 h1 h2
    · exact ⟨fun ξ hξ ↦ h ξ hξ ξ hξ, fun ξ hξ ↦ h ξ hξ _ I.zero, fun ξ η ζ h1 h2 ↦
        h ξ (I.mem_eval.mp h1).1 ζ (I.mem_eval.mp h2).2.1⟩
  · rcases hc K hK with ⟨-, h⟩ | ⟨-, h⟩
    · exact isSigmaCentredIn_of_hasColours h.refl h.colour
    · have hW : I.W ∈ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem I.W_mem
      refine isSigmaCentredIn_of_hasColours (fun ξ hξ ↦ h ξ hξ ξ hξ)
        ⟨ZFSet.prod I.W ZFSet.omega, prod_mem hW omega_mem, fun ξ hξ ↦ ⟨∅, ZFSet.omega_zero,
          ZFSet.pair_mem_prod.mpr ⟨hξ, ZFSet.omega_zero⟩⟩, fun k hk ξ hξ η hη _ _ ↦
            ⟨ξ, hξ, ZFSet.pair_mem_prod.mpr ⟨hξ, hk⟩, h ξ hξ ξ hξ, h ξ hξ η hη⟩⟩

/-- **The iteration of stages.** If stages exist in ccc extensions in which the family is
unbounded, then there is an iteration whose iterands are stages as long as the family is
unbounded. -/
theorem exists_different_book [I.AllPreorders] {B : ZFSet.{u}} (hB : B ∈ M.carrier)
    (hex : ∀ (book : ZFSet.{u}) (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book)
      (α : ZFSet.{u}) (hα : α ∈ I.L), HasCCC M.carrier (I.before hb hbf hα) →
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hα) K),
        Unbounded (M.extend _ hK).carrier I.W B → ∃ R ∈ (M.extend _ hK).carrier,
          R ⊆ ZFSet.prod I.W I.W ∧
          DifferentStage (M.extend _ hK).carrier I.W ZFSet.omega rndBinSeqs B R) :
    ∃ (book : ZFSet.{u}) (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book),
      I.IsDifferentBook B hb hbf := by
  have hQ : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  obtain ⟨book, hb, hbf, h⟩ := I.exists_book pure_property.{u}
    (p := ZFSet.pair ZFSet.omega (ZFSet.pair rndBinSeqs B))
    (pair_mem omega_mem (pair_mem hQ hB))
    (fun book hb hbf α hα h ↦ (I.different_stage hb hbf hα fun K hK ↦ (property_iff
      (T := (M.extend _ hK).carrier) rndBinSeqs_mem
        (subset_genericExtension _ hK.one_mem hB)).mp (h K hK)).2 _)
    fun book hb hbf α hα hccc K hK ↦ by
      have hB' : B ∈ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem hB
      have hW : I.W ∈ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem I.W_mem
      by_cases hu : Unbounded (M.extend _ hK).carrier I.W B
      · obtain ⟨R, hR, hRs, h⟩ := hex book hb hbf α hα hccc K hK hu
        exact ⟨R, hR, hRs, (property_iff rndBinSeqs_mem hB').mpr (.inl ⟨hu, h⟩)⟩
      · exact ⟨_, prod_mem hW hW, fun _ h ↦ h, (property_iff rndBinSeqs_mem hB').mpr
          (.inr ⟨hu, fun ξ hξ η hη ↦ ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩⟩)⟩
  refine ⟨book, hb, hbf, fun β hβ ↦ ?_⟩
  have hc (K) (hK : IsGeneric (I.before hb hbf hβ) K) := (property_iff
    (T := (M.extend _ hK).carrier) rndBinSeqs_mem
      (subset_genericExtension _ hK.one_mem hB)).mp ((h β hβ).2 K hK)
  obtain ⟨h1, h2⟩ := I.different_stage hb hbf hβ hc
  refine ⟨h1, h2, fun K hK hu ↦ ?_⟩
  rcases hc K hK with ⟨-, h⟩ | ⟨h, -⟩
  · exact h
  · exact (h hu).elim

variable {I} {B book : ZFSet.{u}} {hb : book ∈ M.carrier} {hbf : ZFSet.IsFunc I.L I.names book}

/-- The product of the iteration with a ccc poset has the countable chain condition. -/
theorem IsDifferentBook.prod_ccc (h : I.IsDifferentBook B hb hbf) {T : ForcingPoset M.carrier}
    (hT : HasCCC M.carrier T) {α : ZFSet.{u}} (hα : α ∈ insert I.L I.L) :
    HasCCC M.carrier (prodPoset (I.poset book hb hbf α hα) T) :=
  I.prod_ccc hb hbf T hT α hα fun β hβ _ ↦ (h β hβ).2.1 T

/-- The iteration has the countable chain condition. -/
theorem IsDifferentBook.ccc (h : I.IsDifferentBook B hb hbf) {α : ZFSet.{u}}
    (hα : α ∈ insert I.L I.L) : HasCCC M.carrier (I.poset book hb hbf α hα) :=
  I.ccc hb hbf α hα fun β hβ _ ↦ (h β hβ).2.1 _

/-- An increasing unbounded family of the first model, indexed by the ordinal `W`, remains unbounded
at every stage of an iteration whose iterands are stages as long as the family is unbounded. Here
countable subsets of `W` are bounded in the extension. -/
theorem IsDifferentBook.unbounded (h : I.IsDifferentBook B hb hbf) (hB : B ∈ M.carrier)
    (hWl : ∀ ξ ∈ I.W, insert ξ ξ ∈ I.W) (hWo : ZFSet.IsOrdinal I.W) (hinc : Increasing I.W B)
    (h0 : Unbounded M.carrier I.W B) {α : ZFSet.{u}} (hα : α ∈ insert I.L I.L)
    {G : Set ZFSet.{u}} (hG : IsGeneric (I.poset book hb hbf α hα) G)
    (hbd : ∀ K ∈ (M.extend _ hG).carrier, IsCountableIn (M.extend _ hG).carrier K → K ⊆ I.W →
      ∃ β ∈ I.W, K ⊆ β) : Unbounded (M.extend _ hG).carrier I.W B :=
  I.unbounded (fun _ hγ ↦ h.ccc hγ) hB I.W_mem hWo hWl hinc h0
    (fun β hβ _ K hK hu ↦ ((h β hβ).2.2 K hK hu).keep) hα hG hbd

end FSFrame

section Filter

variable {O Q B R H : ZFSet.{u}} {N K : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel K]

/-- A filter of the extension that meets the dense sets of the model. -/
structure GenericSet (N K : Set ZFSet.{u}) (O R H : ZFSet.{u}) : Prop where
  /-- The filter belongs to the extension. -/
  mem : H ∈ K
  /-- The filter is a set of conditions. -/
  sub : H ⊆ O
  /-- The filter is directed. -/
  dir : ∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R
  /-- The filter is generic. -/
  gen : ∀ D ∈ N, (∀ ξ ∈ O, ∃ η ∈ D, η ∈ O ∧ ZFSet.pair η ξ ∈ R) → ∃ ξ ∈ H, ξ ∈ D

/-- For each `m` some section of the relation `L` on `ω`, with index at least `m`, is not covered by
any `m` numbers. -/
@[expose] def Rich (N : Set ZFSet.{u}) (L : ZFSet.{u}) : Prop :=
  ∀ m ∈ ZFSet.omega.{u}, ∃ a ∈ ZFSet.omega.{u}, m ⊆ a ∧ ∀ p ∈ N, (∀ i ∈ ZFSet.omega.{u},
    ∀ k ∈ ZFSet.omega.{u}, ∀ l ∈ ZFSet.omega.{u}, ZFSet.pair i k ∈ p → ZFSet.pair i l ∈ p →
      k = l) → ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair a k ∈ L ∧ ∀ i ∈ m, ¬ ZFSet.pair i k ∈ p

/-- A stage adds a relation which meets the rich relations of the model and is almost disjoint from
each partial function of the model. -/
theorem DifferentStage.exists_different (h : DifferentStage N O ZFSet.omega Q B R) (hO : O ∈ N)
    (hR : R ∈ N) (hNK : N ⊆ K) (hH : GenericSet N K O R H) :
    ∃ x ∈ K, x ⊆ ZFSet.prod ZFSet.omega ZFSet.omega ∧
      (∀ L ∈ N, Rich N L → ∃ a ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair a k ∈ L ∧
        ZFSet.pair a k ∈ x) ∧
      ∀ f ∈ N, (∀ a ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u}, ∀ l ∈ ZFSet.omega.{u},
        ZFSet.pair a k ∈ f → ZFSet.pair a l ∈ f → k = l) → ∃ n ∈ ZFSet.omega.{u},
          ∀ a ∈ ZFSet.omega.{u}, n ⊆ a → ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair a k ∈ x →
            ZFSet.pair a k ∉ f := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hωK : ZFSet.omega.{u} ∈ K := omega_mem
  have hHK := hH.mem
  obtain ⟨e, he, hmono, hinf, hdec⟩ := h.real
  have heK := hNK he
  let x := ZFSet.sep (fun z ↦ ∃ ξ ∈ H, ZFSet.pair ξ z ∈ e) (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hx : x ∈ K := by
    refine sep_mem' (prod_mem hωK hωK) ?_
    zfdef
  refine ⟨x, hx, ZFSet.sep_subset, fun L hL hLr ↦ ?_, fun f hf hff ↦ ?_⟩
  · let D := ZFSet.sep (fun η ↦ ∃ a ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
      ZFSet.pair a k ∈ L ∧ ZFSet.pair η (ZFSet.pair a k) ∈ e) O
    have hD : D ∈ N := by
      refine sep_mem' hO ?_
      zfdef
    obtain ⟨ξ, hξ, hξD⟩ := hH.gen D hD fun ξ hξ ↦ by
      obtain ⟨η, hη, hle, h⟩ := hinf L hL hLr ξ hξ
      exact ⟨η, ZFSet.mem_sep.mpr ⟨hη, h⟩, hη, hle⟩
    obtain ⟨-, a, ha, k, hk, hakL, hξa⟩ := ZFSet.mem_sep.mp hξD
    exact ⟨a, ha, k, hk, hakL, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hk⟩, ξ, hξ, hξa⟩⟩
  · let D := ZFSet.sep (fun η ↦ ∃ n ∈ ZFSet.omega.{u}, ∀ ζ ∈ O, ZFSet.pair ζ η ∈ R →
      ∀ a ∈ ZFSet.omega.{u}, n ⊆ a → ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair ζ (ZFSet.pair a k) ∈ e →
        ¬ ZFSet.pair a k ∈ f) O
    have hD : D ∈ N := by
      refine sep_mem' hO ?_
      zfdef
    obtain ⟨η, hη, hηD⟩ := hH.gen D hD fun ξ hξ ↦ by
      obtain ⟨η, hη, hle, h⟩ := hdec f hf hff ξ hξ
      exact ⟨η, ZFSet.mem_sep.mpr ⟨hη, h⟩, hη, hle⟩
    obtain ⟨-, n, hn, hd⟩ := ZFSet.mem_sep.mp hηD
    refine ⟨n, hn, fun a ha hna k hk hak ↦ ?_⟩
    obtain ⟨-, ξ, hξ, hξa⟩ := ZFSet.mem_sep.mp hak
    obtain ⟨ζ, hζ, hζξ, hζη⟩ := hH.dir ξ hξ η hη
    exact hd ζ (hH.sub hζ) hζη a ha hna k hk
      (hmono ξ (hH.sub hξ) ζ (hH.sub hζ) hζξ a ha k hk hξa)

/-- A stage adds a binary sequence that avoids the nowhere dense trees of the model. -/
theorem DifferentStage.exists_cohen (h : DifferentStage N O ZFSet.omega rndBinSeqs B R)
    (hO : O ∈ N) (hR : R ∈ N) (hNK : N ⊆ K) (hH : GenericSet N K O R H) :
    ∃ x ∈ cantorRealsIn K, ∀ T ∈ N, IsNowhereDenseTree T → ¬ InTreeBody x T := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hQ : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  have hQK : rndBinSeqs.{u} ∈ K := rndBinSeqs_mem
  have hHK := hH.mem
  obtain ⟨c, hc, hcoh, hmeet⟩ := h.cohen
  have hcK := hNK hc
  let S := ZFSet.sep (fun s ↦ ∃ ξ ∈ H, ZFSet.pair ξ s ∈ c) rndBinSeqs
  have hS : S ∈ K := by
    refine sep_mem' hQK ?_
    zfdef
  have hmeets (T : ZFSet.{u}) (hT : T ∈ N) (hTn : IsNowhereDenseTree T) : ∃ t ∈ S, t ∉ T := by
    let D := ZFSet.sep (fun η ↦ ∃ t ∈ rndBinSeqs.{u}, ZFSet.pair η t ∈ c ∧ ¬ t ∈ T) O
    have hD : D ∈ N := by
      refine sep_mem' hO ?_
      zfdef
    obtain ⟨η, hη, hηD⟩ := hH.gen D hD fun ξ hξ ↦ by
      obtain ⟨η, hη, hle, h⟩ := hmeet T hT hTn.2 ξ hξ
      exact ⟨η, ZFSet.mem_sep.mpr ⟨hη, h⟩, hη, hle⟩
    obtain ⟨-, t, ht, hηt, htT⟩ := ZFSet.mem_sep.mp hηD
    exact ⟨t, ZFSet.mem_sep.mpr ⟨ht, η, hη, hηt⟩, htT⟩
  -- below each member of the filter another member has a value
  have hbelow (ζ : ZFSet.{u}) (hζ : ζ ∈ H) : ∃ η ∈ H, ZFSet.pair η ζ ∈ R ∧
      ∃ t ∈ rndBinSeqs.{u}, ZFSet.pair η t ∈ c := by
    have hζO := hH.sub hζ
    have hζN := TransitiveModel.trans hO hζO
    let D := ZFSet.sep (fun η ↦ (ZFSet.pair η ζ ∈ R ∧ ∃ t ∈ rndBinSeqs.{u}, ZFSet.pair η t ∈ c) ∨
      ¬ ∃ θ ∈ O, ZFSet.pair θ η ∈ R ∧ ZFSet.pair θ ζ ∈ R) O
    have hD : D ∈ N := by
      refine sep_mem' hO ?_
      zfdef
    obtain ⟨η, hη, hηD⟩ := hH.gen D hD fun ξ hξ ↦ by
      by_cases hcomp : ∃ θ ∈ O, ZFSet.pair θ ξ ∈ R ∧ ZFSet.pair θ ζ ∈ R
      · obtain ⟨θ, hθ, h1, h2⟩ := hcomp
        obtain ⟨η, hη, hle, t, ht, hηt, -⟩ := hmeet ∅ (empty_mem N)
          (fun s hs ↦ ⟨s, hs, fun _ h ↦ h, ZFSet.notMem_empty s⟩) θ hθ
        exact ⟨η, ZFSet.mem_sep.mpr ⟨hη, .inl ⟨h.trans η hη θ hθ ζ hζO hle h2, t, ht, hηt⟩⟩, hη,
          h.trans η hη θ hθ ξ hξ hle h1⟩
      · exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, .inr hcomp⟩, hξ, h.refl ξ hξ⟩
    rcases (ZFSet.mem_sep.mp hηD).2 with h | h
    · exact ⟨η, hη, h⟩
    · obtain ⟨θ, hθ, h1, h2⟩ := hH.dir η hη ζ hζ
      exact (h ⟨θ, hH.sub hθ, h1, h2⟩).elim
  have hdir (s : ZFSet.{u}) (hs : s ∈ S) (t : ZFSet.{u}) (ht : t ∈ S) :
      ∃ r ∈ rndBinSeqs.{u}, s ⊆ r ∧ t ⊆ r := by
    obtain ⟨hs, ξ, hξ, hξs⟩ := ZFSet.mem_sep.mp hs
    obtain ⟨ht, η, hη, hηt⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨ζ, hζ, h1, h2⟩ := hH.dir ξ hξ η hη
    obtain ⟨θ, hθ, hle, r, hr, hθr⟩ := hbelow ζ hζ
    have hξO := hH.sub hξ
    have hηO := hH.sub hη
    have hζO := hH.sub hζ
    have hθO := hH.sub hθ
    exact ⟨r, hr, hcoh ξ hξO θ hθO (h.trans θ hθO ζ hζO ξ hξO hle h1) s hs r hr hξs hθr,
      hcoh η hηO θ hθO (h.trans θ hθO ζ hζO η hηO hle h2) t ht r hr hηt hθr⟩
  have hxf : ZFSet.IsFunc ZFSet.omega (zfNat 2) (ZFSet.sUnion S) := by
    refine ⟨fun z hz ↦ ?_, fun n hn ↦ ?_⟩
    · obtain ⟨s, hs, hz⟩ := ZFSet.mem_sUnion.mp hz
      obtain ⟨n, hn, hf⟩ := mem_finSeqs.mp (ZFSet.mem_sep.mp hs).1
      obtain ⟨i, hi, k, hk, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ hn hi, hk⟩
    · have hnN := TransitiveModel.trans hω hn
      let T := ZFSet.sep (fun s ↦ ¬ n ∈ dom s) rndBinSeqs
      have hT : T ∈ N := by
        refine sep_mem' hQ ?_
        zfdef
      obtain ⟨s, hs, hsT⟩ := hmeets T hT ⟨ZFSet.sep_subset, fun r hr ↦ by
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
        obtain ⟨t, ht, hrt, hm, -⟩ := extend_const_mem_rndBinSeqs hr empty_mem_zfNat_two (m + 1)
        exact ⟨t, ht, hrt, fun h ↦ (ZFSet.mem_sep.mp h).2 (hm (ZFSet.mem_insert _ _))⟩⟩
      have hns : n ∈ dom s := by
        by_contra hns
        exact hsT (ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hs).1, hns⟩)
      obtain ⟨k, hk⟩ := mem_dom.mp hns
      refine ⟨k, ZFSet.mem_sUnion.mpr ⟨s, hs, hk⟩, fun l hl ↦ ?_⟩
      obtain ⟨t, ht, hl⟩ := ZFSet.mem_sUnion.mp hl
      obtain ⟨r, hr, hsr, htr⟩ := hdir s hs t ht
      obtain ⟨m, -, hf⟩ := mem_finSeqs.mp hr
      exact (isFunction_of_isFunc hf).2 _ _ _ (htr hl) (hsr hk)
  refine ⟨_, mem_cantorRealsIn.mpr ⟨sUnion_mem hS, hxf⟩, fun T hT hTn hbody ↦ ?_⟩
  obtain ⟨t, ht, htT⟩ := hmeets T hT hTn
  exact htT (hbody t (ZFSet.mem_sep.mp ht).1 fun z hz ↦ ZFSet.mem_sUnion.mpr ⟨t, ht, hz⟩)

end Filter

end TopologyByExample.Forcing

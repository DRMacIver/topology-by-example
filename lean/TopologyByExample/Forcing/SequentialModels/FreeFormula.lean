/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SequentialModels.ForcedFormula
public import TopologyByExample.Forcing.SequentialModels.LeastOrder
public import TopologyByExample.Forcing.SequentialModels.GuessedRelations
public import TopologyByExample.Forcing.SequentialModels.FreeTransfer
import TopologyByExample.Forcing.CoherentTree.Truth
import all TopologyByExample.Forcing.SequentialModels.FarRelationIn

/-!
# A formula for posets which add free sequences

We consider posets which satisfy the isomorphism condition, preserve a Souslin tree `S`, and either
add a free sequence for a relation `R`, or add no set of natural numbers and make sure that in the
extension there is a poset which adds a free sequence for `R`. There is a formula which says that an
order describes such a poset. The relation is described by a pair `(α, Y)` as in the module on
guessed relations.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.NamedOrder

open TransitiveModel ProperIteration StageReflect CanjarIteration

/-! ### Tuples -/

/-- The tuple `(a, b, c, d, e)`. -/
def tup (a b c d e : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair a (ZFSet.pair b (ZFSet.pair c (ZFSet.pair d e)))

/-- The formula for tuples. -/
def TupF (T : Set ZFSet.{u}) (x a b c d e : ZFSet.{u}) : Prop :=
  ∃ x₁ ∈ T, x = ZFSet.pair a x₁ ∧ ∃ x₂ ∈ T, x₁ = ZFSet.pair b x₂ ∧ ∃ x₃ ∈ T,
    x₂ = ZFSet.pair c x₃ ∧ x₃ = ZFSet.pair d e

section

variable {T : Set ZFSet.{u}} [TransitiveModel T] {a b c d e : ZFSet.{u}}

theorem tup_mem (ha : a ∈ T) (hb : b ∈ T) (hc : c ∈ T) (hd : d ∈ T) (he : e ∈ T) :
    tup a b c d e ∈ T := pair_mem ha (pair_mem hb (pair_mem hc (pair_mem hd he)))

theorem tupF_iff {x : ZFSet.{u}} (hb : b ∈ T) (hc : c ∈ T) (hd : d ∈ T) (he : e ∈ T) :
    TupF T x a b c d e ↔ x = tup a b c d e := by
  constructor
  · rintro ⟨_, -, rfl, _, -, rfl, _, -, rfl, rfl⟩
    rfl
  · rintro rfl
    exact ⟨_, pair_mem hb (pair_mem hc (pair_mem hd he)), rfl, _, pair_mem hc (pair_mem hd he), rfl,
      _, pair_mem hd he, rfl, rfl⟩

omit [TransitiveModel T] in
theorem tup_inj {a' b' c' d' e' : ZFSet.{u}} (h : tup a b c d e = tup a' b' c' d' e') :
    a = a' ∧ b = b' ∧ c = c' ∧ d = d' ∧ e = e' := by
  simpa only [tup, ZFSet.pair_inj] using h

end

theorem pure_tupF (x a b c d e : ℕ) : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦
    TupF T (ρ x) (ρ a) (ρ b) (ρ c) (ρ d) (ρ e) := by
  unfold TupF
  exact pure_ex (.and (PureDelta0.isPair (a + 1) 0 (x + 1)).toPureFormula (pure_ex (.and
    (PureDelta0.isPair (b + 2) 0 1).toPureFormula (pure_ex (.and
      (PureDelta0.isPair (c + 3) 0 1).toPureFormula
        (PureDelta0.isPair (d + 3) (e + 3) 0).toPureFormula)))))

/-! ### The second poset -/

/-- All antichains of `S` in `T` are countable. -/
def KeepF (T : Set ZFSet.{u}) (S w : ZFSet.{u}) : Prop :=
  ∀ A ∈ T, A ⊆ S → (∀ s ∈ A, ∀ t ∈ A, ¬s = t → ¬s ⊆ t) → HasInjectionIn T A w

theorem pure_keepF (S w : ℕ) : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ KeepF T (ρ S) (ρ w) := by
  unfold KeepF
  refine pure_all (.imp ?_ (.imp (pure_ball 0 (pure_ball 1 (.imp
    (PureDelta0.eq 1 0).toPureFormula.not (PureDelta0.subset 1 0).toPureFormula.not)))
      (PureFormula.hasInjectionIn 0 (w + 1))))
  pure_terms

/-- The property of the extension by the second poset. The set `x` is the tuple of the tree, the
set of all sets of natural numbers of the ground model, `ω₁`, `ω` and the relation. -/
def FreeTheta (T : Set ZFSet.{u}) (x : ZFSet.{u}) : Prop :=
  ∃ S ∈ T, ∃ p ∈ T, ∃ o ∈ T, ∃ w ∈ T, ∃ R ∈ T, TupF T x S p o w R ∧ KeepF T S w ∧
    ∃ A ∈ T, ∃ B ∈ T, IsFreeSequenceOn T o p w R A B

theorem pure_freeTheta (x : ℕ) : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ FreeTheta T (ρ x) := by
  unfold FreeTheta
  exact pure_ex (pure_ex (pure_ex (pure_ex (pure_ex (.and (pure_tupF (x + 5) 4 3 2 1 0)
    (.and (pure_keepF 4 1) (pure_ex (pure_ex (isFreeSequenceOn_def 4 5 3 2 1 0)))))))))

/-- The formula for the property of the extension by the second poset. -/
noncomputable def freeFormula : ZFFormula :=
  (ModelFormula.of_pure (pure_freeTheta.{u} 0)).exists_formula.choose

/-- The order `r` on a subset of `X` satisfies the isomorphism condition, and all generic
extensions satisfy `θ` with the parameter `x`. -/
def OrderWith (θ : ZFFormula) (T : Set ZFSet.{u}) (r X x : ZFSet.{u}) : Prop :=
  ∃ P ∈ T, ((∀ z ∈ P, z ∈ X ∧ ZFSet.pair z z ∈ r) ∧ ∀ z ∈ X, ZFSet.pair z z ∈ r → z ∈ P) ∧
    PicF T P r ∧ ForcedF θ T P r x

theorem modelFormula_orderWith (θ : ZFFormula) (r X x : ℕ) :
    ModelFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ OrderWith θ T (ρ r) (ρ X) (ρ x) := by
  unfold OrderWith
  refine .ex (.and (.of_pure ?_) (.and (.of_pure (pure_picF 0 (r + 1)))
    (modelFormula_forcedF θ 0 (r + 1) (x + 1))))
  pure_terms

/-- The meaning of the formula. -/
theorem orderWith_iff {Θ : Set ZFSet.{u} → ZFSet.{u} → Prop} {θ : ZFFormula}
    (hθ : ∀ T, TransitiveModel T → ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ T) →
      (Realize T θ ρ ↔ Θ T (ρ 0))) (N : CTM.{u}) {X r x : ZFSet.{u}} (hX : X ∈ N.carrier)
    (hr : r ∈ N.carrier) (h : IsOrderOn X r) (hx : x ∈ N.carrier) :
    OrderWith θ N.carrier r X x ↔ IsPicIn N.carrier (orderPoset hX hr h) ∧
      ∀ H (hH : IsGeneric (orderPoset hX hr h) H), Θ (N.extend _ hH).carrier x := by
  have h1 := picF_iff (orderPoset hX hr h)
  have h2 := forcedF_iff hθ N (orderPoset hX hr h) rfl hx
  have hP {P : ZFSet.{u}} : ((∀ z ∈ P, z ∈ X ∧ ZFSet.pair z z ∈ r) ∧
      ∀ z ∈ X, ZFSet.pair z z ∈ r → z ∈ P) ↔ P = (orderPoset hX hr h).P := by
    constructor
    · rintro ⟨h, h'⟩
      ext z
      rw [mem_orderPoset]
      exact ⟨h z, fun hz ↦ h' z hz.1 hz.2⟩
    · rintro rfl
      exact ⟨fun z hz ↦ mem_orderPoset.mp hz, fun z hz hz' ↦ mem_orderPoset.mpr ⟨hz, hz'⟩⟩
  rw [← h1, ← h2]
  constructor
  · rintro ⟨P, -, h, h'⟩
    exact hP.mp h ▸ h'
  · exact fun h' ↦ ⟨_, (orderPoset hX hr h).P_mem, hP.mpr rfl, h'⟩

/-! ### The first poset -/

/-- The property of the extension by the first poset. The set `y` is the pair of `X` and the pair of
the order with one element and the tuple `x` as before. -/
def NextTheta (T : Set ZFSet.{u}) (y : ZFSet.{u}) : Prop :=
  ∃ X ∈ T, ∃ v ∈ T, y = ZFSet.pair X v ∧ ∃ t ∈ T, ∃ x ∈ T, v = ZFSet.pair t x ∧
    ∃ S ∈ T, ∃ p ∈ T, ∃ o ∈ T, ∃ w ∈ T, ∃ R ∈ T, (TupF T x S p o w R ∧ KeepF T S w ∧
      ∀ z ∈ T, z ⊆ w → z ∈ p) ∧ ∃ r ∈ T, OrderF r (fun | 0 => X | _ => t) ∧
        OrderWith freeFormula.{u} T r X x

theorem modelFormula_orderF (r X t : ℕ) : ModelFormula fun _ (ρ : ℕ → ZFSet.{u}) ↦
    OrderF (ρ r) (fun | 0 => ρ X | _ => ρ t) := by
  refine .of_pure (((pure_orderF 0).reindex (fun | 0 => r | 1 => X | _ => t)).of_iff
    fun _ _ ρ _ ↦ Iff.of_eq (congrArg _ ?_))
  funext i
  cases i <;> rfl

theorem modelFormula_nextTheta (y : ℕ) :
    ModelFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ NextTheta T (ρ y) := by
  have h1 : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ ∀ z ∈ T, z ⊆ ρ 1 → z ∈ ρ 3 := by
    refine pure_all ?_
    pure_terms
  have h2 : ModelFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ ∃ r ∈ T,
      OrderF r (fun | 0 => ρ 8 | _ => ρ 6) ∧ OrderWith freeFormula.{u} T r (ρ 8) (ρ 5) :=
    ((modelFormula_orderF 0 9 7).and (modelFormula_orderWith _ 0 9 6)).exists_mem
  have h3 := ((ModelFormula.of_pure ((pure_tupF 5 4 3 2 1 0).and
    ((pure_keepF 4 1).and h1))).and h2).exists_mem.exists_mem.exists_mem.exists_mem.exists_mem
  have h4 := ((ModelFormula.of_pure (PureDelta0.isPair 1 0 2).toPureFormula).and
    h3).exists_mem.exists_mem
  exact ((ModelFormula.of_pure (PureDelta0.isPair 1 0 (y + 2)).toPureFormula).and
    h4).exists_mem.exists_mem

/-- The formula for the property of the extension by the first poset. -/
noncomputable def nextFormula : ZFFormula :=
  (modelFormula_nextTheta.{u} 0).exists_formula.choose

/-! ### The property of orders -/

/-- The set `R` is the relation on `p` which is described by the set `Y` and the ordinal `α`. -/
def DecodeF (T : Set ZFSet.{u}) (α Y p R w : ZFSet.{u}) : Prop :=
  ∀ z ∈ T, z ∈ R ↔ ∃ a ∈ p, ∃ b ∈ p, z = ZFSet.pair a b ∧ ∃ o ∈ T, o = ∅ ∧ ∃ x ∈ α, ∃ y ∈ α,
    ZFSet.pair x (ZFSet.pair y w) ∈ Y ∧
      ∀ k ∈ w, (k ∈ a ↔ ZFSet.pair x (ZFSet.pair k o) ∈ Y) ∧
        (k ∈ b ↔ ZFSet.pair y (ZFSet.pair k o) ∈ Y)

theorem pure_decodeF (α Y p R w : ℕ) : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦
    DecodeF T (ρ α) (ρ Y) (ρ p) (ρ R) (ρ w) := by
  have hm (a b c d : ℕ) : PureFormula fun _ (ρ : ℕ → ZFSet.{u}) ↦
      ZFSet.pair (ρ a) (ZFSet.pair (ρ b) (ρ c)) ∈ ρ d := by pure_terms
  have h1 := (((PureDelta0.mem.{u} 0 5).toPureFormula.iff (hm 2 0 3 (Y + 7))).and
    ((PureDelta0.mem 0 4).toPureFormula.iff (hm 1 0 3 (Y + 7)))).ball (w + 6)
  exact pure_all ((PureDelta0.mem 0 (R + 1)).toPureFormula.iff (pure_bex (p + 1) (pure_bex (p + 2)
    ((PureDelta0.isPair 1 0 2).toPureFormula.and (pure_ex ((PureDelta0.isEmpty 0).toPureFormula.and
      (pure_bex (α + 4) (pure_bex (α + 5) ((hm 1 0 (w + 6) (Y + 6)).and h1)))))))))

/-- The property of orders for a given tuple `x`. The set `X` is the set of possible conditions, and
`t` is the order with one element. If there is an order which adds a free sequence, then the order
`r` adds one, and otherwise it is a first poset. -/
def ChoiceF (T : Set ZFSet.{u}) (r X t x : ZFSet.{u}) : Prop :=
  OrderWith freeFormula.{u} T r X x ∨
    (¬∃ s ∈ T, OrderF s (fun | 0 => X | _ => t) ∧ OrderWith freeFormula.{u} T s X x) ∧
      ∃ v ∈ T, v = ZFSet.pair t x ∧ ∃ y ∈ T, y = ZFSet.pair X v ∧
        OrderWith nextFormula.{u} T r X y

theorem modelFormula_choiceF (r X t x : ℕ) : ModelFormula fun T (ρ : ℕ → ZFSet.{u}) ↦
    ChoiceF T (ρ r) (ρ X) (ρ t) (ρ x) := by
  have h1 := ((modelFormula_orderF.{u} 0 (X + 1) (t + 1)).and
    (modelFormula_orderWith freeFormula.{u} 0 (X + 1) (x + 1))).exists_mem.not
  have h2 := ((ModelFormula.of_pure (PureDelta0.isPair.{u} (X + 2) 1 0).toPureFormula).and
    (modelFormula_orderWith nextFormula.{u} (r + 2) (X + 2) 0)).exists_mem
  exact (modelFormula_orderWith _ r X x).or (h1.and
    ((ModelFormula.of_pure (PureDelta0.isPair (t + 1) (x + 1) 0).toPureFormula).and h2).exists_mem)

/-- **The property of orders.** The variables are the order, the pair which describes the relation,
the set `X`, the order with one element, the tree, `ω₁` and `ω`. -/
def StepF (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ α ∈ T, ∃ Y ∈ T, ∃ p ∈ T, ∃ R ∈ T, ((ρ 1 = ZFSet.pair α Y ∧ ∀ z ∈ T, z ∈ p ↔ z ⊆ ρ 6) ∧
    DecodeF T α Y p R (ρ 6)) ∧
      ∃ x ∈ T, TupF T x (ρ 4) p (ρ 5) (ρ 6) R ∧ ChoiceF T (ρ 0) (ρ 2) (ρ 3) x

theorem modelFormula_stepF : ModelFormula StepF.{u} := by
  have h1 : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ ∀ z ∈ T, z ∈ ρ 1 ↔ z ⊆ ρ 10 :=
    pure_all ((PureDelta0.mem 0 2).toPureFormula.iff (PureDelta0.subset 0 11).toPureFormula)
  have h2 := ((ModelFormula.of_pure (pure_tupF.{u} 0 9 2 10 11 1)).and
    (modelFormula_choiceF 5 7 8 0)).exists_mem
  exact ((ModelFormula.of_pure (((PureDelta0.isPair 3 2 5).toPureFormula.and h1).and
    (pure_decodeF 3 2 1 0 10))).and h2).exists_mem.exists_mem.exists_mem.exists_mem

end TopologyByExample.Forcing.NamedOrder

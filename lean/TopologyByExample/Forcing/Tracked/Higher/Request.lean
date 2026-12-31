/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Higher.Guard
public import TopologyByExample.Forcing.CompactPoints.Iterand

/-!
# Requesting an order that also preserves adherence

The fixed parameter of the choice consists of the first uncountable
ordinal and the key of the space. A request can use both of these as
well as the current set of reals and the guessed relation. The formula
for the choice always includes the clopen algebra condition.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked.Boundary

open TransitiveModel TreePoset FarRelationRows CaptureFormula CompactPoints
open PointProduct.Single.Formula (term_fst term_snd)

/-- A request with arguments `ω₁`, the key, the set of reals and the guess. -/
structure Request where
  /-- What the generic extension should satisfy. -/
  test : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop
  /-- A common formula for the test in every model. -/
  uniform : Uniform.{u} fun V _ ρ ↦ test V (ρ 0) (ρ 1) (ρ 2) (ρ 3)

namespace Request

variable (R : Request.{u})

/-- A request in the ordinary coding of a guessed relation. -/
def ordinary {Ψ : Set ZFSet.{u} → ZFSet.{u} → Prop}
    (hΨ : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ Ψ T (ρ 0)) : Request.{u} where
  test V o _ p C := Ψ V (ZFSet.pair (ZFSet.pair o p) C)
  uniform := (FormulaMeta.pureFormula_toUniform hΨ).substitute
    (.last (.pair (.pair (.var 0) (.var 2)) (.var 3)))

/-- The parameter supplied to the iterand. -/
def input (o a p C : ZFSet.{u}) : ZFSet.{u} := ZFSet.pair (ZFSet.pair (ZFSet.pair o a) p) C

theorem checked : Uniform.{u} fun V _ ρ ↦
    (read (snd (fst (fst (ρ 0))))).Holds V ∧
      R.test V (fst (fst (fst (ρ 0)))) (snd (fst (fst (ρ 0)))) (snd (fst (ρ 0))) (snd (ρ 0)) :=
  (uniform_read.substitute (.last (term_snd (term_fst (term_fst (.var 0)))))).and
    (R.uniform.substitute (.cons (term_fst (term_fst (term_fst (.var 0))))
      (.cons (term_snd (term_fst (term_fst (.var 0))))
        (.cons (term_snd (term_fst (.var 0))) (.last (term_snd (.var 0)))))))

/-- The request together with preservation of the clopen algebra condition. -/
def form (T : Set ZFSet.{u}) (x : ZFSet.{u}) : Prop :=
  Realize T R.checked.choose fun _ ↦ x

theorem pure_form : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ R.form T (ρ 0) :=
  ⟨R.checked.choose.reindex (fun _ ↦ 0), fun _ _ _ _ ↦ realize_reindex _ _ _ _⟩

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A : Boundary.{u}} {o p C : ZFSet.{u}}

theorem form_iff (ho : o ∈ V) (ha : A.key ∈ V) (hp : p ∈ V) (hc : C ∈ V) :
    R.form V (input o A.key p C) ↔ A.Holds V ∧ R.test V o A.key p C := by
  have h := R.checked.choose_spec V (fun _ ↦ input o A.key p C) fun _ ↦
    pair_mem (pair_mem (pair_mem ho ha) hp) hc
  simpa only [form, input, fst_pair, snd_pair, read_key] using h

/-- A request addressed to the second coordinate of the input of `AfterF`. -/
def later (T : Set ZFSet.{u}) (x : ZFSet.{u}) : Prop :=
  ∃ y ∈ T, ∃ z ∈ T, x = ZFSet.pair y z ∧ R.form T z

theorem pure_later : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ R.later T (ρ 0) :=
  .ex (.ex (.and (PureDelta0.isPair 1 0 2).toPureFormula R.pure_form))

/-- Require a further good order that meets the request in all its extensions. -/
def prepare : Request.{u} where
  test V o a p C := AfterF R.pure_later V (ZFSet.pair (ZFSet.pair o p) (input o a p C))
  uniform := (FormulaMeta.pureFormula_toUniform (pure_afterF R.pure_later)).substitute
    (.last (.pair (.pair (.var 0) (.var 2)) (.pair
      (.pair (.pair (.var 0) (.var 1)) (.var 2)) (.var 3))))

theorem later_iff (ho : o ∈ V) (ha : A.key ∈ V) (hp : p ∈ V) (hc : C ∈ V) :
    R.later V (ZFSet.pair (ZFSet.pair o p) (input o A.key p C)) ↔
      A.Holds V ∧ R.test V o A.key p C := by
  rw [← form_iff R ho ha hp hc]
  constructor
  · rintro ⟨y, -, z, -, he, h⟩
    exact (ZFSet.pair_inj.mp he).2.symm ▸ h
  · exact fun h ↦ ⟨_, pair_mem ho hp, _, pair_mem (pair_mem (pair_mem ho ha) hp) hc, rfl, h⟩

theorem prepare_iff {N : CTM.{u}} (hw : PowerOneLeTwoIn N.carrier)
    (ha : A.key ∈ N.carrier) (hp : p ∈ N.carrier) (hc : C ∈ N.carrier) :
    R.prepare.test N.carrier (aleph1In N.carrier) A.key p C ↔
      ∃ Q, GoodPoset N Q ∧ ∀ H (hH : IsGeneric Q H),
        A.Holds (N.extend Q hH).carrier ∧
          R.test (N.extend Q hH).carrier (aleph1In N.carrier) A.key p C := by
  have ho := aleph1In_mem (M := N.carrier)
  refine (afterF_iff R.pure_later N hw hp
    (pair_mem (pair_mem (pair_mem ho ha) hp) hc)).trans ?_
  refine exists_congr fun Q ↦ and_congr_right fun _ ↦
    forall_congr' fun H ↦ forall_congr' fun hH ↦ ?_
  have hs : N.carrier ⊆ (N.extend Q hH).carrier := subset_genericExtension Q hH.one_mem
  exact R.later_iff (hs ho) (hs ha) (hs hp) (hs hc)

end Request

end TopologyByExample.Forcing.Tracked.Boundary

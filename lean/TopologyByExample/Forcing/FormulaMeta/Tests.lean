/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FormulaMeta.HTheta
public import TopologyByExample.Forcing.FormulaMeta.Parameters

/-!
# Tests for `FormulaMeta`

Short automated proofs for the following predicates:
- injections, products, domains, restrictions and cardinal successors,
- the evaluation of Borel codes (`IsOrdinal`, `IsDetCode`, `tuples`/`funsIn`, `snocSeq`),
- closed sentences for `CHIn`, `GCHIn`, `DiamondIn`, `ExistsBinarySouslinTreeIn` and for cardinals
  and function spaces,
- regular cardinals, `H(θ)` and the countable chain condition.
The tests also check that the attributes `@[zf_formula]` and `@[zf_term]` persist across modules.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FormulaMeta.Tests

open TransitiveModel TreePoset CaptureFormula FormulaMeta

/-! ### `PureDelta0` tests -/

/-- The base structure can be a different proof of the same ZF assumptions.
In particular it need not be the projection synthesized by typeclass search. -/
theorem test_params_two_instances (M : CTM.{u}) (h : TransitiveZF M.carrier)
    {a : ZFSet.{u}} (ha : a ∈ M.carrier) :
    Definable1 M.carrier (fun x ↦ x ∈ @aleph1In M.carrier h ∧ x ∈ a) := by
  zfparams [ha]

/-- Cross-module `@[zf_formula]` lookup for `IsInjection`. -/
theorem test_d0_isInjection :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ IsInjection (ρ 0) (ρ 1) (ρ 2)) := by
  pure_delta0

/-- Cross-module `@[zf_formula]` lookup for `ZFSet.prod`. -/
theorem test_d0_isProd :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 = ZFSet.prod (ρ 1) (ρ 2)) := by
  pure_delta0

/-- Bounded conjunction combining `IsOrdinal`, `IsFunc`, and `IsInjection` in one line. -/
theorem test_d0_combo :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ZFSet.IsOrdinal (ρ 0) ∧ ZFSet.IsFunc (ρ 0) (ρ 1) (ρ 2) ∧
        IsInjection (ρ 0) (ρ 1) (ρ 2)) := by
  pure_delta0

/-- Bounded quantifier over ordered pairs using `PureDelta0.ball_pair_mem`. -/
theorem test_d0_pair_quant :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ∀ x y, ZFSet.pair x y ∈ ρ 0 → x ∈ ρ 1 ∧ y ∈ ρ 2) := by
  pure_delta0

/-- Cross-module `@[zf_formula]` lookup for `IsTransitive`, `∩`, and `\`. -/
theorem test_d0_set_ops :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      (∀ x ∈ ρ 0, ∀ y ∈ x, y ∈ ρ 0) ∧ ρ 1 = ρ 2 ∩ ρ 3 ∧ ρ 4 = ρ 2 \ ρ 3) := by
  pure_delta0

/-! ### `PureFormula` tests -/

/-- Cross-module `@[zf_formula]` lookup for `HasInjectionIn`. -/
theorem test_pf_hasInjection :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ HasInjectionIn T (ρ 0) (ρ 1)) := by
  pure_formula

/-- Cardinal-successor specification synthesized via `@[zf_formula]` in one line. -/
theorem test_pf_cardSucc :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
      ZFSet.IsOrdinal (ρ 1) ∧ ¬ HasInjectionIn T (ρ 1) (ρ 0) ∧
      ∀ x ∈ ρ 1, HasInjectionIn T x (ρ 0)) := by
  pure_formula

/-- Unbounded quantifier combined with `HasInjectionIn` and `IsInjection`. -/
theorem test_pf_unbounded_combo :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
      ∃ f ∈ T, IsInjection (ρ 0) (ρ 1) f ∧ HasInjectionIn T (ρ 1) (ρ 2)) := by
  pure_formula

/-! ### `Uniform` & `Term` tests -/

/-- Composite `Term` for `restrict (dom (apply f x)) a` using cross-module `@[zf_term]`. -/
theorem test_term_nested :
    Term.{u} fun _ _ ρ ↦ restrict (dom (apply (ρ 0) (ρ 1))) (ρ 2) := by
  uform_auto

/-- `Term` for `snocSeq s k = insert (ZFSet.pair (dom s) k) s`. -/
theorem test_term_snocSeq :
    Term.{u} fun _ _ ρ ↦ insert (ZFSet.pair (dom (ρ 0)) (ρ 1)) (ρ 0) := by
  uform_auto

/-- `Term` for `funsIn V X l`. -/
theorem test_term_funsIn :
    Term.{u} fun V _ ρ ↦ funsIn V (ρ 0) (ρ 1) := by
  uform_auto

/-- `Term` for `ZFSet.prod (powersetIn V (ρ 0)) (cardSuccIn V (ρ 1))`. -/
theorem test_term_prod_pow_succ :
    Term.{u} fun V _ ρ ↦ ZFSet.prod (powersetIn V (ρ 0)) (cardSuccIn V (ρ 1)) := by
  uform_auto

/-- `Uniform` for `IsDetCode`-shaped uniqueness predicate. -/
theorem test_u_isDetCode_shape :
    Uniform.{u} fun V _ ρ ↦
      ∀ s ∈ V, ∀ l₁ ∈ V, ∀ l₂ ∈ V,
        ZFSet.pair s l₁ ∈ ρ 0 → ZFSet.pair s l₂ ∈ ρ 0 → l₁ = l₂ := by
  uform_auto

/-- `Uniform` for `HasInjectionIn` applied to nested `Term`s. -/
theorem test_u_hasInj_terms :
    Uniform.{u} fun V _ ρ ↦
      HasInjectionIn V (powersetIn V (ρ 0)) (cardSuccIn V (ρ 1)) := by
  uform_auto

/-- `Uniform` combining `dom`, `restrict`, `apply`, `IsOrdinal`, and `IsCountableIn`. -/
theorem test_u_mixed_combo :
    Uniform.{u} fun V _ ρ ↦
      ZFSet.IsOrdinal (ρ 0) ∧ IsCountableIn V (dom (restrict (ρ 1) (ρ 0))) ∧
        apply (ρ 1) (ρ 0) ∈ powersetIn V (ρ 2) := by
  uform_auto

/-! ### Closed `ZFFormula.IsSentence` tests -/

/-- Closed sentence for `CHIn`. -/
theorem test_sentence_CH :
    ∃ φ : ZFFormula, φ.IsSentence ∧
      ∀ (V : Set ZFSet.{u}) [TransitiveModel V] (ρ : ℕ → ZFSet.{u}),
        (∀ i, ρ i ∈ V) → (Realize V φ ρ ↔ CHIn V) := by
  zf_sentence

/-- Closed sentence for `GCHIn`. -/
theorem test_sentence_GCH :
    ∃ φ : ZFFormula, φ.IsSentence ∧
      ∀ (V : Set ZFSet.{u}) [TransitiveModel V] (ρ : ℕ → ZFSet.{u}),
        (∀ i, ρ i ∈ V) → (Realize V φ ρ ↔ GCHIn V) := by
  zf_sentence

/-- Closed sentence for `DiamondIn`. -/
theorem test_sentence_Diamond :
    ∃ φ : ZFFormula, φ.IsSentence ∧
      ∀ (V : Set ZFSet.{u}) [TransitiveModel V] (ρ : ℕ → ZFSet.{u}),
        (∀ i, ρ i ∈ V) → (Realize V φ ρ ↔ DiamondIn V) := by
  zf_sentence

/-- Closed sentence for `¬ ExistsBinarySouslinTreeIn V ∧ CHIn V`. -/
theorem test_sentence_SH_and_CH :
    ∃ φ : ZFFormula, φ.IsSentence ∧
      ∀ (V : Set ZFSet.{u}) [TransitiveModel V] (ρ : ℕ → ZFSet.{u}),
        (∀ i, ρ i ∈ V) → (Realize V φ ρ ↔ ¬ ExistsBinarySouslinTreeIn V ∧ CHIn V) := by
  zf_sentence

/-- Closed sentence for `HasInjectionIn V (cardSuccIn V (aleph2In V)) (powersetIn V (aleph1In V))`
(the clause `2^ℵ₁ ≥ ℵ₃`). -/
theorem test_sentence_large_power :
    ∃ φ : ZFFormula, φ.IsSentence ∧
      ∀ (V : Set ZFSet.{u}) [TransitiveModel V] (ρ : ℕ → ZFSet.{u}),
        (∀ i, ρ i ∈ V) →
          (Realize V φ ρ ↔
            HasInjectionIn V (cardSuccIn V (aleph2In V)) (powersetIn V (aleph1In V))) := by
  zf_sentence

/-! ### Symbolic `Nat` index & deep-disjunction regression tests -/

/-- Symbolic `Nat` indices (`ρ s`, `ρ a`, `ρ b`) in `pure_delta0` without `.reindex`. -/
theorem test_d0_symbolic_indices (s a b : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ∀ z ∈ ρ s, ∃ x ∈ ρ a, ∃ y ∈ ρ b, z = ZFSet.pair x y) := by
  pure_delta0

/-- Symbolic shifted indices (`ρ (w + 1)`, `ρ D`, `ρ s`) with pair quantifiers. -/
theorem test_d0_symbolic_shifted (w D s : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ∀ x y, ZFSet.pair x y ∈ ρ s → x ∈ ρ (w + 1) ∧ y ∈ ρ D) := by
  pure_delta0

/-- Symbolic `Nat` indices (`ρ w`, `ρ D`, `ρ s`, `ρ t`) in `pure_formula`. -/
theorem test_pf_symbolic_indices (w D s t : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
      ∃ n ∈ ρ w, ∃ g ∈ T, ZFSet.IsFunc n (ρ D) g ∧
        ∀ i ∈ ρ D, (∀ k ∈ n, ¬ ZFSet.pair k i ∈ g) →
          ∀ j ∈ ρ w, ∀ k ∈ ρ w, ZFSet.pair i j ∈ ρ s → ZFSet.pair i k ∈ ρ t → j = k) := by
  pure_formula

/-- Symbolic `Nat` indices (`ρ a`, `ρ (b + 1)`) in `uform_auto`. -/
theorem test_u_symbolic_indices (a b : ℕ) :
    Uniform.{u} fun _ _ ρ ↦
      ∀ x ∈ ρ a, ∃ y ∈ ρ (b + 1), ZFSet.pair x y ∈ ρ a ∧ ZFSet.IsOrdinal y := by
  uform_auto

/-- Deep 4-way disjunction inside nested bounded quantifiers within the default heartbeats,
as in the evaluation of Borel codes. -/
theorem test_u_deep_disjunction (a b : ℕ) :
    Uniform.{u} fun V _ ρ ↦
      (ZFSet.IsOrdinal (ρ a) ∧ IsFunction (ρ b) ∧ dom (ρ b) = ρ a) ∧
      ∀ s ∈ dom (ρ b),
        (∃ i ∈ ρ a, ZFSet.pair s (ZFSet.pair (zfNat 0) i) ∈ ρ b ∧
          ∀ t ∈ V, t ∈ apply (ρ b) s ↔ t ∈ ρ a ∧ apply t i = zfNat 0) ∨
        (ZFSet.pair s (zfNat 1) ∈ ρ b ∧
          ∀ t ∈ V, t ∈ apply (ρ b) s ↔ t ∈ ρ a ∧ t ∉ apply (ρ b) (zfNat 1)) ∨
        (ZFSet.pair s (zfNat 2) ∈ ρ b ∧
          ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair s k ∈ ρ b ∧
            apply (ρ b) k ∈ apply (ρ b) s) ∨
        (ZFSet.pair s (zfNat 3) ∈ ρ b ∧
          ∃ j ∈ ZFSet.omega.{u}, apply (ρ b) j = zfNat 3) := by
  uform_auto

/-! ### Regular cardinals, `H(θ)` and the countable chain condition -/

/-- `PureFormula` synthesizes `IsRegularCardinalIn` in one line. -/
theorem test_pf_isRegularCardinalIn :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ IsRegularCardinalIn T (ρ 0)) := by
  pure_formula

/-- `uform_auto` synthesizes `Term` composition of `cardIn`, `heredCardLtIn`, and `tc`
in one line via cross-module `@[zf_term]` lookup. -/
theorem test_term_cardIn_hered_tc :
    Term.{u} fun V _ ρ ↦ cardIn V (heredCardLtIn V (tc (ρ 0))) := by
  uform_auto

/-- `uform_auto` synthesizes `IsRegularCardinalIn` and `mem_heredCardLtIn` in one line. -/
theorem test_u_regular_hered :
    Uniform.{u} fun V _ ρ ↦
      IsRegularCardinalIn V (ρ 1) ∧ ρ 0 ∈ heredCardLtIn V (ρ 1) := by
  uform_auto

/-- `uform_auto` synthesizes `IsRegularCardinalIn` and `HasCCCRel` in one line. -/
theorem test_u_regular_and_ccc :
    Uniform.{u} fun V _ ρ ↦ IsRegularCardinalIn V (ρ 0) ∧ HasCCCRel V (ρ 1) (ρ 2) := by
  uform_auto

/-- `uform_auto` synthesizes `HasCCCRel` and `IsName` together in one line. -/
theorem test_u_ccc_and_name :
    Uniform.{u} fun V _ ρ ↦ HasCCCRel V (ρ 0) (ρ 1) ∧ IsName (ρ 0) (ρ 2) := by
  uform_auto

/-- `zf_sentence` synthesizes a closed sentence mentioning `CHIn`, `IsRegularCardinalIn`,
`heredCardLtIn`, `tc`, and `HasCCCRel` in one line. -/
theorem test_sentence_regular_ccc :
    ∃ φ : ZFFormula, φ.IsSentence ∧
      ∀ (V : Set ZFSet.{u}) [TransitiveModel V] (ρ : ℕ → ZFSet.{u}),
        (∀ i, ρ i ∈ V) →
        (Realize V φ ρ ↔
          CHIn V ∧ ∃ θ ∈ V, IsRegularCardinalIn V θ ∧
            ∃ x ∈ heredCardLtIn V θ, x = tc x ∧
            ∃ P ∈ V, ∃ le ∈ V, HasCCCRel V P le) := by
  zf_sentence

end TopologyByExample.Forcing.FormulaMeta.Tests

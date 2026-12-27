/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Satisfaction.Basic
public import TopologyByExample.Forcing.Sequence.BinaryAll
public import TopologyByExample.Forcing.Certificates.Sentence
public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.Definability.PureNotions
public import TopologyByExample.Forcing.FormulaMeta.Lib
public import TopologyByExample.Forcing.FormulaMeta.Tactic
public meta import TopologyByExample.Forcing.FormulaMeta.Attr
import TopologyByExample.Forcing.Sentences.Cardinals

/-!
# Closed sentences for principles about small cardinals and sets of numbers

A principle is stated for a transitive model `M` with quantifiers over `M` and with sets such as
`ω`, `ω₁` or the set of functions on `ω` in the sense of `M`. If each of these sets is uniformly
definable, then one closed sentence expresses the principle in every transitive model.

* `HasSentence.of_uniform`: a uniform property of models is given by a sentence. The tactic
  `uform_auto` proves uniformity; for this we register rules for the sets `omegaFunsIn`,
  `rndBinSeqs` and `alephOmegaIn` and for the notions `IsInfiniteSubOmega`, `AlmostSubset`,
  `EventuallyLe`, `IsTowerIn` and `FinitePartIn`.
* `PureFormula.exists_sentence_aleph1`, `PureFormula.exists_sentence_aleph2` and
  `MillerSyntax.closed`: a pure formula in which `ω`, `ω₁` and other sets of the model are
  substituted gives a sentence.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel TreePoset CaptureFormula FormulaMeta

/-- A property of transitive models which one formula defines is given by a closed sentence. -/
theorem HasSentence.of_uniform {P : (K : Set ZFSet.{u}) → [TransitiveModel K] → Prop}
    (h : Uniform.{u} fun K _ _ ↦ P K) : HasSentence P := by
  obtain ⟨φ, hs, hφ⟩ := uniform_toSentence h
  exact ⟨φ, hs, fun K _ ↦ hφ K _ fun _ ↦ empty_mem K⟩

/-! ### Notions about numbers and functions on the numbers -/

/-- The set of functions on `ω` is a uniform term. -/
@[zf_term]
theorem term_omegaFunsIn : Term.{u} fun V _ _ ↦ omegaFunsIn V := by
  have h : Term.{u} fun V _ _ ↦ funsIn V ZFSet.omega ZFSet.omega := by uform_auto
  refine ⟨fun V _ _ _ ↦ omegaFunsIn_mem, h.graph.of_iff fun V _ ρ _ ↦ ?_⟩
  have e : funsIn V ZFSet.omega ZFSet.omega = omegaFunsIn V :=
    ZFSet.ext fun f ↦ by rw [mem_omegaFunsIn, mem_funsIn omega_mem omega_mem]
  rw [e]

/-- Being an infinite set of numbers is uniformly definable. -/
@[zf_formula]
theorem u_isInfiniteSubOmega : Uniform.{u} fun _ _ ρ ↦ IsInfiniteSubOmega (ρ 0) := by
  unfold IsInfiniteSubOmega
  uform_auto

/-- Inclusion modulo a finite set is uniformly definable. -/
@[zf_formula]
theorem u_almostSubset : Uniform.{u} fun _ _ ρ ↦ AlmostSubset (ρ 0) (ρ 1) := by
  unfold AlmostSubset
  uform_auto

/-- Being a finite subset is uniformly definable. -/
@[zf_formula]
theorem u_finitePartIn : Uniform.{u} fun V _ ρ ↦ FinitePartIn V (ρ 0) (ρ 1) := by
  unfold FinitePartIn
  uform_auto

/-- Eventual domination is uniformly definable. -/
@[zf_formula]
theorem u_eventuallyLe : Uniform.{u} fun _ _ ρ ↦ EventuallyLe (ρ 0) (ρ 1) := by
  unfold EventuallyLe
  uform_auto

/-- Being a tower is uniformly definable. -/
@[zf_formula]
theorem u_isTowerIn : Uniform.{u} fun V _ ρ ↦ IsTowerIn V (ρ 0) (ρ 1) := by
  unfold IsTowerIn
  uform_auto

/-- The set of finite binary sequences is a uniform term. -/
@[zf_term]
theorem term_rndBinSeqs : Term.{u} fun _ _ _ ↦ rndBinSeqs := by
  refine ⟨fun _ _ _ _ ↦ rndBinSeqs_mem, .eq_value (F := fun _ _ ↦ rndBinSeqs)
    (fun _ _ ↦ rndBinSeqs_mem) ?_⟩
  have h : Uniform.{u} fun _ _ ρ ↦ ∃ n ∈ ZFSet.omega, ZFSet.IsFunc n (zfNat 2) (ρ 0) := by
    uform_auto
  exact h.of_iff fun _ _ _ _ ↦ mem_finSeqs.symm

/-- The cardinal `ℵ_ω` is a uniform term. -/
@[zf_term]
theorem term_alephOmegaIn : Term.{u} fun V _ _ ↦ alephOmegaIn V := by
  refine ⟨fun _ _ _ _ ↦ alephOmegaIn_mem, .ex (.and (.isOmega 0) (.isAlephOmegaF 0 1)),
    fun V _ ρ hρ ↦ ⟨?_, fun h ↦ ?_⟩⟩
  · rintro ⟨w, hw, h₁, h₂⟩
    exact (realize_isAlephOmegaF ((realize_isOmega_iff trans hw).mp h₁) (hρ 0)).mp h₂
  · exact ⟨_, omega_mem, (realize_isOmega_iff trans omega_mem).mpr rfl,
      (realize_isAlephOmegaF (w := 0) (aω := 1) (ρ := envCons ZFSet.omega ρ) rfl (hρ 0)).mpr h⟩

/-! ### Sentences from pure formulas -/

namespace PureFormula

/-- A property of `ω₁` and `ω` given by a formula is expressed by a closed sentence. -/
theorem exists_sentence_aleph1 {P : Set ZFSet.{0} → ZFSet.{0} → ZFSet.{0} → Prop}
    (hP : PureFormula fun T ρ ↦ P T (ρ 0) (ρ 1)) : ∃ φ : ZFFormula, φ.IsSentence ∧
      ∀ (M : Set ZFSet.{0}) [TransitiveModel M],
        Satisfies M φ ↔ P M (aleph1In M) ZFSet.omega :=
  HasSentence.of_uniform (app₂ (R := fun T _ ↦ P T) (pureFormula_toUniform hP) .aleph1 .omega)

/-- A property of `ω₂`, `ω₁`, the power set of `ω` and `ω` given by a formula is expressed by a
closed sentence. -/
theorem exists_sentence_aleph2
    {P : Set ZFSet.{0} → ZFSet.{0} → ZFSet.{0} → ZFSet.{0} → ZFSet.{0} → Prop}
    (hP : PureFormula fun T ρ ↦ P T (ρ 0) (ρ 1) (ρ 2) (ρ 3)) : ∃ φ : ZFFormula, φ.IsSentence ∧
      ∀ (M : Set ZFSet.{0}) [TransitiveModel M], Satisfies M φ ↔
        P M (aleph2In M) (aleph1In M) (powersetIn M ZFSet.omega) ZFSet.omega :=
  HasSentence.of_uniform (app₄ (R := fun T _ ↦ P T) (pureFormula_toUniform hP) term_aleph2 .aleph1
    (term_powersetIn .omega) .omega)

end PureFormula

namespace MillerSyntax

/-- A condition on a transitive set and six sets. -/
abbrev Body :=
  Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop

/-- The condition `E` is given by a pure formula. -/
@[expose] def Expressible (E : Body.{u}) : Prop :=
  PureFormula fun T ρ ↦ E T (ρ 5) (ρ 4) (ρ 3) (ρ 2) (ρ 1) (ρ 0)

/-- The condition `E` for `ω`, `ω₁`, the sets of naturals, the functions on `ω`, the sequences of
sets of naturals and the families of functions of the model `T`. -/
@[expose] def Interpreted (E : Body.{u}) (T : Set ZFSet.{u}) [TransitiveModel T] : Prop :=
  E T ZFSet.omega (aleph1In T) (powersetIn T ZFSet.omega) (omegaFunsIn T)
    (funsIn T ZFSet.omega (powersetIn T ZFSet.omega)) (powersetIn T (omegaFunsIn T))

/-- If the condition `E` is given by a pure formula and its interpretation in each transitive model
is the property `P`, then `P` is expressed by a closed sentence. -/
theorem closed {E : Body.{0}} (hE : Expressible E)
    (P : ∀ T : Set ZFSet.{0}, ∀ [TransitiveModel T], Prop)
    (hp : ∀ (T : Set ZFSet.{0}) [TransitiveModel T], Interpreted E T ↔ P T) :
    ∃ φ : ZFFormula, φ.IsSentence ∧
      ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ P M) := by
  have hP := term_powersetIn.{0} .omega
  obtain ⟨φ, hs, hφ⟩ : HasSentence fun T _ ↦ Interpreted E T := HasSentence.of_uniform
    (app₆ (R := fun T _ q s f p κ w ↦ E T w κ p f s q) (pureFormula_toUniform hE)
      (term_powersetIn term_omegaFunsIn) (term_funsIn .omega hP) term_omegaFunsIn hP .aleph1 .omega)
  exact ⟨φ, hs, fun M _ ↦ (hφ M).trans (hp M)⟩

end MillerSyntax

end TopologyByExample.Forcing

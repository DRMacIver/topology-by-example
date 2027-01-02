/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Finite
public import TopologyByExample.Forcing.Definability.Pure
public import TopologyByExample.Forcing.Sentences.BlocksReals

/-!
# Predicates given by one formula in all transitive models

A predicate on tuples of a transitive model is *uniform* if one first-order formula without
parameters defines it in every transitive model. Uniform predicates are closed under the logical
operations and under substitution of uniformly definable sets. The first uncountable cardinal,
countability, finiteness and binary Souslin trees are uniform.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TreePoset

open TransitiveModel

/-- A predicate defined by one formula in all transitive models. -/
@[expose]
def UniformOver (Δ : Set ZFSet.{u} → Prop)
    (P : ∀ (V : Set ZFSet.{u}) [ModelOf Δ V], (ℕ → ZFSet.{u}) → Prop) : Prop :=
  ∃ φ : ZFFormula, ∀ (V : Set ZFSet.{u}) [ModelOf Δ V] (ρ : ℕ → ZFSet.{u}),
    (∀ i, ρ i ∈ V) → (Realize V φ ρ ↔ P V ρ)

/-- Uniform definability in transitive models of ZFC. -/
abbrev Uniform (P : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → Prop) : Prop :=
  UniformOver ChoiceIn P

variable {Δ : Set ZFSet.{u} → Prop}

namespace UniformOver

variable {P Q : ∀ (V : Set ZFSet.{u}) [ModelOf Δ V], (ℕ → ZFSet.{u}) → Prop}

/-- A predicate equivalent to a uniform one on tuples of the model is uniform. -/
theorem of_iff (hP : UniformOver Δ P)
    (h : ∀ (V : Set ZFSet.{u}) [ModelOf Δ V] (ρ : ℕ → ZFSet.{u}), (∀ i, ρ i ∈ V) →
      (P V ρ ↔ Q V ρ)) : UniformOver Δ Q :=
  hP.imp fun _ hφ V _ ρ hρ ↦ (hφ V ρ hρ).trans (h V ρ hρ)

/-- Bounded predicates are uniform. -/
theorem bounded {R : (ℕ → ZFSet.{u}) → Prop} (hR : PureDelta0 R) :
    UniformOver Δ fun _ _ ρ ↦ R ρ := by
  obtain ⟨φ, -, hφ⟩ := hR
  exact ⟨φ, fun V _ ρ hρ ↦ hφ V trans ρ hρ⟩

/-- A predicate defined by a formula in all transitive classes is uniform. -/
theorem of_pure {R : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hR : PureFormula R) :
    UniformOver Δ fun V _ ρ ↦ R V ρ :=
  hR.exists_formula.imp fun _ h V _ ρ hρ ↦ h V trans ρ hρ

/-- Uniform predicates are closed under conjunction. -/
theorem and (hP : UniformOver Δ P) (hQ : UniformOver Δ Q) :
    UniformOver Δ fun V _ ρ ↦ P V ρ ∧ Q V ρ := by
  obtain ⟨φ, hφ⟩ := hP
  obtain ⟨ψ, hψ⟩ := hQ
  exact ⟨.and φ ψ, fun V _ ρ hρ ↦ and_congr (hφ V ρ hρ) (hψ V ρ hρ)⟩

/-- Uniform predicates are closed under negation. -/
theorem not (hP : UniformOver Δ P) : UniformOver Δ fun V _ ρ ↦ ¬ P V ρ := by
  obtain ⟨φ, hφ⟩ := hP
  exact ⟨.not φ, fun V _ ρ hρ ↦ not_congr (hφ V ρ hρ)⟩

/-- Uniform predicates are closed under disjunction. -/
theorem or (hP : UniformOver Δ P) (hQ : UniformOver Δ Q) :
    UniformOver Δ fun V _ ρ ↦ P V ρ ∨ Q V ρ :=
  (hP.not.and hQ.not).not.of_iff fun _ _ _ _ ↦ by rw [not_and_or, not_not, not_not]

/-- Uniform predicates are closed under equivalence. -/
theorem iff (hP : UniformOver Δ P) (hQ : UniformOver Δ Q) :
    UniformOver Δ fun V _ ρ ↦ (P V ρ ↔ Q V ρ) :=
  ((hP.and hQ).or (hP.not.and hQ.not)).of_iff fun _ _ _ _ ↦ iff_iff_and_or_not_and_not.symm

/-- Uniform predicates are closed under quantification over the model. -/
theorem ex (hP : UniformOver Δ P) : UniformOver Δ fun V _ ρ ↦ ∃ x ∈ V, P V (envCons x ρ) := by
  obtain ⟨φ, hφ⟩ := hP
  refine ⟨.ex φ, fun V _ ρ hρ ↦ exists_congr fun x ↦ and_congr_right fun hx ↦ hφ V _ ?_⟩
  rintro (_ | i)
  exacts [hx, hρ i]

/-- Uniform predicates are closed under renaming of variables. -/
theorem reindex (hP : UniformOver Δ P) (σ : ℕ → ℕ) : UniformOver Δ fun V _ ρ ↦ P V (ρ ∘ σ) := by
  obtain ⟨φ, hφ⟩ := hP
  refine ⟨φ.reindex σ, fun V _ ρ hρ ↦ ?_⟩
  rw [realize_reindex]
  exact hφ V _ fun i ↦ hρ (σ i)

/-- A set is uniformly definable if membership in it is. -/
theorem eq_value {F : ∀ (V : Set ZFSet.{u}) [ModelOf Δ V], ZFSet.{u}}
    (hm : ∀ (V : Set ZFSet.{u}) [ModelOf Δ V], F V ∈ V)
    (h : UniformOver Δ fun V _ ρ ↦ ρ 0 ∈ F V) : UniformOver Δ fun V _ ρ ↦ ρ 0 = F V := by
  refine ((bounded (PureDelta0.mem 0 1)).iff h).not.ex.not.of_iff fun V _ ρ hρ ↦ ?_
  push Not
  constructor
  · intro h
    exact ZFSet.ext fun x ↦ ⟨fun hx ↦ (h x (trans (hρ 0) hx)).mp hx,
      fun hx ↦ (h x (trans (hm V) hx)).mpr hx⟩
  · intro h x _
    change x ∈ ρ 0 ↔ x ∈ F V
    rw [h]

/-- Substitution of a uniformly definable set for the first variable. -/
theorem subst {F : ∀ (V : Set ZFSet.{u}) [ModelOf Δ V], ZFSet.{u}}
    (hm : ∀ (V : Set ZFSet.{u}) [ModelOf Δ V], F V ∈ V)
    (hF : UniformOver Δ fun V _ ρ ↦ ρ 0 = F V) (hP : UniformOver Δ P) :
    UniformOver Δ fun V _ ρ ↦ P V (envCons (F V) ρ) :=
  (hF.and hP).ex.of_iff fun V _ _ _ ↦
    ⟨fun ⟨_, _, h, hp⟩ ↦ (show _ = F V from h) ▸ hp, fun h ↦ ⟨F V, hm V, rfl, h⟩⟩

end UniformOver

namespace Uniform

export UniformOver (eq_value subst)

/-- Specialize the model hypothesis even when the result has no expected type. -/
theorem bounded {R : (ℕ → ZFSet.{u}) → Prop} (hR : PureDelta0 R) :
    Uniform fun _ _ ρ ↦ R ρ := UniformOver.bounded hR

/-- A formula valid on every transitive class gives a ZFC-uniform formula. -/
theorem of_pure {R : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hR : PureFormula R) :
    Uniform fun V _ ρ ↦ R V ρ := UniformOver.of_pure hR

variable {P Q : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → Prop}

/-- A predicate equivalent to a uniform one on tuples of the model is uniform. -/
theorem of_iff (hP : Uniform P)
    (h : ∀ (V : Set ZFSet.{u}) [TransitiveModel V] (ρ : ℕ → ZFSet.{u}), (∀ i, ρ i ∈ V) →
      (P V ρ ↔ Q V ρ)) : Uniform Q :=
  UniformOver.of_iff hP h

/-- Uniform predicates are closed under conjunction. -/
theorem and (hP : Uniform P) (hQ : Uniform Q) : Uniform fun V _ ρ ↦ P V ρ ∧ Q V ρ :=
  UniformOver.and hP hQ

/-- Uniform predicates are closed under negation. -/
theorem not (hP : Uniform P) : Uniform fun V _ ρ ↦ ¬ P V ρ :=
  UniformOver.not hP

/-- Uniform predicates are closed under disjunction. -/
theorem or (hP : Uniform P) (hQ : Uniform Q) : Uniform fun V _ ρ ↦ P V ρ ∨ Q V ρ :=
  UniformOver.or hP hQ

/-- Uniform predicates are closed under equivalence. -/
theorem iff (hP : Uniform P) (hQ : Uniform Q) : Uniform fun V _ ρ ↦ (P V ρ ↔ Q V ρ) :=
  UniformOver.iff hP hQ

/-- Uniform predicates are closed under quantification over the model. -/
theorem ex (hP : Uniform P) : Uniform fun V _ ρ ↦ ∃ x ∈ V, P V (envCons x ρ) :=
  UniformOver.ex hP

/-- Uniform predicates are closed under renaming of variables. -/
theorem reindex (hP : Uniform P) (σ : ℕ → ℕ) : Uniform fun V _ ρ ↦ P V (ρ ∘ σ) :=
  UniformOver.reindex hP σ

end Uniform


/-- The first uncountable cardinal of the model is uniformly definable. -/
theorem uniform_aleph1 : UniformOver Δ fun V _ ρ ↦ ρ 0 = aleph1In V := by
  have h : UniformOver Δ fun V _ ρ ↦ ρ 0 = ZFSet.omega → ρ 1 = aleph1In V := by
    refine ⟨.not (.and (ZFFormula.isOmega 0) (.not (ZFFormula.isCardSuccF 0 1))),
      fun V _ ρ hρ ↦ ?_⟩
    rw [realize_not, realize_and, realize_not, realize_isOmega_iff trans (hρ 0), not_and_not_right]
    exact forall_congr' fun h ↦ realize_isCardSuccF_omega h (hρ 1)
  have hw : UniformOver Δ fun _ _ ρ ↦ ρ 0 = ZFSet.omega := .bounded (PureDelta0.isOmega 0)
  refine (hw.and h).ex.of_iff fun V _ ρ _ ↦ ⟨fun ⟨_, _, h₁, h₂⟩ ↦ h₂ h₁, fun h ↦ ?_⟩
  exact ⟨ZFSet.omega, omega_mem, rfl, fun _ ↦ h⟩

/-- Being a binary Souslin tree is uniformly definable. -/
theorem uniform_tree : Uniform.{u} fun V _ ρ ↦ IsBinarySouslinTreeIn V (ρ 0) := by
  have h : Uniform.{u} fun V _ ρ ↦ (ρ 0 = ZFSet.omega ∧ ρ 1 = aleph1In V ∧ ρ 2 = zfNat 2) ∧
      IsBinarySouslinTreeIn V (ρ 3) := by
    refine ⟨.and (.and (ZFFormula.isOmega 0) (.and (.and (ZFFormula.isOmega 0)
      (ZFFormula.isCardSuccF 0 1)) (ZFFormula.isTwoF 2)))
      (ZFFormula.isBinarySouslinTreeF 0 1 2 3), fun V _ ρ hρ ↦ ?_⟩
    rw [realize_and, realize_and, realize_and, realize_and, realize_isOmega_iff trans (hρ 0),
      realize_isTwoF (hρ 2)]
    constructor
    · rintro ⟨⟨h0, ⟨-, h1⟩, h2⟩, h⟩
      have h1 := (realize_isCardSuccF_omega h0 (hρ 1)).mp h1
      exact ⟨⟨h0, h1, h2⟩, (realize_isBinarySouslinTreeF h0 h1 h2 (hρ 3)).mp h⟩
    · rintro ⟨⟨h0, h1, h2⟩, h⟩
      exact ⟨⟨h0, ⟨h0, (realize_isCardSuccF_omega h0 (hρ 1)).mpr h1⟩, h2⟩,
        (realize_isBinarySouslinTreeF h0 h1 h2 (hρ 3)).mpr h⟩
  refine h.ex.ex.ex.of_iff fun V _ ρ _ ↦ ⟨fun ⟨_, _, _, _, _, _, _, h⟩ ↦ h, fun h ↦ ?_⟩
  exact ⟨_, trans omega_mem (zfNat_mem_omega 2), _, aleph1In_mem, _, omega_mem, ⟨rfl, rfl, rfl⟩, h⟩

/-- Countability is uniformly definable. -/
theorem uniform_countable : UniformOver Δ fun V _ ρ ↦ IsCountableIn V (ρ 0) :=
  (UniformOver.subst (P := fun V _ ρ ↦ HasInjectionIn V (ρ 1) (ρ 0)) (fun _ ↦ omega_mem)
    (.bounded (PureDelta0.isOmega 0))
    ((UniformOver.bounded (PureDelta0.isInjection 2 1 0)).ex.of_iff fun _ _ _ _ ↦
    Iff.rfl)).of_iff
      fun _ _ _ _ ↦ Iff.rfl

/-- Finiteness is uniformly definable. -/
theorem uniform_finite : UniformOver Δ fun V _ ρ ↦ IsFiniteIn V (ρ 0) := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ n ∈ ρ 1, IsBijection n (ρ 3) (ρ 2)) :=
    .bex 1 (((PureDelta0.isInjection 0 4 3).and ((PureDelta0.isFunc 0 4 3).and
      (PureDelta0.ball 4 (PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 5))))).of_iff fun _ ↦ Iff.rfl)
  have hw : UniformOver Δ fun _ _ ρ ↦ ρ 0 = ZFSet.omega := .bounded (PureDelta0.isOmega 0)
  refine ((hw.and (UniformOver.bounded (h.reindex
    (fun | 0 => 3 | 1 => 0 | 2 => 1 | _ => 2)))).ex.ex).of_iff fun V _ ρ _ ↦ ?_
  constructor
  · rintro ⟨f, hf, w, _, (rfl : w = _), n, hn, h⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨k, f, hf, h⟩
  · rintro ⟨k, f, hf, h⟩
    exact ⟨f, hf, _, omega_mem, rfl, _, zfNat_mem_omega k, h⟩

end TopologyByExample.Forcing.TreePoset

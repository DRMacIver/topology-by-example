/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Satisfaction

/-!
# Regular cardinals and hereditary size in the isomorphism test

Uniform formulas for H(θ) at regular cardinals suffice. This
avoids expressing the cumulative hierarchy in the order test.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel TreePoset StageChoice ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H K N α β θ x y z A B f : ZFSet.{u}}
  {t s r w : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}


/-- Substitution of three terms at the head of an assignment. -/
theorem ternary
    {F : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (h : Uniform fun V _ ρ ↦ F V (ρ 0) (ρ 1) (ρ 2)) (ht : Term t) (hs : Term s) (hr : Term r) :
    Uniform fun V _ ρ ↦ F V (t V ρ) (s V ρ) (r V ρ) :=
  hr.bind (hs.shift.bind (ht.shift.shift.bind h))

/-- Successor of the first uncountable cardinal. -/
theorem two : Term.{u} fun V _ _ ↦ aleph2In V := by
  refine ⟨fun _ _ _ _ ↦ aleph2In_mem, ?_⟩
  have h : Uniform.{u} fun V _ ρ ↦ ρ 1 = cardSuccIn V (ρ 0) :=
    ⟨.isCardSuccF 0 1, fun _ _ _ h ↦ realize_isCardSuccF (h 0) (h 1)⟩
  exact Term.aleph.bind h

/-- Cardinal comparison in the model. -/
theorem embeds (ht : Term t) (hs : Term s) :
    Uniform fun V _ ρ ↦ HasInjectionIn V (t V ρ) (s V ρ) := by
  apply Term.binary (F := fun V _ ↦ HasInjectionIn V) _ ht hs
  unfold HasInjectionIn IsInjection
  udef

/-- Regular cardinal test without function evaluation terms. -/
theorem regular (ht : Term t) :
    Uniform fun V _ ρ ↦ IsRegularCardinalIn V (t V ρ) := by
  have hd : Uniform.{u} fun V _ ρ ↦ IsCardinalIn V (ρ 0) ∧ ZFSet.omega ⊆ ρ 0 ∧
      ∀ α ∈ ρ 0, ∀ f ∈ V, ZFSet.IsFunc α (ρ 0) f →
        ∃ β ∈ ρ 0, ∀ ξ ∈ α, ∀ y ∈ ρ 0, ZFSet.pair ξ y ∈ f → y ∈ β := by
    unfold IsCardinalIn
    udef [embeds]
  apply ht.bind (P := fun V _ ρ ↦ IsRegularCardinalIn V (ρ 0))
  refine hd.of_iff fun V _ ρ _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
  constructor
  · intro h α ha f hf hF
    obtain ⟨β, hb, hh⟩ := h α ha f hf hF
    exact ⟨β, hb, fun i hi ↦ hh i hi _ (apply_mem_codomain hF hi)
      (pair_apply_mem (isFunction_of_isFunc hF) ((dom_eq_of_isFunc hF).symm ▸ hi))⟩
  intro h α ha f hf hF
  obtain ⟨β, hb, hh⟩ := h α ha f hf hF
  exact ⟨β, hb, fun i hi y _ hp ↦ (apply_eq_of_mem (isFunction_of_isFunc hF) hp) ▸ hh i hi⟩

/-- Minimality defines transitive closure uniformly. -/
theorem transitiveClosure (ht : Term t) : Term fun V _ ρ ↦ tc (t V ρ) := by
  have hd : Uniform.{u} fun V _ ρ ↦ (ρ 1 ⊆ ρ 0) ∧ (ρ 0).IsTransitive ∧
      ∀ X ∈ V, (ρ 1 ⊆ X) → X.IsTransitive → ρ 0 ⊆ X := by
    unfold ZFSet.IsTransitive
    udef
  have he : Uniform.{u} fun _ _ ρ ↦ ρ 0 = tc (ρ 1) := by
    refine hd.of_iff fun _ _ ρ hρ ↦ ⟨fun ⟨h, h', hm⟩ ↦ ?_, fun h ↦ ?_⟩
    · exact ZFSet.ext fun _ ↦
        ⟨fun hz ↦ hm _ (tc_mem (hρ 1)) (subset_tc _) (isTransitive_tc _) hz,
          fun hz ↦ tc_subset_of_isTransitive h h' hz⟩
    rw [h]
    exact ⟨subset_tc _, isTransitive_tc _, fun _ _ h ↦ tc_subset_of_isTransitive h⟩
  exact ⟨fun V _ ρ h ↦ tc_mem (ht.mem V ρ h),
    ht.shift.bind (he.reindex fun | 0 => 1 | _ => 0)⟩

/-- The size test on all members of H(θ). -/
def Hereditary (V : Set ZFSet.{u}) (θ H : ZFSet.{u}) :=
  ∀ x ∈ V, x ∈ H ↔ ∃ α ∈ θ, HasInjectionIn V (tc x) α

/-- A uniform specification of H(θ) at cardinals. -/
theorem hereditary (ht : Term t) (hs : Term s) :
    Uniform fun V _ ρ ↦ Hereditary V (t V ρ) (s V ρ) := by
  apply Term.binary (F := fun V _ ↦ Hereditary V) _ ht hs
  unfold Hereditary
  udef [embeds, transitiveClosure]

/-- The actual value is characterized at any cardinal of the model. -/
theorem hereditary_iff (hθ : θ ∈ V) (hc : IsCardinalIn V θ) (hh : H ∈ V) :
    Hereditary V θ H ↔ H = heredCardLtIn V θ := by
  constructor
  · intro h
    exact ZFSet.ext fun x ↦ ⟨fun hx ↦ (mem_heredCardLtIn hθ hc).mpr
      ⟨trans hh hx, (h x (trans hh hx)).mp hx⟩, fun hx ↦
        let ⟨hm, hs⟩ := (mem_heredCardLtIn hθ hc).mp hx
        (h x hm).mpr hs⟩
  rintro rfl x hx
  rw [mem_heredCardLtIn hθ hc, and_iff_right hx]

end TopologyByExample.Forcing.TightIteration

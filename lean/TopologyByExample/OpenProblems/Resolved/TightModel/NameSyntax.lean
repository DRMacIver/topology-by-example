/-
Copyright (c) 2026 Deklan Webster, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Sets
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Uniform
public import TopologyByExample.OpenProblems.Resolved.TightModel.PicSyntax

/-!
# Forcing with a variable order in a uniform specification

Use the common formula for the forcing relation with a variable order.
The other two rules test a name and build the check name of a parameter.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster. The uniform forcing proof was shortened by Codex (OpenAI's AI model)
working under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel TreePoset StageChoice ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H K N α β θ x y z A B f : ZFSet.{u}}
  {t s r w : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}


/-- The test for a name uses a set containing its subnames. -/
theorem names (ht : Term t) (hs : Term s) :
    Uniform fun V _ ρ ↦ IsName (t V ρ) (s V ρ) := by
  apply Term.binary (F := fun _ _ ↦ IsName) _ ht hs
  have hd : Uniform.{u} fun V _ ρ ↦ ∃ S ∈ V, ρ 1 ∈ S ∧ IsNameSet (ρ 0) S := by
    unfold IsNameSet
    udef
  exact hd.of_iff fun _ _ _ h ↦ ⟨fun ⟨_, _, hx, hh⟩ ↦ hh.isName hx,
    fun hn ↦ hn.exists_nameSet_mem (h 0) (h 1)⟩

/-- The check name for the order with empty maximum. -/
theorem checked (ht : Term t) : Term fun V _ ρ ↦ check ∅ (t V ρ) := by
  have hd : Uniform.{u} fun V _ ρ ↦ ∃ f ∈ V, IsCheckApprox ∅ f ∧
      ρ 1 ∈ dom f ∧ ZFSet.pair (ρ 1) (ρ 0) ∈ f :=
    Term.empty.bind ((Uniform.bounded (pureDelta0_isCheckApprox 1 0)).and
      ((Uniform.bounded (PureDelta0.mem_dom 3 0)).and
        (.bounded (PureDelta0.pair_mem 3 2 0)))).ex
  have he : Uniform.{u} fun _ _ ρ ↦ ρ 0 = check ∅ (ρ 1) := by
    refine hd.of_iff fun V _ ρ hv ↦ ⟨?_, fun h ↦ ?_⟩
    · rintro ⟨f, _, hf, hx, hp⟩
      exact (apply_eq_of_mem hf.1 hp).symm.trans (hf.apply_eq hx)
    obtain ⟨θ, ht', hr, ha, hx⟩ := exists_regular_uncountable_cardinal_with (hv 1)
    have hw := hr.1.1.isTransitive _ ha omega_mem_aleph1In
    obtain ⟨f, hf, hh⟩ := exists_checkApprox_mem_heredCardLtIn ht' hr hw
      (empty_mem_heredCardLtIn ht' hr.1 hw) hx
    rw [h]
    exact ⟨f, trans (heredCardLtIn_mem ht') hf, hh⟩
  exact ⟨fun V _ ρ h ↦ check_mem (empty_mem V) (ht.mem V ρ h),
    ht.shift.bind (he.reindex fun | 0 => 1 | _ => 0)⟩

/-- A uniform weak forcing test, with an arbitrary list of input variables. -/
theorem forcing (φ : ZFFormula) (i j k : ℕ) (σ : ℕ → ℕ) :
    Uniform.{u} fun V _ ρ ↦ UniformForces V (ρ i) (ρ j) φ (ρ k) (ρ ∘ σ) :=
  Uniform.of_pure (PureFormula.uniformForces φ i j k σ)

end TopologyByExample.Forcing.TightIteration

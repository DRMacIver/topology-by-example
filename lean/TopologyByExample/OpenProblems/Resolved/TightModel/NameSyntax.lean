/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Sets
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Uniform
public import TopologyByExample.OpenProblems.Resolved.TightModel.PicSyntax

/-!
# Forcing with a variable order in a uniform specification

The atomic formulas already have uniform definitions. Close them
under forcing of negation, conjunction and existential formulas,
including the test for a name.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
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
    Uniform.{u} fun V _ ρ ↦ UniformForces V (ρ i) (ρ j) φ (ρ k) (ρ ∘ σ) := by
  induction φ generalizing i j k σ with
  | mem a b =>
    let e := fun | 0 => i | 1 => j | 2 => k | 3 => σ a | _ => σ b
    refine ⟨exists_formula_forcesMem_model.choose.reindex e, fun V _ ρ _ ↦ ?_⟩
    rw [realize_reindex]
    apply Iff.of_eq
    change Realize _ _ _ = Realize _ _ _
    apply congrArg
    funext n
    rcases n with _ | _ | _ | _ | _ <;> rfl
  | eq a b =>
    let e := fun | 0 => i | 1 => j | 2 => k | 3 => σ a | _ => σ b
    refine ⟨exists_formula_forcesEq_model.choose.reindex e, fun V _ ρ _ ↦ ?_⟩
    rw [realize_reindex]
    apply Iff.of_eq
    change Realize _ _ _ = Realize _ _ _
    apply congrArg
    funext n
    rcases n with _ | _ | _ | _ | _ <;> rfl
  | and _ _ hl hr => exact (hl i j k σ).and (hr i j k σ)
  | not φ ih =>
    have h := ih (i + 1) (j + 1) 0 (fun n ↦ σ n + 1)
    simp only [UniformForces]
    udef
    exact h
  | ex φ ih =>
    have h : Uniform.{u} fun V _ ρ ↦ UniformForces V (ρ (i + 3)) (ρ (j + 3)) φ (ρ 1)
        (envCons (ρ 0) (fun n ↦ ρ (σ n + 3))) := by
      refine (ih (i + 3) (j + 3) 1 (fun | 0 => 0 | n + 1 => σ n + 3)).of_iff
        fun _ _ _ _ ↦ ?_
      apply Iff.of_eq
      apply congrArg
      funext n
      cases n <;> rfl
    simp only [UniformForces]
    udef [names]
    exact h

end TopologyByExample.Forcing.TightIteration

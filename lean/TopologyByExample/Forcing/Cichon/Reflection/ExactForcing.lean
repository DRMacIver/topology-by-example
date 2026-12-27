/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Diagram.Maximum
public import TopologyByExample.Forcing.Cichon.Reflection.Forces
public import TopologyByExample.Forcing.Cichon.Reflection.SectionTransfer

/-!
# Forcing prescribed cardinal values

A single formula with at most ten free variables accepts a tuple of
ordinals. It is independent of the target, the poset and the choice
of enumerations. The ground names are check names of the collapsed
initial ordinals. The computation uses the original forcing relation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open Cichon Thinning Filter

/-- Use the first ten variables for the cardinal parameters. -/
def slot (i : ℕ) : Fin 10 := ⟨i % 10, Nat.mod_lt _ (by decide)⟩

theorem slot_val (i : Fin 10) : slot i.val = i := Fin.ext (Nat.mod_eq_of_lt i.isLt)

/-- Uniform formula for the values at the ten positions. -/
def valuesFormula : ZFFormula :=
  (values_syntax.{u} Fin.val).exists_formula.choose.reindex (Fin.val ∘ slot)

theorem values_bound : valuesFormula.{u}.freeBound ≤ 10 :=
  freeBound_reindex_le le_rfl fun i _ => (slot i).isLt

variable {N : Set ZFSet.{u}} [TransitiveModel N] {v : Fin 10 → ZFSet.{u}}

theorem realize_values {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ N) :
    Realize N valuesFormula.{u} ρ ↔ SectionValues N (ρ ∘ Fin.val) := by
  unfold valuesFormula
  rw [realize_reindex]
  have he : (ρ ∘ Fin.val ∘ slot) ∘ Fin.val = ρ ∘ (Fin.val (n := 10)) := by
    funext i
    simp only [Function.comp_apply, slot_val]
  refine Iff.trans ((values_syntax.{u} Fin.val).exists_formula.choose_spec N
    (ρ ∘ Fin.val ∘ slot) (fun i => hρ (slot i).val) trivial) ?_
  rw [he]

theorem realize_values_tuple (hv : ∀ i, v i ∈ N) :
    Realize N valuesFormula.{u} (v ∘ slot) ↔ SectionValues N v := by
  rw [realize_values (ρ := v ∘ slot) (fun i => hv (slot i))]
  have he : (v ∘ slot) ∘ Fin.val = v := funext fun i => congrArg v (slot_val i)
  rw [he]

theorem HasCharts.realize_iff (h : HasCharts N) (hv : ∀ i, v i ∈ N) :
    Realize N valuesFormula.{u} (v ∘ slot) ↔ ExactIn N v :=
  (realize_values_tuple hv).trans h.exact_iff

variable {B : Type u} [CompleteBooleanAlgebra B] [Nontrivial B]
variable {p : Targets.{u} 4}

theorem forces_values (h : Cichon.Forces B p) (hc : BooleanCCC B) :
    ForcesCollapsed B valuesFormula.{u} (fun s => entries s p ∘ slot) := by
  refine reflect_forces hc ((eventually_entries p).mono fun s hs i => (hs (slot i)).1) ?_
  filter_upwards [reflect_sections h hc] with t ht using (realize_values_tuple ht.mem).mpr ht

/-- The weakest condition forces the prescribed diagram with its ground
cardinals named. Every generic extension also satisfies the equivalent
statement about the ideals of internal sets. -/
theorem maximum_exact (p : Targets.{u} 4) :
    ∀ᶠ s in hulls, (∀ i, entries s p i ∈ s.model.carrier ∧
      IsCardinalIn s.model.carrier (entries s p i)) ∧
      ∃ P : ForcingPoset s.model.carrier, HasCCC s.model.carrier P ∧
        TopologyByExample.Forcing.Forces P valuesFormula.{u} P.one
          (check P.one ∘ entries s p ∘ slot) ∧
        ∀ G, ∀ hg : IsGeneric P G, let N := (s.model.extend P hg).carrier
          HasCharts N ∧ ExactIn N (entries s p) := by
  obtain ⟨B, _, hB, hc, h⟩ := maximum p
  filter_upwards [eventually_entries p, forces_values h hc, h.all_generics hc,
    eventually_all_generics (eventually_charts B)] with s hs hp he hcharts
  obtain ⟨P, hr, hccc, hf⟩ := hp
  refine ⟨hs, P, hccc, hf, fun G hg => ?_⟩
  obtain ⟨_, _, ht⟩ := hcharts P hr hccc G hg
  exact ⟨ht, he P hr hccc G hg⟩

end TopologyByExample.Forcing.Reflection

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.SeparateName
public import TopologyByExample.Forcing.Capture.Iteration.Basic.LabelLaw
public import TopologyByExample.Forcing.Boolean.Expressions

/-!
# A simultaneous table of labels in the prefix extension

Separation over all guide indices, candidate graphs and output variables
turns a single local calculation into a table, accessible unchanged after
further forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel CaptureFormula TreePoset

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {Φ : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → Prop}

private theorem triple_formula (h : Uniform Φ) :
    Uniform fun V _ ρ ↦ ∃ k ∈ V, ∃ F ∈ V, ∃ y ∈ V,
      ρ 0 = ZFSet.pair (ZFSet.pair k F) y ∧ Φ V
        (envCons k (envCons F (envCons y fun i ↦ ρ (i + 1)))) := by
  uform
  refine (h.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | i + 3 => i + 4)).of_iff ?_
  intro V _ ρ _
  exact iff_of_eq (congrArg (Φ V) (funext fun i ↦ by rcases i with _ | _ | _ | _ <;> rfl))

/-- The first three variables of the formula are the guide index, input graph
and output variable. All further variables come from the named parameters. -/
theorem labelTable_name (I A T T' : P.Name) (ρ : ℕ → P.Name) (h : Uniform Φ) :
    ∃ Z : P.Name, ∀ G, ∀ hg : IsGeneric P G, ∀ k ∈ I.eval hg,
      ∀ F ∈ (M.extend P hg).carrier, F ⊆ ZFSet.prod (A.eval hg) (T.eval hg) →
      ∀ y ∈ T'.eval hg, LabelAt (Z.eval hg) k F y ↔ Φ (M.extend P hg).carrier
        (envCons k (envCons F (envCons y fun i ↦ (ρ i).eval hg))) := by
  let R := name% P [i := I, a := A, t := T, u := T'] in V =>
    ZFSet.prod (ZFSet.prod i (powersetIn V (ZFSet.prod a t))) u
  refine ⟨R.separate ρ (triple_formula h), fun G hg k hk F hf hsub y hy ↦ ?_⟩
  have hp : ZFSet.pair (ZFSet.pair k F) y ∈ R.eval hg := by
    simp only [R, forcing_simps]
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk,
      (mem_powersetIn (prod_mem (A.mem_extend hg) (T.mem_extend hg))).mpr ⟨hf, hsub⟩⟩, hy⟩
  rw [LabelAt, ForcingPoset.Name.eval_separate, ZFSet.mem_sep, and_iff_right hp]
  refine ⟨?_, fun hh ↦ ⟨k, trans (I.mem_extend hg) hk, F, hf, y, trans (T'.mem_extend hg) hy,
    rfl, hh⟩⟩
  rintro ⟨k', -, F', -, y', -, he, hh⟩
  obtain ⟨hp', rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
  exact hh

end TopologyByExample.Forcing.CaptureIteration

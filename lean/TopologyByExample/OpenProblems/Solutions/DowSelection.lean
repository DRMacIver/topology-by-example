/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.DowOne
public import TopologyByExample.OpenProblems.Solutions.DowTwo
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys

/-!
# An undetermined dense-set selection game in ZFC

On Dow's countable regular space the adaptive diagonal selection defeats
ONE. The uncountable π-weight defeats TWO. The children of every node
converge to it, so the space is crowded. It is Tychonoff since it is
countable, regular and T₁. The two formulations differ only in how they
encode finite histories and which separation properties they require.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.OpenProblems.Solutions.DowGame

open Opit2Ch01To17 TbeOp1292

private abbrev Tree := DowSpace boundingDowScale

private theorem crowded : IsCrowded Tree := by
  intro t ht
  have h := finite_cons_not_mem ht (mem_singleton t)
  apply (infinite_univ : (univ : Set ℕ).Infinite)
  refine h.subset fun j _ hj ↦ ?_
  have he : j :: (t : List ℕ) = t := mem_singleton_iff.mp hj
  exact not_cons_suffix_self j t ⟨[], he⟩

private theorem games :
    ¬ OneWinsG1 {A : Set Tree | Dense A} {A : Set Tree | Dense A} ∧
    ¬ TwoWinsG1 {A : Set Tree | Dense A} {A : Set Tree | Dense A} := by
  refine ⟨?_, no_two Tree aleph0_lt_topPiWeight⟩
  rintro ⟨σ, hσ, hw⟩
  obtain ⟨x, hx, hd⟩ := selection boundingDowScale σ hσ
  exact hw x hx hd

/-- TBE-OP-0200. Neither player has a winning strategy on Dow’s space. -/
public theorem op0200 : BernerJuhaszUndeterminedPointPickingGameZfc :=
  ⟨Tree, inferInstance, inferInstance, inferInstance, crowded, games⟩

private theorem prefix_eq {α : Type} (x : ℕ → α) (n : ℕ) :
    List.ofFn (fun i : Fin n ↦ x i.val) = (List.range n).map x := by
  apply List.ext_getElem (by simp)
  intro i _ _
  simp only [List.getElem_ofFn, List.getElem_map, List.getElem_range]

/-- TBE-OP-2636. The same example is Tychonoff and works with list histories. -/
public theorem op2636 : SpmAndArxivSurveys.TsabanZfcSpaceUndeterminedDenseSelectionGame := by
  refine ⟨Tree, inferInstance, inferInstance, ?_, ?_⟩
  · rintro ⟨σ, hσ, hw⟩
    apply games.1
    refine ⟨fun _ h ↦ σ (List.ofFn h), fun _ h ↦ hσ (List.ofFn h), ?_⟩
    intro x hx
    exact hw x (fun n ↦ by simpa only [prefix_eq] using hx n)
  · rintro ⟨τ, hτ⟩
    apply games.2
    refine ⟨fun _ h ↦ τ (List.ofFn h), ?_⟩
    intro A hA
    simp only [prefix_eq]
    exact hτ A hA

end TopologyByExample.OpenProblems.Solutions.DowGame

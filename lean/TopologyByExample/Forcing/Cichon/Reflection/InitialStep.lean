/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Reflection.Scale
public import TopologyByExample.Forcing.Cichon.Reflection.Initial
public import TopologyByExample.Forcing.Collapse.Poset
public import TopologyByExample.Forcing.Cichon.Reflection.Patterns

/-!
# Every proper initial part is one strict forcing step away

Begin in any model with the two tables and an ordered diagram. A single
countably closed step closes any prescribed terminal segment of the
strict gaps. No reals are added. The old cardinals, capped at the chosen
cutoff, provide the names for the exact new values.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open ZFSet Cichon Thinning

variable {M : CTM.{u}} {κ : ZFSet.{u}} {v : Fin 10 → ZFSet.{u}} {e : Pattern 4}

theorem collapse_diagramStep (ht : HasTables M.carrier) (ho : ExactIn M.carrier v) (hg : Gaps v e)
    (hk : κ ∈ M.carrier) (hr : IsRegularCardinalIn M.carrier κ) (hw : omega ∈ κ)
    (hne : surviving κ v e ≠ e) :
    DiagramStep M (Collapse.poset hk hr ho.continuum.1) (cutoff κ ∘ v) (surviving κ v e) := by
  refine ⟨ht, fun i => ?_, cutoff_gaps ho hg hr.1.1, fun G hG => ?_⟩
  · rw [Function.comp_apply]
    by_cases hi : v i ∈ κ
    · rw [cutoff_of_mem hi]
      exact entry_cardinal ho i
    · rw [cutoff_of_notMem hi]
      exact ⟨hk, hr.1⟩
  · let P := Collapse.poset hk hr ho.continuum.1
    obtain ⟨h, _, hi⟩ := Collapse.result hk hr ho.continuum.1 hG
    have hv := h.scale hr.1 hw ho hg hi
    refine ⟨⟨h.subset, fun hs => ?_⟩, hv⟩
    have hp : PatternIn (M.extend P hG).carrier (surviving κ v e) :=
      ⟨_, hv, cutoff_gaps ho hg hr.1.1⟩
    have he : M = M.extend P hG := CTM.eq_of_carrier_eq (h.subset.antisymm hs)
    have hx : PatternIn M.carrier (surviving κ v e) := he.symm ▸ hp
    exact hne (hx.unique ⟨v, ho, hg⟩)

/-- A concrete cutoff and a strict step. The short-sequence conclusion
applies simultaneously to all sets in the ground. -/
theorem initial_step (ht : HasTables M.carrier) (ho : ExactIn M.carrier v) (hg : Gaps v e)
    (n : ℕ) (hne : initial e n ≠ e) :
    ∃ κ ∈ M.carrier, IsRegularCardinalIn M.carrier κ ∧ omega ∈ κ ∧
      ∃ P : ForcingPoset M.carrier, ClosedBelow P κ ∧
        DiagramStep M P (cutoff κ ∘ v) (initial e n) ∧
        ∀ G, ∀ hG : IsGeneric P G, ShortSequences M.carrier (M.extend P hG).carrier κ := by
  obtain ⟨κ, hk, hr, hw, he⟩ := exists_cutoff ho hg n
  have hc := Collapse.closed hk hr ho.continuum.1
  rw [← he] at hne ⊢
  exact ⟨κ, hk, hr, hw, _, hc, collapse_diagramStep ht ho hg hk hr hw hne,
    fun _ hG => hc.sequences hk hr.1.1 hG⟩

/-- The result as an arrow from any suitable ground, retaining the poset
and the two actual forcing assertions. -/
theorem initial_forcing (ht : HasTables M.carrier) (hp : PatternIn M.carrier e)
    (n : ℕ) (hne : initial e n ≠ e) :
    ∃ (P : ForcingPoset M.carrier) (w : Fin 10 → ZFSet.{u}), IsSigmaClosed M.carrier P ∧
      DiagramStep M P w (initial e n) ∧
      TopologyByExample.Forcing.Forces P valuesFormula.{u} P.one (check P.one ∘ w ∘ slot) ∧
      TopologyByExample.Forcing.Forces P (diagramSentence.{u} (initial e n)) P.one
        (fun _ => check P.one ∅) := by
  obtain ⟨_, ho, hg⟩ := hp
  obtain ⟨_, _, _, hw, P, hc, h, _⟩ := initial_step ht ho hg n hne
  exact ⟨P, _, hc.sigma hw, h, h.forces_values, h.forces_diagram⟩

/-- The table premise is unnecessary for a purely semantic recipe. -/
theorem initial_builds (e : Pattern 4) (n : ℕ) (hne : initial e n ≠ e) :
    CTM.Builds (fun M : CTM.{u} => PatternIn M.carrier e)
      (fun N => PatternIn N.carrier (initial e n)) := by
  apply CTM.Builds.single
  intro M hp
  obtain ⟨v, ho, hg⟩ := hp
  obtain ⟨κ, hk, hr, hw, he⟩ := exists_cutoff ho hg n
  apply CTM.Next.of_change M (Collapse.poset hk hr ho.continuum.1)
    (fun h => hne (h.unique ⟨v, ho, hg⟩))
  intro G hG
  obtain ⟨h, _, hi⟩ := Collapse.result hk hr ho.continuum.1 hG
  exact he ▸ h.pattern hr.1 hw ho hg hi

end TopologyByExample.Forcing.Reflection

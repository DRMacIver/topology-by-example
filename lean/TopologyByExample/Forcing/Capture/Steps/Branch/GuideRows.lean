/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.GuideRows
public import TopologyByExample.Forcing.Capture.Iteration.Pure.GuideDecisions
public import TopologyByExample.Forcing.Capture.Steps.Branch.Interpreted
public import TopologyByExample.Forcing.Capture.Steps.Branch.Value
public import TopologyByExample.Forcing.Cardinals.DefinableInjection
public import TopologyByExample.Forcing.TreePoset.Poset

/-!
# The region order as a family of guides

A guide collects exactly the regions it marks. For the number of
possible conditions it suffices to choose one countable determining
slice for each region. A slice determines at most one region.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel

open CaptureIteration CaptureGuides FormulaMeta
open TreePoset (ctbl ctbl_mem mem_ctbl)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Ω π U S d : ZFSet.{u}}

/-- Inclusion of nonempty regions presents the tree forcing. -/
theorem Tall.sets (H : Tall V Ω π) : H.poset.SetOrder where
  nonempty := by
    intro p hp
    obtain ⟨_, _, α, _, ⟨k, _, hk⟩, _⟩ := (mem_order H.levels).mp hp
    exact ⟨_, hk⟩
  le_iff := fun _ _ hp hq ↦ (le_order H.levels).trans
    ⟨fun h ↦ h.2.2, fun h ↦ ⟨hp, hq, h⟩⟩

theorem Tall.size (H : Tall V Ω π) (hc : CHIn V) : HasInjectionIn V H.poset.P Ω := by
  obtain rfl := H.height
  have hn := nodes_mem (aleph1In_mem (M := V))
  refine hasInjectionIn_trans H.poset.P_mem (ctbl_mem hn) aleph1In_mem ?_
    (size_countable_subsets 0 hc hn (exists_numbering rfl))
  have hp := H.poset.P_mem
  have hh : Definable2 V (Horizontal (aleph1In V) π) :=
    (uniform_toDefinablePred Formula.horizontal V).spec H.levels.mem
  refine hasInjectionIn_of_selector (P := fun p c ↦ p ∈ H.poset.P ∧
    Horizontal (aleph1In V) π p c) hp (ctbl_mem hn) (by zfdef [hh]) ?_
      (fun _ _ _ _ _ _ a b ↦ Horizontal.unique H.levels a.1 b.1 a.2 b.2)
  intro p h
  obtain ⟨c, hm, hs⟩ := horizontal_exists H.levels h
  exact ⟨c, (mem_ctbl hn).mpr ⟨hm, hs.sub, hs.countable aleph1In_mem (trans hp h)⟩, h, hs⟩

theorem Tall.size_reals (H : Tall V Ω π) (hc : CHIn V) :
    HasInjectionIn V H.poset.P (powersetIn V ZFSet.omega) := by
  obtain rfl := H.height
  exact hasInjectionIn_trans H.poset.P_mem aleph1In_mem (powersetIn_mem omega_mem) (H.size hc)
    (hasInjectionIn_aleph1_of_not_isCountableIn (powersetIn_mem omega_mem)
      not_isCountableIn_powersetIn_omega)

/-- Collect all regions marked by each guide. -/
theorem Data.rows (H : Data V Ω U) : ∃ S ∈ V, GuideRows Ω S (Valid V Ω U) := by
  obtain rfl := H.system.height
  refine GuideRows.exists (Q := H.poset) aleph1In_mem ?_ fun _ _ _ h ↦ h.1
  have hw := (uniform_toDefinablePred validTest.uniform V).substitute
    (.cons (.var 1) (.cons (.const H.mem) (.last (.var 0))))
  exact hw

theorem Data.cover (H : Data V Ω U) (h : GuideRows Ω S (Valid V Ω U)) :
    GuideCover H.poset Ω S :=
  h.cover H.system.sets (fun _ _ _ h ↦ h.1) (fun _ _ _ ↦ H.inter) (fun _ ↦ H.entry)

variable {M : CTM.{u}}

/-- A tree guide decides any event. -/
theorem Data.decisions (H : Data M.carrier Ω U) (hd : d ∈ Ω) :
    GuideDecisions H.poset (Marks Ω (guideAt Ω U d)) := by
  intro T E t hT he ht
  obtain ⟨_, _, panel⟩ := H.guides
  rcases H.system.decides (panel.family d hd) hT he ht with ⟨p, hp, hm, h⟩ | ⟨p, hp, hm, h⟩
  · exact ⟨_, hp, hm, .inl h⟩
  exact ⟨_, hp, hm, .inr (refutes_of_opposite he h)⟩

end TopologyByExample.Forcing.CaptureBranch

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductBoxes
public import TopologyByExample.Spaces.WeakProductSwitch
public import Mathlib.Topology.Connected.TotallyDisconnected

/-!
# A connected copy of the group on a single axis

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Switch

variable {I G : Type} [One G] {L : Set I}

variable (G L) in
/-- The original centre of the weak product. -/
def centre : Mixed G L := ⟨base G L, Set.finite_empty.subset fun _ h ↦ (h rfl).elim⟩

variable (L) in
/-- Give just one coordinate an arbitrary group value. -/
def line (i : I) (t : G) : Mixed G L :=
  fill (base G L) (finite_singleton i) (fun _ ↦ Sum.inl t)

theorem line_at (i : I) (t : G) : (line L i t).val i = Sum.inl t :=
  fill_in (finite_singleton i) _ (mem_singleton i)

theorem line_off {i j : I} (h : j ≠ i) (t : G) :
    (line L i t).val j = base G L j :=
  fill_out (finite_singleton i) _ h

theorem line_injective (i : I) : Function.Injective (line (G := G) L i) := by
  intro t u he
  apply Sum.inl.inj (β := Unit)
  rw [← line_at (L := L) i, ← line_at (L := L) i, he]

variable [TopologicalSpace G]

theorem line_continuous (i : I) : Continuous (line (G := G) L i) :=
  (continuous_fill (base G L) (finite_singleton i)).comp (continuous_pi fun _ ↦ continuous_inl)

theorem fixed_status [PreconnectedSpace G] {f : G → Mixed G L} (hf : Continuous f)
    (t u : G) (i : I) : active ((f t).val i) = active ((f u).val i) :=
  (active_continuous.comp
    ((continuous_coord (b := base G L) i).comp hf)).isConst_of_preconnectedSpace t u

theorem line_near {U : Set (Mixed G L)} (hu : U ∈ 𝓝 (centre G L)) :
    ∃ F : Set I, F.Finite ∧ ∀ i ∉ F, ∀ t : G, line L i t ∈ U := by
  obtain ⟨F, hf, _, -, hm, he⟩ := cylinder hu
  refine ⟨F, hf, fun i hi t ↦ he _ fun j hj ↦ ?_⟩
  rw [line_off (ne_of_mem_of_not_mem hj hi)]
  exact hm j

end Switch

end TopologyByExample.WeakProduct

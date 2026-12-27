/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HereditaryNss.Clopen
public import TopologyByExample.Theorems.CompactUnitaryKernel
import TopologyByExample.Theorems.Consolidated.TbeOp0322

/-!
# Unitary kernels and open subgroups

Subgroups contained in a sufficiently small neighbourhood act trivially
in a given unitary representation. A representation trivial on the identity
component of a compact group therefore has open kernel.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.HereditaryNss

open Set Topology Filter Function

open Matrix
open scoped ComplexOrder Matrix.Norms.L2Operator

variable {n : Type} [Fintype n] [DecidableEq n]

local notation "M" => Matrix n n ℂ
local notation "U" => unitaryGroup n ℂ

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [T2Space G] [CompactSpace G]

open CompactGroup

omit [T2Space G] [CompactSpace G] [IsTopologicalGroup G] in
/-- Every small enough subgroup is inside a fixed unitary kernel. -/
theorem controls_subgroups {N : Subgroup G} (h : UnitaryKernel N) :
    ∃ V : Set G, IsOpen V ∧ (N : Set G) ⊆ V ∧
      ∀ H : Subgroup G, (H : Set G) ⊆ V → H ≤ N := by
  obtain ⟨ι, _, _, ρ, hc, rfl⟩ := h
  let f := (unitaryGroup ι ℂ).subtype.comp ρ
  have hf : Continuous f := hc.subtypeVal
  refine ⟨{g | ‖f g - 1‖ < 1 / 2}, isOpen_lt (hf.sub continuous_const).norm continuous_const,
    ?_, fun H hh x hx ↦ ?_⟩
  · intro x hx
    change ‖(ρ x).val - 1‖ < (1 / 2 : ℝ)
    rw [MonoidHom.mem_ker.mp hx]
    simp
  · apply Subtype.ext
    exact OpenProblems.Solutions.TbeOp0322.trivial_of_small_image (f.comp H.subtype)
      (fun y ↦ hh y.property) ⟨x, hx⟩

/-- A unitary representation trivial on the identity component of a compact
group has open kernel. -/
theorem open_of_component {N : Subgroup G} (h : UnitaryKernel N)
    (hc : connectedComponent (1 : G) ⊆ (N : Set G)) : IsOpen (N : Set G) := by
  obtain ⟨V, hv, hn, hs⟩ := controls_subgroups h
  obtain ⟨H, hh⟩ := open_subgroup_inside hv (hc.trans hn)
  exact N.isOpen_of_mem_nhds (mem_of_superset (H.isOpen.mem_nhds H.one_mem)
    (hs H.toSubgroup hh))

end TopologyByExample.HereditaryNss

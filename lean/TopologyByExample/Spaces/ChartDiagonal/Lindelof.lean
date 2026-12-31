/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ChartDiagonal.Manifold
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Lindelöf subspaces and weak contractibility of the twisted ray manifold

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ChartDiagonal

noncomputable section

open NormalSurface Cardinal

variable (h : (𝔠 : Cardinal.{0}) = ℵ₁)

/-- Each Lindelöf subspace lies in a single Euclidean chart of the bundle. -/
theorem bounded_chart {K : Set (Space h)} (hk : IsLindelof K) :
    ∃ V : Set (Space h), IsOpen V ∧ K ⊆ V ∧ Nonempty (V ≃ₜ (Fin 3 → ℝ)) := by
  let _ := (seed h).space
  let A := family h
  let b := A.bundle rfl
  let _ := b.space
  obtain ⟨i, hi⟩ := (seed h).bounded_domain rfl (hk.image (b.continuous_base rfl))
  exact ⟨b.over i, b.open_over rfl i, fun x hx ↦ hi (mem_image_of_mem _ hx),
    ⟨A.euclidean rfl rfl i⟩⟩

/-- Maps from a Lindelöf space, with no separation assumptions, are nullhomotopic. -/
theorem nullhomotopic {Y : Type*} [TopologicalSpace Y] [LindelofSpace Y] (f : C(Y, Space h)) :
    f.Nullhomotopic := by
  obtain ⟨V, _, hV, ⟨e⟩⟩ := bounded_chart h (isLindelof_range f.continuous)
  let g : C(Y, V) := ⟨fun y ↦ ⟨f y, hV (mem_range_self y)⟩, f.continuous.subtype_mk _⟩
  have : ContractibleSpace V := e.contractibleSpace
  exact ((id_nullhomotopic V).comp_left g).comp_right (ContinuousMap.subtypeVal V)

/-- In particular, every sphere map contracts. -/
theorem weak_contractible : LocalHomotopy.WeakContractible (Space h) :=
  ⟨nonempty h, fun _ f ↦ nullhomotopic h f⟩

end

end TopologyByExample.ChartDiagonal

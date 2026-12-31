/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTipTree.Radial
public import Mathlib.Analysis.Normed.Module.Normalize
public import Mathlib.Analysis.Convex.PathConnected
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Weak contractibility of the ordinal tree

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalTipTree

noncomputable section

open NormedSpace

private theorem locallyConnected_sphere (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E] :
    LocallyConnectedSpace (Metric.sphere (0 : E) 1) := by
  let U : Set E := {0}ᶜ
  have : LocallyConnectedSpace U :=
    (isClosed_singleton (x := (0 : E))).isOpen_compl.locallyConnectedSpace
  let r : U → Metric.sphere (0 : E) 1 := fun x ↦ ⟨normalize x.val, by
    rw [Metric.mem_sphere, dist_zero_right]
    exact norm_normalize x.property⟩
  have hr : Continuous r := by
    have hn (x : U) : ‖x.val‖ ≠ 0 := norm_ne_zero_iff.mpr x.property
    exact ((continuous_subtypeVal.norm.inv₀ hn).smul continuous_subtypeVal).subtype_mk _
  let j : Metric.sphere (0 : E) 1 → U := fun x ↦
    ⟨x.val, norm_ne_zero_iff.mp ((norm_eq_of_mem_sphere x).symm ▸ one_ne_zero)⟩
  have hj : Continuous j := continuous_subtypeVal.subtype_mk _
  have he : r ∘ j = id := funext fun x ↦
    Subtype.ext (normalize_eq_self_of_norm_eq_one (norm_eq_of_mem_sphere x))
  have hq : IsCoinducing r := isCoinducing_iff.mpr fun s ↦
    ⟨fun h ↦ by simpa only [← preimage_comp, he, preimage_id] using h.preimage hj,
      fun h ↦ h.preimage hr⟩
  exact hq.locallyConnectedSpace

/-- All sphere maps contract even though the closed ordinal subspace does
not contract inside the tree. -/
theorem weakly_contractible : LocalHomotopy.WeakContractible Space := by
  refine ⟨inferInstance, fun n f ↦ ?_⟩
  have := locallyConnected_sphere (EuclideanSpace ℝ (Fin (n + 1)))
  exact nullhomotopic f

end

end TopologyByExample.OrdinalTipTree

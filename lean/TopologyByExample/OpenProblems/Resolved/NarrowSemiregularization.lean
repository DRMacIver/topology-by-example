/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.Theorems.Consolidated.GeneralLayer031

/-!
# Regularizing the second-countable image of a narrow paratopological group

The semiregularization retains Hausdorff separation and second countability.
For a paratopological group it is regular and multiplication stays continuous.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.NarrowSemiregularization

open Set Semireg ArhangelskiiTkachenkoGroups1

private theorem hausdorff {X : Type} [TopologicalSpace X] [T2Space X] :
    T2Space (Semireg X) := by
  constructor
  intro x y hn
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation
    (show ofSemireg x ≠ ofSemireg y from fun he ↦ hn (congrArg toSemireg he))
  refine ⟨_, _, isOpen_interior_closure hu, isOpen_interior_closure hv,
    hu.subset_interior_closure hx, hv.subset_interior_closure hy, ?_⟩
  apply disjoint_left.mpr
  intro z hz hw
  have h := interior_closure_inter_subset hu
    (show ofSemireg z ∈ interior (closure U) ∩ interior (closure V) from ⟨hz, hw⟩)
  simp [disjoint_iff_inter_eq_empty.mp hd] at h

/-- Requiring regularity of the target gives an equivalent question. -/
theorem target_iff :
    At343RegularOmegaNarrowFirstCountableParaIsoHausdorffSecondCountable ↔
      At343RegularOmegaNarrowFirstCountableParaIsoRegularSecondCountable := by
  constructor
  · intro h G _ _ hp hr ht hf hn
    obtain ⟨H, g, t, f, hm, hs, hc, hcont, hb⟩ := h G hp hr ht hf hn
    have : ContinuousMul H := ⟨hm⟩
    have : T2Space (Semireg H) := hausdorff
    exact ⟨Semireg H, inferInstance, inferInstance, toSemiregMulEquiv.toMonoidHom.comp f,
      continuous_mul, inferInstance, inferInstance, inferInstance,
      by exact (continuous_toSemireg (X := H)).comp hcont,
      toSemiregMulEquiv.bijective.comp hb⟩
  intro h G _ _ hp hr ht hf hn
  obtain ⟨H, g, t, f, hm, hs, h1, hc, hcont, hb⟩ := h G hp hr ht hf hn
  exact ⟨H, g, t, f, hm, inferInstance, hc, hcont, hb⟩

end TopologyByExample.OpenProblems.Resolved.NarrowSemiregularization

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.ProjectionHull
public import TopologyByExample.Theorems.Banach.SeparableHull

/-!
# The separable complementation property

For a weakly compactly generated Banach space, close a countable set
under a coordinate sampling rule. Its closed span is separable and
admits a contractive projection. Any prescribed separable subset can
be included in this span.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TopologicalSpace Cardinal

namespace TopologyByExample.Banach

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

/-- A separable set in a weakly compactly generated Banach space lies
in a closed separable subspace with a contractive linear retraction. -/
theorem IsWeaklyCompactlyGenerated.exists_separable_projection
    (h : IsWeaklyCompactlyGenerated E) {A : Set E} (hs : IsSeparable A) :
    ∃ S : Submodule ℝ E, IsClosed (S : Set E) ∧ SeparableSpace S ∧ A ⊆ S ∧
      ∃ P : E →L[ℝ] S, (∀ x : S, P x.val = x) ∧ ∀ x : E, ‖P x‖ ≤ ‖x‖ := by
  obtain ⟨f, F, -, hF, hp⟩ := h.exists_projection_rule
  obtain ⟨s, hc, ha⟩ := hs
  let D := finitaryHull F s
  have hd : D.Countable := le_aleph0_iff_set_countable.mp
    (mk_finitaryHull_le hF le_rfl (le_aleph0_iff_set_countable.mpr hc))
  let S := (Submodule.span ℝ D).topologicalClosure
  have hS : IsClosed (S : Set E) := Submodule.isClosed_topologicalClosure _
  have hsub : s ⊆ S := fun _ hx ↦ (Submodule.span ℝ D).le_topologicalClosure
    (Submodule.subset_span (subset_finitaryHull F s hx))
  obtain ⟨P⟩ := hp D (stableUnder_finitaryHull F s)
  exact ⟨S, hS, (hd.isSeparable.span (R := ℝ)).closure.separableSpace,
    ha.trans (closure_minimal hsub hS), P.toMap.codRestrict S P.mem,
    fun x ↦ Subtype.ext (P.map_eq_self x.property), P.norm_map_le⟩

/-- An infinite-dimensional weakly compactly generated space admits a
contractive projection onto an infinite-dimensional separable subspace. -/
theorem IsWeaklyCompactlyGenerated.exists_infinite_separable_projection
    (h : IsWeaklyCompactlyGenerated E) (hi : ¬ FiniteDimensional ℝ E) :
    ∃ S : Submodule ℝ E, IsClosed (S : Set E) ∧ SeparableSpace S ∧
      ¬ FiniteDimensional ℝ S ∧ ∃ P : E →L[ℝ] S,
        (∀ x : S, P x.val = x) ∧ ∀ x : E, ‖P x‖ ≤ ‖x‖ := by
  obtain ⟨s, hs, he⟩ := exists_countable_infiniteDimensional hi
  obtain ⟨S, hc, hS, hsub, hp⟩ := h.exists_separable_projection hs.isSeparable
  exact ⟨S, hc, hS, he S hsub, hp⟩

end TopologyByExample.Banach

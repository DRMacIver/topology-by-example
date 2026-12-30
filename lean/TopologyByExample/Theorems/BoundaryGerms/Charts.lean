/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoundaryGerms.Attachment
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.IsLocalHomeomorph
import Mathlib.Tactic.TypeStar

/-!
# The projection is a local homeomorphism

Two charts agree off the image of the symmetric difference of
their patches. That difference is compact, so over a Hausdorff
base the agreement locus is open.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

namespace Attachment

variable {P M : Type*} [TopologicalSpace P] [TopologicalSpace M] (D : Attachment P M)

/-- A set is open if its inverse image under every chart is open. -/
instance topology : TopologicalSpace D.Space :=
  ⨆ K, coinduced (D.chart K) inferInstance

theorem is_open {V : Set D.Space} : IsOpen V ↔ ∀ K, IsOpen (D.chart K ⁻¹' V) :=
  isOpen_iSup_iff

theorem continuous_chart (K : Patch P) : Continuous (D.chart K) :=
  continuous_def.mpr fun _ h ↦ D.is_open.mp h _

theorem continuous_project : Continuous D.project := by
  apply continuous_def.mpr
  intro U hu
  apply D.is_open.mpr
  intro K
  rw [← preimage_comp, show D.project ∘ D.chart K = id from funext (D.section_chart K),
    preimage_id]
  exact hu

theorem in_chart (K : Patch P) (m : M) (z : D.Space) (hz : D.project z = m) :
    z ∈ range (D.chart K) ↔ D.chart K m = z := by
  constructor
  · rintro ⟨w, rfl⟩
    rw [← hz, D.section_chart]
  exact fun h ↦ ⟨m, h⟩

private theorem missing (K L : Patch P) :
    (D.chart L ⁻¹' range (D.chart K))ᶜ =
      D.place '' ((K.val \ L.val) ∪ (L.val \ K.val)) := by
  ext m
  rw [mem_compl_iff, mem_preimage, D.in_chart _ m _ (D.section_chart _ _)]
  constructor
  · intro h
    by_cases e : m ∈ range D.place
    · obtain ⟨x, rfl⟩ := e
      rw [D.when_agree] at h
      exact ⟨x, by simp only [mem_union, Set.mem_sdiff]; tauto, rfl⟩
    exact (h ((D.off K e).trans (D.off L e).symm)).elim
  rintro ⟨x, hx, rfl⟩
  rw [D.when_agree]
  exact fun h ↦ hx.elim (fun he ↦ he.2 (h.mp he.1)) fun he ↦ he.2 (h.mpr he.1)

variable [T2Space M]

theorem opened (K : Patch P) : IsOpenEmbedding (D.chart K) := by
  have h (U V : Patch P) : IsCompact (U.val \ V.val) :=
    U.property.2.diff V.property.1
  refine ⟨(D.section_chart K).isEmbedding D.continuous_project (D.continuous_chart K),
    D.is_open.mpr fun L ↦ isClosed_compl_iff.mp ?_⟩
  rw [D.missing]
  exact (((h K L).union (h L K)).image D.continuous).isClosed

theorem old_open : IsOpenEmbedding D.old := D.ordinary ▸ D.opened _

/-- Every chart is a local inverse of the common projection. -/
theorem local_homeomorph : IsLocalHomeomorph D.project := by
  apply isLocalHomeomorph_iff_isOpenEmbedding_restrict.mpr
  intro z
  obtain ⟨K, m, rfl⟩ := D.covers z
  refine ⟨range (D.chart K), (D.opened K).isOpen_range.mem_nhds (mem_range_self m), ?_⟩
  let e := (D.opened K).isEmbedding.toHomeomorph
  have he : (range (D.chart K)).domRestrict D.project = e.symm := by
    ext y
    obtain ⟨x, rfl⟩ := e.surjective y
    rw [e.symm_apply_apply]
    exact D.section_chart K x
  rw [he]
  exact e.symm.isOpenEmbedding

end Attachment

end TopologyByExample.BoundaryGerms

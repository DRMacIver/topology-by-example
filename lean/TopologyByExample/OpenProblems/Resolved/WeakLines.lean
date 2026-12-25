/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.RecognizedLines

/-!
# The weak topology of the rigid system of lines

Give the points of the rigid system of lines the topology in which a set is closed if it contains
each line that it meets infinitely often. This topology remembers the lines, so its homeomorphisms
are the translations. The space is locally path connected: a map from an interval to a line with
finite fibres is continuous, so the path components of open sets are open.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public noncomputable section

open Set Topology unitInterval
open scoped symmDiff

namespace TopologyByExample.OpenProblems.Resolved.RigidLines

/-- Open sets contain almost all points of each line that they meet. -/
@[expose, reducible] def weakTopology : TopologicalSpace Pt where
  IsOpen U := ∀ L, IsLine L → (L ∩ U).Nonempty → (L \ U).Finite
  isOpen_univ L _ _ := by simp
  isOpen_inter U V hU hV L hL h := by
    rw [sdiff_inter]
    exact (hU L hL (h.mono (inter_subset_inter_right _ inter_subset_left))).union
      (hV L hL (h.mono (inter_subset_inter_right _ inter_subset_right)))
  isOpen_sUnion S hS L hL := by
    rintro ⟨x, hxL, U, hU, hxU⟩
    exact (hS U hU L hL ⟨x, hxL, hxU⟩).subset
      (sdiff_subset_sdiff_right (subset_sUnion_of_mem hU))

attribute [local instance] weakTopology

theorem isClosed_iff {F : Set Pt} :
    IsClosed F ↔ ∀ L, IsLine L → (L ∩ F).Finite ∨ L ⊆ F := by
  rw [← isOpen_compl_iff]
  constructor
  · intro h L hL
    by_cases hF : L ⊆ F
    · exact Or.inr hF
    · obtain ⟨x, hx, hxF⟩ := not_subset.mp hF
      have := h L hL ⟨x, hx, hxF⟩
      rw [sdiff_compl] at this
      exact Or.inl this
  · rintro h L hL ⟨x, hx, hxF⟩
    rw [sdiff_compl]
    exact (h L hL).resolve_right fun h' ↦ hxF (h' hx)

theorem isClosed_of_finite {F : Set Pt} (hF : F.Finite) : IsClosed F :=
  isClosed_iff.mpr fun _ _ ↦ Or.inl (hF.subset inter_subset_right)

theorem IsLine.isClosed {L : Set Pt} (hL : IsLine L) : IsClosed L := by
  refine isClosed_iff.mpr fun M hM ↦ ?_
  by_cases h : M = L
  · exact Or.inr h.subset
  · exact Or.inl (hM.finite_inter hL h)

/-- The weak topology remembers the lines. -/
theorem remembers : Remembers weakTopology := by
  refine ⟨fun L hL ↦ hL.isClosed, fun L hL B hB hBc hBi ↦ ?_, fun A hA hAi hAm ↦ ?_, fun a ↦ ?_⟩
  · refine (isClosed_iff.mp hBc L hL).elim (fun h ↦ absurd ?_ hBi) fun h ↦ hB.antisymm h
    rwa [inter_eq_right.mpr hB] at h
  · by_contra hcon
    have h1 : ∀ L, IsLine L → (L ∩ A).Finite := by
      intro L hL
      refine (isClosed_iff.mp hA L hL).resolve_right fun h ↦ hcon ?_
      exact hAm L h hL.isClosed hL.infinite ▸ hL
    obtain ⟨p, hp⟩ := hAi.nonempty
    have h2 : A \ {p} = A := by
      refine hAm _ sdiff_subset (isClosed_iff.mpr fun L hL ↦ Or.inl ?_)
        (hAi.sdiff (finite_singleton p))
      exact (h1 L hL).subset (inter_subset_inter_right _ sdiff_subset)
    exact (h2.symm.subset hp).2 rfl
  · refine continuous_iff_isClosed.mpr fun F hF ↦ isClosed_iff.mpr fun L hL ↦ ?_
    rcases isClosed_iff.mp hF _ (isLine_translate a hL) with h | h
    · refine Or.inl ((h.preimage (translate a).injective.injOn).subset ?_)
      exact fun x hx ↦ ⟨mem_image_of_mem _ hx.1, hx.2⟩
    · exact Or.inr (image_subset_iff.mp h)

/-- Maps into a line with finite fibres are continuous. -/
theorem continuous_of_line {K : Type*} [TopologicalSpace K] [T1Space K] {f : K → Pt} {L : Set Pt}
    (hL : IsLine L) (hf : ∀ t, f t ∈ L) (hfin : ∀ x, (f ⁻¹' {x}).Finite) : Continuous f := by
  refine continuous_iff_isClosed.mpr fun F hF ↦ ?_
  rcases isClosed_iff.mp hF L hL with h | h
  · refine ((h.biUnion fun x _ ↦ hfin x).subset fun t ht ↦ ?_).isClosed
    exact mem_iUnion₂.mpr ⟨f t, ⟨hf t, ht⟩, rfl⟩
  · rw [show f ⁻¹' F = univ from eq_univ_of_forall fun t ↦ h (hf t)]
    exact isClosed_univ

/-- The unit interval embeds into the Cantor set as a set. -/
theorem exists_code_interval : ∃ i : I → (ℕ → Bool), Function.Injective i := by
  have h : Cardinal.mk I ≤ Cardinal.mk (ℕ → Bool) := by
    refine (Cardinal.mk_set_le _).trans_eq ?_
    simp [Cardinal.mk_real]
  obtain ⟨i⟩ := Cardinal.le_def _ _ |>.mp h
  exact ⟨i, i.injective⟩

private theorem joinedIn {L U : Set Pt} (hL : IsLine L) (hU : (L \ U).Finite) {y z : Pt}
    (hy : y ∈ L ∩ U) (hz : z ∈ L ∩ U) : JoinedIn U y z := by
  classical
  obtain ⟨g, hg, hgL⟩ := hL.exists_avoiding hU
  obtain ⟨i, hi⟩ := exists_code_interval
  let f (t : I) : Pt := if t = 0 then y else if t = 1 then z else g (i t)
  have h0 : f 0 = y := ite_eq_left rfl
  have h1 : f 1 = z := by
    dsimp only [f]
    rw [ite_eq_right (by simp), ite_eq_left rfl]
  have hmem (t : I) : f t ∈ L ∩ U := by
    dsimp only [f]
    split_ifs
    · exact hy
    · exact hz
    · exact ⟨(hgL _).1, by_contra fun h ↦ (hgL _).2 ⟨(hgL _).1, h⟩⟩
  have hc : Continuous f := by
    refine continuous_of_line hL (fun t ↦ (hmem t).1) fun x ↦ ?_
    have hs : {t : I | g (i t) = x}.Subsingleton := fun s hs t ht ↦ hi (hg (hs.trans ht.symm))
    refine ((hs.finite.insert 1).insert 0).subset fun t ht ↦ ?_
    by_cases h0 : t = 0
    · exact Or.inl h0
    by_cases h1 : t = 1
    · exact Or.inr (Or.inl h1)
    refine Or.inr (Or.inr ?_)
    have ht : f t = x := ht
    dsimp only [f] at ht
    rwa [ite_eq_right h0, ite_eq_right h1] at ht
  exact ⟨⟨⟨f, hc⟩, h0, h1⟩, fun t ↦ (hmem t).2⟩

/-- The weak topology is locally path connected. -/
theorem locallyPathConnected : LocallyPathConnectedSpace Pt := by
  refine ⟨fun x ↦ Filter.hasBasis_iff.mpr fun V ↦ ⟨fun hV ↦ ?_, fun ⟨s, hs, hsV⟩ ↦
    Filter.mem_of_superset hs.1 hsV⟩⟩
  obtain ⟨U, hUV, hU, hx⟩ := mem_nhds_iff.mp hV
  refine ⟨pathComponentIn U x, ⟨?_, isPathConnected_pathComponentIn hx⟩,
    pathComponentIn_subset.trans hUV⟩
  refine IsOpen.mem_nhds (fun L hL ⟨y, hyL, hy⟩ ↦ ?_) (mem_pathComponentIn_self hx)
  have hLU : (L \ U).Finite := hU L hL ⟨y, hyL, pathComponentIn_subset hy⟩
  refine hLU.subset fun z hz ↦ ⟨hz.1, fun hzU ↦ hz.2 ?_⟩
  exact JoinedIn.trans hy (joinedIn hL hLU ⟨hyL, pathComponentIn_subset hy⟩ ⟨hz.1, hzU⟩)

end TopologyByExample.OpenProblems.Resolved.RigidLines

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RigidTreeRefinement
public import TopologyByExample.Spaces.RigidTreeProperties
import all TopologyByExample.Spaces.RigidTreeProperties

/-!
# A countable rigid connected T₁ space which is not compact

Give the refined rigid tree an extra point whose neighbourhoods have dense
trace. This point is distinguished by meeting every nonempty open set in
each of its neighbourhoods. The first level stays closed and noncompact.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.RefinedTreeApex

open RigidTreeRefinement Spaces.Dispersion

/-- The refined tree with a point whose open neighbourhoods have dense trace. -/
abbrev Space := Y X true

private abbrev tip := apex X true
private abbrev node : X → Space := incl true

instance : Countable Space := by
  let f : Option X → Space := fun o ↦ o.elim tip node
  apply Function.Surjective.countable (f := f)
  rintro (_ | x)
  · exact ⟨none, rfl⟩
  · exact ⟨some x, rfl⟩

instance : T1Space Space where
  t1 z := by
    cases z with
    | tip =>
      apply isOpen_compl_iff.mp
      change IsOpen ({apex X true}ᶜ : Set Space)
      rw [← range_incl]
      exact (embedding X true).isOpen_range
    | point x =>
      have hi : interior {x} = ∅ := by
        apply eq_empty_of_forall_notMem
        intro y hy
        obtain rfl : y = x := interior_subset hy
        have he : interior {y} = {y} := Subset.antisymm interior_subset
          (singleton_subset_iff.mpr hy)
        exact not_isOpen_singleton y (he ▸ isOpen_interior)
      rw [show ({Y.point x} : Set Space) = node '' {x} from image_singleton.symm]
      exact closed_image _ isClosed_singleton hi

private theorem meets {U V : Set Space} (hu : IsOpen U) (ha : tip ∈ U)
    (hv : IsOpen V) (hne : V.Nonempty) : (U ∩ V).Nonempty := by
  obtain ⟨z, hz⟩ := hne
  cases z with
  | tip => exact ⟨tip, ha, hz⟩
  | point x =>
    have h : IsNowhereDense (node ⁻¹' U)ᶜ := hu.2 ha
    rw [IsNowhereDense, hu.1.isClosed_compl.closure_eq] at h
    have hd := interior_eq_empty_iff_dense_compl.mp h
    rw [compl_compl] at hd
    obtain ⟨y, hy, hy'⟩ := hd.inter_open_nonempty _ hv.1 ⟨x, hz⟩
    exact ⟨node y, hy', hy⟩

instance : PreconnectedSpace Space where
  isPreconnected_univ := by
    rintro U V hu hv h ⟨x, -, hx⟩ ⟨y, -, hy⟩
    rcases h (mem_univ tip) with ha | ha
    · obtain ⟨z, hz⟩ := meets hu ha hv ⟨y, hy⟩
      exact ⟨z, mem_univ z, hz⟩
    · obtain ⟨z, hz, hz'⟩ := meets hv ha hu ⟨x, hx⟩
      exact ⟨z, mem_univ z, hz', hz⟩

/-- The tip cannot be separated from any node. -/
theorem not_t2 : ¬T2Space Space := by
  intro h
  obtain ⟨U, V, hu, hv, ha, hx, hd⟩ := t2_separation (show tip ≠ node [] by
    intro e
    cases e)
  exact (meets hu ha hv ⟨_, hx⟩).ne_empty hd.inter_eq

private theorem fixed (e : Space ≃ₜ Space) : e tip = tip := by
  cases he : e tip with
  | tip => rfl
  | point x =>
    obtain ⟨y, hy⟩ := exists_ne x
    obtain ⟨U, V, hu, hv, hx, hy', hd⟩ := t2_separation hy.symm
    have ho : IsOpenMap node := (embedding X true).isOpenMap
    obtain ⟨z, hz, hz'⟩ := meets ((ho U hu).preimage e.continuous)
      (show e tip ∈ node '' U from he.symm ▸ mem_image_of_mem node hx)
      ((ho V hv).preimage e.continuous) ⟨e.symm (node y), by
        rw [mem_preimage, e.apply_symm_apply]
        exact mem_image_of_mem _ hy'⟩
    exact False.elim (Set.disjoint_left.mp (Set.disjoint_image_of_injective
      (incl_injective true) hd) hz hz')

instance : RigidSpace Space where
  out e := by
    let f := (embedding X true).isEmbedding.toHomeomorph
    have hf (z : Space) : z ∈ range node ↔ e z ∈ range node := by
      simp only [node, range_incl, mem_compl_iff, mem_singleton_iff]
      exact not_congr ((e.injective.eq_iff (a := z) (b := tip)).symm.trans
        (by rw [fixed e]))
    let g := e.subtype hf
    ext z
    cases z with
    | tip => exact fixed e
    | point x =>
      have h : f.symm (g (f x)) = x := DFunLike.congr_fun
        (RigidSpace.out ((f.trans g).trans f.symm)) x
      exact congrArg Subtype.val (f.symm_apply_eq.mp h)

/-- The first level is still closed and is an infinite subset of the anticompact tree. -/
theorem not_compact : ¬CompactSpace Space := by
  intro h
  have hi : interior firstLevel = ∅ := by
    rw [interior_eq_empty_iff_dense_compl]
    intro x
    exact subset_closure_of_sdiff_firstLevel
      (U := firstLevelᶜ) (V := univ) (fun _ _ ↦ Filter.Eventually.of_forall fun _ ↦ trivial)
      (fun _ hx ↦ hx.2) (mem_univ x)
  have hc := (embedding X true).isEmbedding.isCompact_iff.mpr
    (closed_image firstLevel isClosed_firstLevel hi).isCompact
  have hf := anticompact.finite_of_isCompact _ hc
  let child : Kannan.D → X := fun d ↦ [d]
  have hinj : Function.Injective child := fun _ _ h ↦ (List.cons.inj h).1
  exact (infinite_range_of_injective hinj) (hf.subset (range_subset_iff.mpr fun _ ↦ rfl))

end TopologyByExample.RefinedTreeApex

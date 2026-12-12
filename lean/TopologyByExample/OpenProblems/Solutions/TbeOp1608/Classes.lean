/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1608.Coordinates
import TopologyByExample.OpenProblems.Solutions.TbeOp1608.Rectangle
import Mathlib.Topology.Maps.Proper.Basic

/-!
# The classes of the shear relation

A class is the intersection of a nested sequence of topological squares, one
in each system of coordinates. Their complements form an increasing union.
To prove closedness of saturations, parametrize all displacements in a class
by a fixed compact square and project a closed subset of a product.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1608

open Set

private def box (x : Plane) (i : ℕ) : Set Plane :=
  {y | |coord i x - coord i y| ≤ 2 ∧ |coord (i + 1) x - coord (i + 1) y| ≤ 2}

private theorem box_eq (x : Plane) (i : ℕ) :
    box x i = chart i ⁻¹'
      (Icc (coord i x - 2) (coord i x + 2) ×ˢ Icc (coord (i+1) x - 2) (coord (i+1) x + 2)) := by
  ext y
  change (_ ∧ _) ↔ coord i y ∈ Icc _ _ ∧ coord (i+1) y ∈ Icc _ _
  simp only [abs_le, mem_Icc]
  constructor
  · rintro ⟨⟨_, _⟩, ⟨_, _⟩⟩
    constructor <;> constructor <;> linarith
  · rintro ⟨⟨_, _⟩, ⟨_, _⟩⟩
    constructor <;> constructor <;> linarith

private theorem box_compact (x : Plane) (i : ℕ) : IsCompact (box x i) := by
  rw [box_eq, (chart i).isCompact_preimage]
  exact isCompact_Icc.prod isCompact_Icc

private theorem box_step (x : Plane) (i : ℕ) : box x (i+1) ⊆ box x i :=
  fun _ h ↦ ⟨backward i (h.2.trans (by norm_num)), h.1⟩

private theorem rel_eq (x : Plane) : {y | Rel x y} = ⋂ i, box x i := by
  ext y
  exact ⟨fun h ↦ mem_iInter.mpr fun i ↦ ⟨h i, h (i+1)⟩,
    fun h i ↦ (mem_iInter.mp h i).1⟩

/-- Each class is compact. -/
public theorem class_compact (x : Plane) : IsCompact {y | Rel x y} := by
  rw [rel_eq]
  exact (box_compact x 0).of_isClosed_subset
    (isClosed_iInter fun i ↦ (box_compact x i).isClosed) (iInter_subset _ 0)

/-- Each class is connected by the nested compact intersection argument. -/
public theorem class_connected (x : Plane) : IsConnected {y | Rel x y} := by
  refine ⟨⟨x, rel_equivalence.refl x⟩, ?_⟩
  rw [isPreconnected_iff_subset_of_fully_disjoint_closed (class_compact x).isClosed, rel_eq]
  intro u v hu hv hcov hd
  obtain ⟨U, V, ho, ho', hu', hv', hd'⟩ := normal_separation hu hv hd
  have hh : ∃ i, box x i ⊆ U ∪ V := by
    by_contra! hn
    let C (i) := box x i ∩ (U ∪ V)ᶜ
    have hc (i) : (C i).Nonempty := by
      obtain ⟨y, hy, h⟩ := not_subset.mp (hn i)
      exact ⟨y, hy, h⟩
    have hk (i) : IsCompact (C i) := (box_compact x i).inter_right (ho.union ho').isClosed_compl
    obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed C
      (fun i ↦ inter_subset_inter_left _ (box_step x i)) hc (hk 0) (fun i ↦ (hk i).isClosed)
    exact (mem_iInter.mp hy 0).2 (union_subset_union hu' hv'
      (hcov (mem_iInter.mpr fun i ↦ (mem_iInter.mp hy i).1)))
  obtain ⟨i, hi⟩ := hh
  have hc : IsConnected (box x i) := by
    rw [box_eq, (chart i).isConnected_preimage]
    exact (isConnected_Icc (by linarith)).prod (isConnected_Icc (by linarith))
  rcases isPreconnected_iff_subset_of_disjoint.mp hc.2 U V ho ho' hi
      (by rw [disjoint_iff_inter_eq_empty.mp hd', inter_empty]) with h | h
  · exact .inl fun y hy ↦ (hcov hy).resolve_right fun h' ↦
      disjoint_left.mp hd' (h (mem_iInter.mp hy i)) (hv' h')
  · exact .inr fun y hy ↦ (hcov hy).resolve_left fun h' ↦
      disjoint_left.mp hd' (hu' h') (h (mem_iInter.mp hy i))

/-- No class separates the plane. -/
public theorem class_compl (x : Plane) : IsConnected ({y | Rel x y}ᶜ) := by
  have hc (i) : IsConnected (box x i)ᶜ := by
    rw [box_eq, ← preimage_compl, (chart i).isConnected_preimage]
    exact rectangle_compl _ _
  rw [rel_eq, compl_iInter]
  refine ⟨(hc 0).1.mono (subset_iUnion _ 0),
    IsPreconnected.iUnion_of_chain (fun i ↦ (hc i).2) ?_⟩
  intro i
  exact (hc i).1.mono (subset_inter Subset.rfl (compl_subset_compl.mpr (box_step x i)))

/-- The saturation of every closed set is closed. -/
public theorem saturation_closed (F : Set Plane) (hf : IsClosed F) :
    IsClosed {x | ∃ y ∈ F, Rel x y} := by
  let B : Set Plane := Icc (-2) 2 ×ˢ Icc (-2) 2
  have : CompactSpace B := isCompact_iff_compactSpace.mp (isCompact_Icc.prod isCompact_Icc)
  let g (p : Plane × B) := p.1 - p.2.val
  have hg : Continuous g := continuous_fst.sub (continuous_subtypeVal.comp continuous_snd)
  let S (i) := {p : Plane × B | |coord i p.1 - coord i (g p)| ≤ 2}
  have hc (i) : IsClosed (S i) := isClosed_le
    (((coord_cont i).comp continuous_fst).sub ((coord_cont i).comp hg)).abs continuous_const
  convert isClosedMap_fst_of_compactSpace _ ((hf.preimage hg).inter (isClosed_iInter hc)) using 1
  ext x
  constructor
  · rintro ⟨y, hy, h⟩
    have hb : x - y ∈ B := ⟨abs_le.mp (h 0), abs_le.mp (h 1)⟩
    let p : Plane × B := (x, ⟨x-y, hb⟩)
    have he : g p = y := sub_sub_cancel _ _
    refine ⟨p, ⟨show g p ∈ F by rwa [he], mem_iInter.mpr fun i ↦ ?_⟩, rfl⟩
    change |coord i x - coord i (g p)| ≤ 2
    rw [he]
    exact h i
  · rintro ⟨p, ⟨h, hh⟩, rfl⟩
    exact ⟨g p, h, fun i ↦ mem_iInter.mp hh i⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1608

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedPSize
public import TopologyByExample.Spaces.RankedPTopology

/-!
# The obstruction to complete normality

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedP

variable {A : Type} {q : Mode}

/-- The axis consisting of singleton supports from a chosen set of labels. -/
def axis (q : Mode) (S : Set (Label A)) : Set (Space A q) :=
  {x | ∃ i ∈ S, x.val = {i}}

theorem axis_separated {S T : Set (Label A)} (h : Disjoint S T) :
    Disjoint (closure (axis q S)) (axis q T) := by
  apply Set.disjoint_left.mpr
  rintro x hx ⟨i, hi, he⟩
  have hsub : axis q S ⊆ {y | i ∈ y.val}ᶜ := by
    rintro y ⟨j, hj, hy⟩ (hiy : i ∈ y.val)
    rw [hy, mem_singleton_iff] at hiy
    exact Set.disjoint_left.mp h (hiy.symm ▸ hj) hi
  exact closure_minimal hsub (test_clopen i).isOpen.isClosed_compl hx
    (show i ∈ x.val by rw [he]; exact mem_singleton _)

theorem axis_hit [Nonempty A] {S : Set (Label A)} (hs : S ⊆ valids A) (he : #S = 𝔠)
    {U V : Set (Space A q)} (hu : IsOpen U) (hv : IsOpen V)
    (ha : axis q S ⊆ U) (hb : axis q (valids A \ S) ⊆ V) : (U ∩ V).Nonempty := by
  let x (i : S) := includeSet A q
    ⟨{i.val}, countable_singleton _, singleton_subset_iff.mpr (hs i.property)⟩
  choose K hk ht using fun i : S ↦ isOpen_iff.mp hu (x i) (ha ⟨i.val, i.property, rfl⟩)
  have h : ¬valids A ⊆ S ∪ ⋃ i, K i := by
    intro h
    exact (continuum_lt A).not_ge ((valids_card A).symm.le.trans
      ((mk_le_mk_of_subset h).trans (union_le he.le (family_le he.le
        (fun i ↦ countable_le (hk i))))))
  obtain ⟨j, hj, hn⟩ := Set.not_subset.mp h
  let y := includeSet A q ⟨{j}, countable_singleton _, singleton_subset_iff.mpr hj⟩
  obtain ⟨J, hc, hw⟩ := isOpen_iff.mp hv y (hb ⟨j, ⟨hj, fun h ↦ hn (Or.inl h)⟩, rfl⟩)
  have h' : ¬S ⊆ J := fun h ↦ aleph0_lt_continuum.not_ge
    (he.symm.le.trans ((mk_le_mk_of_subset h).trans (le_aleph0_iff_set_countable.mpr hc)))
  obtain ⟨d, hd, hd'⟩ := Set.not_subset.mp h'
  let i : S := ⟨d, hd⟩
  let z := includeSet A q ⟨{j, d}, (countable_singleton _).insert _,
    insert_subset hj (singleton_subset_iff.mpr (hs hd))⟩
  refine ⟨z, ht i ?_, hw ?_⟩
  · intro k hk
    exact ⟨fun h ↦ h.elim (fun e ↦ (hn (Or.inr
      (mem_iUnion.mpr ⟨i, (show k = j from e) ▸ hk⟩))).elim) id, Or.inr⟩
  intro k hk
  exact ⟨fun h ↦ h.elim id (fun e ↦ (hd' ((show k = d from e) ▸ hk)).elim), Or.inl⟩

theorem not_completely_normal (A : Type) [Nonempty A] (q : Mode) :
    ¬CompletelyNormalSpace (Space A q) := by
  intro h
  obtain ⟨S, hs, he⟩ := large_support A
  have hst : Disjoint S (valids A \ S) := disjoint_sdiff_right
  obtain ⟨_, _, hu, hv, ha, hb, hd⟩ := separatedNhds_iff_disjoint.mpr
    (completely_normal (axis_separated (q := q) hst) (axis_separated hst.symm).symm)
  obtain ⟨x, hx, hy⟩ := axis_hit (subset_full .sparse hs).2 he hu hv ha hb
  exact Set.disjoint_left.mp hd hx hy

end TopologyByExample.RankedP

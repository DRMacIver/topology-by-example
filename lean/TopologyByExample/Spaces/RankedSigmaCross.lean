/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSigmaFamily
public import TopologyByExample.Spaces.RankedPTopology

/-!
# Separated families of singletons for each support rule

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedSigma

open RankedP

variable {A : Type} [Nonempty A] {q : Rule}

/-- The singleton points from a prescribed set of coordinates. -/
def singles (q : Rule) (S : Set (Label A)) : Set (Model A q) :=
  {x | ∃ i ∈ S, x.val = {i}}

omit [Nonempty A] in
theorem singles_separated {S T : Set (Label A)} (h : Disjoint S T) :
    Disjoint (closure (singles q S)) (singles q T) := by
  refine Set.disjoint_left.mpr ?_
  rintro x hx ⟨i, hi, he⟩
  have hsub : singles q S ⊆ {y : Model A q | i ∈ y.val}ᶜ := by
    rintro y ⟨j, hj, hy⟩ (hiy : i ∈ y.val)
    rw [hy, mem_singleton_iff] at hiy
    exact Set.disjoint_left.mp h (hiy.symm ▸ hj) hi
  exact closure_minimal hsub (test_clopen i).isOpen.isClosed_compl hx
    (show i ∈ x.val by rw [he]; exact mem_singleton _)

theorem fails_completely_normal (A : Type) [Nonempty A] (q : Rule) :
    ¬CompletelyNormalSpace (Model A q) := by
  intro h
  have hlarge : 𝔠 < #(labels A q) := (continuum_lt A).trans_eq (labels_size A q).symm
  obtain ⟨S, hs, he⟩ := le_mk_iff_exists_subset.mp hlarge.le
  have hst : Disjoint S (labels A q \ S) := disjoint_sdiff_right
  obtain ⟨U, V, hu, hv, ha, hb, hd⟩ := separatedNhds_iff_disjoint.mpr
    (completely_normal (singles_separated (q := q) hst) (singles_separated hst.symm).symm)
  let x (i : S) := smallPoint A q
    ⟨{i.val}, countable_singleton _, singleton_subset_iff.mpr (hs i.property)⟩
  choose K hk ht using fun i : S ↦ RankedP.isOpen_iff.mp hu (x i) (ha ⟨i.val, i.property, rfl⟩)
  have hn : ¬labels A q ⊆ S ∪ ⋃ i, K i := by
    intro hsub
    exact hlarge.not_ge ((mk_le_mk_of_subset hsub).trans
      (union_le he.le (family_le he.le (fun i ↦ countable_le (hk i)))))
  obtain ⟨j, hj, hm⟩ := Set.not_subset.mp hn
  let y := smallPoint A q ⟨{j}, countable_singleton _, singleton_subset_iff.mpr hj⟩
  obtain ⟨J, hc, hw⟩ := RankedP.isOpen_iff.mp hv y (hb ⟨j, ⟨hj, fun h' ↦ hm (Or.inl h')⟩, rfl⟩)
  have h' : ¬S ⊆ J := fun ht ↦ aleph0_lt_continuum.not_ge
    (he.symm.le.trans ((mk_le_mk_of_subset ht).trans (le_aleph0_iff_set_countable.mpr hc)))
  obtain ⟨d, hdS, hnJ⟩ := Set.not_subset.mp h'
  let i : S := ⟨d, hdS⟩
  let z := smallPoint A q ⟨{j, d}, (countable_singleton _).insert _,
    insert_subset hj (singleton_subset_iff.mpr (hs hdS))⟩
  refine Set.disjoint_left.mp hd (ht i (show z ∈ box (x i) (K i) from ?_)) (hw ?_)
  · intro k hk
    exact ⟨fun h' ↦ h'.elim (fun e ↦ (hm (Or.inr
      (mem_iUnion.mpr ⟨i, (show k = j from e) ▸ hk⟩))).elim) id, Or.inr⟩
  intro k hk
  exact ⟨fun h' ↦ h'.elim id (fun e ↦ (hnJ ((show k = d from e) ▸ hk)).elim), Or.inl⟩

end TopologyByExample.RankedSigma

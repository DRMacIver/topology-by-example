/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSigmaCovers
public import TopologyByExample.Spaces.RankedPGroup
public import TopologyByExample.Spaces.RankedPTopology
public import TopologyByExample.Theorems.SparseTwin062

/-!
# The representative assignment has no closed discrete kernel

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedSigma

open RankedP

/-- A continuous Boolean group operation is available under the piecewise rule. -/
theorem admits_group (A : Type) [Nonempty A] : AdmitsTopologicalGroupStructure (Space A) := by
  apply group_of_difference (F := supports A) (all_countable ⟨countable_empty, empty_subset _⟩)
  intro S hs T ht
  have hm : S ∪ T ∈ supports A := by
    let f : Bool → Set (Label A) := fun b ↦ if b then T else S
    have h : ∀ i, f i ∈ supports A := by rintro (_ | _) <;> assumption
    exact restrict_mem (union_mem h) (union_subset (subset_iUnion f false) (subset_iUnion f true))
  exact restrict_mem hm symmDiff_subset_union

theorem not_d (A : Type) [Nonempty A] : ¬VanDouwenDSpace (Space A) := by
  intro h
  choose r hr hs using fun x : Space A ↦ x.mem
  let U (x : Space A) := {y : Space A | r x ∉ y.val}
  have hu (x : Space A) : x ∈ U x ∧ IsOpen (U x) := by
    refine ⟨fun hx ↦ ?_, (test_clopen (r x)).isClosed.isOpen_compl⟩
    exact (lt_irrefl _) (((eligible_iff _).mp (hr x)).1 _ ((hs x).symm ▸ hx)).1
  obtain ⟨D, hc, hd, hcov⟩ := h U hu
  have hm : r '' D ∈ supports A := by
    apply of_sparse (mk_image_le.trans ((support_bound A).discrete hc hd))
    · exact image_subset_iff.mpr (fun x _ ↦ hr x)
    intro b hb
    let x : Space A := ⟨supp b, b, hb, rfl⟩
    obtain ⟨V, hv, hx, hiso⟩ := isolation hc hd x
    obtain ⟨K, hk, hbox⟩ := RankedP.isOpen_iff.mp hv x hx
    refine ⟨insert (r x) K, hk.insert _, ?_⟩
    rintro _ ⟨y, hy, rfl⟩ ha
    rw [hs] at ha
    exact Or.inl (congrArg r (hiso y hy (hbox (ha.mono (subset_insert _ _)))))
  let y : Space A := ⟨r '' D, hm⟩
  obtain ⟨x, hx, hxy⟩ := mem_iUnion₂.mp (show y ∈ ⋃ x ∈ D, U x by rw [hcov]; trivial)
  exact hxy (mem_image_of_mem _ hx)

end TopologyByExample.RankedSigma

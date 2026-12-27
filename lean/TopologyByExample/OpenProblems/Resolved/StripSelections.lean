/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PointFinitePartitions
import TopologyByExample.OpenProblems.Resolved.PointFiniteNormality
public import TopologyByExample.Theorems.Banach.Selection.Strip
import TopologyByExample.Theorems.Banach.Selection.Partition
import TopologyByExample.Theorems.Banach.Selection.CompactNormal
import TopologyByExample.Theorems.SparseTwin006
import TopologyByExample.Theorems.TinyBundle027
import Mathlib.Topology.Order.T5

/-!
# Selection counterexamples on the ordinal strip

One closed linear field gives a global selection with a partial
selection that does not extend. Prescribing this partial selection
then gives a closed convex field without a selection even though
a single constant works everywhere zero fails. The domain is both
collectionwise normal and PF-normal in the partition of unity sense.

Deklan Webster gave the first counterexamples to TBE-OP-1837, 2250, 2705 and 3850 in
`Resolved/Gutev.lean`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologyByExample.Banach TopologyByExample.Banach.TailSelection

namespace TopologyByExample.OpenProblems.Resolved.StripSelections

open QagtPartQ2

private theorem countablyCompact_strip : CountablyCompactSpace Strip :=
  countablyCompactSpace_prod_of_compact_right

private theorem normal_strip : NormalSpace Strip :=
  normalSpace_prod_of_countablyParacompactSpace

/-- The ordinal strip is collectionwise normal. -/
theorem cwn_strip : IsCollectionwiseNormal Strip := by
  have := countablyCompact_strip
  have := normal_strip
  have : CollectionwiseNormalSpace Strip := collectionwiseNormalSpace_of_countablyCompact_normal
  intro ι F hcl hd
  obtain ⟨U, ho, hu, hp⟩ := CollectionwiseNormalSpace.disjoint_open_expansion F hcl hd
  exact ⟨U, fun i ↦ ⟨ho i, hu i⟩, hp⟩

/-- Every point-finite open cover of the strip admits a subordinate partition
of unity. -/
theorem pf_strip : HasPointFinitePartitions Strip := by
  have := countablyCompact_strip
  have := normal_strip
  refine ⟨inferInstance, fun 𝒰 ho hc hf ↦ ?_⟩
  refine exists_partition_of_pointFinite_cover (fun i ↦ ho _ i.property) ?_ ?_
  · intro x
    obtain ⟨V, hV, hx⟩ := mem_sUnion.mp (show x ∈ ⋃₀ 𝒰 by rw [hc]; exact mem_univ _)
    exact ⟨⟨V, hV⟩, hx⟩
  · intro x
    refine ((hf x).preimage (f := @Subtype.val _ (· ∈ 𝒰)) Subtype.val_injective.injOn).subset ?_
    exact fun i hi ↦ ⟨i.property, hi⟩

private theorem realConvex_of_convex {C : Set Target} (h : Convex ℝ C) : IsRealConvex C :=
  fun _ hp _ hq _ ht hu ↦ h hp hq ht (sub_nonneg.mpr hu) (by rw [add_comm, sub_add_cancel])

private theorem obstruction :
    ∃ F : Strip → Set Target, IsLowerSemicontinuousMulti F ∧
      (∀ x, (F x).Nonempty ∧ IsClosed (F x) ∧ IsRealConvex (F x)) ∧
      (∀ x, 0 ∉ F x → F x = {(1, 0)}) ∧
      ¬ ∃ g : Strip → Target, Continuous g ∧ ∀ x, g x ∈ F x := by
  obtain ⟨F, hl, hv, he, hn⟩ := exists_obstruction
  exact ⟨F, lowerHemicontinuous_iff_isOpen_inter_nonempty.mp hl,
    fun x ↦ ⟨(hv x).1, (hv x).2.1, realConvex_of_convex (hv x).2.2⟩, he, hn⟩

/-- TBE-OP-2250 fails even for closed linear subspaces admitting the zero selection. -/
theorem op2250 : ¬ GutevCwnBanachLscSelectionExtensionFromClosed := by
  intro h
  obtain ⟨g, hg, hm, he⟩ := h Strip Target inferInstance cwn_strip inferInstance
    (fun x ↦ (stripKernel x : Set Target))
    (lowerHemicontinuous_iff_isOpen_inter_nonempty.mp lowerHemicontinuous_stripKernel)
    (fun x ↦ ⟨⟨0, (stripKernel x).zero_mem⟩, isClosed_stripKernel x,
      realConvex_of_convex (stripKernel x).convex⟩)
    ⟨fun _ ↦ 0, continuous_const, fun x ↦ (stripKernel x).zero_mem⟩
    edge (fun _ ↦ (1, 0)) isClosed_edge continuous_const
    (fun x ↦ one_zero_mem_stripKernel x.property)
  exact not_extension hg hm he

/-- TBE-OP-1837 fails with singleton values wherever zero is absent. -/
theorem op1837 : ¬ GutevCwnBanachLscCompactOffContinuousMapSelection := by
  intro h
  obtain ⟨F, hl, hv, he, hn⟩ := obstruction
  apply hn
  refine h Strip Target inferInstance cwn_strip inferInstance F hl hv ?_
  intro x hx
  rw [he x hx]
  exact isCompact_singleton

/-- TBE-OP-2705 fails even for a constant partial selection off zero. -/
theorem op2705 : ¬ GutevCwnBanachLscPartialSelectionOffZeroExtends := by
  intro h
  obtain ⟨F, hl, hv, he, hn⟩ := obstruction
  apply hn
  refine h Strip Target inferInstance cwn_strip inferInstance F hl hv
    ⟨fun _ ↦ (1, 0), continuous_const, fun x ↦ ?_⟩
  rw [he x.val x.property]
  exact mem_singleton _

/-- TBE-OP-11742 fails even on a countably compact PF-normal domain. -/
theorem op11742 : ¬ GutevPointFinitePartitionsBanachLscGlobalMapOffZeroSelection := by
  intro h
  obtain ⟨F, hl, hv, he, hn⟩ := obstruction
  apply hn
  refine h Strip Target pf_strip inferInstance F (fun _ ↦ (1, 0)) hl hv continuous_const ?_
  intro x hx
  rw [he x hx]
  exact mem_singleton _

/-- The obstruction for TBE-OP-11742 also refutes TBE-OP-3850. -/
theorem op3850 : ¬ GutevPfNormalBanachLscGlobalMapOffZeroSelection := by
  intro h
  apply op11742
  intro X E _ _ _ hp
  exact h X E hp.isPfNormal

end TopologyByExample.OpenProblems.Resolved.StripSelections

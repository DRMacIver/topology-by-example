/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Normal
public import Mathlib.Topology.PartitionOfUnity

/-!
# Partitions subordinate to point-finite covers

On a normal countably compact space, a point-finite open cover
has a finite subcover. Retaining just those members and replacing
all others with the empty set gives a locally finite cover on the
same index set, so we can construct a subordinate partition of unity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.Banach

variable {X ι : Type*} [TopologicalSpace X] [NormalSpace X] [CountablyCompactSpace X]

/-- Point-finite open covers admit subordinate partitions of unity
on normal countably compact spaces. -/
theorem exists_partition_of_pointFinite_cover {U : ι → Set X}
    (ho : ∀ i, IsOpen (U i)) (hc : ∀ x, ∃ i, x ∈ U i)
    (hf : ∀ x, {i | x ∈ U i}.Finite) :
    ∃ ρ : PartitionOfUnity ι X univ, ρ.IsSubordinate U := by
  classical
  obtain ⟨s, hs, hcov⟩ := exists_finite_of_pointFinite_cover ho hc hf
  let V (i : ι) := if i ∈ s then U i else ∅
  have hop (i : ι) : IsOpen (V i) := by
    unfold V
    split
    · exact ho _
    · exact isOpen_empty
  have hfin : LocallyFinite V := by
    intro x
    refine ⟨univ, Filter.univ_mem, hs.subset ?_⟩
    rintro i ⟨y, hy, _⟩
    by_contra hi
    simp [V, hi] at hy
  have hV : univ ⊆ ⋃ i, V i := by
    intro x _
    obtain ⟨i, hi, hx⟩ := hcov x
    exact mem_iUnion.mpr ⟨i, by simpa [V, hi] using hx⟩
  obtain ⟨ρ, hρ⟩ := PartitionOfUnity.exists_isSubordinate_of_locallyFinite
    isClosed_univ V hop hfin hV
  refine ⟨ρ, fun i ↦ (hρ i).trans ?_⟩
  unfold V
  split <;> simp

end TopologyByExample.Banach

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftExtraRelative
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Regular subspaces of thin deletion lines

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.LeftDeletion.Line

variable {I : Rule} {D : Set (Line I)}

/-- Every regular subspace projects onto an ordinarily nowhere dense set. -/
theorem nowhere_regular (hi : Thin I) (hr : RegularSpace D) :
    IsNowhereDense (val '' D) := by
  let O := interior (closure (val '' D))
  have hd : O ⊆ closure (val '' D) := interior_subset
  apply eq_empty_of_forall_notMem
  intro t ht
  obtain ⟨_, hx, x, hxD, rfl⟩ := mem_closure_iff.mp (hd ht) O isOpen_interior ht
  obtain ⟨u, _, hu, h⟩ := exists_seq_strictMono_tendsto x.val
  have hy (n : ℕ) : ∃ y : D, y.val.val ∈ Ioo (u n) x.val := by
    obtain ⟨a, b, ha, hb⟩ := mem_nhds_iff_exists_Ioo_subset.mp
      (isOpen_interior.mem_nhds hx)
    obtain ⟨w, hw, hw'⟩ := exists_between (max_lt ha.1 (hu n))
    obtain ⟨_, hv, z, hz, rfl⟩ := mem_closure_iff.mp (hd (hb
      ⟨(max_lt_iff.mp hw).1, hw'.trans ha.2⟩)) _ isOpen_Ioo
        (show w ∈ Ioo (u n) x.val from ⟨(max_lt_iff.mp hw).2, hw'⟩)
    exact ⟨⟨z, hz⟩, hv⟩
  choose y hy' using hy
  let v (n : ℕ) := (y n).val.val
  have hv : Tendsto v atTop (𝓝 x.val) :=
    tendsto_of_tendsto_of_tendsto_of_le_of_le h tendsto_const_nhds
      (fun n ↦ (hy' n).1.le) (fun n ↦ (hy' n).2.le)
  have hf := sequence_hole I (fun n ↦ (hy' n).2) hv
  have hn := ((basic isOpen_univ hf).preimage (continuous_subtypeVal (p := (· ∈ D)))).mem_nhds
    (show (⟨x, hxD⟩ : D) ∈ Subtype.val ⁻¹' (val ⁻¹' (univ \ range v)) from
      ⟨mem_univ _, hf.avoids⟩)
  obtain ⟨C, hc, hc', hs⟩ := exists_mem_nhds_isClosed_subset hn
  obtain ⟨W, hw, he⟩ := relative_interval hi isOpen_interior hd hx hc' hc
  obtain ⟨n, hn'⟩ := (hv.eventually_mem hw).exists
  exact (hs (he (y n) hn')).2 (mem_range_self n)

theorem not_countable_dimensional (hi : Thin I) : ¬CountableDimensionalSpace (Line I) := by
  intro h
  obtain ⟨A, ha, hz⟩ := h.out
  have hm (n : ℕ) : IsMeagre (val '' A n) := by
    apply IsNowhereDense.isMeagre
    apply nowhere_regular hi
    exact RegularSpace.of_hasBasis (fun x ↦
      zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.mp (hz n) x) fun _ _ hs ↦ hs.1.isClosed
  apply not_isMeagre_of_isOpen (isOpen_univ (X := ℝ)) univ_nonempty
  apply (isMeagre_biUnion (countable_univ (α := ℕ)) (fun i _ ↦ hm i)).mono
  intro t _
  have hx : (⟨t⟩ : Line I) ∈ ⋃ n, A n := ha.symm ▸ mem_univ _
  obtain ⟨n, hn⟩ := mem_iUnion.mp hx
  exact mem_iUnion₂.mpr ⟨n, mem_univ _, ⟨t⟩, hn, rfl⟩

end TopologyByExample.LeftDeletion.Line

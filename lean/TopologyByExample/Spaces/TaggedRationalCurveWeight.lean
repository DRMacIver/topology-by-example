/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.TaggedRationalCurve
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Cardinals.StandardOrdinals

/-!
# Weight of the tagged rational curve

A base of the original space also supplies basic neighbourhoods of the
joining points by taking cones. Apply this to the rational curve in the
continuum power of the real line.

This file was written by Codex (OpenAI's GPT-6) working under the direction of
Evgenii Pavlov.
-/

public section

open Set TopologicalSpace Topology
open Cardinal hiding univ

namespace TopologyByExample

namespace TaggedSpace

/-- Tagging subsets preserves the weight bound if there are at most continuum many
points in the resulting space. -/
theorem weightAtMostContinuum {N P : Type} [TopologicalSpace N] {H : P → Set N}
    (hc : #(TaggedSpace H) ≤ 𝔠) (hw : WeightAtMostContinuum N) :
    WeightAtMostContinuum (TaggedSpace H) := by
  obtain ⟨B, hb, hB⟩ := hw.out
  let A : TaggedSpace H → Option B → Set (TaggedSpace H)
    | node _, some V => node '' V.val
    | join i, some V => cone i V.val
    | tag p, _ => {tag p}
    | own i, _ => {own i}
    | _, _ => univ
  let G (p : TaggedSpace H × Option B) := interior (A p.1 p.2)
  refine ⟨range G, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, mk_range_le.trans ?_⟩
  · rintro _ ⟨p, rfl⟩
    exact isOpen_interior
  · intro z U hz hU
    suffices ∃ v : Option B, A z v ∈ 𝓝 z ∧ A z v ⊆ U by
      obtain ⟨v, hv, hsub⟩ := this
      exact ⟨_, mem_range_self (f := G) (z, v), mem_interior_iff_mem_nhds.mpr hv,
        interior_subset.trans hsub⟩
    rcases z with x | p | i | i | _
    · obtain ⟨V, hv, hx, hsub⟩ := hb.isOpen_iff.mp hU.1 x hz
      exact ⟨some ⟨V, hv⟩, (isOpen_image (hb.isOpen hv)).mem_nhds (mem_image_of_mem _ hx),
        image_subset_iff.mpr hsub⟩
    · exact ⟨none, (isOpen_tag p).mem_nhds rfl, singleton_subset_iff.mpr hz⟩
    · exact ⟨none, (isOpen_own i).mem_nhds rfl, singleton_subset_iff.mpr hz⟩
    · obtain ⟨hx, hp, hi⟩ := hU.2.1 i hz
      obtain ⟨V, hv, hy, hsub⟩ := hb.isOpen_iff.mp hU.1 i.pt hx
      refine ⟨some ⟨V, hv⟩, (isOpen_cone (i := i) (hb.isOpen hv) hy).mem_nhds rfl, ?_⟩
      change cone i V ⊆ U
      rintro (x | p | j | j | _) h
      · exact hsub h
      · obtain rfl := tag_mem_cone.mp h
        exact hp
      · obtain rfl := own_mem_cone.mp h
        exact hi
      · obtain rfl := join_mem_cone.mp h
        exact hz
      · exact h.elim
    · exact ⟨none, isOpen_univ.mem_nhds (mem_univ _), (hU.2.2 hz).symm.subset⟩
  · rw [mk_prod, lift_id, lift_id, mk_option]
    exact mul_le_of_le aleph0_le_continuum hc
      (add_le_of_le aleph0_le_continuum hB (one_le_aleph0.trans aleph0_le_continuum))

end TaggedSpace

open Cardinals Cardinals.Standard

/-- The tagged rational curve admits a basis of size at most the continuum. -/
theorem TaggedRationalCurve.weightAtMostContinuum : WeightAtMostContinuum TaggedRationalCurve :=
  TaggedSpace.weightAtMostContinuum TaggedRationalCurve.mk_le <|
    weight_le_continuum_iff.mp ((weight_le_of_embedding RationalCurve.isEmbedding_val).trans
      (weight_power_le mk_real.le
        ((weight_eq_aleph0_iff.mpr inferInstance).trans_le aleph0_le_continuum)))

end TopologyByExample

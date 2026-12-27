/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionSequences

/-!
# Compact subsets of left deletion lines

On compact sets the coordinate map is an embedding. Absence of
left-convergent sequences then forces the left gaps characteristic
of compact subsets of the Sorgenfrey line.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LeftDeletion

namespace Line

variable {I : Rule} {K : Set (Line I)}

/-- No point of the set can be approached from below. -/
def Gaps (K : Set (Line I)) : Prop :=
  ∀ x ∈ K, ∃ a < x.val, ∀ y ∈ K, a < y.val → x.val ≤ y.val

theorem compact_gaps (hk : IsCompact K) : Gaps K := by
  have := isCompact_iff_compactSpace.mp hk
  let f : K → ℝ := fun p ↦ p.val.val
  have hf : Continuous f := continuous_val.comp continuous_subtypeVal
  have hi : Injective f := (coord I).injective.comp Subtype.val_injective
  intro x hx
  by_contra! hn
  obtain ⟨u, -, hu, ht⟩ := exists_seq_strictMono_tendsto x.val
  choose y hy hy₁ hy₂ using fun n ↦ hn (u n) (hu n)
  let v (n : ℕ) : K := ⟨y n, hy n⟩
  have hlim : Tendsto (f ∘ v) atTop (𝓝 (f ⟨x, hx⟩)) :=
    tendsto_of_tendsto_of_tendsto_of_le_of_le ht tendsto_const_nhds
      (fun n ↦ (hy₁ n).le) (fun n ↦ (hy₂ n).le)
  have ht' := (hf.isClosedEmbedding hi).isInducing.tendsto_nhds_iff.mpr hlim
  exact not_from_left hy₂ ((continuous_subtypeVal.tendsto _).comp ht')

theorem compact_iff : IsCompact K ↔ IsCompact (val '' K) ∧ Gaps K := by
  refine ⟨fun h ↦ ⟨h.image continuous_val, compact_gaps h⟩, ?_⟩
  rintro ⟨h, hg⟩
  have hf : ContinuousOn (coord I).symm (val '' K) := by
    rintro _ ⟨x, hx, rfl⟩
    refine tendsto_def.mpr fun U hu ↦ ?_
    obtain ⟨a, ha, hs⟩ := hg x hx
    obtain ⟨b, hb, ht⟩ := right (x := x) hu
    refine mem_of_superset (inter_mem_nhdsWithin _ (Ioo_mem_nhds ha hb)) ?_
    rintro _ ⟨⟨y, hy, rfl⟩, ha', hb'⟩
    exact ht ⟨hs y hy ha', hb'⟩
  have he : (coord I).symm '' (val '' K) = K := by
    rw [image_image]
    exact image_id K
  exact he ▸ h.image_of_continuousOn hf

/-- Distinct gaps supply distinct rational markers. -/
theorem compact_countable (hk : IsCompact K) : K.Countable := by
  choose a ha hs using fun x : K ↦ compact_gaps hk x x.property
  choose r hr ht using fun x ↦ exists_rat_btwn (ha x)
  have hi : Injective r := by
    have he (x y : K) (h : r x = r y) : x.val.val ≤ y.val.val :=
      hs x y y.property ((hr x).trans (by rw [h]; exact ht y))
    intro x y h
    exact Subtype.ext ((coord I).injective ((he x y h).antisymm (he y x h.symm)))
  exact countable_coe_iff.mp (hi.countable)

end Line

end TopologyByExample.LeftDeletion

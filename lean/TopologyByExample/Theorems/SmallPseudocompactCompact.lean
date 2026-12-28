/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallPseudocompactPiBase
public import TopologyByExample.Theorems.TinyBundle010

/-!
# A compactness bound from the pseudointersection number

In a completely regular pseudocompact space with a countable π-base,
every cover by fewer than 𝔭 neighbourhoods has a finite subfamily whose
closures cover. Small cardinality lets us shrink an arbitrary cover.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SmallPseudocompact

open Set Topology Filter Cardinal CardinalCharacteristics
open scoped TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X] [CountablePiWeight X] [CompletelyRegularSpace X]
  [PseudocompactSpace X]

theorem finite_closures {I : Type u} (V : I → Set X) (hs : #I < lift.{u} pseudoIntersectionNumber)
    (hv : ∀ x, ∃ i, V i ∈ 𝓝 x) :
    ∃ F : Finset I, (univ : Set X) ⊆ ⋃ i ∈ F, closure (V i) := by
  classical
  by_cases hx : Nonempty X
  · have : Nonempty I := ⟨(hv hx.some).choose⟩
    obtain ⟨U, ho, hu⟩ := repeated (X := X)
    by_contra! hn
    let W (i : I) := {n | Disjoint (U n) (V i)}
    have hsf : HasSFIP (range W) := witnesses hu V hn
    have hpi : HasPseudoIntersection (range W) :=
      by_contra fun he ↦ hs.not_ge ((lift_le.mpr
        (pseudoIntersectionNumber_le_of_witness hsf he)).trans (by
          simpa using mk_range_le_lift (f := W)))
    obtain ⟨S, hi, hp⟩ := hpi
    let e (n : ℕ) := (hi.natEmbedding S n).val
    have he : Function.Injective e := Subtype.val_injective.comp (hi.natEmbedding S).injective
    have hf : LocallyFinite (U ∘ e) := by
      intro x
      obtain ⟨i, hx⟩ := hv x
      have ht := almostSubset_iff.mp (hp _ (mem_range_self i))
      refine ⟨V i, hx, (ht.preimage he.injOn).subset ?_⟩
      rintro n ⟨y, hy, hy'⟩
      exact ⟨(hi.natEmbedding S n).property, fun h ↦ disjoint_left.mp h hy hy'⟩
    exact infinite_univ ((finite_nonempty_locallyFinite_open hf (fun n ↦ (ho _).1)).subset
      (fun n _ ↦ (ho _).2))
  exact ⟨∅, fun x _ ↦ (hx ⟨x⟩).elim⟩

theorem compact_of_small (hs : #X < lift.{u} pseudoIntersectionNumber) : CompactSpace X := by
  classical
  rw [← isCompact_univ_iff, isCompact_iff_finite_subcover]
  intro I U ho hu
  choose i hi using fun x ↦ mem_iUnion.mp (hu (mem_univ x))
  choose K hk hc ht using fun x ↦ exists_mem_nhds_isClosed_subset ((ho (i x)).mem_nhds (hi x))
  obtain ⟨F, hf⟩ := finite_closures K hs fun x ↦ ⟨x, hk x⟩
  refine ⟨F.image i, fun x hx ↦ ?_⟩
  obtain ⟨y, hy, hp⟩ := mem_iUnion₂.mp (hf hx)
  exact mem_iUnion₂.mpr ⟨i y, Finset.mem_image_of_mem i hy, ht y ((hc y).closure_eq ▸ hp)⟩

end TopologyByExample.SmallPseudocompact

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsNoethJoinLocal
public import TopologyByExample.Spaces.AlphaProductsNoethJoinSpace
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Transfer of α-properties under replacement of the ordinal endpoint

Convergent sets at a new endpoint are almost contained in the set
of new endpoints. At each ordinal the old ordinal pair supplies all
the relevant converging sets. Thus replacing the endpoint preserves
exactly the five α-properties of the inserted space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.OrdinalJoin

open Alpha

variable {Y : Type} [TopologicalSpace Y]

/-- A set converging to a new endpoint has finite ordinal part. -/
theorem finite_base {y : Y} {S : Set (Point Y)} (hs : Converges (tip y) S) :
    (S \ range tip).Finite := by
  have ht : Converges OrdinalPair.top (collapse '' S) := by
    intro U hu
    have hu' : collapse ⁻¹' U ∈ 𝓝 (tip y) :=
      collapse_continuous.continuousAt.preimage_mem_nhds hu
    refine ((hs _ hu').image collapse).subset ?_
    rintro _ ⟨⟨z, hz, rfl⟩, hn⟩
    exact ⟨z, ⟨hz, hn⟩, rfl⟩
  have hf := (OrdinalPair.finite_at_top ht).preimage OrdinalPair.base_inj.injOn
  refine (hf.image (base (Y := Y))).subset ?_
  rintro z ⟨hz, hn⟩
  rcases cases_point z with ⟨a, rfl⟩ | ⟨w, rfl⟩
  · exact ⟨a, mem_image_of_mem collapse hz, rfl⟩
  exact (hn (mem_range_self _)).elim

private theorem old_alpha (k : Kind) : Space k OrdinalPair.Space := by
  have h := OrdinalPair.one
  cases k
  · exact h
  · exact one_half h
  · exact one_two h
  · exact two_three (one_two h)
  exact three_four (two_three (one_two h))

/-- All five properties are equivalent to the corresponding properties
of the endpoint space. -/
theorem alpha_iff [Nonempty Y] (k : Kind) : Space k (Point Y) ↔ Space k Y := by
  refine ⟨fun _ ↦ of_embedding tip_embedding, fun h ↦ ⟨?_⟩⟩
  intro z s hs hd
  rcases cases_point z with ⟨a, rfl⟩ | ⟨y, rfl⟩
  · obtain ⟨y⟩ := (inferInstance : Nonempty Y)
    refine of_embedding_at (copy_embedding y) (old_alpha k) (OrdinalPair.base a) s hs hd ?_
    have he : base a ∉ tip '' (univ : Set Y) := by
      rintro ⟨w, -, e⟩
      exact Sum.inr_ne_inl e
    intro n
    have hf := (hs n).2.2 _ ((closed_tips isClosed_univ).isOpen_compl.mem_nhds he)
    refine hf.subset ?_
    rintro w ⟨hw, hn⟩
    refine ⟨hw, fun h' ↦ ?_⟩
    rcases cases_point w with ⟨b, rfl⟩ | ⟨b, rfl⟩
    · exact hn ⟨OrdinalPair.base b, rfl⟩
    exact h' ⟨b, trivial, rfl⟩
  exact of_embedding_at tip_embedding h y s hs hd fun n ↦ finite_base (hs n).2.2

/-- The old ordinal pair remains a retract. -/
theorem not_sequential [Nonempty Y] : ¬SequentialSpace (Point Y) := by
  intro h
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  have hq : IsQuotientMap (collapse (Y := Y)) :=
    IsQuotientMap.of_comp (copy_continuous y) collapse_continuous
      (by rw [(left y).comp_eq_id]; exact IsQuotientMap.id)
  exact OrdinalPair.not_sequential hq.sequentialSpace

end TopologyByExample.OrdinalJoin

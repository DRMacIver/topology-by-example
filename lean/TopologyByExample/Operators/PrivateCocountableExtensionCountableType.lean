/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointwiseTypeCriteria
public import TopologyByExample.Operators.PrivateCocountableExtension
public import TopologyByExample.Theorems.Metacompactness
import Mathlib.Tactic.TypeStar

/-!
# Compact witnesses in private cocountable extensions

A compact set can meet only finitely many private copies. A countable
family of neighbourhoods of an original point contains whole copies in
its intersection. Consequently all compact witnesses of countable
character are confined to the added copies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.PrivateCocountableExtension

open LadderTree (I)

variable {X N : Type*} [TopologicalSpace X] [TopologicalSpace N]

/-- Countable metacompactness passes to the base. -/
theorem countablyMetacompact (h : CountablyMetacompactSpace (PrivateCocountableExtension X N)) :
    CountablyMetacompactSpace X :=
  (isClosedEmbedding_base (N := N)).countablyMetacompactSpace

/-- No compact set with countable character contains an original point. -/
theorem no_witness_at_base [Nonempty N] (x : X) : ¬ HasCountableTypeAt (base (N := N) x) := by
  rintro ⟨K, hx, hk, hb⟩
  obtain ⟨V, ho, hv⟩ := (hasBasis_nhdsSet K).exists_antitone_subbasis
  have hc := countable_iUnion fun n ↦ countable_missed (ho n).1 ((ho n).2 hx)
  have hf : {a : I | (x, a) ∈ met K}.Countable :=
    (finite_met hk).countable.preimage (f := fun a : I ↦ (x, a))
      fun _ _ h ↦ congrArg Prod.snd h
  refine CocountableExtension.not_countable_univ ((hf.union hc).mono fun a _ ↦ ?_)
  by_cases ha : (x, a) ∈ met K
  · exact .inl ha
  have hn : (range (copy (x, a) : N → PrivateCocountableExtension X N))ᶜ ∈ 𝓝ˢ K := by
    refine (isClosedEmbedding_copy _).isClosed_range.isOpen_compl.mem_nhdsSet.mpr ?_
    rintro _ hm ⟨z, rfl⟩
    exact ha ⟨z, hm⟩
  obtain ⟨n, -, hV⟩ := hv.toHasBasis.mem_iff.mp hn
  obtain ⟨z⟩ := ‹Nonempty N›
  exact .inr (mem_iUnion.mpr ⟨n, z, fun h ↦ hV h (mem_range_self z)⟩)

/-- The extension of nonempty spaces cannot have pointwise countable type. -/
theorem not_pointwiseCountableType [Nonempty X] [Nonempty N] :
    ¬ PointwiseCountableType (PrivateCocountableExtension X N) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact fun h ↦ no_witness_at_base x (h (base x))

/-- A nonempty compact set of countable character exists exactly when one exists in a copy. -/
theorem witness_iff [Nonempty X] [Nonempty N] :
    HasCompactSetOfCountableCharacter (PrivateCocountableExtension X N) ↔
      HasCompactSetOfCountableCharacter N := by
  refine ⟨?_, fun h ↦ ?_⟩
  · rintro ⟨K, ⟨z, hz⟩, hk, hb⟩
    cases z with
    | base x => exact (no_witness_at_base x ⟨K, hz, hk, hb⟩).elim
    | copy j y =>
      have hy : HasCountableTypeAt (copy j y) := ⟨K, hz, hk, hb⟩
      exact (hy.preimage (isClosedEmbedding_copy j).isProperMap).exists_compact
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨i⟩ := (inferInstance : Nonempty I)
  exact h.image (continuous_copy (x, i)) (isOpenEmbedding_copy _).isOpenMap

end TopologyByExample.PrivateCocountableExtension

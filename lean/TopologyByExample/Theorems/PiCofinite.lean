/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.PiBases

/-!
# Retractions, compact tests and local π-bases in cofinite spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.HasCofiniteTopology

variable {X : Type*} [TopologicalSpace X] [HasCofiniteTopology X]

private theorem not_closed_compl (h : ¬ Finite X) (x : X) :
    ¬ IsClosed ({x}ᶜ : Set X) := by
  intro hc
  have ho : IsOpen ({x} : Set X) := isClosed_compl_iff.mp hc
  have hf := (out _).mp ho (singleton_nonempty x)
  exact h (finite_univ_iff.mp (by simpa using (finite_singleton x).union hf))

/-- Moving just one point gives a retraction with nonclosed range. -/
theorem not_closed_retracts (h : ¬ Finite X) : ¬ ClosedRetracts X := by
  classical
  intro hr
  have : Infinite X := not_finite_iff_infinite.mp h
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  let f : X → X := fun z ↦ if z = x then y else z
  have hc : Continuous f := by
    apply continuous_def.mpr
    intro U hu
    apply (out _).mpr
    rintro ⟨z, hz⟩
    have hf := (out _).mp hu ⟨f z, hz⟩
    refine (hf.insert x).subset fun a ha ↦ ?_
    by_cases he : a = x
    · exact Or.inl he
    · exact Or.inr (by simpa [f, he] using ha)
  apply not_closed_compl h x
  refine hr.out _ f hc (fun z ↦ ?_) (fun z hz ↦ ite_eq_right (show z ≠ x from hz))
  change f z ≠ x
  unfold f
  split
  · exact hxy.symm
  · assumption

/-- Compact Hausdorff tests cannot detect nonclosed sets in an infinite cofinite space. -/
theorem not_k_three (h : ¬ Finite X) : ¬ CompactTests.KThree X := by
  intro hk
  have : Infinite X := not_finite_iff_infinite.mp h
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  apply not_closed_compl h x
  apply hk.out
  intro K _ ht
  have : HasCofiniteTopology K := of_embedding IsEmbedding.subtypeVal
  have : Finite K := by
    by_contra hn
    have := hyperconnected hn
    have : Subsingleton K :=
      Set.subsingleton_of_univ_subsingleton PreirreducibleSpace.isPreirreducible_univ.subsingleton
    exact hn inferInstance
  exact (Set.toFinite _).isClosed

/-- The finite complements of a local π-base miss at most its base point. -/
theorem countable_of_pi [CountablePiCharacter X] : Countable X := by
  have : T1Space X := t1
  cases isEmpty_or_nonempty X with
  | inl h => infer_instance
  | inr h =>
    obtain ⟨x⟩ := h
    obtain ⟨B, ⟨ho, hb⟩, hc⟩ := CountablePiCharacter.out x
    have hu : (⋃ U ∈ B, Uᶜ).Countable := hc.biUnion fun U hU ↦
      ((out _).mp (ho U hU).1 (ho U hU).2).countable
    apply countable_univ_iff.mp
    refine (hu.insert x).mono fun y _ ↦ ?_
    by_cases he : y = x
    · exact Or.inl he
    obtain ⟨U, hU, hs⟩ :=
      hb _ isClosed_singleton.isOpen_compl (show x ∉ ({y} : Set X) from Ne.symm he)
    exact Or.inr (mem_iUnion₂.mpr ⟨U, hU, fun hy ↦ hs hy rfl⟩)

end TopologyByExample.HasCofiniteTopology

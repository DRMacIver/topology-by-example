/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsNoethSequences
public import TopologyByExample.Theorems.FiniteDiscreteSubspaces

/-!
# Removing the Noetherian hypothesis

Inside any space without an infinite discrete subspace, retain only
points with no earlier generalization in a chosen well-order. The
resulting subspace is dense and Noetherian. A finite family of sequences
whose limits cover that subspace also works throughout its closure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Joint

variable {X : Type*} [TopologicalSpace X]

/-- Every subset contains a Noetherian subset such that the original
subset is covered by the closures of its singletons. -/
theorem noetherian_part [NoInfiniteDiscreteSubspace X] (S : Set X) :
    ∃ D ⊆ S, NoetherianSpace D ∧ ∀ x ∈ S, ∃ y ∈ D, y ⤳ x := by
  let D := {y ∈ S | ∀ z ∈ S, z ⤳ y → ¬WellOrderingRel z y}
  refine ⟨D, fun _ h ↦ h.1, ?_, fun x hx ↦ ?_⟩
  · have : NoInfiniteDiscreteSubspace D :=
      NoInfiniteDiscreteSubspace.of_embedding IsEmbedding.subtypeVal
    by_contra hn
    obtain ⟨g, hg⟩ := NoInfiniteDiscreteSubspace.exists_specializes_chain hn
    obtain ⟨_, ⟨n, rfl⟩, hm⟩ := WellOrderingRel.isWellOrder.wf.has_min
      (range fun i ↦ (g i).val) (range_nonempty _)
    obtain ⟨hi, hj⟩ := hg n (n + 1) n.lt_succ_self
    rcases trichotomous_of WellOrderingRel (g n).val (g (n+1)).val with he | he | he
    · exact (g (n+1)).property.2 _ (g n).property.1 (hi.map continuous_subtypeVal) he
    · exact hj (specializes_of_eq (Subtype.ext he.symm))
    exact hm _ (mem_range_self (n+1)) he
  obtain ⟨y, ⟨hy, he⟩, hm⟩ := WellOrderingRel.isWellOrder.wf.has_min
    {z ∈ S | z ⤳ x} ⟨x, hx, specializes_rfl⟩
  exact ⟨y, ⟨hy, fun z hz h ↦ hm z ⟨hz, h.trans he⟩⟩, he⟩

/-- Finitely many sequences in S still suffice when all discrete
subspaces are finite. -/
theorem finite_sequences_of_no_infinite_discrete [NoInfiniteDiscreteSubspace X]
    (h : Space .four (ℕ → X)) {S : Set X} (hs : S.Countable) :
    ∃ C : Set (ℕ → X), C.Finite ∧ (∀ f ∈ C, ∀ n, f n ∈ S) ∧
      ∀ x ∈ closure S, ∃ f ∈ C, Tendsto f atTop (𝓝 x) := by
  obtain ⟨D, hd, hD, he⟩ := noetherian_part S
  have : Countable D := (hs.mono hd).to_subtype
  have h' : Space .four (ℕ → D) := of_embedding
    (IsEmbedding.piMap (f := fun _ : ℕ ↦ (Subtype.val : D → X)) fun _ ↦ IsEmbedding.subtypeVal)
  obtain ⟨C, hc, -, ht⟩ := finite_sequences h' (countable_univ (α := D))
  let r (f : ℕ → D) := Subtype.val ∘ f
  let L (f : ℕ → D) := {x : X | Tendsto (r f) atTop (𝓝 x)}
  have hclosed (f) : IsClosed (L f) := by
    refine isClosed_of_closure_subset fun x hx ↦ tendsto_nhds.mpr fun U hu hxu ↦ ?_
    obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hx U hu hxu
    exact (show Tendsto (r f) atTop (𝓝 y) from hy').eventually (hu.mem_nhds hy)
  have hsub : S ⊆ ⋃ f ∈ C, L f := by
    intro x hx
    obtain ⟨y, hy, hyx⟩ := he x hx
    obtain ⟨f, hf, hv⟩ := ht ⟨y, hy⟩ (subset_closure trivial)
    exact mem_iUnion₂.mpr ⟨f, hf, (continuous_subtypeVal.continuousAt.tendsto.comp hv).mono_right
      hyx⟩
  refine ⟨r '' C, hc.image _, ?_, fun x hx ↦ ?_⟩
  · rintro _ ⟨f, -, rfl⟩ n
    exact hd (f n).property
  obtain ⟨f, hf, hv⟩ := mem_iUnion₂.mp (closure_minimal hsub
    (hc.isClosed_biUnion fun f _ ↦ hclosed f) hx)
  exact ⟨_, mem_image_of_mem r hf, hv⟩

variable [NoInfiniteDiscreteSubspace X] [CountablyTightSpace X]

/-- The power hypothesis suffices for Fréchet selection at countable
tightness whenever discrete subspaces are finite. -/
theorem frechet_power_of_no_infinite_discrete (h : Space .four (ℕ → X)) :
    FrechetUrysohnSpace X := by
  constructor
  intro A x hx
  obtain ⟨S, hs, hc, hx'⟩ := CountablyTightSpace.out A x hx
  obtain ⟨C, -, hf, ht⟩ := finite_sequences_of_no_infinite_discrete h hc
  obtain ⟨f, hfc, hv⟩ := ht x hx'
  exact ⟨f, fun n ↦ hs (hf f hfc n), hv⟩

/-- The third property forces Fréchet selection at countable tightness
whenever discrete subspaces are finite. -/
theorem frechet_of_no_infinite_discrete [h : Space .three X] : FrechetUrysohnSpace X :=
  frechet_power_of_no_infinite_discrete (three_four (three_pi fun _ ↦ h))

end TopologyByExample.Alpha.Joint

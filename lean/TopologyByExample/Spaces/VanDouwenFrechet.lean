/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VanDouwenCompact
public import Mathlib.Topology.Sequences

/-!
# The Fréchet property of van Douwen's space

For a set with finite support, maximality confines it to finitely many family
members up to a finite error. Its closure can therefore add only their assigned
limits. For a positive set, every label is supplied by the slicing theorem.
In both cases every new closure point is the limit of an actual injective
sequence in the set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Filter Topology

namespace TopologyByExample.VanDouwen

open MADSlicing

/-- Every new closure point is the assigned limit of a member meeting the set infinitely. -/
theorem exists_supported_label_of_mem_closure (d : LabelledFamily)
    {S : Set (Space d)} {x : Space d} (hx : x ∈ closure S) (hnot : x ∉ S) :
    ∃ A ∈ d.family, (A ∩ S).Infinite ∧ d.label A = x := by
  classical
  by_cases hp : Positive d.family S
  · obtain ⟨A, hA⟩ := (d.captures x S (subset_univ S) hp).nonempty
    exact ⟨A, hA.1.1, hA.2, hA.1.2⟩
  · let F := support d.family S
    have hF : F.Finite := not_infinite.mp hp
    let E : Set (Space d) := S \ ⋃₀ F
    have hE : E.Finite := almostSubset_sUnion_support d.maximal S
    let K : Set (Space d) := E ∪ ⋃ A ∈ F, insert (d.label A) (A ∩ S)
    have hK : IsClosed K := hE.isClosed.union
      (hF.isClosed_biUnion (fun A hA ↦ isClosed_insert_label d hA.1 inter_subset_left))
    have hSK : S ⊆ K := by
      intro y hy
      by_cases h : y ∈ ⋃₀ F
      · obtain ⟨A, hA, hyA⟩ := h
        exact Or.inr (mem_iUnion₂.mpr ⟨A, hA, Or.inr ⟨hyA, hy⟩⟩)
      · exact Or.inl ⟨hy, h⟩
    have hxK := closure_minimal hSK hK hx
    rcases hxK with hxE | hxF
    · exact (hnot hxE.1).elim
    · obtain ⟨A, hA, hax⟩ := mem_iUnion₂.mp hxF
      rcases hax with hax | hax
      · exact ⟨A, hA.1, hA.2, hax.symm⟩
      · exact (hnot hax.2).elim

/-- Infinite intersection with a labelled member supplies an injective convergent sequence. -/
theorem exists_injective_sequence_of_supported (d : LabelledFamily)
    {A : Set ℕ} {S : Set (Space d)} (hA : A ∈ d.family) (hAS : (A ∩ S).Infinite) :
    ∃ f : ℕ → Space d, Function.Injective f ∧ (∀ n, f n ∈ S) ∧
      Tendsto f atTop (@nhds (Space d) inferInstance (d.label A)) := by
  let e : ℕ ↪ ↥(A ∩ S) := hAS.natEmbedding
  let g : ℕ → A := fun n ↦ ⟨(e n).val, (e n).property.1⟩
  have hg : Function.Injective g := by
    intro m n h
    apply e.injective
    apply Subtype.ext
    exact congrArg (fun z : A ↦ z.val) h
  have ht : Tendsto g atTop cofinite := by
    rw [← Nat.cofinite_eq_atTop]
    exact hg.tendsto_cofinite
  refine ⟨fun n ↦ (e n).val, Subtype.val_injective.comp e.injective,
    fun n ↦ (e n).property.2, ?_⟩
  exact (tendsto_member d hA).comp ht

/-- Van Douwen's topology is Fréchet–Urysohn. -/
instance (d : LabelledFamily) : FrechetUrysohnSpace (Space d) := by
  constructor
  intro S x hx
  by_cases hmem : x ∈ S
  · exact subset_seqClosure hmem
  · obtain ⟨A, hA, hAS, hL⟩ := exists_supported_label_of_mem_closure d hx hmem
    obtain ⟨f, _, hf, ht⟩ := exists_injective_sequence_of_supported d hA hAS
    refine ⟨f, hf, ?_⟩
    simpa only [hL] using ht

end TopologyByExample.VanDouwen

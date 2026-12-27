/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorColouring.Small
public import Mathlib.Topology.GDelta.MetrizableSpace
public import Mathlib.Topology.Sequences

/-!
# Finding a closed uncountable trace in one piece

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CantorColouring

open Set Filter Topology TopologicalSpace Cardinal

/-- A closed uncountable set minus countably many points contains a Cantor copy. -/
theorem avoid {A B : Set Cantor} (ha : IsClosed A) (hu : ¬ A.Countable) (hb : B.Countable) :
    ∃ g : Cantor → Cantor, IsEmbedding g ∧ ∀ z, g z ∈ A ∧ g z ∉ B := by
  have : PolishSpace Cantor := {}
  let D := A \ B
  have : PolishSpace D := (ha.isGδ.inter hb.isGδ_compl).polishSpace
  have hn : ¬ (univ : Set D).Countable := by
    rw [← countable_coe_iff, (Equiv.Set.univ _).countable_iff, countable_coe_iff]
    exact fun h ↦ hu (h.of_sdiff hb)
  obtain ⟨f, -, hf, hi⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable hn
  exact ⟨fun z ↦ (f z).val,
    IsEmbedding.subtypeVal.comp (hf.isClosedEmbedding hi).isEmbedding, fun z ↦ (f z).property⟩

variable {X : Type} [TopologicalSpace X]

/-- In every uncountable subset, one can thin to an uncountable set whose
countable subsets have all their sequential limits in a single member of the family.
The member can depend on the countable subset. -/
def Captures (A : Set X) (F : Set (Set X)) : Prop :=
  ∀ U ⊆ A, ¬ U.Countable → ∃ V ⊆ U, ¬ V.Countable ∧
    ∀ D ⊆ V, D.Countable → ∃ B ∈ F, seqClosure D ⊆ B

theorem Captures.trace {A : Set X} {F : Set (Set X)} (h : Captures A F)
    {f : Cantor → X} (hf : IsEmbedding f) (hn : ¬ (f ⁻¹' A).Countable) :
    ∃ B ∈ F, ∃ K : Set Cantor, IsClosed K ∧ ¬ K.Countable ∧ K ⊆ f ⁻¹' B := by
  obtain ⟨V, hv, hvu, hd⟩ := h (f '' (f ⁻¹' A)) (image_preimage_subset _ _)
    (fun hc ↦ hn ((hc.preimage hf.injective).mono (subset_preimage_image _ _)))
  have hu : ¬ (f ⁻¹' V).Countable := by
    intro hc
    exact hvu ((hc.image f).mono fun x hx ↦ by
      obtain ⟨y, -, rfl⟩ := hv hx
      exact mem_image_of_mem _ hx)
  obtain ⟨D, hc, hs, hcl⟩ := exists_countable_dense_subset (f ⁻¹' V)
  obtain ⟨B, hb, ht⟩ := hd _ (image_subset_iff.mpr hs) (hc.image f)
  refine ⟨B, hb, closure D, isClosed_closure, fun h ↦ hu (h.mono hcl), fun x hx ↦ ht ?_⟩
  obtain ⟨s, hD, hlim⟩ := mem_closure_iff_seq_limit.mp hx
  exact ⟨f ∘ s, fun n ↦ mem_image_of_mem f (hD n), (hf.continuous.tendsto x).comp hlim⟩

theorem Captures.has_uncountable {A : Set X} {F : Set (Set X)} (h : Captures A F)
    {f : Cantor → X} (hf : IsEmbedding f) (hn : ¬ (f ⁻¹' A).Countable) :
    ∃ B ∈ F, ¬ (f ⁻¹' B).Countable := by
  obtain ⟨B, hb, K, -, hu, hs⟩ := h.trace hf hn
  exact ⟨B, hb, fun hc ↦ hu (hc.mono hs)⟩

end TopologyByExample.CantorColouring

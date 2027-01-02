/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CondensedTopology.Baire
public import TopologyByExample.Axioms.SetTheoryFoundation
import Mathlib.Topology.MetricSpace.Perfect
import TopologyByExample.Theorems.LuzinSets

/-!
# Compact Hausdorff tests on a Luzin set

A Luzin set in Baire space meets every compact set countably. Were it Baire
measurable, removing a meagre set would leave an uncountable Gδ subset,
which would contain a copy of Cantor space. This gives the positive side of
Elekes and Pálfy's Question 14.2 under CH, as in their Example 4.10.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CompactBaireTests

open CondensedTopology

/-- A compact subset of Baire space has finite projection on every coordinate,
whereas a nonempty open set projects onto at least one entire coordinate. -/
theorem compact_nowhereDense {K : Set (ℕ → ℕ)} (hK : IsCompact K) : IsNowhereDense K := by
  refine hK.isClosed.isNowhereDense_iff.mpr (eq_empty_iff_forall_notMem.mpr ?_)
  intro x hx
  let : DecidableEq ℕ := DiscreteNaturalsPower.indexDecidableEq
  obtain ⟨i, hi⟩ := DiscreteNaturalsPower.exists_free_coordinate isOpen_interior hx
  have he : (fun f : ℕ → ℕ ↦ f i) '' K = univ :=
    eq_univ_of_forall fun n ↦
      ⟨Function.update x i n, interior_subset (hi n), Function.update_self i n x⟩
  have hc := hK.image (continuous_apply i)
  rw [he] at hc
  exact infinite_univ (hc.finite IsDiscrete.univ)

/-- If compact subsets meet a set countably, each continuous pullback from a
compact space is a countable union of closed fibres. -/
theorem bairePreimagesFrom_compact {X Y : Type} [TopologicalSpace X] [T1Space X]
    [TopologicalSpace Y] [CompactSpace Y] {A : Set X}
    (h : ∀ K : Set X, IsCompact K → (A ∩ K).Countable) : BairePreimagesFrom Y A := by
  intro f hf
  have he : f ⁻¹' A = ⋃ a ∈ A ∩ range f, f ⁻¹' {a} := by
    ext y
    simp only [mem_preimage, mem_iUnion, mem_inter_iff, mem_singleton_iff, exists_prop]
    exact ⟨fun hy ↦ ⟨_, ⟨hy, mem_range_self y⟩, rfl⟩, by rintro ⟨_, ⟨hy, _⟩, rfl⟩; exact hy⟩
  rw [he]
  exact BaireMeasurableSet.biUnion (h _ (isCompact_range hf)) fun a _ ↦
    BaireMeasurableSet.of_compl (isClosed_singleton.preimage hf).isOpen_compl.baireMeasurableSet

/-- An uncountable subset with countable intersections with all meagre and
all compact sets of a Polish space cannot have the Baire property. -/
theorem not_baireMeasurableSet_of_luzin {X : Type} [TopologicalSpace X] [PolishSpace X]
    {A : Set X} (hA : SetTheory.IsLuzinSet A)
    (h : ∀ K : Set X, IsCompact K → (A ∩ K).Countable) : ¬ BaireMeasurableSet A := by
  intro ha
  obtain ⟨U, hu, he⟩ := ha.residualEq_isOpen
  obtain ⟨D, hd, hdense, heq⟩ := eventually_residual.mp (Filter.eventuallyEqSet_iff.mp he)
  have hs : U ∩ D ⊆ A := fun x hx ↦ (heq x hx.2).mpr hx.1
  have hu' : ¬ (U ∩ D).Countable := by
    intro hc
    have hm : IsMeagre Dᶜ := by
      rw [IsMeagre, compl_compl]
      exact residual_of_dense_Gδ hd hdense
    refine hA.1 ((hc.union (hA.2 _ hm)).mono ?_)
    intro x hx
    by_cases hxd : x ∈ D
    · exact Or.inl ⟨(heq x hxd).mp hx, hxd⟩
    · exact Or.inr ⟨hx, hxd⟩
  have : PolishSpace (U ∩ D : Set X) := (hu.isGδ.inter hd).polishSpace
  have hn : ¬(univ : Set (U ∩ D : Set X)).Countable :=
    fun hc ↦ hu' (countable_univ_iff.mp hc).to_set
  obtain ⟨f, -, hf, hi⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable hn
  let g := (Subtype.val : (U ∩ D : Set X) → X) ∘ f
  have hg : range g ⊆ A := by
    rintro _ ⟨x, rfl⟩
    exact hs (f x).property
  have hc := h _ (isCompact_range (continuous_subtypeVal.comp hf))
  rw [inter_eq_right.mpr hg] at hc
  apply LuzinRealSubsets.not_countable_cantor
  simpa [g] using hc.preimage (Subtype.val_injective.comp hi)

/-- The positive side of TBE-OP-11790 from the existence of a Luzin set. -/
theorem topological_of_luzin (h : SetTheory.ExistsLuzinSet) :
    CompactHausdorffBaireNotTopologicalBaire := by
  obtain ⟨A, ha⟩ := h
  have hc : ∀ K : Set (ℕ → ℕ), IsCompact K → (A ∩ K).Countable :=
    fun K hk ↦ ha.2 K (compact_nowhereDense hk).isMeagre
  exact ⟨ℕ → ℕ, inferInstance, inferInstance, A, fun _ _ _ _ ↦ bairePreimagesFrom_compact hc,
    fun ht ↦ not_baireMeasurableSet_of_luzin ha hc (ht (ℕ → ℕ) id continuous_id)⟩

/-- Under CH, compact Hausdorff tests can miss a failing topological test. -/
theorem topological_of_ch (h : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    CompactHausdorffBaireNotTopologicalBaire :=
  topological_of_luzin (SetTheory.existsLuzinSet_of_ch h)

end TopologyByExample.OpenProblems.Resolved.CompactBaireTests

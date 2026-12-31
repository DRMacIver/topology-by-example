/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RigidTraces.Transport
public import TopologyByExample.Theorems.RigidTraces.Sums
public import TopologyByExample.Spaces.RigidTraces.Full
public import TopologyByExample.Theorems.LocalProperties
import TopologyByExample.Theorems.Paracompactness

/-!
# The rigid sum of all the countable pieces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.RigidTraces

open Cardinal hiding univ
open BooleanLuzin

instance : Nonempty Total := ⟨⟨label 0, Classical.arbitrary Core⟩⟩

instance : Nontrivial Total := by
  obtain ⟨x, y, h⟩ := exists_pair_ne Core
  exact ⟨⟨_, x⟩, ⟨_, y⟩, fun he ↦ h (sigma_mk_injective he)⟩

theorem total_card : #Total = 𝔠 :=
  (mk_congr (Equiv.ofBijective forgetClass forget_bijective.2)).trans cardinality

theorem total_submetrizable : SubmetrizableSpace Total :=
  RealExtension.submetrizableSpace_of_continuous_injective
    (continuous_project.comp forget_bijective.1) (project_injective.comp forget_bijective.2.1)

theorem total_not_projectively_menger : ¬ ProjectivelyMenger Total := by
  intro h
  apply full_not_projectively_menger
  intro Y _ _ _ f hf hsur
  exact h _ _ (hf.comp forget_bijective.1) (hsur.comp forget_bijective.2.2)

theorem total_crowded : ¬ HasIsolatedPoint Total :=
  sum_crowded fun i ↦ no_isolated (dense_fibre i)

theorem total_extremal : ExtremallyDisconnected Total :=
  sum_extremal fun i ↦ extremal (dense_fibre i)

theorem total_nodec : NodecSpace Total := sum_nodec fun i ↦ nodec (dense_fibre i)

theorem total_pi : CountablePiCharacter Total :=
  sum_pi fun i ↦ (pi_weight (dense_fibre i)).character

theorem total_pytkeev : PytkeevSpace Total := by
  have := total_pi
  have := total_extremal
  exact crowded_local total_nodec total_crowded

theorem total_locally_countable : LocallyCountableSpace Total := by
  constructor
  rintro ⟨i, x⟩
  let j : Piece i → Total := Sigma.mk i
  exact ⟨_, IsOpenEmbedding.sigmaMk.isOpen_range.mem_nhds (mem_range_self x), countable_range j⟩

theorem total_hereditary : HereditarilyParacompactSpace Total := by
  apply sum_hereditary
  intro i
  exact ⟨fun _ ↦ paracompactSpace_of_regularSpace_of_lindelofSpace⟩

/-- A sum of countable T₁ spaces is σ-closed-discrete. -/
theorem countable_summands {I : Type*} {X : I → Type*} [∀ i, TopologicalSpace (X i)]
    [∀ i, T1Space (X i)] [∀ i, Countable (X i)] :
    SigmaClosedDiscreteSpace (Σ i, X i) := by
  choose f hf using fun i ↦ Countable.exists_injective_nat (X i)
  let A (n : ℕ) := {y : Σ i, X i | f y.1 y.2 = n}
  have hc {D : Set (Σ i, X i)} {n : ℕ} (hd : D ⊆ A n) : IsClosed D := by
    refine isClosed_sigma_iff.mpr fun i ↦ Set.Subsingleton.isClosed ?_
    exact fun _ hx _ hy ↦ hf i ((hd hx).trans (hd hy).symm)
  refine ⟨A, eq_univ_of_forall fun y ↦ mem_iUnion.mpr ⟨_, rfl⟩, fun n ↦
    ⟨hc Subset.rfl, isDiscrete_iff_forall_mem_exists_isClosed.mpr fun D hD ↦
      ⟨D, hc hD, inter_eq_self_of_subset_left hD⟩⟩⟩

theorem total_sigma : SigmaClosedDiscreteSpace Total := countable_summands

theorem total_large : ∃ D : Set Total, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D := by
  let f (i : Index) : Total := ⟨i, Classical.arbitrary (Piece i)⟩
  have hi : Injective f := fun _ _ h ↦ congrArg Sigma.fst h
  have hc {D : Set Total} (hd : D ⊆ range f) : IsClosed D := by
    refine isClosed_sigma_iff.mpr fun i ↦ Set.Subsingleton.isClosed ?_
    intro x hx y hy
    obtain ⟨j, hj⟩ := hd hx
    obtain ⟨k, hk⟩ := hd hy
    have he : j = k := (congrArg Sigma.fst hj).trans (congrArg Sigma.fst hk).symm
    subst k
    exact sigma_mk_injective (hj.symm.trans hk)
  exact ⟨range f, hc Subset.rfl, isDiscrete_iff_forall_mem_exists_isClosed.mpr
    fun D h ↦ ⟨D, hc h, inter_eq_self_of_subset_left h⟩,
    by rw [mk_range_eq f hi, classes_card]⟩

theorem total_not_separable : ¬ SeparableSpace Total := by
  intro h
  obtain ⟨D, hc, hd⟩ := exists_countable_dense Total
  refine not_countable_univ ((hc.image Sigma.fst).mono fun i _ ↦ ?_)
  obtain ⟨_, ⟨z, rfl⟩, hz⟩ := hd.inter_open_nonempty (range (Sigma.mk i))
    IsOpenEmbedding.sigmaMk.isOpen_range (range_nonempty _)
  exact ⟨_, hz, rfl⟩

end TopologyByExample.RigidTraces

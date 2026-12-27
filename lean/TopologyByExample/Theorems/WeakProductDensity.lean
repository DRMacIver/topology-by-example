/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductBoxes
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.CpExtraDensity
public import TopologyByExample.Theorems.TinyBundle001

/-!
# Denseness in the ambient product and its consequences

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

variable {I : Type} {X : I → Type} [∀ i, TopologicalSpace (X i)] {b : ∀ i, X i}

theorem tendsto_truncations (b y : ∀ i, X i) :
    Tendsto (fun F : Finset I ↦ (fill b F.finite_toSet (fun i ↦ y i)).val) atTop (𝓝 y) := by
  refine tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_ge_atTop ({i} : Finset I)] with F hF
  exact (fill_in (b := b) F.finite_toSet (fun j ↦ y j)
    (hF (Finset.mem_singleton_self i))).symm

theorem dense (b : ∀ i, X i) : Dense (locus b) := fun y ↦
  mem_closure_of_tendsto (tendsto_truncations b y)
    (Eventually.of_forall fun F ↦ (fill b F.finite_toSet (fun i ↦ y i)).property)

theorem ccc [∀ i, SeparableSpace (X i)] :
    ∀ S : Set (Set (Space b)), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  have hd : IsDenseInducing (Subtype.val : Space b → ∀ i, X i) :=
    ⟨⟨rfl⟩, by rw [DenseRange, Subtype.range_val]; exact dense _⟩
  exact ccc_of_isDenseInducing hd (ccc_pi_of_separable (Y := X))

theorem nowhere_locally_compact [Infinite I] [∀ i, Nontrivial (X i)] [∀ i, T2Space (X i)] :
    NowhereLocallyCompactSpace (Space b) := by
  classical
  constructor
  intro K hk
  refine eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_
  obtain ⟨S, hf, V, _, hm, he⟩ := cylinder (mem_interior_iff_mem_nhds.mp hx)
  choose v hv using fun i ↦ exists_ne (b i)
  let y : ∀ i, X i := fun i ↦ if i ∈ S then x.val i else v i
  have hy : y ∈ Subtype.val '' K := by
    apply (hk.image continuous_subtypeVal).isClosed.mem_of_tendsto (tendsto_truncations b y)
    filter_upwards [eventually_ge_atTop hf.toFinset] with F hF
    refine ⟨_, he _ fun i hi ↦ ?_, rfl⟩
    rw [fill_in F.finite_toSet _ (hF (hf.mem_toFinset.mpr hi))]
    simpa only [y, ite_eq_left hi] using hm i
  obtain ⟨z, _, hz⟩ := hy
  obtain ⟨i, hi⟩ := (hf.union (supp_finite z)).infinite_compl.nonempty
  have h₁ : i ∉ S := fun h ↦ hi (Or.inl h)
  have h₂ : z.val i = b i := not_not.mp fun h ↦ hi (Or.inr h)
  exact hv i (((congrFun hz i).trans (ite_eq_right h₁)).symm.trans h₂)

end TopologyByExample.WeakProduct

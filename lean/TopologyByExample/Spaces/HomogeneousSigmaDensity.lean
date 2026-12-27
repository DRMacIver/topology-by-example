/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HomogeneousSigmaLines
public import TopologyByExample.Spaces.HomogeneousSigmaSectors
import TopologyByExample.Theorems.TinyBundle001
import TopologyByExample.Theorems.CpExtraDensity

/-!
# Density of Σ-products in their ambient powers

Finite restrictions of every tuple converge to it in the full power.
This gives the countable chain condition for a separable factor and
precludes compact neighbourhoods for nontrivial Hausdorff factors.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomogeneousSigma

variable {A X : Type*} [TopologicalSpace X] {b : A → X}

/-- Extend a finite restriction of a tuple by the base. -/
def cut (b y : A → X) (F : Finset A) : sigmaSet b :=
  fill b F.countable_toSet fun i ↦ y i

omit [TopologicalSpace X] in
theorem cut_inside (y : A → X) {F : Finset A} {i : A} (hi : i ∈ F) :
    (cut b y F).val i = y i := fill_inside F.countable_toSet _ hi

theorem tendsto_cut (b y : A → X) :
    Tendsto (fun F ↦ (cut b y F).val) atTop (𝓝 y) := by
  refine tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_ge_atTop ({i} : Finset A)] with F hF
  exact (cut_inside y (hF (Finset.mem_singleton_self i))).symm

theorem dense (b : A → X) : Dense (sigmaSet b) :=
  fun y ↦ mem_closure_of_tendsto (tendsto_cut b y)
    (Eventually.of_forall fun F ↦ (cut b y F).property)

theorem ccc [SeparableSpace X] :
    ∀ S : Set (Set (sigmaSet b)), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  have hd : IsDenseInducing (Subtype.val : sigmaSet b → A → X) :=
    ⟨⟨rfl⟩, by rw [DenseRange, Subtype.range_val]; exact dense _⟩
  exact ccc_of_isDenseInducing hd (ccc_pi_of_separable (Y := fun _ : A ↦ X))

/-- No compact neighbourhood exists in the nontrivial Hausdorff case. -/
theorem nowhereLocallyCompact [Nontrivial X] [Uncountable A] [T2Space X] :
    NowhereLocallyCompactSpace (sigmaSet b) := by
  classical
  constructor
  intro K hk
  rw [eq_empty_iff_forall_notMem]
  intro x hx
  obtain ⟨F, hf⟩ := finite_control x (mem_interior_iff_mem_nhds.mp hx)
  choose u hu using fun i ↦ exists_ne (b i)
  let y : A → X := fun i ↦ if i ∈ F then x.val i else u i
  have hy : y ∈ Subtype.val '' K := by
    apply (hk.image continuous_subtypeVal).isClosed.mem_of_tendsto (tendsto_cut b y)
    filter_upwards [eventually_ge_atTop F] with G hg
    exact ⟨cut b y G, hf _ fun i hi ↦ (cut_inside y (hg hi)).trans (ite_eq_left hi), rfl⟩
  obtain ⟨z, _, hz⟩ := hy
  have hs : (support b z.val).Countable := z.property
  obtain ⟨i, hi⟩ := outside_countable (F.countable_toSet.union hs)
  have h₁ : i ∉ F := fun h ↦ hi (.inl h)
  have h₂ : z.val i = b i := not_not.mp fun h ↦ hi (.inr h)
  exact hu i (((congrFun hz i).trans (ite_eq_right h₁)).symm.trans h₂)

end TopologyByExample.HomogeneousSigma

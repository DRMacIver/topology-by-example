/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SelectionAndReals
public import TopologyByExample.OpenProblems.Resolved.SpmAndArxivSurveys

/-!
# An o-bounded group with unbounded square under CH

The subgroup constructed for TBE-OP-2447 gives a counterexample to productivity.
It also separates o-boundedness from Scheepers-boundedness, since simultaneous
coverage of two points by finite translates gives a cover of the square.

This file was written by GPT-6.3 Astra (OpenAI's AI model) via Codex working under
the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.OBoundedSquareCH

open Set Cardinal TopologicalSpace SelectionAndReals SpmAndArxivSurveys

private def OBounded (G : Type) [Group G] [TopologicalSpace G] : Prop :=
  ∀ U : ℕ → Set G, (∀ n, IsOpen (U n) ∧ (1 : G) ∈ U n) →
    ∃ F : ℕ → Finset G, ⋃ n, ⋃ g ∈ F n, (fun x => g * x) '' U n = Set.univ

private theorem witness (hCH : continuum.{0} = ℵ₁) :
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
      IsTopologicalGroup G ∧ SeparableSpace G ∧ MetrizableSpace G ∧ OBounded G ∧
        ¬ IsMengerBoundedGroup (G × G) := by
  let : TopologicalSpace ℤ := ⊥
  let : DiscreteTopology ℤ := ⟨rfl⟩
  obtain ⟨G, -, hG, hsq⟩ := Solutions.TbeOp2447.exists_rothberger_subgroup hCH
  refine ⟨Multiplicative G, inferInstance, inferInstance, inferInstance,
    inferInstanceAs (SeparableSpace ↥(G : Set (ℕ → ℤ))),
    inferInstanceAs (MetrizableSpace ↥(G : Set (ℕ → ℤ))), ?_, hsq⟩
  intro U hU
  obtain ⟨f, hf⟩ := hG U hU
  refine ⟨fun n => {f n}, eq_univ_iff_forall.mpr fun x => ?_⟩
  obtain ⟨n, u, hu, he⟩ := hf x
  exact mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨f n, Finset.mem_singleton_self _, u, hu, he.symm⟩⟩

/-- TBE-OP-0774 holds under CH, using two copies of a single group. -/
theorem product_of_ch (hCH : continuum.{0} = ℵ₁) : OBoundedGroupsProductCounterexampleInZFC := by
  obtain ⟨G, _, _, ht, _, hm, ho, hs⟩ := witness hCH
  refine ⟨G, G, inferInstance, inferInstance, inferInstance, inferInstance,
    ht, inferInstance, ht, inferInstance, ho, ho, fun h => hs ?_⟩
  intro U hU
  obtain ⟨F, hF⟩ := h U hU
  refine ⟨F, fun x => ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (eq_univ_iff_forall.mp hF x)
  obtain ⟨a, ha, u, hu, he⟩ := mem_iUnion₂.mp hn
  exact ⟨n, a, ha, u, hu, he.symm⟩

/-- TBE-OP-3030 fails under CH, already on separable metrizable abelian groups. -/
theorem not_scheepers_of_ch (hCH : continuum.{0} = ℵ₁) :
    ¬ OBoundedEqualsScheepersBoundedSeparableMetrizableGroups := by
  classical
  obtain ⟨G, _, _, ht, hsep, hm, ho, hs⟩ := witness hCH
  intro h
  apply hs
  intro U hU
  have small (n : ℕ) : ∃ W : Set G, (IsOpen W ∧ (1 : G) ∈ W) ∧ W ×ˢ W ⊆ U n := by
    obtain ⟨A, B, hA, ha, hB, hb, hsub⟩ :=
      mem_nhds_prod_iff'.mp ((hU n).1.mem_nhds (hU n).2)
    exact ⟨A ∩ B, ⟨hA.inter hB, ha, hb⟩, fun _ hx => hsub ⟨hx.1.1, hx.2.2⟩⟩
  choose W hW hsub using small
  obtain ⟨F, hF⟩ := h G ht hsep hm ho W hW
  refine ⟨fun n => (F n).product (F n), fun x => ?_⟩
  obtain ⟨n, hn⟩ := hF {x.1, x.2}
  obtain ⟨a, ha, u, hu, he⟩ := mem_iUnion₂.mp (hn (show x.1 ∈ ({x.1, x.2} : Finset G) by simp))
  obtain ⟨b, hb, v, hv, hf⟩ := mem_iUnion₂.mp (hn (show x.2 ∈ ({x.1, x.2} : Finset G) by simp))
  exact ⟨n, (a, b), Finset.mem_product.mpr ⟨ha, hb⟩, (u, v), hsub n ⟨hu, hv⟩,
    Prod.ext he.symm hf.symm⟩

end TopologyByExample.OpenProblems.Resolved.OBoundedSquareCH

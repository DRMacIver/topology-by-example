/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniversalParatopological
public import Mathlib.Topology.Algebra.Group.Basic
import TopologyByExample.Theorems.SparseTwin049
import Mathlib.Tactic

/-!
# A universal second countable abelian group

In a universal abelian paratopological group pass to the graph of
inversion in its square. Inversion on this subgroup is the coordinate
swap. Embeddings of topological groups lift continuously to the graph.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.UniversalAbelian

open Cardinal hiding univ
open Solutions.CompactAbelian

private def graph (P : Type) [CommGroup P] : Subgroup (P × P) where
  carrier := {p | p.2 = p.1⁻¹}
  one_mem' := (inv_one (G := P)).symm
  mul_mem' := by
    rintro ⟨x, y⟩ ⟨u, v⟩ (hx : y = x⁻¹) (hu : v = u⁻¹)
    change y * v = (x * u)⁻¹
    rw [hx, hu, mul_inv]
  inv_mem' := by
    rintro ⟨x, y⟩ (hx : y = x⁻¹)
    exact congrArg Inv.inv hx

private theorem topological (P : Type) [CommGroup P] [TopologicalSpace P] [ContinuousMul P] :
    IsTopologicalGroup (graph P) where
  continuous_mul := by
    apply continuous_induced_rng.mpr
    exact (continuous_fst.subtypeVal.mul continuous_snd.subtypeVal)
  continuous_inv := by
    have h : (fun x : graph P ↦ (↑(x⁻¹) : P × P)) = fun x ↦ x.val.swap := by
      funext x
      obtain ⟨⟨p, q⟩, hq⟩ := x
      change q = p⁻¹ at hq
      change (p⁻¹, q⁻¹) = (q, p)
      rw [hq, inv_inv]
    apply continuous_induced_rng.mpr
    change Continuous (fun x : graph P ↦ (↑(x⁻¹) : P × P))
    rw [h]
    exact continuous_swap.comp continuous_subtypeVal

/-- A single second countable group suffices at countable weight. -/
theorem countable_case :
    ∃ (G : Type) (_ : CommGroup G) (_ : TopologicalSpace G),
      IsTopologicalGroup G ∧ T2Space G ∧ topWeight G ≤ ℵ₀ ∧
      ∀ (H : Type) [CommGroup H] [TopologicalSpace H],
        IsTopologicalGroup H → T2Space H → topWeight H ≤ ℵ₀ →
        ∃ e : H →* G, IsEmbedding (e : H → G) := by
  obtain ⟨P, _, _, hm, _, _, _, hu⟩ := UniversalParatopological.op1928
  have : ContinuousMul P := ⟨hm⟩
  have hs : SecondCountableTopology (P × P) := inferInstance
  have : SecondCountableTopology (graph P) :=
    (show IsEmbedding (fun x : graph P ↦ x.val) from IsEmbedding.subtypeVal).secondCountableTopology
  refine ⟨graph P, inferInstance, inferInstance, topological P, inferInstance,
    lt_aleph_one_iff.mp (topWeight_lt_aleph_one_iff.mpr inferInstance), ?_⟩
  intro H _ _ _ _ hh
  obtain ⟨e, he⟩ := hu H continuous_mul inferInstance inferInstance
    (topWeight_lt_aleph_one_iff.mp (lt_aleph_one_iff.mpr hh))
  let f : H →* P × P :=
    { toFun := fun x ↦ (e x, e (x⁻¹))
      map_one' := by simp
      map_mul' := fun x y ↦ by simp [mul_comm] }
  let g : H →* graph P := f.codRestrict _ (fun x ↦ map_inv e x)
  have hg : Continuous g :=
    continuous_induced_rng.mpr (he.continuous.prodMk (he.continuous.comp continuous_inv))
  exact ⟨g, IsEmbedding.of_comp (g := fun x : graph P ↦ x.val.1) hg
    continuous_subtypeVal.fst he⟩

end TopologyByExample.OpenProblems.Resolved.UniversalAbelian

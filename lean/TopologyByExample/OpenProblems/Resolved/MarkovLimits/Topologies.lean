/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.MarkovLimits.Sign
public import TopologyByExample.OpenProblems.Definitions
import Mathlib.Topology.Algebra.Group.Basic
import Mathlib.Topology.Compactness.Compact
import Mathlib.Tactic

/-!
# Two compact group topologies

The sign character changes the limit in the central two-element factor.
Both candidate limits occur in compact Hausdorff group topologies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.MarkovLimits

private theorem precompact (H : Type) [Group H] [TopologicalSpace H]
    [IsTopologicalGroup H] [CompactSpace H] : IsPrecompactGroup H := by
  refine ⟨inferInstance, fun U ho hu ↦ ?_⟩
  let V (g : H) := (fun x ↦ g * x) '' U
  have hV (g : H) : IsOpen (V g) := (Homeomorph.mulLeft g).isOpenMap U ho
  have hc : univ ⊆ ⋃ g, V g := fun g _ ↦ mem_iUnion.mpr ⟨g, 1, hu, mul_one _⟩
  exact (isCompact_univ.elim_finite_subcover V hV hc).imp fun _ hs ↦ univ_subset_iff.mp hs

/-- The point lies in the closure for some Hausdorff precompact group topology. -/
def Realizable (g : G) : Prop :=
  ∃ _ : TopologicalSpace G, IsPrecompactGroup G ∧ T2Space G ∧ g ∈ closure (range point)

private theorem realize {H : Type} [Group H] [TopologicalSpace H] [IsTopologicalGroup H]
    [T2Space H] [CompactSpace H] (e : G ≃* H) (x : G)
    (h : Tendsto (e ∘ point) (p : Filter ℕ) (𝓝 (e x))) : Realizable x := by
  let t := TopologicalSpace.induced e inferInstance
  have hi : IsInducing e := ⟨rfl⟩
  have he : IsEmbedding e := ⟨hi, e.injective⟩
  have : IsTopologicalGroup G := hi.isTopologicalGroup e
  have : CompactSpace G := (e.toEquiv.toHomeomorphOfIsInducing hi).symm.compactSpace
  exact ⟨t, precompact G, he.t2Space, mem_closure_of_tendsto (hi.tendsto_nhds_iff.mpr h)
    (Eventually.of_forall fun i ↦ mem_range_self i)⟩

/-- The product topology and its transport by the shear give the two different limits. -/
theorem realizations : Realizable (centre 1) ∧ Realizable (centre (-1)) := by
  let : TopologicalSpace K := ⊥
  let : DiscreteTopology K := ⟨rfl⟩
  let : TopologicalSpace ℤˣ := ⊥
  let : DiscreteTopology ℤˣ := ⟨rfl⟩
  have ht : Tendsto (fun n ↦ (point n).1) (p : Filter ℕ) (𝓝 (1 : Index → K)) := by
    refine tendsto_pi_nhds.mpr fun s ↦ tendsto_nhds_of_eventually_eq ?_
    have hn : s.valᶜ ∈ (p : Filter ℕ) := Ultrafilter.compl_mem_iff_notMem.mpr s.prop
    filter_upwards [hn] with n hn
    exact ite_eq_right hn
  constructor
  · refine realize (MulEquiv.refl G) _ ?_
    exact ht.prodMk_nhds (tendsto_const_nhds (x := (1 : ℤˣ)))
  · refine realize twist _ ?_
    have hu : Tendsto (fun n ↦ (twist (point n)).2) (p : Filter ℕ)
        (𝓝 (twist (centre (-1))).2) := by
      apply tendsto_nhds_of_eventually_eq
      exact Eventually.of_forall fun i ↦ by
        change 1 * sign (point i) = -1 * sign (centre (-1))
        rw [sign_point, sign_centre, one_mul, mul_one]
    exact ht.prodMk_nhds hu

end TopologyByExample.OpenProblems.Resolved.MarkovLimits

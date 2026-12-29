/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactGroup.Charts
public import TopologyByExample.Theorems.CompactGroup.Kernels
import TopologyByExample.Theorems.CompactCharacterGroups
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Convex.PathConnected
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Topology.Connected.LocallyConnected

/-!
# Faithful representations of compact locally connected groups of finite dimension

Take a unitary kernel K with totally disconnected fibres. On a connected
neighbourhood of the identity, the map to G/K factors through the Lie algebra
of the quotient. The exponential lifts to each finer quotient, as its domain
is simply connected. Uniqueness of lifts forces the intersection of this
neighbourhood with K into every unitary kernel, so K is discrete.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Function Topology
open scoped Matrix.Norms.Frobenius

namespace TopologyByExample.CompactGroup

open MaltsevCompact.Lie

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [CompactSpace G] [T2Space G]

private theorem trivial_near_of_totallyDisconnected_kernel [LocallyConnectedSpace G]
    {K : Subgroup G} [K.Normal] (hK : UnitaryKernel K) [TotallyDisconnectedSpace K] :
    ∀ᶠ g in 𝓝 (1 : G), g ∈ K → g = 1 := by
  obtain ⟨ι, _, _, ⟨R⟩⟩ := hK.quotient_model
  obtain ⟨E, hE0, hE⟩ := R.exponential
  obtain ⟨U, hU, L, -, hL, hL0⟩ := R.logarithm_near
  let q := QuotientGroup.mk' K
  have hq : Continuous q := QuotientGroup.continuous_mk
  have hU' : q ⁻¹' U ∈ 𝓝 1 := hq.continuousAt.preimage_mem_nhds (by
    rw [map_one]
    exact hU)
  obtain ⟨V, hVU, ho, h1, hc⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp inferInstance 1 _ hU'
  have : ConnectedSpace V := isConnected_iff_connectedSpace.mp hc
  let u : V → U := fun x ↦ ⟨q x.val, hVU x.property⟩
  have hu : Continuous u := (hq.comp continuous_subtypeVal).subtype_mk _
  filter_upwards [ho.mem_nhds h1] with g hg hgK
  by_contra hg1
  obtain ⟨n, ρ, hρ, hne⟩ := exists_unitary_detector g hg1
  have hN : UnitaryKernel ρ.ker := ⟨Fin n, inferInstance, inferInstance, ρ, hρ, rfl⟩
  let p := QuotientGroup.map (K ⊓ ρ.ker) K (MonoidHom.id G) inf_le_left
  let r := QuotientGroup.mk' (K ⊓ ρ.ker)
  have hp : IsCoveringMap p := covering_of_totallyDisconnected_kernel hK hN
  have : LocallyPathConnectedSpace R.group.alg :=
    .of_bases (fun _ ↦ Metric.nhds_basis_ball) fun x r hr ↦
      (convex_ball x r).isPathConnected ⟨x, Metric.mem_ball_self hr⟩
  obtain ⟨F, ⟨hF0, hF⟩, -⟩ := hp.existsUnique_continuousMap_lifts E 0 1 (by
    rw [map_one, hE0])
  have he : (fun x : V ↦ r x.val) = F ∘ L ∘ u := by
    refine hp.eq_of_comp_eq (QuotientGroup.continuous_mk.comp continuous_subtypeVal)
      (F.continuous.comp (L.continuous.comp hu)) (funext fun x ↦ ?_) ⟨1, h1⟩ ?_
    · change q x.val = p (F (L (u x)))
      rw [show p (F (L (u x))) = E (L (u x)) from congrFun hF _]
      exact R.inj ((hE (L (u x))).trans (hL (u x))).symm
    · change r 1 = F (L (u ⟨1, h1⟩))
      rw [map_one, hL0 _ (map_one q), hF0]
  have hg' : r g = F (L (u ⟨g, hg⟩)) := congrFun he ⟨g, hg⟩
  rw [hL0 _ ((QuotientGroup.eq_one_iff g).mpr hgK), hF0] at hg'
  exact hne ((QuotientGroup.eq_one_iff g).mp hg' : g ∈ K ⊓ ρ.ker).2

/-- Every compact locally connected Hausdorff group of finite covering dimension
admits a faithful finite-dimensional continuous unitary representation. -/
public theorem faithful_model [LocallyConnectedSpace G] [FiniteDimensionalSpace G] :
    ∃ (ι : Type) (_ : Fintype ι) (_ : DecidableEq ι), Nonempty (Model G ι) := by
  obtain ⟨K, hK, ht⟩ := exists_totallyDisconnected_kernel (G := G)
  have := hK.normal
  obtain ⟨N, hN, hs⟩ := UnitaryKernel.exists_mem_nhds
    (trivial_near_of_totallyDisconnected_kernel hK)
  obtain ⟨ι, _, _, ρ, hc, he⟩ := hK.inf hN
  have hi : Injective ρ := by
    refine (MonoidHom.ker_eq_bot_iff _).mp ?_
    rw [he, Subgroup.eq_bot_iff_forall]
    exact fun x hx ↦ hs hx.2 hx.1
  exact ⟨ι, inferInstance, inferInstance, ⟨Model.ofUnitary ρ hc hi⟩⟩

end TopologyByExample.CompactGroup

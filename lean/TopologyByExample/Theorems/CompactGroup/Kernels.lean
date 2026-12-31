/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HereditaryNss.Detection
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.Covering.Quotient
import TopologyByExample.Theorems.CompactCharacterGroups
import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# Representations with totally disconnected kernel

In finite covering dimension there cannot be an arbitrarily long sequence of arcs
in nested kernels, distinguished successively by finite-dimensional unitary
representations. Thus some unitary kernel is totally disconnected. Refining such
a representation gives a covering of the original quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology Function

namespace TopologyByExample.CompactGroup

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [CompactSpace G] [T2Space G]

private theorem cubes_of_kernels
    (h : ∀ K : Subgroup G, UnitaryKernel K → ¬ TotallyDisconnectedSpace K)
    (n : ℕ) (K : Subgroup G) (hK : UnitaryKernel K) :
    ∃ f : (Fin n → unitInterval) → G, Continuous f ∧ Injective f ∧ ∀ t, f t ∈ K := by
  induction n generalizing K with
  | zero => exact ⟨fun _ ↦ 1, continuous_const, fun _ _ _ ↦ Subsingleton.elim _ _,
      fun _ ↦ K.one_mem⟩
  | succ n ih =>
    obtain ⟨m, ρ, γ, hc, hγ, -, hi⟩ := exists_arc_in_subgroup K hK.isClosed (h K hK)
    have hρ : UnitaryKernel ρ.ker := ⟨Fin m, inferInstance, inferInstance, ρ, hc, rfl⟩
    obtain ⟨f, hf, hj, hm⟩ := ih _ (hK.inf hρ)
    let tail (t : Fin (n + 1) → unitInterval) (i : Fin n) := t i.succ
    have hc₀ : Continuous (fun t : Fin (n + 1) → unitInterval ↦ t 0) := continuous_apply 0
    have hc' : Continuous tail := continuous_pi fun i ↦ continuous_apply i.succ
    refine ⟨fun t ↦ γ (t 0) * f (tail t), (γ.continuous.comp hc₀).mul (hf.comp hc'), ?_,
      fun t ↦ K.mul_mem (hγ _) (hm _).1⟩
    intro s t he
    change γ (s 0) * f (tail s) = γ (t 0) * f (tail t) at he
    have hr (u) : ρ (f u) = 1 := (hm u).2
    have he₀ : s 0 = t 0 := hi (by
      simpa only [comp_apply, map_mul, hr, mul_one] using congrArg ρ he)
    rw [he₀] at he
    have het := hj (mul_left_cancel he)
    exact funext (Fin.cases he₀ fun i ↦ congrFun het i)

/-- A compact Hausdorff group of finite covering dimension has a unitary
representation with totally disconnected kernel. -/
public theorem exists_totallyDisconnected_kernel [hd : FiniteDimensionalSpace G] :
    ∃ K : Subgroup G, UnitaryKernel K ∧ TotallyDisconnectedSpace K := by
  by_contra! h
  obtain ⟨n, hn⟩ := hd.out
  obtain ⟨f, hf, hi, -⟩ := cubes_of_kernels h (n + 1) ⊤ .top
  exact PolishSpaces.not_coveringDimLe_fin_unitInterval n
    (PolishSpaces.coveringDimLe_of_isClosedEmbedding (hf.isClosedEmbedding hi) hn)

/-- Refining a totally disconnected unitary kernel by another representation
gives a covering map between the two quotients. -/
public theorem covering_of_totallyDisconnected_kernel {K : Subgroup G} [K.Normal]
    (hK : UnitaryKernel K) [TotallyDisconnectedSpace K] {N : Subgroup G} [N.Normal]
    (hN : UnitaryKernel N) :
    IsCoveringMap (QuotientGroup.map (K ⊓ N) K (MonoidHom.id G) inf_le_left) := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK.isClosed.isCompact
  have : IsClosed (↑(K ⊓ N) : Set G) := (hK.inf hN).isClosed
  have hk : UnitaryKernel (N.subgroupOf K) := by
    obtain ⟨ι, _, _, ρ, hc, rfl⟩ := hN
    exact ⟨ι, inferInstance, inferInstance, ρ.comp K.subtype, hc.comp continuous_subtypeVal, rfl⟩
  have ho := HereditaryNss.open_of_component hk (by
    rw [totallyDisconnectedSpace_iff_connectedComponent_one.mp inferInstance]
    exact singleton_subset_iff.mpr (N.subgroupOf K).one_mem)
  have : Finite (K ⧸ N.subgroupOf K) := Subgroup.quotient_finite_of_isOpen _ ho
  let q := QuotientGroup.map (K ⊓ N) K (MonoidHom.id G) inf_le_left
  have hq : IsQuotientMap q := (QuotientGroup.isQuotientMap_mk (K ⊓ N)).of_comp_isQuotientMap
    (QuotientGroup.isQuotientMap_mk K)
  apply IsQuotientCoveringMap.isCoveringMap
    (G := q.ker)
  apply hq.isQuotientCoveringMap_of_isDiscrete_ker_monoidHom
  let j := QuotientGroup.lift (N.subgroupOf K) ((QuotientGroup.mk' (K ⊓ N)).comp K.subtype)
    (fun x hx ↦ (QuotientGroup.eq_one_iff _).mpr ⟨x.property, hx⟩)
  refine ((finite_range j).subset ?_).isDiscrete
  intro x hx
  obtain ⟨g, rfl⟩ := QuotientGroup.mk_surjective x
  have hg : g ∈ K := (QuotientGroup.eq_one_iff _).mp hx
  exact ⟨QuotientGroup.mk (⟨g, hg⟩ : K), rfl⟩

end TopologyByExample.CompactGroup

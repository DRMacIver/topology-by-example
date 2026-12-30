/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.CoreBase.LocalCells
import TopologyByExample.Theorems.SpecializationContractions
import Mathlib.Analysis.Convex.Basic

/-!
# Bases of open sets in the time grid

For an open set around a point, shrink its time interval and its vertex
neighbourhood independently. Restrict the grid and tag to the least
neighbourhood containing their central values. The resulting sets
have the homotopy types of the vertex neighbourhoods, except on the
whisker where they are contractible.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology ContinuousMap

namespace TopologyByExample.CoreBase.Space

open LocalHomotopy SpecializationContractions

variable {F : Type} [TopologicalSpace F] {v : F × Grid} {P C Q : Bool}

/-- The time grid lifts any basis condition invariant under homotopy equivalences
and satisfied by one-point spaces. -/
theorem basis_of_vertex {p : Set (Space v P C Q) → Prop} {q : Set F → Prop}
    (h : Basis q) (hs : ∀ z, q {z})
    (he : ∀ (U : Set (Space v P C Q)) (V : Set F), (U ≃ₕ V) → q V → p U) : Basis p := by
  intro x U hU
  obtain ⟨O, ho, hO, hx⟩ := mem_nhds_iff.mp hU
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hO
  let f (a : ℝ × F) := (a.1, (a.2, x.vertex.2), x.tag)
  have hf : Continuous f := continuous_fst.prodMk
    ((continuous_snd.prodMk continuous_const).prodMk continuous_const)
  have hn : f ⁻¹' V ∈ 𝓝 (x.time, x.vertex.1) := (hv.preimage hf).mem_nhds hx
  obtain ⟨A, ha, B, hb, hab⟩ := mem_nhds_prod_iff.mp hn
  obtain ⟨W, hw, hW, hwb, hq⟩ := h _ _ hb
  have h3 : {t : ℝ | 3 < x.time → 3 < t} ∈ 𝓝 x.time := by
    by_cases h : 3 < x.time
    · exact Filter.mem_of_superset (Ioi_mem_nhds h) fun _ ht _ ↦ ht
    · exact Filter.univ_mem' fun _ ht ↦ (h ht).elim
  obtain ⟨a, b, ht, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp (Filter.inter_mem ha h3)
  have hc : IsOpen (cell x (Ioo a b) W) :=
    ((isOpen_Ioo.preimage continuous_time).inter (hW.preimage continuous_vertex.fst)).inter
      (isOpen_nhdsKer.preimage (continuous_vertex.snd.prodMk continuous_tag))
  have hxW : x.vertex.1 ∈ W := mem_of_mem_nhds hw
  refine ⟨_, hc.mem_nhds ⟨⟨ht, hxW⟩, mem_nhdsKer_singleton.mpr specializes_rfl⟩,
    hc, fun y hy ↦ ho ?_,
    he _ _ (cellEquiv ht (convex_Ioo _ _) (fun h _ hh ↦ (hsub hh).2 h)) ?_⟩
  · have hy' : (y.vertex.2, y.tag) ⤳ (x.vertex.2, x.tag) := mem_nhdsKer_singleton.mp hy.2
    have hm : (y.time, y.vertex.1) ∈ A ×ˢ B := ⟨(hsub hy.1.1).1, hwb hy.1.2⟩
    exact ((specializes_refl y.time).prod
      (((specializes_refl y.vertex.1).prod hy'.fst).prod hy'.snd)).mem_open hv (hab hm)
  · by_cases hr : Q = true ∧ 3 < x.time
    · have htrace : vertexTrace x W = {x.vertex.1} := by
        ext z
        exact ⟨fun hz ↦ hz.2 hr.1 hr.2, fun hz ↦
          ⟨(show z = x.vertex.1 from hz).symm ▸ hxW, fun _ _ ↦ hz⟩⟩
      rw [htrace]
      exact hs _
    · have htrace : vertexTrace x W = W :=
        Set.ext fun _ ↦ ⟨fun hz ↦ hz.1, fun hz ↦ ⟨hz, fun h h' ↦ (hr ⟨h, h'⟩).elim⟩⟩
      rwa [htrace]

/-- A basis of contractible open sets in the vertex space gives such a basis
in the time grid. -/
theorem localContractible_of_vertex (h : LocalContractible F) :
    LocalContractible (Space v P C Q) :=
  basis_of_vertex h (fun _ ↦ inferInstance) fun _ _ e ↦ e.contractibleSpace_iff.mpr

/-- A basis of simply connected open sets in the vertex space gives such a basis
in the time grid. -/
theorem localSimple_of_vertex (h : LocalSimple F) :
    LocalSimple (Space v P C Q) :=
  basis_of_vertex h (fun _ ↦ inferInstance) fun _ _ e ↦ e.simplyConnectedSpace_iff.mpr

/-- For an Alexandrov vertex space, take the minimal open neighbourhood as
the vertex part of each cell. The other parameters are unrestricted. -/
theorem localContractible [AlexandrovDiscrete F] :
    LocalContractible (Space v P C Q) := by
  refine localContractible_of_vertex fun x U hu ↦ ?_
  have hx : x ∈ nhdsKer ({x} : Set F) := mem_nhdsKer_singleton.mpr specializes_rfl
  refine ⟨_, isOpen_nhdsKer.mem_nhds hx, isOpen_nhdsKer,
    nhdsKer_singleton_subset_iff_mem_nhds.mpr hu, ?_⟩
  exact contractible_of_extremum ⟨x, hx⟩
    (.inl fun y ↦ (subtype_specializes_iff _ _).mpr (mem_nhdsKer_singleton.mp y.property))

end TopologyByExample.CoreBase.Space

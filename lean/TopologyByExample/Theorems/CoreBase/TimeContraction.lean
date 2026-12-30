/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreBase.TimeExtension
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Contractions of extra time coordinates

If the contraction of the extra coordinate preserves every fibre, it
restricts to the preimage of any subset of the old grid. In particular the
old grid and the enlarged grid have the same homotopy type, and a
contractible neighbourhood at each point of the old grid pulls back to
one at each point of the enlarged grid.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology ContinuousMap
open scoped unitInterval

namespace TopologyByExample.CoreBase.TimeExtension

open LocalHomotopy

variable {Z F : Type} [TopologicalSpace Z] [TopologicalSpace F]
  {E : TimeExtension Z} {v : F × Grid} {P C Q : Bool}

/-- Each full preimage in the enlarged grid is homotopy equivalent to the
original subset, via projection and the constant section at the root. -/
theorem Contracts.preimage_equiv (h : E.Contracts) (W : Set (CoreBase.Space v P C Q)) :
    Nonempty (↥((fun x : E.Space v P C Q ↦ x.val.1) ⁻¹' W) ≃ₕ W) := by
  obtain ⟨H, hH⟩ := h
  let U := (fun x : E.Space v P C Q ↦ x.val.1) ⁻¹' W
  let r : C(U, W) := ⟨fun x ↦ ⟨x.val.val.1, x.property⟩,
    (E.continuous_proj.comp continuous_subtypeVal).subtype_mk _⟩
  let i : C(W, U) := ⟨fun x ↦ ⟨E.incl x.val, x.property⟩,
    (E.continuous_incl.comp continuous_subtypeVal).subtype_mk _⟩
  refine ⟨⟨r, i, Homotopic.symm ⟨?_⟩, Homotopic.refl _⟩⟩
  exact {
    toFun p := ⟨⟨(p.2.val.val.1, H (p.1, p.2.val.val.2)),
      hH _ _ p.2.val.property p.1⟩, p.2.property⟩
    continuous_toFun := by
      have hv : Continuous (fun p : I × U ↦ p.2.val.val) :=
        continuous_subtypeVal.comp (continuous_subtypeVal.comp continuous_snd)
      exact ((hv.fst.prodMk
        (H.continuous.comp (continuous_fst.prodMk hv.snd))).subtype_mk _).subtype_mk _
    map_zero_left x := Subtype.ext (Subtype.ext (Prod.ext rfl (H.map_zero_left x.val.val.2)))
    map_one_left x := Subtype.ext (Subtype.ext (Prod.ext rfl (H.map_one_left x.val.val.2))) }

/-- Adding the extra coordinate preserves the homotopy type of the grid. -/
theorem Contracts.equivalence (h : E.Contracts) :
    Nonempty (E.Space v P C Q ≃ₕ CoreBase.Space v P C Q) := by
  obtain ⟨e⟩ := h.preimage_equiv (univ : Set (CoreBase.Space v P C Q))
  exact ⟨(Homeomorph.Set.univ _).symm.toHomotopyEquiv.trans
    (e.trans (Homeomorph.Set.univ _).toHomotopyEquiv)⟩

/-- A contractible neighbourhood at each point of the old grid lifts along the projection. -/
theorem Contracts.weakLocalContractible (h : E.Contracts)
    (hc : WeakLocalContractible (CoreBase.Space v P C Q)) :
    WeakLocalContractible (E.Space v P C Q) := by
  intro x
  obtain ⟨W, hw, hW⟩ := hc x.val.1
  obtain ⟨e⟩ := h.preimage_equiv W
  exact ⟨_, E.continuous_proj.continuousAt.preimage_mem_nhds hw, e.contractibleSpace_iff.mpr hW⟩

/-- A simply connected neighbourhood at each point of the old grid lifts as well. -/
theorem Contracts.weakLocalSimple (h : E.Contracts)
    (hc : WeakLocalSimple (CoreBase.Space v P C Q)) :
    WeakLocalSimple (E.Space v P C Q) := by
  intro x
  obtain ⟨W, hw, hW⟩ := hc x.val.1
  obtain ⟨e⟩ := h.preimage_equiv W
  exact ⟨_, E.continuous_proj.continuousAt.preimage_mem_nhds hw, e.simplyConnectedSpace_iff.mpr hW⟩

end TopologyByExample.CoreBase.TimeExtension

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Compactum
import Mathlib.Topology.Order.ProjIcc
import Mathlib.Topology.TietzeExtension

/-!
# A cell-like compactum contracts in the cube under any map

An extension to the cube carries a contraction of the original
embedding to the prescribed open set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CellLike

open scoped unitInterval

theorem Compactum.contracts {X : Type*} [TopologicalSpace X] (hx : Compactum X)
    {e : X → Cube} (hc : Continuous e) {U : Set Cube} (hu : IsOpen U) (hs : range e ⊆ U) :
    ContractsWithin e U := by
  obtain ⟨g, hg, hk, -, h⟩ := hx
  have : TietzeExtension.{0} I :=
    TietzeExtension.of_retract ⟨Subtype.val, continuous_subtypeVal⟩
      ⟨projIcc 0 1 zero_le_one, by fun_prop⟩
      (by ext1 x; exact projIcc_of_mem zero_le_one x.property)
  obtain ⟨F, hF⟩ := ContinuousMap.exists_extension'
    (show IsClosedEmbedding g from ⟨hg, hk.isClosed⟩) ⟨e, hc⟩
  have he (x : X) : F (g x) = e x := congrFun hF x
  have hk' : range g ⊆ F ⁻¹' U := by
    rintro _ ⟨x, rfl⟩
    exact hs ⟨x, (he x).symm⟩
  have hh := (h _ (hu.preimage F.continuous) hk').pre hg.toHomeomorph.continuous
  have ha : ContractsWithin g (F ⁻¹' U) := hh
  exact (show (F ∘ g : X → Cube) = e from hF) ▸
    ha.post F.continuous (T := U) (fun _ h ↦ h)

end TopologyByExample.CellLike

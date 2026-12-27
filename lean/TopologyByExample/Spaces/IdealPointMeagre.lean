/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointModel

/-!
# Category of the function space in the presence of a convergent sequence

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.IdealPoint

namespace System

variable {D Y : Type} [TopologicalSpace Y] [AddGroup Y] [IsTopologicalAddGroup Y]
    (I : System D)

/-- A sequence of distinct isolated points converging to the ideal point
forces the pointwise function space to be meagre. -/
theorem function_meagre [T2Space Y] [FirstCountableTopology Y] [Nontrivial Y]
    {e : ℕ → D} (hi : Injective e) (he : Tendsto (I.point ∘ e) atTop (𝓝 I.star)) :
    IsMeagre (univ : Set (I.Functions Y)) := by
  obtain ⟨v, hv⟩ := exists_ne (0 : Y)
  obtain ⟨V, W, ho, hw, hy, hz, hd⟩ := t2_separation hv
  let M := I.functionModel Y
  let U (n : ℕ) := ⋃ m ≥ n, {x : I.Functions Y | M.f x (I.point (e m)) ∈ V}
  have hu (n) : IsOpen (U n) :=
    isOpen_iUnion fun m ↦ isOpen_iUnion fun _ ↦ ho.preimage (M.eval _)
  have hs (n) : Dense (U n) := by
    refine dense_iff_inter_open.mpr fun T ht hn ↦ ?_
    obtain ⟨F, hf⟩ := M.free ht hn
    have hf' := F.finite_toSet.preimage (I.injective.comp hi).injOn
    obtain ⟨m, hm⟩ := (hf'.union (finite_Iio n)).exists_notMem
    obtain ⟨hn', hl⟩ := not_or.mp hm
    obtain ⟨x, hx, eq⟩ := hf (I.point (e m)) hn' v
    exact ⟨x, hx, mem_iUnion₂.mpr ⟨m, le_of_not_gt hl,
      show M.f x (I.point (e m)) ∈ V from eq.symm ▸ hy⟩⟩
  have hm (n) := (isClosed_compl_and_isNowhereDense_compl.mpr ⟨hu n, hs n⟩).2.isMeagre
  refine (isMeagre_iUnion hm).mono fun x _ ↦ ?_
  have ht : Tendsto (fun m ↦ M.f x (I.point (e m))) atTop (𝓝 (0 : Y)) := by
    have h := (x.property.continuousAt.tendsto.comp he).sub
      (tendsto_const_nhds (x := x.val I.star))
    rw [sub_self] at h
    exact h
  obtain ⟨n, hn⟩ := eventually_atTop.1 (ht (hw.mem_nhds hz))
  refine mem_iUnion.mpr ⟨n, fun h ↦ ?_⟩
  obtain ⟨m, hl, hV⟩ := mem_iUnion₂.mp h
  exact disjoint_left.mp hd hV (hn m hl)

end System

end TopologyByExample.IdealPoint

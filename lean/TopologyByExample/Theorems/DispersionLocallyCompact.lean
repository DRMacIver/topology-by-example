/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DispersionIsolated
public import TopologyByExample.Theorems.FiniteClopenTests

/-!
# Separability from a countable dispersion set

Let `D` be a countable set with totally disconnected complement. In a connected locally compact
Hausdorff space `D` is dense, up to one point, since a nonempty open set that misses it would
contain a nonempty compact open set. In a locally connected pseudocompact `R₀` space only finitely
many isolated points have to be added to `D` to obtain a dense set.

## Main statements

* `TopologyByExample.separableSpace_of_locallyCompactSpace_of_hasCountableDispersionSet`
* `TopologyByExample.separableSpace_of_pseudocompactSpace_of_hasCountableDispersionSet`

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [HasCountableDispersionSet X]

/-- A connected locally compact Hausdorff space with a countable dispersion set is separable. -/
theorem separableSpace_of_locallyCompactSpace_of_hasCountableDispersionSet [LocallyCompactSpace X]
    [T2Space X] [PreconnectedSpace X] : SeparableSpace X := by
  obtain ⟨D, hc, hd⟩ := ‹HasCountableDispersionSet X›
  obtain h | ⟨⟨a⟩⟩ := isEmpty_or_nonempty X
  · infer_instance
  refine ⟨⟨insert a D, hc.insert a, dense_iff_inter_open.2 fun U hU ⟨x, hx⟩ ↦ ?_⟩⟩
  by_contra he
  obtain ⟨K, hK, hKU, hKc⟩ := local_compact_nhds (hU.mem_nhds hx)
  have : CompactSpace K := isCompact_iff_compactSpace.1 hKc
  have : TotallyDisconnectedSpace K := totallyDisconnectedSpace_subtype_iff.2
    fun t ht ↦ hd t fun y hy hyD ↦ he ⟨y, hKU (ht hy), .inr hyD⟩
  -- A clopen subset of `K` inside the interior of `K` is clopen in `X`.
  obtain ⟨V, hV, hxV, hVK⟩ := exists_isClopen_mem_of_isOpen
    (isOpen_interior (s := K) |>.preimage continuous_subtypeVal)
    (x := ⟨x, mem_of_mem_nhds hK⟩) (mem_interior_iff_mem_nhds.2 hK)
  have hVo : IsOpen ((↑) '' V : Set X) := by
    obtain ⟨W, hW, hWV⟩ := isOpen_induced_iff.1 hV.isOpen
    have : ((↑) '' V : Set X) = W ∩ interior K := by
      ext y
      refine ⟨?_, fun hy ↦ ⟨⟨y, interior_subset hy.2⟩, hWV ▸ hy.1, rfl⟩⟩
      rintro ⟨z, hz, rfl⟩
      exact ⟨(hWV ▸ hz : z ∈ Subtype.val ⁻¹' W), hVK hz⟩
    exact this ▸ hW.inter isOpen_interior
  have hVc : IsClosed ((↑) '' V : Set X) :=
    (hV.isClosed.isCompact.image continuous_subtypeVal).isClosed
  obtain ⟨y, -, hy⟩ : a ∈ ((↑) '' V : Set X) :=
    IsClopen.eq_univ ⟨hVc, hVo⟩ ⟨x, _, hxV, rfl⟩ ▸ mem_univ a
  exact he ⟨a, hy ▸ hKU y.property, .inl rfl⟩

/-- A locally connected pseudocompact `R₀` space with a countable dispersion set is separable. -/
theorem separableSpace_of_pseudocompactSpace_of_hasCountableDispersionSet [R0Space X]
    [LocallyConnectedSpace X] [PseudocompactSpace X] : SeparableSpace X := by
  have := IndependentProjection.finiteClopens_of_pseudocompact_openComponents X
    (LocalHomotopy.components_of_local (X := X))
  -- An isolated point is closed, so there are only finitely many isolated points.
  have hcl {x : X} (hx : IsOpen ({x} : Set X)) : IsClopen ({x} : Set X) :=
    ⟨closure_subset_iff_isClosed.1 fun y hy ↦
      (specializes_iff_mem_closure.2 hy).symm.mem_open hx rfl, hx⟩
  let f : DispersionIsolated.isolated X → Clopens X := fun x ↦ ⟨{(x : X)}, hcl x.property⟩
  have hf : Function.Injective f := fun x y hxy ↦
    Subtype.ext (singleton_injective (congrArg (fun s : Clopens X ↦ (s : Set X)) hxy))
  exact DispersionIsolated.separable (Finite.of_injective f hf).to_countable

end TopologyByExample

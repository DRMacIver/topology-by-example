/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UniformSpace.Ascoli

/-!
# Compact families of maps between compact spaces

For a family of continuous maps between compact Hausdorff spaces, equicontinuity
is equivalent to compactness of the closure in the compact-open topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Function Set

namespace TopologyByExample.TorusRigidity

variable {X Y ι : Type*} [TopologicalSpace X] [CompactSpace X]
    [UniformSpace Y] [CompactSpace Y] [T2Space Y]

/-- Arzelà–Ascoli for a family between compact Hausdorff spaces. -/
theorem compact_closure_iff_equicontinuous (F : ι → C(X, Y)) :
    IsCompact (closure (range F)) ↔ Equicontinuous fun i x ↦ F i x := by
  constructor
  · intro hc
    let K := closure (range F)
    have : CompactSpace K := isCompact_iff_compactSpace.mp hc
    let r : C(X × K, Y) := ⟨fun p ↦ p.2.val p.1,
      continuous_eval.comp ((continuous_subtypeVal.comp continuous_snd).prodMk continuous_fst)⟩
    have he : Equicontinuous (fun g : K ↦ (g.val : X → Y)) :=
      equicontinuous_iff_continuous.mpr
        ((ContinuousMap.continuous_iff_continuous_uniformFun _).mp r.curry.continuous)
    exact he.comp fun i ↦ ⟨F i, subset_closure (mem_range_self i)⟩
  · intro he
    let R := closure (range (fun i x ↦ F i x))
    have hR : R.Equicontinuous := (equicontinuous_iff_range.mp he).closure
    let S := {g : C(X, Y) | (g : X → Y) ∈ R}
    have himage : ContinuousMap.toFun '' S = R := by
      ext g
      constructor
      · rintro ⟨f, hf, rfl⟩
        exact hf
      · intro hg
        exact ⟨⟨g, hR.continuous_of_mem hg⟩, hg, rfl⟩
    have hS : IsCompact S := ArzelaAscoli.isCompact_of_equicontinuous S
      (himage.symm ▸ isClosed_closure.isCompact) (hR.comp fun g : S ↦ ⟨g.val, g.property⟩)
    apply hS.of_isClosed_subset isClosed_closure
    apply closure_minimal _ hS.isClosed
    rintro _ ⟨i, rfl⟩
    exact subset_closure (mem_range_self i)

end TopologyByExample.TorusRigidity

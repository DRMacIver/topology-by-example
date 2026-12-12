/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Pointwise criterion for `CompactOpenHomeoGroup` on anticompact spaces

If every compact subset of `X` is finite and every point stabilizer `{h : X ≃ₜ X | h x = h₀ x}` is
open in `compactOpenHomeoTopology X`, then `Homeo(X)` is a topological group in the compact-open
topology: every basic compact-open neighbourhood around a composite or inverse contains a finite
intersection of point stabilizers. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.Sweep30APointwise

open TopologyByExample Set Filter Topology

universe u

/-- If every compact subset of `X` is finite and every point-evaluation fibre
`{h : X ≃ₜ X | h x = h₀ x}` is open in `compactOpenHomeoTopology X`, then `Homeo(X)` is a
topological group in the compact-open topology. -/
theorem compactOpenHomeoGroup_of_anticompact_pointwise {X : Type u} [TopologicalSpace X]
    (hfin : ∀ K : Set X, IsCompact K → K.Finite)
    (hstab : ∀ (h₀ : X ≃ₜ X) (x : X),
      @IsOpen (X ≃ₜ X) (compactOpenHomeoTopology X) {h : X ≃ₜ X | h x = h₀ x}) :
    CompactOpenHomeoGroup X := by
  let _ : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  refine ⟨?_, ?_⟩
  · rw [continuous_induced_rng]
    change Continuous (fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦ (p.1.trans p.2).toContinuousMap)
    rw [ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
    rintro _ ⟨K, hKc, U, _, rfl⟩
    rw [isOpen_iff_mem_nhds]
    rintro ⟨f₀, g₀⟩ hfg₀
    have hKf : K.Finite := hfin K hKc
    let W₁ : Set (X ≃ₜ X) := ⋂ x ∈ K, {f : X ≃ₜ X | f x = f₀ x}
    let W₂ : Set (X ≃ₜ X) := ⋂ x ∈ K, {g : X ≃ₜ X | g (f₀ x) = g₀ (f₀ x)}
    have hW₁o : IsOpen W₁ := hKf.isOpen_biInter fun x _ ↦ hstab f₀ x
    have hW₂o : IsOpen W₂ := hKf.isOpen_biInter fun x _ ↦ hstab g₀ (f₀ x)
    refine Filter.mem_of_superset ((hW₁o.prod hW₂o).mem_nhds ⟨?_, ?_⟩) ?_
    · exact mem_iInter₂.2 fun _ _ ↦ rfl
    · exact mem_iInter₂.2 fun _ _ ↦ rfl
    · rintro ⟨f, g⟩ ⟨hf, hg⟩ x hxK
      have hfx : f x = f₀ x := mem_iInter₂.1 hf x hxK
      have hgx : g (f₀ x) = g₀ (f₀ x) := mem_iInter₂.1 hg x hxK
      change g (f x) ∈ U
      rw [hfx, hgx]
      exact hfg₀ hxK
  · rw [continuous_induced_rng]
    change Continuous (fun h : X ≃ₜ X ↦ h.symm.toContinuousMap)
    rw [ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
    rintro _ ⟨K, hKc, U, _, rfl⟩
    rw [isOpen_iff_mem_nhds]
    intro h₀ hh₀
    have hKf : K.Finite := hfin K hKc
    let W : Set (X ≃ₜ X) := ⋂ x ∈ K, {h : X ≃ₜ X | h (h₀.symm x) = h₀ (h₀.symm x)}
    have hWo : IsOpen W := hKf.isOpen_biInter fun x _ ↦ hstab h₀ (h₀.symm x)
    refine Filter.mem_of_superset (hWo.mem_nhds (mem_iInter₂.2 fun _ _ ↦ rfl)) ?_
    intro h hh x hxK
    have hhx : h (h₀.symm x) = x := by
      have := mem_iInter₂.1 hh x hxK
      simpa using this
    change h.symm x ∈ U
    have hsym : h.symm x = h₀.symm x := h.symm_apply_eq.2 hhx.symm
    rw [hsym]
    exact hh₀ hxK

end TopologyByExample.OpenProblems.Solutions.Sweep30APointwise

/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Topology.Maps.Proper.Basic

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.Glasner`

Consolidated from 1 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: Glasner/Graph.lean
section _Consolidated_001

/-!
# Descending characters along closed subgroups of a product

A character on the compact factor descends through a closed subgroup whose first projection is
dense whenever the character is trivial on the kernel of that projection.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set

namespace TopologyByExample.Glasner

/-- A character that is trivial on the vertical kernel descends continuously along the first
projection of a closed subgroup of a product with a compact group. -/
theorem graph_lift {G K : Type} [Group G] [TopologicalSpace G]
    [Group K] [TopologicalSpace K] [CompactSpace K]
    (L : Subgroup (G × K)) (hl : IsClosed (L : Set (G × K)))
    (hd : Dense (Prod.fst '' (L : Set (G × K)))) (χ : K →* Circle) (hc : Continuous χ)
    (hk : ∀ k : K, (1, k) ∈ L → χ k = 1) :
    ∃ ψ : G →* Circle, Continuous ψ ∧ ∀ x ∈ L, ψ x.1 = χ x.2 := by
  have hclosed : IsClosedMap (Prod.fst : G × K → G) := isClosedMap_fst_of_compactSpace
  have hproj : Prod.fst '' (L : Set (G × K)) = univ :=
    (hclosed _ hl).closure_eq.symm.trans hd.closure_eq
  have hs (g : G) : ∃ k : K, (g, k) ∈ L := by
    have hg : g ∈ Prod.fst '' (L : Set (G × K)) := hproj ▸ mem_univ g
    obtain ⟨⟨_, k⟩, hL, rfl⟩ := hg
    exact ⟨k, hL⟩
  choose κ hκ using hs
  have hfiber {g : G} {k k' : K} (hx : (g, k) ∈ L) (hy : (g, k') ∈ L) : χ k = χ k' := by
    have hL : (1, k⁻¹ * k') ∈ L := by
      simpa only [Prod.inv_mk, Prod.mk_mul_mk, inv_mul_cancel] using
        L.mul_mem (L.inv_mem hx) hy
    have hχ := hk _ hL
    rwa [map_mul, map_inv, inv_mul_eq_one] at hχ
  let ψ : G →* Circle :=
    { toFun := fun g => χ (κ g)
      map_one' := hk _ (hκ 1)
      map_mul' := fun g h => by
        rw [← map_mul]
        exact hfiber (hκ (g * h)) (L.mul_mem (hκ g) (hκ h)) }
  have hψ (x : G × K) (hx : x ∈ L) : ψ x.1 = χ x.2 :=
    hfiber (hκ x.1) hx
  refine ⟨ψ, continuous_iff_isClosed.2 ?_, hψ⟩
  intro s hs
  have heq : ψ ⁻¹' s = Prod.fst '' ((L : Set (G × K)) ∩ Prod.snd ⁻¹' (χ ⁻¹' s)) := by
    ext g
    constructor
    · intro hg
      refine ⟨(g, κ g), ⟨hκ g, ?_⟩, rfl⟩
      exact hg
    · rintro ⟨x, ⟨hx, hx'⟩, rfl⟩
      change ψ x.1 ∈ s
      rw [hψ x hx]
      exact hx'
  rw [heq]
  exact hclosed _ (hl.inter ((hs.preimage hc).preimage continuous_snd))

end TopologyByExample.Glasner

end
end _Consolidated_001

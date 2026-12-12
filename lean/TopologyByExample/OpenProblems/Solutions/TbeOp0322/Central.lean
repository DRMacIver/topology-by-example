/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0322.Escape
public import TopologyByExample.OpenProblems.Solutions.TbeOp0322.Periodic
public import TopologyByExample.OpenProblems.Solutions.TbeOp0322.Kernel
import TopologyByExample.OpenProblems.Solutions.TbeOp0322.Weighted
import TopologyByExample.OpenProblems.Solutions.TbeOp0322.Trapping
import TopologyByExample.OpenProblems.Solutions.TbeOp0322.Length
import TopologyByExample.OpenProblems.Solutions.TbeOp0322.TestFunctions
import TopologyByExample.OpenProblems.Solutions.TbeOp0322.Tangent
import TopologyByExample.OpenProblems.Solutions.TbeOp0322.Flat

/-!
# Centrality of the representation kernel

An element of a connected locally compact group invisible to continuous representations
in complex Banach algebras must be central. We use compact normal subgroups with NSS
quotients, then on each quotient test the first-order effect of conjugation. This is
the particular substitute needed here for the Lie-quotient and adjoint-representation
arguments of Stroppel, *Kernels of linear representations of Lie groups, locally compact
groups, and pro-Lie groups*, Corollary 3.5.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

variable {G H : Type} [Group G] [TopologicalSpace G] [Group H] [TopologicalSpace H]

/-- Invisibility is preserved by continuous homomorphisms. -/
theorem Invisible.map {z : G} (hz : Invisible z) (f : G →* H) (hf : Continuous f) :
    Invisible (f z) := fun D _ _ _ ρ hc => hz D (ρ.comp f) (hc.comp hf)

variable [IsTopologicalGroup G] [T2Space G] [LocallyCompactSpace G]

/-- In any connected locally compact Hausdorff group, each noncentral element can be detected
by some continuous homomorphism into a complex Banach algebra. -/
theorem central_of_invisible [ConnectedSpace G] (z : G) (hz : Invisible z) (x : G) :
    z * x = x * z := by
  by_contra h
  let U := ({(z * x)⁻¹ * (x * z)} : Set G)ᶜ
  have hU : U ∈ 𝓝 (1 : G) := isClosed_singleton.isOpen_compl.mem_nhds
    (fun he => h (inv_mul_eq_one.mp (mem_singleton_iff.mp he).symm))
  obtain ⟨N, hn, hc, hs, ht⟩ := exists_nss_kernel weighted U hU
  have : IsClosed (N : Set G) := hc.isClosed
  let q := QuotientGroup.mk' N
  have : ConnectedSpace (G ⧸ N) :=
    (QuotientGroup.mk'_surjective N).connectedSpace QuotientGroup.continuous_mk
  have hi : Invisible (q z) := hz.map q QuotientGroup.continuous_mk
  obtain ⟨L⟩ := exists_length weighted ht
  have htest := hasTests L
  have hb := commBound_of_tests L htest
  have hf := flat_of_invisible L hb htest _ hi
  have he := central_of_flat L hb _ hf (q x)
  rw [← map_mul, ← map_mul] at he
  exact hs (QuotientGroup.eq.mp he) rfl

/-- Positive Weyl relations in a locally compact minimal group force the fourth power
of the Weyl element to have relatively compact powers. -/
theorem compact_weyl_fourth (hG : IsMinimalGroup G) {x y : ℝ → G}
    (hcx : Continuous x) (hcy : Continuous y)
    (ha : ∀ s t, x (s + t) = x s * x t) (hb : ∀ s t, y (s + t) = y s * y t)
    (hmul : ∀ t : ℝ, 0 < t → weyl x y t * (weyl x y 1)⁻¹ * weyl x y t = weyl x y (t ^ 2)) :
    IsCompact (closure (Subgroup.zpowers (weyl x y 1 ^ 4) : Set G)) := by
  let K := Subgroup.connectedComponentOfOne G
  have : ConnectedSpace K := isConnected_iff_connectedSpace.mp isConnected_connectedComponent
  have : LocallyCompactSpace K := isClosed_connectedComponent.locallyCompactSpace
  have hK (f : ℝ → G) (hc : Continuous f) (h0 : f 0 = 1) (t : ℝ) : f t ∈ K :=
    (isConnected_range hc).isPreconnected.subset_connectedComponent
      (show (1 : G) ∈ range f from ⟨0, h0⟩) (mem_range_self t)
  let X := fun t => (⟨x t, hK x hcx (root_zero ha) t⟩ : K)
  let Y := fun t => (⟨y t, hK y hcy (root_zero hb) t⟩ : K)
  have hX : Continuous X := continuous_induced_rng.mpr hcx
  have hY : Continuous Y := continuous_induced_rng.mpr hcy
  have hi : Invisible (weyl X Y 1 ^ 4) := by
    intro D _ _ _ ρ hc
    exact kills_weyl_fourth hX hY (fun s t => Subtype.ext (ha s t))
      (fun s t => Subtype.ext (hb s t)) (fun t ht => Subtype.ext (hmul t ht)) ρ hc
  have he : (↑(weyl X Y 1 ^ 4) : G) = weyl x y 1 ^ 4 := by
    simp only [weyl, Subgroup.coe_pow, Subgroup.coe_mul, X, Y]
  rw [← he]
  refine compact_zpowers_of_central hG _ (weyl X Y 1 ^ 4).property ?_
  exact fun m hm => congrArg Subtype.val (central_of_invisible _ hi (⟨m, hm⟩ : K))

end TopologyByExample.OpenProblems.Solutions.TbeOp0322

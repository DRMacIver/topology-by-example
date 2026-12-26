/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ManifoldPunctured
public import TopologyByExample.Theorems.CwManifoldOrientation
import all TopologyByExample.Theorems.CwManifoldCycles
import all TopologyByExample.Theorems.CwManifoldConvex
import all TopologyByExample.Theorems.CwManifoldKernel
import Mathlib.LinearAlgebra.FiniteDimensional.Basic

/-!
# The dimension bound and top line of a manifold

The Mayer–Vietoris boundary for a puncture takes values in the homology
of a sphere. Above the dimension every such boundary vanishes, and in
the dimension a single boundary suffices to detect classes on a connected
manifold. In particular, the top class over the field of two elements
generates the whole top homology of a connected closed manifold.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.LocalModels.Fundamental

noncomputable section

universe u

variable {X : Type u} [TopologicalSpace X] [T2Space X] {n : ℕ}

private theorem sphere_map (F : Type) [Field F] {x : X} (h : At x (Fin (n + 1) → ℝ))
    (j : ℕ) :
    ∃ l : SingularHomology F X (j + 1) →ₗ[F] SingularHomology F (EuclSphere n) j,
      ∀ z, l z = 0 ↔
        ∃ w, singularHomologyMap F (mvInclUToX ({x}ᶜ : Set X)) (j + 1) w = z := by
  obtain ⟨g, hg, rfl⟩ := chart_through h
  have : ContractibleSpace (range g) := hg.isEmbedding.toHomeomorph.symm.contractibleSpace
  have : Subsingleton (H F (range g) (j + 1)) :=
    contractible_singularHomology_subsingleton F (by omega)
  let K := ({0} : Set (E.{u} n))
  have he : g '' K = {g 0} := image_singleton
  have c : range g ∪ (g '' K)ᶜ = univ := by
    have := image_subset_range g K
    grind
  have hv : IsOpen (g '' K)ᶜ := by rw [he]; exact isClosed_singleton.isOpen_compl
  let δ := mayerVietorisBoundary F hg.isOpen_range hv c j
  let e := (Homeomorph.singularHomologyEquiv F (inside hg K) j).symm.trans
    (radialEquiv F isCompact_singleton (convex_singleton _) (mem_singleton _) j)
  refine ⟨e.toLinearMap.comp δ, fun z ↦ ?_⟩
  change e (δ z) = 0 ↔ _
  rw [map_eq_zero_iff _ e.injective]
  exact (mayerVietorisBoundary_eq_zero_iff F hg.isOpen_range hv c j z).trans
    (by rw [he])

/-- The homology of a Hausdorff manifold vanishes above its dimension. -/
public theorem above_dimension (F : Type) [Field F] (hn : 1 ≤ n)
    (h : ∀ x : X, At x (Fin (n + 1) → ℝ)) {j : ℕ} (hj : n + 1 < j) :
    Subsingleton (SingularHomology F X j) := by
  obtain _ | j := j
  · omega
  refine subsingleton_of_forall_eq 0 fun z ↦ top_detected F hn (by omega) h z fun x ↦ ?_
  obtain ⟨l, hl⟩ := sphere_map F (h x) j
  exact (hl z).mp ((singularHomology_euclSphere_subsingleton F n hn j
    (by omega) (by omega)).elim _ _)

variable [ConnectedSpace X]

/-- The local boundary at any point embeds the top homology into a line. -/
public theorem top_injection (F : Type) [Field F] (hn : 1 ≤ n)
    (h : ∀ x : X, At x (Fin (n + 1) → ℝ)) :
    ∃ l : SingularHomology F X (n + 1) →ₗ[F] F, Function.Injective l := by
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  obtain ⟨l, hl⟩ := sphere_map F (h x) n
  have hi : Function.Injective l := by
    rw [injective_iff_map_eq_zero]
    exact fun z hz ↦ top_detected_at F hn h x z ((hl z).mp hz)
  let e := singularHomologyEuclSphereTopEquiv F n hn
  exact ⟨e.toLinearMap.comp l, e.injective.comp hi⟩

/-- The top Betti number of a connected Hausdorff manifold is at most one. -/
public theorem top_le_one (F : Type) [Field F] (hn : 1 ≤ n)
    (h : ∀ x : X, At x (Fin (n + 1) → ℝ)) :
    Module.finrank F (SingularHomology F X (n + 1)) ≤ 1 := by
  obtain ⟨l, hl⟩ := top_injection F hn h
  exact (LinearMap.finrank_le_finrank_of_injective hl).trans_eq (Module.finrank_self F)

/-- Any nonzero top group over a field on a connected manifold is a line. -/
public theorem top_line (F : Type) [Field F] (hn : 1 ≤ n)
    (h : ∀ x : X, At x (Fin (n + 1) → ℝ)) [Nontrivial (SingularHomology F X (n + 1))] :
    Nonempty (SingularHomology F X (n + 1) ≃ₗ[F] F) := by
  obtain ⟨l, hl⟩ := top_injection F hn h
  have hne : l ≠ 0 := by
    obtain ⟨x, hx⟩ := exists_ne (0 : SingularHomology F X (n + 1))
    exact fun e ↦ hx (hl (by rw [e]; rfl))
  exact ⟨LinearEquiv.ofBijective l
    ⟨hl, surjective_of_ne_zero_of_finrank_eq_one (Module.finrank_self F) hne⟩⟩

/-- The top homology of a connected closed manifold over the field of two
elements is a line. -/
public theorem modTwo_line [CompactSpace X] (hn : 1 ≤ n)
    (h : ∀ x : X, At x (Fin (n + 1) → ℝ)) :
    Nonempty (SingularHomology (ZMod 2) X (n + 1) ≃ₗ[ZMod 2] ZMod 2) := by
  have := modTwo_top hn h
  exact top_line _ hn h

omit [ConnectedSpace X] in
/-- Vanishing first integral homology suffices for the top homology of
a path-connected closed manifold to be a line over any field. -/
public theorem line_of_trivialFirstHomology (F : Type) [Field F]
    [CompactSpace X] [PathConnectedSpace X] [TrivialFirstHomologySpace X] (hn : 1 ≤ n)
    (h : ∀ x : X, At x (Fin (n + 1) → ℝ)) :
    Nonempty (SingularHomology F X (n + 1) ≃ₗ[F] F) := by
  have := top_of_trivialFirstHomology F hn h
  exact top_line F hn h

end
end TopologyByExample.LocalModels.Fundamental

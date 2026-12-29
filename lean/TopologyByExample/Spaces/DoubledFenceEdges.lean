/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FenceFanProperties
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.LocalCountability
import TopologyByExample.Theorems.CompactParacompactTransfers
import TopologyByExample.Theorems.LocalCountabilityImplications

/-!
# The fan of fences with doubled edge points

Replace each edge of the fan of fences by two indistinguishable points.
Every vertex specialises to an edge point and each edge point specialises
to its twin, giving limit point compactness. Inverse images preserve the
locally finite layers of the base and all open cover refinements. At the
apex every neighbourhood contains an uncountable family of isolated vertices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.Spaces.DoubledFenceEdges

/-- Each arm of the fan has a pair of edges joining each pair of consecutive vertices. -/
inductive Space
  | apex
  | vertex (a : Set ℝ) (n : ℕ)
  | edge (a : Set ℝ) (n : ℕ) (b : Bool)

open Space

instance : Nontrivial Space := ⟨apex, vertex ∅ 0, by simp⟩

/-- Identify the two copies of each edge. -/
def project : Space → FenceFan.Space
  | apex => .apex
  | vertex a n => .vertex a n
  | edge a n _ => .edge a n

instance : TopologicalSpace Space := .induced project inferInstance

/-- All open sets are inverse images from the fan of fences. -/
theorem isInducing_project : IsInducing project := ⟨rfl⟩

/-- Choosing the first edge of each pair gives a preimage of every point. -/
theorem surjective_project : Surjective project := by
  intro y
  cases y with
  | apex => exact ⟨apex, rfl⟩
  | vertex a n => exact ⟨vertex a n, rfl⟩
  | edge a n => exact ⟨edge a n false, rfl⟩

/-- A locally finite refinement on the original fan pulls back along the projection. -/
theorem paracompact : ParacompactSpace Space :=
  (isInducing_project.paracompactSpace_iff_of_surjective surjective_project).mpr
    FenceFan.paracompactSpace

/-- Pulling back the base preserves local finiteness in each layer. -/
theorem sigmaLocallyFiniteBase : SigmaLocallyFiniteBase Space :=
  sigmaLocallyFiniteBase_of_isInducing isInducing_project

/-- Real functions are constant on the fibres and restrict to continuous
functions on any section of the projection. -/
theorem stronglyConnected : StronglyConnectedSpace Space := by
  obtain ⟨s, hs⟩ := surjective_project.hasRightInverse
  have hsc : Continuous s := isInducing_project.continuous_iff.mpr
    (hs.comp_eq_id.symm ▸ continuous_id)
  refine ⟨fun f x y ↦ ?_⟩
  have he (z : Space) : f z = f (s (project z)) := by
    have hi : Inseparable z (s (project z)) :=
      isInducing_project.inseparable_iff.mp (by rw [hs _])
    exact (hi.map f.continuous).eq
  exact (he x).trans ((StronglyConnectedSpace.apply_eq_apply
    ⟨f ∘ s, f.continuous.comp hsc⟩ (project x) (project y)).trans (he y).symm)

/-- Vertices are isolated as their fibres are singletons. -/
theorem isOpen_vertex (a : Set ℝ) (n : ℕ) : IsOpen ({vertex a n} : Set Space) := by
  refine isInducing_project.isOpen_iff.mpr ⟨_, FenceFan.isOpen_vertex a n, ?_⟩
  ext y
  cases y <;> simp [project]

/-- Every nonempty open set contains a vertex. -/
theorem denseIsolated : DenseIsolatedPoints Space := by
  apply DenseIsolatedPoints.iff.mpr
  intro U hu
  obtain ⟨V, hv, rfl⟩ := isInducing_project.isOpen_iff.mp hu
  rintro ⟨x, hx⟩
  cases x with
  | apex =>
    obtain ⟨n, hn⟩ := (FenceFan.isOpen_iff.mp hv).2 hx
    exact ⟨vertex ∅ n, hn (Nat.le_refl n), isOpen_vertex _ _⟩
  | vertex a n => exact ⟨_, hx, isOpen_vertex a n⟩
  | edge a n b =>
    exact ⟨vertex a n, (FenceFan.isOpen_iff.mp hv).1 a n hx
      (by simp [project, FenceFan.edgeStar]), isOpen_vertex _ _⟩

private theorem specializes_other (x : Space) (hx : x ≠ apex) :
    ∃ y, x ≠ y ∧ x ⤳ y := by
  cases x with
  | apex => exact (hx rfl).elim
  | vertex a n =>
    refine ⟨edge a n false, by simp, isInducing_project.specializes_iff.mp ?_⟩
    exact specializes_iff_forall_open.mpr fun V hv hx ↦
      (FenceFan.isOpen_iff.mp hv).1 a n hx (by simp [project, FenceFan.edgeStar])
  | edge a n b =>
    exact ⟨edge a n (!b), by cases b <;> simp, isInducing_project.specializes_iff.mp
      specializes_rfl⟩

/-- Each infinite set contains a non-apex point specialising to a different point. -/
theorem limitPointCompact : ∀ S : Set Space, S.Infinite → ∃ y, AccPt y (𝓟 S) := by
  intro S hs
  obtain ⟨x, hx, hne⟩ := hs.exists_notMem_finite (finite_singleton apex)
  obtain ⟨y, hxy, h⟩ := specializes_other x hne
  exact ⟨y, accPt_iff_nhds.mpr fun U hu ↦ ⟨x, ⟨h.pure_le_nhds hu, hx⟩, hxy⟩⟩

/-- Every neighbourhood of the apex contains uncountably many open singletons. -/
theorem not_locallyCCC : ¬ LocallyCCCSpace Space := by
  intro h
  obtain ⟨S, hs, hc⟩ := h.out apex
  obtain ⟨U, hsub, ho, hx⟩ := mem_nhds_iff.mp hs
  obtain ⟨V, hv, rfl⟩ := isInducing_project.isOpen_iff.mp ho
  obtain ⟨n, hn⟩ := (FenceFan.isOpen_iff.mp hv).2 hx
  let v (r : ℝ) : S := ⟨vertex {r} n, hsub (hn (Nat.le_refl n))⟩
  have hopen (r) : IsOpen ({v r} : Set S) := by
    refine isOpen_induced_iff.mpr ⟨_, isOpen_vertex {r} n, ?_⟩
    ext y
    simp [v, Subtype.ext_iff]
  let B (r : ℝ) := ({v r} : Set S)
  have hB : (range B).Countable := by
    apply hc
    · rintro _ ⟨r, rfl⟩
      exact ⟨hopen r, singleton_nonempty _⟩
    rintro _ ⟨r, rfl⟩ _ ⟨s, rfl⟩ hne
    exact disjoint_singleton.mpr fun he ↦ hne (congrArg singleton he)
  have hi : Injective B := by
    intro r s he
    have hval := congrArg Subtype.val (singleton_injective he)
    simpa [v] using hval
  exact not_countable_univ (α := ℝ) (by simpa using hB.preimage hi)

/-- The apex has no separable neighbourhood. -/
theorem not_locallySeparable : ¬ LocallySeparableSpace Space :=
  fun _ ↦ not_locallyCCC LocallySeparableSpace.ccc

end TopologyByExample.Spaces.DoubledFenceEdges

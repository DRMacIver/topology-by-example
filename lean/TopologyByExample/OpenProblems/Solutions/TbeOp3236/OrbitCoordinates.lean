/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3236.OrbitQuotient
public import TopologyByExample.OpenProblems.Solutions.TbeOp3236.NormalGauges

/-!
# Simultaneous orbit coordinates of the compact stabilizer

The right coset maps for all two-sided test kernels separate the points. Partial
coordinate projections have open saturations because intersections of test kernels act
by homeomorphisms.

The proofs in this file were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked
by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3236

variable {G : Type} [Group G] {K : Set G}

/-- The kernel of a two-sided test on a subgroup, viewed in the ambient group. -/
abbrev testSubgroup (H : Subgroup G) [TopologicalSpace H] (f : C(H, ℝ)) :=
  (gaugeKernel f).map H.subtype

/-- Orbit-coordinate equality is membership of the right displacement in the subgroup. -/
theorem orbitMap_eq_iff (N : Subgroup G) (x y : K) :
    orbitMap N x = orbitMap N y ↔ (x : G)⁻¹ * (y : G) ∈ N := by
  rw [orbitMap_eq]
  constructor
  · rintro ⟨g,hg,he⟩
    simpa [← he] using hg
  · exact fun hm => ⟨_, hm, mul_inv_cancel_left _ _⟩

/-- All two-sided test quotients together separate the points of the compact set. -/
theorem orbitCoordinates_separate (H : Subgroup G) [TopologicalSpace H]
    [IsTopologicalGroup H] [CompactSpace H] [T2Space H] (x y : K)
    (h : ∀ f : C(H, ℝ), orbitMap (testSubgroup H f) x = orbitMap (testSubgroup H f) y) :
    x = y := by
  let g := (x : G)⁻¹ * (y : G)
  have hm (f : C(H, ℝ)) : g ∈ testSubgroup H f := (orbitMap_eq_iff _ x y).mp (h f)
  obtain ⟨a, -, ha⟩ := (hm 0)
  have hall (f : C(H, ℝ)) : a ∈ gaugeKernel f := by
    apply (Subgroup.mem_map_iff_mem H.subtype_injective).mp
    rw [ha]
    exact hm f
  have hg : g = 1 := ha ▸ congrArg H.subtype (eq_one_of_mem_gaugeKernel hall)
  exact Subtype.ext (inv_mul_eq_one.mp hg)

variable [TopologicalSpace G]

/-- The group elements in a test subgroup preserve the original compact set. -/
theorem testSubgroup_invariant (H : Subgroup G) (hH : ∀ h ∈ H, ∀ k ∈ K, k * h ∈ K)
    (f : C(H, ℝ)) : ∀ h ∈ testSubgroup H f, ∀ k ∈ K, k * h ∈ K := by
  rintro _ ⟨g, -, rfl⟩
  exact hH _ g.property

variable [ContinuousMul G]

/-- Saturation under the common fibers of any set of orbit coordinates is open. -/
theorem orbitCoordinates_open {I : Type} (N : I → Subgroup G)
    (hN : ∀ i h, h ∈ N i → ∀ k ∈ K, k * h ∈ K)
    (s : Set I) (V : Set K) (hV : IsOpen V) :
    IsOpen {x : K | ∃ y ∈ V, ∀ i ∈ s, orbitMap (N i) x = orbitMap (N i) y} := by
  classical
  rcases s.eq_empty_or_nonempty with rfl | ⟨i, hi⟩
  · simp
  let L : Subgroup G := ⨅ j : s, N j.val
  have hinv (h : G) (hh : h ∈ L) : ∀ k ∈ K, k * h ∈ K :=
    hN i h (Subgroup.mem_iInf.mp hh ⟨i,hi⟩)
  have eq : {x : K | ∃ y ∈ V, ∀ i ∈ s, orbitMap (N i) x = orbitMap (N i) y} =
      ⋃ g : L, (rightTranslate L hinv g) ⁻¹' V := by
    ext x
    constructor
    · rintro ⟨y,hy,hxy⟩
      let d := (x : G)⁻¹ * (y : G)
      have hd : d ∈ L :=
        Subgroup.mem_iInf.mpr fun j => (orbitMap_eq_iff _ x y).mp (hxy _ j.property)
      refine mem_iUnion.mpr ⟨⟨d,hd⟩, ?_⟩
      change (rightTranslate L hinv ⟨d,hd⟩ x) ∈ V
      convert hy using 1
      exact Subtype.ext (mul_inv_cancel_left _ _)
    · intro hx
      obtain ⟨g,hg⟩ := mem_iUnion.mp hx
      refine ⟨(rightTranslate L hinv g) x, hg, fun j hj => ?_⟩
      exact (orbitMap_eq _ _ _).mpr ⟨g.val, Subgroup.mem_iInf.mp g.property ⟨j,hj⟩, rfl⟩
  rw [eq]
  exact isOpen_iUnion fun g => hV.preimage (rightTranslate L hinv g).continuous

end TopologyByExample.OpenProblems.Solutions.TbeOp3236

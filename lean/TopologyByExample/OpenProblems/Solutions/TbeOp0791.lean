/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.OpenProblems.Solutions.KorovinOrbits.Product
import TopologyByExample.OpenProblems.Solutions.TbeOp3216.Weight
import TopologyByExample.OpenProblems.Solutions.TbeOp4715.Bridge
import TopologyByExample.Theorems.UltrafilterCardinalities

/-!
# TBE-OP-0791. A compactum with no homogeneous compact preimage of equal weight

Arhangel'skii, *Coset spaces, algebraically structured mappings, and problems on homogeneity, 1*,
Questions Answers Gen. Topology **35** (2017), Problem 6.5, p. 98, asks whether each compactum
is the continuous image of a homogeneous compactum of the same weight.

The obstruction is Corollary 5.2 of Arhangel'skii and van Mill, *Topological homogeneity*,
in *Recent Progress in General Topology III* (2014), 1–68. No homogeneous compactum of weight
at most the continuum maps continuously onto βℕ. We prove a cardinal bound giving their
Theorem 5.1 for images of countable π-weight. We use basic open sets in the domain to code
the points of the image, with a simultaneous choice of limits by compactness.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0791

open Set Cardinal TbeOp3216 TbeOp4715

variable {H Y : Type} [TopologicalSpace H] [CompactSpace H] [TopologicalSpace Y] [T2Space Y]

/-- Assign a point of a compact space to each member of a π-base of a Hausdorff space.
Every point of the latter has a common preimage under all continuous maps sending each
assigned point into the corresponding member of the π-base. -/
private theorem exists_common_preimage {P : Set (Set Y)} (hP : IsPiBase P) (s : P → H) (y : Y) :
    ∃ x : H, ∀ g : H → Y, Continuous g → (∀ U : P, g (s U) ∈ U.val) → g x = y := by
  -- Refine finitely many neighborhoods at once, then use compactness for all of them.
  let N := {V : Set Y // IsOpen V ∧ y ∈ V}
  let K (V : N) := closure (s '' {U : P | U.val ⊆ V.val})
  have hK : (⋂ V, K V).Nonempty := by
    apply CompactSpace.iInter_nonempty (fun _ ↦ isClosed_closure)
    intro F
    have ho : IsOpen (⋂ V ∈ F, V.val) := isOpen_biInter_finset fun V _ ↦ V.property.1
    obtain ⟨U, hU, hUF⟩ := hP.2 _ ho ⟨y, mem_iInter₂.mpr fun V _ ↦ V.property.2⟩
    refine ⟨s ⟨U, hU⟩, mem_iInter₂.mpr fun V hV ↦ subset_closure ?_⟩
    exact ⟨⟨U, hU⟩, fun _ ha ↦ mem_iInter₂.mp (hUF ha) V hV, rfl⟩
  obtain ⟨x, hx⟩ := hK
  refine ⟨x, fun g hg hs ↦ ?_⟩
  by_contra h
  obtain ⟨W, V, hW, hV, hxW, hyV, hd⟩ := t2_separation h
  have hxV := mem_iInter.mp hx ⟨V, hV, hyV⟩
  obtain ⟨_, ha, U, hUV, rfl⟩ :=
    mem_closure_iff.mp hxV (g ⁻¹' W) (hW.preimage hg) hxW
  exact disjoint_left.mp hd ha (hUV (hs U))

/-- The size of a Hausdorff image of a homogeneous compact space is bounded by the
weight of the domain raised to the π-weight of the image. -/
theorem mk_le_topWeight_pow_topPiWeight (hh : IsHomogeneousSpace H) {f : H → Y}
    (hf : Continuous f) (hsur : Function.Surjective f) : #Y ≤ topWeight H ^ topPiWeight Y := by
  rcases isEmpty_or_nonempty Y with h | h
  · simp
  obtain ⟨y₀⟩ := h
  obtain ⟨B, hB, hcardB⟩ := exists_isTopologicalBasis_mk_eq_topWeight H
  obtain ⟨P, hP, hcardP⟩ := exists_isPiBase_mk_eq_topPiWeight (X := Y)
  have hs : ∀ U : P, ∃ x : H, f x ∈ U.val := by
    intro U
    obtain ⟨y, hy⟩ := (hP.1 _ U.property).2
    obtain ⟨x, rfl⟩ := hsur y
    exact ⟨x, hy⟩
  choose s hs using hs
  -- Move each common preimage to the same point of H.
  choose x hx using exists_common_preimage hP s
  choose e he using fun y ↦ hh (x y) (x y₀)
  let g (y : Y) := f ∘ (e y).symm
  have hg (y : Y) : Continuous (g y) := hf.comp (e y).symm.continuous
  -- Record a basic neighborhood at each moved sample point inside the moved open set.
  have hcode : ∀ y : Y, ∀ U : P, ∃ A : B, e y (s U) ∈ A.val ∧ A.val ⊆ g y ⁻¹' U.val := by
    intro y U
    have hm : e y (s U) ∈ g y ⁻¹' U.val := by simpa [g] using hs U
    obtain ⟨A, hA, ha⟩ := hB.exists_subset_of_mem_open hm ((hP.1 _ U.property).1.preimage (hg y))
    exact ⟨⟨A, hA⟩, ha⟩
  choose code hmem hsub using hcode
  have hinj : Function.Injective code := by
    intro y z hyz
    -- Equal codes imply that g z ∘ e y sends every sample point into its assigned set.
    have h := hx y (g z ∘ e y) ((hg z).comp (e y).continuous) fun U ↦
      hsub z U (by rw [← hyz]; exact hmem y U)
    rw [Function.comp_apply, he y, ← he z] at h
    simpa [g, hx z f hf hs] using h.symm
  calc
    #Y ≤ #(P → B) := mk_le_of_injective hinj
    _ = topWeight H ^ topPiWeight Y := by simp [hcardB, hcardP]

/-- Arhangel'skii–van Mill, Theorem 5.1. A Hausdorff image of countable π-weight of a
homogeneous compact space of weight at most the continuum has size at most the continuum. -/
theorem mk_le_continuum (hh : IsHomogeneousSpace H) {f : H → Y}
    (hf : Continuous f) (hsur : Function.Surjective f) (hw : topWeight H ≤ 𝔠)
    (hp : topPiWeight Y ≤ ℵ₀) : #Y ≤ 𝔠 :=
  calc
    #Y ≤ topWeight H ^ topPiWeight Y := mk_le_topWeight_pow_topPiWeight hh hf hsur
    _ ≤ 𝔠 ^ topPiWeight Y := power_le_power_right hw
    _ ≤ 𝔠 ^ ℵ₀ := power_le_power_left continuum_pos.ne' hp
    _ = 𝔠 := continuum_power_aleph0

/-- The principal ultrafilters give a countable π-base of βℕ. -/
theorem topPiWeight_ultrafilter_nat_le : topPiWeight (Ultrafilter ℕ) ≤ ℵ₀ := by
  let P := range fun n : ℕ ↦ ({pure n} : Set (Ultrafilter ℕ))
  have hP : IsPiBase P := by
    constructor
    · rintro _ ⟨n, rfl⟩
      exact ⟨KorovinOrbits.isOpen_singleton_pure n, singleton_nonempty _⟩
    · intro V hV hne
      obtain ⟨n, hn⟩ := denseRange_pure.exists_mem_open hV hne
      exact ⟨_, ⟨n, rfl⟩, singleton_subset_iff.mpr hn⟩
  exact (topPiWeight_le_mk hP).trans (mk_range_le.trans_eq mk_nat)

/-- The standard clopen basis of βℕ is indexed by subsets of ℕ. -/
theorem topWeight_ultrafilter_nat_le : topWeight (Ultrafilter ℕ) ≤ 𝔠 :=
  calc
    _ ≤ #(ultrafilterBasis ℕ) := topWeight_le_of_isTopologicalBasis ultrafilterBasis_is_basis
    _ ≤ #(Set ℕ) := mk_range_le
    _ = 𝔠 := by rw [mk_set, mk_nat, two_power_aleph0]

/-- Arhangel'skii–van Mill, Corollary 5.2. A homogeneous compact space mapping continuously
onto βℕ has weight strictly greater than the continuum. -/
theorem continuum_lt_topWeight (hh : IsHomogeneousSpace H) {f : H → Ultrafilter ℕ}
    (hf : Continuous f) (hsur : Function.Surjective f) : 𝔠 < topWeight H := by
  by_contra! hw
  have h := mk_le_continuum hh hf hsur hw topPiWeight_ultrafilter_nat_le
  rw [UltrafilterCardinalities.stoneCech] at h
  exact (cantor 𝔠).not_ge h

/-- TBE-OP-0791. The example βℕ refutes the equal-weight assertion. -/
theorem disproved : ¬QagtPartQ2.ArhangelskiiEveryCompactumImageOfHomogeneousSameWeight := by
  intro h
  obtain ⟨H, t, f, hH, _, hh, hw, hf, hs⟩ :=
    h (Ultrafilter ℕ) inferInstance inferInstance inferInstance
  exact (continuum_lt_topWeight hh hf hs).not_ge (hw.le.trans topWeight_ultrafilter_nat_le)

end TopologyByExample.OpenProblems.Solutions.TbeOp0791

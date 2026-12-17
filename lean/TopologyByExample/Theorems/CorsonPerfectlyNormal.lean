/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.TinyBundle019
import Mathlib.Tactic.TypeStar

/-!
# Perfectly normal Corson compact spaces and nonseparable perfectly normal compacta

A perfectly normal Corson compact space is metrizable exactly when it is separable. This file
shows that non-metrizable examples exist exactly when nonseparable perfectly normal compacta
exist.

* `exists_corsonCompact_perfectlyNormal_of_not_separable`: a nonseparable perfectly normal
  compact Hausdorff space `K` yields a perfectly normal Corson compact space that is not second
  countable.
* `not_separableSpace_of_corsonCompact`: a Corson compact space that is not second countable is
  not separable.

## The construction

Choose points `x ξ`, for `ξ < ω₁`, with `x ξ` outside the closure `C ξ` of the earlier points.
This is possible because `K` is not separable. By first countability, every point of
`K₀ = closure (range x)` lies in some `C γ`. Urysohn functions `g ξ` vanish on `C ξ` and equal
`1` at `x ξ`. The image of `K₀` under `y ↦ (g ξ y)_ξ` is then a Corson compact space. It is
perfectly normal, being a continuous image of a compact perfectly normal space. It is not
separable: a countable set of the image comes from some `C γ`, and its closure misses the image
of `x γ`.

The statement is Proposition 7.5 of Reznichenko's preprint *Hereditarily Lindelöf and
hereditarily separable subspaces of function spaces* (arXiv:2611.04911). That proof uses
Shapirovskiĭ's theorem on irreducible maps onto Corson compacta; the argument above avoids it.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CorsonPerfectlyNormal

variable {K : Type*} [TopologicalSpace K]

/-- In a nonseparable space, the closure of a countable set is not everything. -/
theorem exists_notMem_closure (hK : ¬ SeparableSpace K) {s : Set K} (hs : s.Countable) :
    ∃ y, y ∉ closure s := by
  by_contra! H
  exact hK ⟨s, hs, H⟩

/-- A Corson compact space that is not second countable is not separable: a separable Corson
compact space is metrizable, and a compact metrizable space is second countable. -/
theorem not_separableSpace_of_corsonCompact {X : Type*} [TopologicalSpace X]
    [hX : CorsonCompactSpace X] (h : ¬ SecondCountableTopology X) : ¬ SeparableSpace X := by
  intro _
  have : CompactSpace X := hX.out.1
  have : MetrizableSpace X := CompactHausdorff.corsonCompact_separable_metrizable
  let := metrizableSpaceMetric X
  exact h inferInstance

namespace Construction

variable (hK : ¬ SeparableSpace K)

open scoped Classical in
/-- A point outside the closure of a set, when there is one. -/
def avoid (s : Set K) : K :=
  if h : ∃ y, y ∉ closure s then h.choose
  else (exists_notMem_closure hK (s := ∅) countable_empty).choose

theorem avoid_notMem {s : Set K} (hs : s.Countable) : avoid hK s ∉ closure s := by
  unfold avoid
  split_ifs with h
  · exact h.choose_spec
  · exact absurd (exists_notMem_closure hK hs) h

/-- The `ω₁`-sequence: each point lies outside the closure of the earlier points. -/
def seq : OmegaOne → K :=
  WellFoundedLT.fix fun ξ y ↦ avoid hK (range fun η : Iio ξ ↦ y η η.property)

theorem seq_eq (ξ : OmegaOne) : seq hK ξ = avoid hK (seq hK '' Iio ξ) := by
  rw [seq, WellFoundedLT.fix_eq]
  congr 1
  ext y
  simp

/-- The closure of the points before `ξ`. -/
def stage (ξ : OmegaOne) : Set K := closure (seq hK '' Iio ξ)

theorem seq_notMem_stage (ξ : OmegaOne) : seq hK ξ ∉ stage hK ξ := by
  rw [stage, seq_eq hK ξ]
  exact avoid_notMem hK ((OmegaOne.countable_Iio ξ).image _)

theorem stage_mono {ξ ζ : OmegaOne} (h : ξ ≤ ζ) : stage hK ξ ⊆ stage hK ζ :=
  closure_mono (image_mono (Iio_subset_Iio h))

theorem isClosed_stage (ξ : OmegaOne) : IsClosed (stage hK ξ) := isClosed_closure

/-- The closure of the whole sequence. -/
def kernel : Set K := closure (range (seq hK))

theorem stage_subset_kernel (ξ : OmegaOne) : stage hK ξ ⊆ kernel hK :=
  closure_mono (image_subset_range _ _)

theorem isCompact_kernel [CompactSpace K] : IsCompact (kernel hK) := isClosed_closure.isCompact

variable [T2Space K] [PerfectlyNormalSpace K]

/-- Urysohn functions separating each point of the sequence from its stage. -/
theorem exists_urysohn (ξ : OmegaOne) :
    ∃ g : C(K, ℝ), EqOn g 0 (stage hK ξ) ∧ g (seq hK ξ) = 1 := by
  obtain ⟨g, h0, h1, -⟩ := exists_continuous_zero_one_of_isClosed (isClosed_stage hK ξ)
    isClosed_singleton (disjoint_singleton_right.mpr (seq_notMem_stage hK ξ))
  exact ⟨g, h0, h1 rfl⟩

/-- The map into `ℝ^ω₁` given by the Urysohn functions. -/
def embed (y : K) : OmegaOne → ℝ := fun ξ ↦ (exists_urysohn hK ξ).choose y

theorem continuous_embed : Continuous (embed hK) :=
  continuous_pi fun ξ ↦ (exists_urysohn hK ξ).choose.continuous

theorem embed_eq_zero {ξ : OmegaOne} {y : K} (hy : y ∈ stage hK ξ) : embed hK y ξ = 0 :=
  (exists_urysohn hK ξ).choose_spec.1 hy

theorem embed_seq (ξ : OmegaOne) : embed hK (seq hK ξ) ξ = 1 :=
  (exists_urysohn hK ξ).choose_spec.2

variable [CompactSpace K]

omit [T2Space K] in
/-- Every point of the closure of the sequence lies in some stage. -/
theorem exists_mem_stage {y : K} (hy : y ∈ kernel hK) : ∃ γ, y ∈ stage hK γ := by
  have := firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace (X := K)
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hy
  choose ξ hξ using hu
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (countable_range ξ)
  obtain ⟨γ, hγ⟩ := exists_gt β
  refine ⟨γ, mem_closure_of_tendsto ht (Eventually.of_forall fun n ↦ ?_)⟩
  exact ⟨ξ n, lt_of_le_of_lt (hβ (mem_range_self n)) hγ, hξ n⟩

/-- The Corson compact image. -/
def image : Set (OmegaOne → ℝ) := embed hK '' kernel hK

theorem exists_stage_of_mem_image {z : OmegaOne → ℝ} (hz : z ∈ image hK) :
    ∃ γ, ∃ y ∈ stage hK γ, embed hK y = z := by
  obtain ⟨y, hy, rfl⟩ := hz
  obtain ⟨γ, hγ⟩ := exists_mem_stage hK hy
  exact ⟨γ, y, hγ, rfl⟩

theorem corsonCompactSpace_image : CorsonCompactSpace (image hK) := by
  have : CompactSpace (image hK) :=
    isCompact_iff_compactSpace.mp ((isCompact_kernel hK).image (continuous_embed hK))
  refine ⟨this, inferInstance, OmegaOne, Subtype.val, IsEmbedding.subtypeVal, fun z ↦ ?_⟩
  obtain ⟨γ, y, hy, hz⟩ := exists_stage_of_mem_image hK z.property
  refine (OmegaOne.countable_Iio γ).mono fun ξ hξ ↦ ?_
  by_contra hlt
  exact hξ (hz ▸ embed_eq_zero hK (stage_mono hK (not_lt.mp hlt) hy))

theorem perfectlyNormalSpace_image : PerfectlyNormalSpace (image hK) := by
  have : CompactSpace (kernel hK) := isCompact_iff_compactSpace.mp (isCompact_kernel hK)
  refine SuslinCantorCone.perfectlyNormalSpace_image
    (f := fun y : kernel hK ↦ (⟨embed hK y, mem_image_of_mem _ y.property⟩ : image hK))
    (Continuous.subtype_mk (f := fun y : kernel hK ↦ embed hK y)
      ((continuous_embed hK).comp continuous_subtypeVal) _) ?_
  rintro ⟨z, y, hy, rfl⟩
  exact ⟨⟨y, hy⟩, rfl⟩

theorem not_separableSpace_image : ¬ SeparableSpace (image hK) := by
  intro _
  obtain ⟨E, hEc, hEd⟩ := exists_countable_dense (image hK)
  choose γ y hy hyz using fun z : image hK ↦ exists_stage_of_mem_image hK z.property
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (hEc.image γ)
  let A : Set (OmegaOne → ℝ) := embed hK '' stage hK β
  have hA : IsClosed A :=
    (((isClosed_stage hK β).isCompact).image (continuous_embed hK)).isClosed
  have hE : E ⊆ Subtype.val ⁻¹' A := fun z hz ↦
    ⟨y z, stage_mono hK (hβ (mem_image_of_mem γ hz)) (hy z), hyz z⟩
  have hp : embed hK (seq hK β) ∈ image hK :=
    mem_image_of_mem _ (subset_closure (mem_range_self β))
  obtain ⟨w, hw, hwe⟩ :=
    closure_minimal hE (hA.preimage continuous_subtypeVal) (hEd ⟨_, hp⟩)
  have h1 : embed hK w β = embed hK (seq hK β) β := congrFun hwe β
  rw [embed_eq_zero hK hw, embed_seq] at h1
  exact zero_ne_one h1

end Construction

/-- A nonseparable perfectly normal compact Hausdorff space yields a perfectly normal Corson
compact space that is not second countable. -/
theorem exists_corsonCompact_perfectlyNormal_of_not_separable [CompactSpace K] [T2Space K]
    [PerfectlyNormalSpace K] (hK : ¬ SeparableSpace K) :
    ∃ (X : Type) (_ : TopologicalSpace X),
      CorsonCompactSpace X ∧ PerfectlyNormalSpace X ∧ ¬ SecondCountableTopology X :=
  ⟨Construction.image hK, inferInstance, Construction.corsonCompactSpace_image hK,
    Construction.perfectlyNormalSpace_image hK,
    fun _ ↦ Construction.not_separableSpace_image hK inferInstance⟩

end TopologyByExample.CorsonPerfectlyNormal

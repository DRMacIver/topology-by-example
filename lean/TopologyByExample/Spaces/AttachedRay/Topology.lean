/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Analysis.Real.Cardinality

public import TopologyByExample.Spaces.AttachedRay.Base
public import TopologyByExample.Theorems.ProjectionHomologyDimension
public import TopologyByExample.Theorems.HomeomorphismGroupOperators
public import TopologyByExample.Theorems.PolishSpacesDimDecomp
import TopologyByExample.Theorems.LeafBundle017
import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# Topology of a ray with copies of a pointed space attached

The ray is a retract of the corresponding line construction. This gives local path
connectedness and a closed embedding for the dimension bound. The height function
is unbounded, and moving each point one step along the ray gives a fixed-point-free
map. Homeomorphisms of the line supported in the first open edge act on the space,
so its homeomorphism group is uncountable, nonabelian and contains elements of
infinite order. These obstructions persist on multiplication by a nonempty space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.AttachedRay

open CWComplexes IndependentProjection PolishSpaces HomeoGroups

variable {K : Type} [TopologicalSpace K] (b : K) (Y : Type) [TopologicalSpace Y]

/-- The ray is Hausdorff for a Hausdorff attachment. -/
theorem t2 [T2Space K] : T2Space (Space b) := inferInstance

/-- The product with a Hausdorff space is Hausdorff. -/
theorem prod_t2 [T2Space K] [T2Space Y] : T2Space (Space b × Y) := inferInstance

private theorem closedEmbedding [T2Space K] : IsClosedEmbedding (toLine b) :=
  (leftInverse b).isClosedEmbedding (toRay b).continuous (toLine b).continuous

/-- Local compactness is inherited from the ambient product. -/
theorem locallyCompact [T2Space K] [LocallyCompactSpace K] :
    LocallyCompactSpace (Space b) :=
  ((LineWedge.closed b).isClosedEmbedding_subtypeVal.comp (closedEmbedding b)).locallyCompactSpace

/-- Local compactness persists under multiplication by a locally compact space. -/
theorem prod_locallyCompact [T2Space K] [LocallyCompactSpace K] [LocallyCompactSpace Y] :
    LocallyCompactSpace (Space b × Y) := by
  have := locallyCompact b
  infer_instance

/-- Collapsing the negative half-line is a quotient map. -/
theorem locallyPathConnected [T1Space K] [LocallyPathConnectedSpace K] :
    LocallyPathConnectedSpace (Space b) := by
  have := LineWedge.locallyPathConnected b
  exact (IsQuotientMap.of_inverse (toLine b).continuous (toRay b).continuous
    (leftInverse b)).locallyPathConnectedSpace

/-- Local path connectedness persists under products. -/
theorem prod_locallyPathConnected [T1Space K] [LocallyPathConnectedSpace K]
    [LocallyPathConnectedSpace Y] : LocallyPathConnectedSpace (Space b × Y) := by
  have := locallyPathConnected b
  infer_instance

/-- Compact CW attachments have a countable base. -/
theorem secondCountable [CWComplexSpace K] [CompactSpace K] :
    SecondCountableTopology (Space b) := by
  have := cw_compact_metrizable (X := K)
  have := cw_compact_separable (X := K)
  exact IsEmbedding.subtypeVal.secondCountableTopology

/-- A compact CW factor preserves second countability. -/
theorem prod_secondCountable [CWComplexSpace K] [CompactSpace K] [CWComplexSpace Y]
    [CompactSpace Y] : SecondCountableTopology (Space b × Y) := by
  have := secondCountable b
  have := cw_compact_metrizable (X := Y)
  have := cw_compact_separable (X := Y)
  infer_instance

/-- The product embeds as a closed subspace of the corresponding line construction. -/
theorem prod_finiteDimensional [hk : CWComplexSpace K] [CompactSpace K]
    [CWComplexSpace Y] [CompactSpace Y] : FiniteDimensionalSpace (Space b × Y) := by
  have := hk.t2
  have := LineWedge.productFiniteDimensional Y b
  apply (Homeomorph.finiteDimensionalSpace_iff (Homeomorph.prodComm (Space b) Y)).mpr
  exact finiteDimensionalSpace_of_isClosedEmbedding
    (IsClosedEmbedding.id.prodMap (closedEmbedding b))

/-- A constant section embeds the ray as a closed subspace of its product with the attachment. -/
theorem finiteDimensional [hk : CWComplexSpace K] [CompactSpace K] :
    FiniteDimensionalSpace (Space b) := by
  have := hk.t2
  have := prod_finiteDimensional b K
  have h : LeftInverse Prod.fst (fun x : Space b ↦ (x, b)) := fun _ ↦ rfl
  exact finiteDimensionalSpace_of_isClosedEmbedding
    (h.isClosedEmbedding continuous_fst (continuous_id.prodMk continuous_const))

/-- Finite covering dimension suffices in this second countable regular space. -/
theorem countableDimensional [CWComplexSpace K] [CompactSpace K] :
    CountableDimensionalSpace (Space b) := by
  have := cw_compact_metrizable (X := K)
  have := secondCountable b
  have := finiteDimensional b
  exact finiteDimensional_secondCountable_regular_countableDimensional

/-- The same dimension argument applies with an additional compact CW factor. -/
theorem prod_countableDimensional [CWComplexSpace K] [CompactSpace K] [CWComplexSpace Y]
    [CompactSpace Y] : CountableDimensionalSpace (Space b × Y) := by
  have := cw_compact_metrizable (X := K)
  have := cw_compact_metrizable (X := Y)
  have := prod_secondCountable b Y
  have := prod_finiteDimensional b Y
  exact finiteDimensional_secondCountable_regular_countableDimensional

/-- The height function takes arbitrarily large values. -/
theorem not_compact : ¬CompactSpace (Space b) := by
  intro h
  obtain ⟨M, hM⟩ := (isCompact_range (continuous_subtypeVal.fst :
    Continuous (fun p : Space b ↦ p.val.1))).bddAbove
  obtain ⟨n, hn⟩ := exists_nat_gt M
  exact hn.not_ge (hM ⟨includeAt b n b, rfl⟩)

/-- Projection to the ray rules out compactness of the product. -/
theorem prod_not_compact [Nonempty Y] : ¬CompactSpace (Space b × Y) :=
  fun _ ↦ not_compact b (Prod.fst_surjective (β := Y) |>.compactSpace continuous_fst)

/-- Projecting to the ray and shifting along it has no fixed point. -/
theorem not_fixedPoint : ¬FixedPointProperty (Space b) := by
  intro h
  let shift (p : Space b) : Space b :=
    ⟨(p.val.1 + 1, b), add_nonneg p.property.1 zero_le_one, Or.inl rfl⟩
  obtain ⟨x, hx⟩ := h.out shift (by unfold shift; fun_prop)
  exact (lt_add_one x.val.1).ne' (congrArg (fun p : Space b ↦ p.val.1) hx)

private theorem supported_strictMono {f : ℝ ≃ₜ ℝ} (hf : ∀ x, x ∉ Ioo 0 1 → f x = x) :
    StrictMono f := by
  rcases f.continuous.strictMono_of_inj f.injective with h | h
  · exact h
  have h' := h zero_lt_one
  rw [hf 0 (by simp), hf 1 (by simp)] at h'
  exact (one_pos.not_gt h').elim

private noncomputable def slide (f : ℝ ≃ₜ ℝ) (hf : ∀ x, x ∉ Ioo 0 1 → f x = x) :
    Space b ≃ₜ Space b :=
  (f.prodCongr (Homeomorph.refl K)).subtype (by
    rintro ⟨s, x⟩
    change (0 ≤ s ∧ (x = b ∨ ∃ n : ℕ, s = n)) ↔
      (0 ≤ f s ∧ (x = b ∨ ∃ n : ℕ, f s = n))
    have fixed (n : ℕ) : f n = n := by
      apply hf
      intro h
      obtain ⟨h₁, h₂⟩ := h
      norm_cast at h₁ h₂
      omega
    have ha : 0 ≤ f s ↔ 0 ≤ s := by
      simpa only [hf 0 (by simp)] using (supported_strictMono hf).le_iff_le (a := 0) (b := s)
    have hb (n : ℕ) : f s = n ↔ s = n := by
      simpa only [fixed n] using f.injective.eq_iff (a := s) (b := (n : ℝ))
    simp only [ha, hb])

/-- The orbit of the midpoint contains the entire first open edge. -/
theorem not_countableHomeo : ¬CountableHomeomorphismGroup (Space b) := by
  intro h
  have := h.out
  let p : Space b := ⟨(1 / 2, b), by norm_num, Or.inl rfl⟩
  apply zero_lt_one.not_ge (α := ℝ)
  apply Cardinal.Real.Ioo_countable_iff.mp
  apply (countable_range (fun g : Space b ≃ₜ Space b ↦ (g p).val.1)).mono
  intro t ht
  obtain ⟨f, hft, hf⟩ := move_in_interval (x := 1 / 2) (by constructor <;> norm_num) ht
  exact ⟨slide b f hf, hft⟩

/-- A slide moving the midpoint to the right has strictly increasing iterates there. -/
theorem not_torsionHomeo : ¬TorsionHomeomorphismGroup (Space b) := by
  intro h
  let p : Space b := ⟨(1 / 2, b), by norm_num, Or.inl rfl⟩
  obtain ⟨f, hft, hf⟩ := move_in_interval (x := 1 / 2) (y := 3 / 4) (a := 0) (b := 1)
    (by constructor <;> norm_num) (by constructor <;> norm_num)
  obtain ⟨n, hn, hiter⟩ := h.out (slide b f hf)
  have hs : Semiconj (fun x : Space b ↦ x.val.1) (slide b f hf) f := fun _ ↦ rfl
  have he := hs.iterate_right n p
  rw [hiter] at he
  have hlt : p.val.1 < f p.val.1 := by
    change 1 / 2 < f (1 / 2)
    rw [hft]
    norm_num
  exact ((supported_strictMono hf).strictMono_iterate_of_lt_map hlt hn).ne he

/-- Two slides need not commute, since one may move the image of a point it fixes. -/
theorem not_abelianHomeo : ¬AbelianHomeomorphismGroup (Space b) := by
  intro h
  let p : Space b := ⟨(1 / 2, b), by norm_num, Or.inl rfl⟩
  obtain ⟨f, hft, hf⟩ := move_in_interval (x := 1 / 2) (y := 3 / 4) (a := 0) (b := 1)
    (by constructor <;> norm_num) (by constructor <;> norm_num)
  obtain ⟨g, hgt, hg⟩ := move_in_interval (x := 3 / 4) (y := 7 / 8) (a := 1 / 2) (b := 1)
    (by constructor <;> norm_num) (by constructor <;> norm_num)
  have hg' (t : ℝ) (ht : t ∉ Ioo 0 1) : g t = t :=
    hg t (fun h ↦ ht ⟨lt_trans (by norm_num) h.1, h.2⟩)
  have he := congrArg (fun e : Space b ≃ₜ Space b ↦ (e p).val.1)
    (h.out (slide b f hf) (slide b g hg'))
  change g (f (1 / 2)) = f (g (1 / 2)) at he
  rw [hft, hgt, hg (1 / 2) (by simp), hft] at he
  norm_num at he

variable [Nonempty Y]

/-- The slides act faithfully on any nonempty product. -/
theorem prod_not_countableHomeo : ¬CountableHomeomorphismGroup (Space b × Y) := by
  have : Nonempty (Space b) := ⟨includeAt b 0 b⟩
  exact fun _ ↦ not_countableHomeo b (prod_countableHomeo_reflects (Y := Y)).1

/-- Infinite order survives in a product with a nonempty factor. -/
theorem prod_not_torsionHomeo : ¬TorsionHomeomorphismGroup (Space b × Y) := by
  have : Nonempty (Space b) := ⟨includeAt b 0 b⟩
  exact fun _ ↦ not_torsionHomeo b (prod_torsion_reflects (Y := Y)).1

/-- Noncommuting slides on the ray act on the first factor. -/
theorem prod_not_abelianHomeo : ¬AbelianHomeomorphismGroup (Space b × Y) := by
  have : Nonempty (Space b) := ⟨includeAt b 0 b⟩
  exact fun _ ↦ not_abelianHomeo b (prod_abelian_reflects (Y := Y)).1

end TopologyByExample.AttachedRay

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.TailCover
public import TopologyByExample.Theorems.PolishSpacesOperators
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.CutPoints
import Mathlib.Analysis.Real.Cardinality

/-!
# Dimension and covering properties of the finite-support cube with a vertex

The space is a countable union of closed finite-dimensional cubes and a singleton.
Parallel intervals inside the first two coordinates exclude a countable dispersion set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Function
open scoped unitInterval

namespace TopologyByExample.PilotTail
open Space PolishSpaces

/-- Each finite product of intervals has countable dimension. -/
theorem countableDimensional_cube (n : ℕ) : CountableDimensionalSpace (Fin n → I) := by
  induction n with
  | zero => exact countableDimensional_of_subsingleton
  | succ n ih =>
    let f : (Fin (n+1) → I) → (Fin n → I) × I := fun x ↦ (fun i ↦ x i.succ, x 0)
    have hf : Continuous f := (continuous_pi fun i ↦ continuous_apply i.succ).prodMk
      (continuous_apply 0)
    have hi : Injective f := by
      intro x y h
      obtain ⟨h₁, h₂⟩ := Prod.mk.inj h
      funext i
      exact Fin.cases h₂ (fun j ↦ congrFun h₁ j) i
    have : EmbeddableInRealLine I := ⟨Subtype.val, IsEmbedding.subtypeVal⟩
    have : CountableDimensionalSpace I := embeddableInRealLine_countableDimensional
    have : CountableDimensionalSpace ((Fin n → I) × I) := prod_countableDimensional
    exact countableDimensionalSpace_of_isEmbedding (hf.isClosedEmbedding hi).isEmbedding

/-- Restriction to the first n coordinates embeds the level into the n-cube. -/
theorem countableDimensional_E (n : ℕ) : CountableDimensionalSpace (E n) := by
  let f : E n → (Fin n → I) := fun x i ↦ x.val.val i.val
  have hf : Continuous f := continuous_pi fun i ↦
    (continuous_apply i.val).comp (continuous_subtypeVal.comp continuous_subtypeVal)
  have hi : Injective f := by
    intro x y h
    apply Subtype.ext
    apply Subtype.ext
    funext i
    rcases lt_or_ge i n with hlt | hle
    · exact congrFun h ⟨i, hlt⟩
    · exact (x.property i hle).trans (y.property i hle).symm
  have : CountableDimensionalSpace (Fin n → I) := countableDimensional_cube n
  have : CompactSpace (E n) := isCompact_iff_compactSpace.mp (isCompact_E n)
  exact countableDimensionalSpace_of_isEmbedding (hf.isClosedEmbedding hi).isEmbedding

/-- The entire space is countable-dimensional. -/
theorem countableDimensionalSpace : CountableDimensionalSpace Space := by
  have hU (n : ℕ) : CountableDimensionalSpace (stage n) := by
    cases n with
    | zero => exact countableDimensional_of_subsingleton (X := ({vertex} : Set Space))
    | succ n =>
      exact (Homeomorph.countableDimensionalSpace_iff
        (isOpenEmbedding_pt.isEmbedding.homeomorphImage (E n))).mp (countableDimensional_E n)
  choose Z hz hc using fun n ↦ (hU n).out
  let A (p : ℕ × ℕ) := Subtype.val '' Z p.1 p.2
  refine ⟨fun k ↦ A (Nat.unpair k), eq_univ_of_forall fun x ↦ ?_, fun k ↦ ?_⟩
  · obtain ⟨n, hn⟩ := stage_cover x
    have hm : (⟨x, hn⟩ : stage n) ∈ ⋃ m, Z n m := by rw [hz]; trivial
    obtain ⟨m, hm⟩ := mem_iUnion.mp hm
    refine mem_iUnion.mpr ⟨Nat.pair n m, ?_⟩
    rw [Nat.unpair_pair]
    exact mem_image_of_mem Subtype.val hm
  exact (Homeomorph.zeroDimensionalSpace_iff
    (IsEmbedding.subtypeVal.homeomorphImage (Z _ _))).mp (hc _ _)

/-- Compactness gives a star-finite refinement. -/
theorem stronglyParacompact : StronglyParacompactSpace Space := strong_of_paracompact

private noncomputable def pair (s t : I) : Y :=
  ⟨fun i ↦ if i = 0 then s else if i = 1 then t else 0, (finite_Iio 2).subset fun i hi ↦ by
    change i < 2
    by_contra! h
    exact hi (by simp [show i ≠ 0 by omega, show i ≠ 1 by omega])⟩

private lemma continuous_pair (s : I) : Continuous (pair s) := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro i
  by_cases h : i = 0
  · simpa only [h, ite_true] using (continuous_const (X := I) (y := s))
  · by_cases k : i = 1
    · simp only [k, one_ne_zero, ↓reduceIte]; exact continuous_id
    · simpa [h, k] using (continuous_const (X := I) (y := (0 : I)))

/-- Parallel nondegenerate intervals in the first square obstruct countable dispersion. -/
theorem not_hasCountableDispersionSet : ¬ HasCountableDispersionSet Space := by
  intro h
  obtain ⟨D, hd, ht⟩ := h.exists_set
  let first : Space → I
    | vertex => 0
    | pt x => x.val 0
  obtain ⟨s, _, hs⟩ := not_subset.mp fun h ↦ not_countable_univ ((hd.image first).mono h)
  have hc := isPreconnected_range (isOpenEmbedding_pt.continuous.comp (continuous_pair s))
  have hsub : range (pt ∘ pair s) ⊆ Dᶜ := by
    rintro _ ⟨t, rfl⟩ hx
    exact hs ⟨_, hx, by simp [first, pair]⟩
  have he := ht _ hsub hc (mem_range_self 0) (mem_range_self 1)
  have heq :=
    congrArg (fun y : Y ↦ y.val 1) (pt_injective he)
  simp [pair] at heq

/-- The old part is path connected by linear interpolation within finite support. -/
theorem pathConnected_Y : PathConnectedSpace Y := by
  refine ⟨inferInstance, fun x y ↦ ?_⟩
  let g (t : I) : Y := ⟨fun i ↦ Icc.convexComb (x.val i) (y.val i) t,
    (x.property.union y.property).subset fun i hi ↦ by
      by_contra h
      have hx : x.val i = 0 := by_contra fun hx ↦ h (Or.inl hx)
      have hy : y.val i = 0 := by_contra fun hy ↦ h (Or.inr hy)
      exact hi (by simp only [hx, hy, Icc.convexComb_eq])⟩
  have hg : Continuous g :=
    (continuous_pi fun i ↦ Icc.continuous_convexComb (x.val i) (y.val i)).subtype_mk _
  exact ⟨⟨⟨g, hg⟩, Subtype.ext (funext fun i ↦ Icc.convexComb_zero _ _),
    Subtype.ext (funext fun i ↦ Icc.convexComb_one _ _)⟩⟩

/-- Even after a single deletion the space remains connected. -/
theorem not_hasCutPoint : ¬ HasCutPoint Space := by
  intro h
  obtain ⟨x, hx⟩ := h.exists_point
  apply hx
  cases x with
  | vertex =>
    have he : ({vertex}ᶜ : Set Space) = range pt := by ext x; cases x <;> simp
    rw [he]
    let := pathConnected_Y
    exact isPreconnected_range isOpenEmbedding_pt.continuous
  | pt x =>
    intro U V hu hv hcov hU hV
    rcases hcov (show vertex ∈ ({pt x}ᶜ : Set Space) by simp) with h | h
    · obtain ⟨y, hy, hyv⟩ := hV
      obtain ⟨z, ⟨hzv, hz⟩, hzu⟩ :=
        meet (hv.sdiff isClosed_singleton) ⟨hyv, hy⟩ hu h
      exact ⟨z, hz, hzu, hzv⟩
    · obtain ⟨y, hy, hyu⟩ := hU
      obtain ⟨z, ⟨hzu, hz⟩, hzv⟩ :=
        meet (hu.sdiff isClosed_singleton) ⟨hyu, hy⟩ hv h
      exact ⟨z, hz, hzu, hzv⟩

end TopologyByExample.PilotTail

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RationalCurve.Basic
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties
import TopologyByExample.Spaces.SigmaProduct.LargeIndex

/-!
# Dimension, convergence and category of the rational curve

The rational curve is a countable union of zero-dimensional subspaces. It is a Fréchet–Urysohn
space with the property α₄, because countably many of its points lie in a second-countable
subspace, and it is a Baire space.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample

/-- If every countable set lies in a first-countable subspace, the space has the property α₄. -/
theorem Alpha.Space.of_countable_subspaces {X : Type*} [TopologicalSpace X]
    (h : ∀ S : Set X, S.Countable → ∃ Y : Set X, S ⊆ Y ∧ FirstCountableTopology Y) :
    Alpha.Space .four X := by
  refine ⟨fun x s hs _ ↦ ?_⟩
  obtain ⟨Y, hSY, hY⟩ := h (insert x (⋃ n, s n))
    ((countable_iUnion fun n ↦ (hs n).1).insert x)
  have hxY : x ∈ Y := hSY (mem_insert _ _)
  have hsY (n : ℕ) : s n ⊆ Y := (subset_iUnion s n).trans ((subset_insert _ _).trans hSY)
  have hi : Function.Injective ((↑) : Y → X) := Subtype.val_injective
  have hF : Alpha.Space .four Y :=
    Alpha.three_four (Alpha.two_three (Alpha.one_two Alpha.firstCountable))
  have hs' (n : ℕ) : ((↑) ⁻¹' s n : Set Y).Countable ∧ ((↑) ⁻¹' s n : Set Y).Infinite ∧
      Alpha.Converges (⟨x, hxY⟩ : Y) ((↑) ⁻¹' s n) := by
    refine ⟨(hs n).1.preimage hi, ?_, fun V hV ↦ ?_⟩
    · refine (hs n).2.1.preimage ?_
      rw [Subtype.range_coe]
      exact hsY n
    · obtain ⟨U, hU, hUV⟩ := (mem_nhds_subtype _ _ _).1 hV
      exact (((hs n).2.2 U hU).preimage hi.injOn).subset fun y hy ↦
        ⟨hy.1, fun h ↦ hy.2 (hUV h)⟩
  obtain ⟨A, hA, hc, hinf, ht, hk⟩ := hF.out ⟨x, hxY⟩ _ hs' (by simp)
  refine ⟨(↑) '' A, ?_, hc.image _, hinf.image hi.injOn, fun U hU ↦ ?_, ?_⟩
  · rw [image_subset_iff, preimage_iUnion]
    exact hA
  · refine ((ht ((↑) ⁻¹' U) (continuous_subtypeVal.continuousAt.preimage_mem_nhds hU)).image
      (↑)).subset ?_
    rintro _ ⟨⟨y, hy, rfl⟩, hyU⟩
    exact ⟨y, ⟨hy, hyU⟩, rfl⟩
  · refine hk.mono ?_
    rintro n ⟨y, hy, hyA⟩
    exact ⟨y, hy, mem_image_of_mem _ hyA⟩

namespace RationalCurve

variable {κ : Type*}

/-- The points outside a subset of the line with dense complement separate its points. -/
private theorem zeroDimensional_of_dense_compl {S : Set ℝ} (hd : Dense Sᶜ) :
    ZeroDimensionalSpace S := by
  refine .of_isTopologicalBasis
    (u := {U | ∃ a ∉ S, ∃ b ∉ S, U = (↑) ⁻¹' Ioo a b}) ?_
    (TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds ?_ fun x U hx hU ↦ ?_)
  · rintro _ ⟨a, ha, b, hb, rfl⟩
    refine ⟨?_, isOpen_Ioo.preimage continuous_subtypeVal⟩
    have : ((↑) ⁻¹' Ioo a b : Set S) = (↑) ⁻¹' Icc a b := by
      ext ⟨y, hy⟩
      have h1 : y ≠ a := fun h ↦ ha (h ▸ hy)
      have h2 : y ≠ b := fun h ↦ hb (h ▸ hy)
      exact ⟨fun h ↦ ⟨h.1.le, h.2.le⟩, fun h ↦ ⟨h.1.lt_of_ne' h1, h.2.lt_of_ne h2⟩⟩
    rw [this]
    exact isClosed_Icc.preimage continuous_subtypeVal
  · rintro _ ⟨a, -, b, -, rfl⟩
    exact isOpen_Ioo.preimage continuous_subtypeVal
  · obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 hU
    obtain ⟨c, d, hcd, h⟩ := mem_nhds_iff_exists_Ioo_subset.1 (hW.mem_nhds hx)
    obtain ⟨a, ha, h1⟩ := hd.exists_between hcd.1
    obtain ⟨b, hb, h2⟩ := hd.exists_between hcd.2
    exact ⟨_, ⟨a, ha, b, hb, rfl⟩, ⟨h1.2, h2.1⟩,
      preimage_mono ((Ioo_subset_Ioo h1.1.le h2.2.le).trans h)⟩

instance countableDimensionalSpace : CountableDimensionalSpace (RationalCurve κ) := by
  obtain ⟨e, he⟩ := exists_surjective_nat ℚ
  refine ⟨fun n ↦ {x | ∀ j, Irrational (x j) ∨ x j = e n}, eq_univ_of_forall fun x ↦ ?_,
    fun n ↦ ?_⟩
  · by_cases h : ∀ j, Irrational (x j)
    · exact mem_iUnion.2 ⟨0, fun j ↦ .inl (h j)⟩
    push Not at h
    obtain ⟨j, hj⟩ := h
    obtain ⟨q, hq⟩ : ∃ q : ℚ, (q : ℝ) = x j := by simpa [Irrational] using hj
    obtain ⟨n, rfl⟩ := he q
    refine mem_iUnion.2 ⟨n, fun i ↦ ?_⟩
    by_cases hi : Irrational (x i)
    · exact .inl hi
    · exact .inr (x.property.2 hi hj ▸ hq.symm)
  · let S : Set ℝ := {t | Irrational t ∨ t = e n}
    have hS : ZeroDimensionalSpace S := by
      refine zeroDimensional_of_dense_compl (dense_iff_inter_open.2 fun U hU ⟨t, ht⟩ ↦ ?_)
      obtain ⟨c, d, hcd, h⟩ := mem_nhds_iff_exists_Ioo_subset.1 (hU.mem_nhds ht)
      obtain ⟨p, h1, h2⟩ := exists_rat_btwn (hcd.1.trans hcd.2)
      obtain ⟨q, h3, h4⟩ := exists_rat_btwn h2
      by_cases hp : p = e n
      · refine ⟨q, h ⟨h1.trans h3, h4⟩, ?_⟩
        rintro (h | h)
        · exact q.not_irrational h
        · exact h3.ne (by rw [hp, h])
      · refine ⟨p, h ⟨h1, h2⟩, ?_⟩
        rintro (h | h)
        · exact p.not_irrational h
        · exact hp (Rat.cast_injective h)
    have : ZeroDimensionalSpace (κ → S) := by
      refine .of_isTopologicalBasis ?_ (isTopologicalBasis_pi fun _ ↦ isTopologicalBasis_isClopen)
      rintro _ ⟨s, F, hs, rfl⟩
      rw [Set.pi_def]
      exact isClopen_biInter_finset fun i hi ↦ (hs i hi).preimage (continuous_apply i)
    let f (x : {x : RationalCurve κ | ∀ j, Irrational (x j) ∨ x j = e n}) (j : κ) : S :=
      ⟨x.val j, x.property j⟩
    have hg : IsInducing fun (y : κ → S) j ↦ (y j : ℝ) :=
      .piMap fun _ ↦ .subtypeVal
    refine zeroDimensionalSpace_of_isInducing (f := f) (.of_comp ?_ hg.continuous ?_)
    · exact continuous_pi fun j ↦ Continuous.subtype_mk
        ((continuous_coord j).comp continuous_subtypeVal) _
    · exact isEmbedding_val.isInducing.comp .subtypeVal

instance frechetUrysohnSpace : FrechetUrysohnSpace (RationalCurve κ) := by
  let f (x : RationalCurve κ) : sigmaProduct κ (Multiplicative ℝ) :=
    ⟨fun j ↦ .ofAdd (x j - √2), x.property.1.mono (s₂ := {j | x j ≠ √2}) fun j hj (h : x j = √2) ↦
      hj (by simp [h])⟩
  have hf : IsInducing f := by
    let g (x : sigmaProduct κ (Multiplicative ℝ)) (j : κ) : ℝ := (x.val j).toAdd + √2
    refine .of_comp (g := g) ?_ ?_ ?_
    · exact Continuous.subtype_mk (continuous_pi fun j ↦
        continuous_ofAdd.comp ((continuous_coord j).sub continuous_const)) _
    · exact continuous_pi fun j ↦ (continuous_toAdd.comp
        ((continuous_apply j).comp continuous_subtypeVal)).add continuous_const
    · have : g ∘ f = Subtype.val := funext fun x ↦ funext fun j ↦ by simp [f, g]
      exact this ▸ isEmbedding_val.isInducing
  exact hf.frechetUrysohnSpace

/-- The points supported in a fixed countable set form a second-countable subspace. -/
private theorem secondCountable {J : Set κ} (hJ : J.Countable) :
    SecondCountableTopology {x : RationalCurve κ | ∀ j ∉ J, x j = √2} := by
  classical
  have := hJ.to_subtype
  let f (x : {x : RationalCurve κ | ∀ j ∉ J, x j = √2}) (j : J) : ℝ := x.val j
  let g (y : J → ℝ) (j : κ) : ℝ := if h : j ∈ J then y ⟨j, h⟩ else √2
  have hg : Continuous g := continuous_pi fun j ↦ by
    by_cases h : j ∈ J
    · simpa [g, h] using continuous_apply (⟨j, h⟩ : J)
    · simpa [g, h] using continuous_const
  have hf : Continuous f :=
    continuous_pi fun j ↦ (continuous_coord j.val).comp continuous_subtypeVal
  refine (IsInducing.of_comp (g := g) hf hg ?_).secondCountableTopology
  have : g ∘ f = Subtype.val ∘ Subtype.val := funext fun x ↦ funext fun j ↦ by
    change (if h : j ∈ J then x.val j else √2) = x.val j
    by_cases h : j ∈ J
    · simp [h]
    · simpa [h] using (x.property j h).symm
  exact this ▸ isEmbedding_val.isInducing.comp .subtypeVal

instance alpha_four : Alpha.Space .four (RationalCurve κ) := by
  refine .of_countable_subspaces fun S hS ↦ ⟨{x | ∀ j ∉ ⋃ y ∈ S, {j | y j ≠ √2}, x j = √2},
    fun x hx j hj ↦ ?_, ?_⟩
  · by_contra h
    exact hj (mem_iUnion₂.2 ⟨x, hx, h⟩)
  · have := secondCountable (κ := κ) (hS.biUnion fun y _ ↦ y.property.1)
    infer_instance

end RationalCurve

end TopologyByExample

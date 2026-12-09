/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpIntervalPseudocompact.Defs

/-!
# Basic facts about `C_p(X, [0, 1])` and its evaluation maps into tori

For a Tychonoff space `X`, write `C = C_p(X, [0, 1])` with the topology of pointwise convergence.
This file proves the following standard facts.

* `exists_cp_eq_on_finset`: every function from a finite subset of `X` to `[0, 1]` is the
  restriction of a member of `C`.
* `angleMap A : C → 𝕋^A`, `f ↦ (2π f(a))_(a ∈ A)`, is continuous (`continuous_angleMap`), where
  `𝕋 = ℝ / 2πℤ` is the circle group.
* `nonempty_interior_closure_angleMap`: if `S` is dense in `C`, then for every open `O` meeting
  `S` the image `angleMap A '' (O ∩ S)` is somewhere dense in `𝕋^A`; and
  `dense_angleMap_image`: the image of `S` is dense.
* `exists_cp_eq_on_of_forall_angle`: if every point of `𝕋^A` is a difference of two points of
  `angleMap A '' C`, then every function `A → [0, 1]` is the restriction of a member of `C`.
* `C` is a regular space.

These facts were written up by the agents (they are not claimed as new) to replace a step of
the proof of Theorem 4.3 of A. V. Osipov, arXiv:2610.04487v1 (preprint), whose cited source
(V. V. Tkachuk, RACSAM 115 (2021), Theorem 3.3) was not read. Using the circle group, in which
translations are homeomorphisms, replaces Osipov's translation argument inside `[0, 1]^A`; the
map of `[0, 1]` onto the circle itself appears in Osipov's proof of another implication of the
same theorem.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter Topology

namespace TopologyByExample.CpIntervalPseudocompact

open OpenProblems.QagtPartQ3

variable {X : Type} [TopologicalSpace X]

/-! ### Finite interpolation -/

/-- In a Tychonoff space, every function from a finite set of points to `[0, 1]` is the
restriction of a continuous function `X → [0, 1]`. -/
theorem exists_cp_eq_on_finset [T35Space X] (F : Finset X) (v : X → Icc (0 : ℝ) 1) :
    ∃ f : CpUnitInterval X, ∀ x ∈ F, f.val x = v x := by
  classical
  have hsep : ∀ x : X, ∃ g : X → ℝ, Continuous g ∧
      (x ∈ F → g x = 1 ∧ ∀ y ∈ F, y ≠ x → g y = 0) := by
    intro x
    by_cases hx : x ∈ F
    · have hK : IsClosed ((F.erase x : Finset X) : Set X) := (F.erase x).finite_toSet.isClosed
      have hxK : x ∉ ((F.erase x : Finset X) : Set X) := by simp
      obtain ⟨g, hg, hgx, hgK⟩ := CompletelyRegularSpace.completely_regular x _ hK hxK
      refine ⟨fun y ↦ 1 - (g y : ℝ), continuous_const.sub (continuous_subtypeVal.comp hg),
        fun _ ↦ ⟨by simp [hgx], fun y hy hyx ↦ ?_⟩⟩
      have : g y = 1 := hgK (by simp [hyx, hy])
      simp [this]
    · exact ⟨fun _ ↦ 0, continuous_const, fun h ↦ absurd h hx⟩
  choose g hgc hg using hsep
  let s : X → ℝ := fun y ↦ ∑ x ∈ F, (v x : ℝ) * g x y
  have hs : Continuous s :=
    continuous_finsetSum _ fun x _ ↦ continuous_const.mul (hgc x)
  have hsv : ∀ y ∈ F, s y = v y := by
    intro y hy
    simp only [s]
    rw [Finset.sum_eq_single y]
    · simp [(hg y hy).1]
    · intro x hx hxy
      simp [(hg x hx).2 y hy (Ne.symm hxy)]
    · intro h
      exact absurd hy h
  refine ⟨⟨fun y ↦ projIcc 0 1 zero_le_one (s y), continuous_projIcc.comp hs⟩, ?_⟩
  intro x hx
  simp only
  rw [hsv x hx, projIcc_val]

/-! ### The evaluation maps into tori -/

/-- The evaluation map `C_p(X, [0, 1]) → 𝕋^A`, `f ↦ (2π f(a))_(a ∈ A)`. -/
def angleMap (A : Set X) (f : CpUnitInterval X) : A → Real.Angle := fun a ↦ angleOf (f.val a)

/-- The map `r ↦ 2πr` from `ℝ` to the circle `ℝ / 2πℤ`. -/
def realAngle (r : ℝ) : Real.Angle := ((2 * Real.pi * r : ℝ) : Real.Angle)

/-- `angleOf` is `realAngle` on the underlying real number. -/
theorem angleOf_eq_realAngle (x : Icc (0 : ℝ) 1) : angleOf x = realAngle x.val := rfl

/-- The map `r ↦ 2πr` into the circle is continuous. -/
theorem continuous_realAngle : Continuous realAngle :=
  Real.Angle.continuous_coe.comp (continuous_const.mul continuous_id)

/-- The map `r ↦ 2πr` into the circle is open. -/
theorem isOpenMap_realAngle : IsOpenMap realAngle := by
  have h1 : IsOpenMap ((↑) : ℝ → Real.Angle) :=
    QuotientAddGroup.isOpenMap_coe (N := AddSubgroup.zmultiples (2 * Real.pi))
  exact h1.comp (Homeomorph.mulLeft₀ (2 * Real.pi) Real.two_pi_pos.ne').isOpenMap

/-- The map `angleOf : [0, 1] → 𝕋` is continuous. -/
theorem continuous_angleOf : Continuous angleOf :=
  continuous_realAngle.comp continuous_subtypeVal

/-- The evaluation map `angleMap A` is continuous. -/
theorem continuous_angleMap (A : Set X) : Continuous (angleMap A) :=
  continuous_pi fun a ↦ continuous_angleOf.comp
    ((continuous_apply (a : X)).comp continuous_subtypeVal)

/-- Every angle is `2πx` for some `x ∈ [0, 1]`. -/
theorem exists_angleOf_eq (θ : Real.Angle) : ∃ x : Icc (0 : ℝ) 1, angleOf x = θ := by
  have hpi := Real.pi_pos
  have h1 := Real.Angle.neg_pi_lt_toReal θ
  have h2 := Real.Angle.toReal_le_pi θ
  by_cases hneg : θ.toReal < 0
  · refine ⟨⟨θ.toReal / (2 * Real.pi) + 1, ?_, ?_⟩, ?_⟩
    · rw [← sub_nonneg]
      have : -(1 / 2 : ℝ) < θ.toReal / (2 * Real.pi) := by
        rw [lt_div_iff₀ (by positivity)]; linarith
      linarith
    · have : θ.toReal / (2 * Real.pi) < 0 := div_neg_of_neg_of_pos hneg (by positivity)
      linarith
    · simp only [angleOf]
      rw [mul_add, mul_div_cancel₀ _ (by positivity), mul_one, Real.Angle.coe_add,
        Real.Angle.coe_two_pi, add_zero, Real.Angle.coe_toReal]
  · push Not at hneg
    refine ⟨⟨θ.toReal / (2 * Real.pi), div_nonneg hneg (by positivity), ?_⟩, ?_⟩
    · rw [div_le_one (by positivity)]; linarith
    · simp only [angleOf]
      rw [mul_div_cancel₀ _ (by positivity), Real.Angle.coe_toReal]

/-! ### Somewhere density of the images of dense sets -/

/-- Inside a neighbourhood of a point of `[0, 1]` there is a nonempty open set of reals contained
in `[0, 1]`. -/
theorem exists_open_subset_of_mem_nhds {p : Icc (0 : ℝ) 1} {t : Set (Icc (0 : ℝ) 1)}
    (ht : t ∈ 𝓝 p) : ∃ J : Set ℝ, IsOpen J ∧ J.Nonempty ∧ J ⊆ Icc 0 1 ∧
      ∀ q : Icc (0 : ℝ) 1, q.val ∈ J → q ∈ t := by
  rw [mem_nhds_subtype] at ht
  obtain ⟨u, hu, hut⟩ := ht
  refine ⟨interior u ∩ Ioo 0 1, isOpen_interior.inter isOpen_Ioo, ?_,
    inter_subset_right.trans Ioo_subset_Icc_self,
    fun q hq ↦ hut (show q.val ∈ u from interior_subset hq.1)⟩
  have hp : p.val ∈ closure (Ioo (0 : ℝ) 1) := by
    rw [closure_Ioo zero_ne_one]; exact p.property
  exact mem_closure_iff_nhds.mp hp _ (interior_mem_nhds.mpr hu)

/-- The key density lemma: for finitely many points `i ∈ I` and nonempty open sets `J i ⊆ [0, 1]`,
the angle images of the members `h` of a dense set with `h i ∈ J i` for `i ∈ I` are dense in the
open set of points of `𝕋^A` whose coordinates at `i ∈ I ∩ A` lie in `2π J i`. -/
theorem pi_subset_closure_angleMap [T35Space X] {S : Set (CpUnitInterval X)} (hS : Dense S)
    (A : Set X) {I : Set X} (hI : I.Finite) (J : X → Set ℝ) (hJo : ∀ i ∈ I, IsOpen (J i))
    (hJn : ∀ i ∈ I, (J i).Nonempty) (hJI : ∀ i ∈ I, J i ⊆ Icc 0 1) :
    (Subtype.val ⁻¹' I : Set A).pi (fun a ↦ realAngle '' J a) ⊆
      closure (angleMap A '' {h ∈ S | ∀ i ∈ I, (h.val i).val ∈ J i}) := by
  classical
  intro y hy
  rw [mem_closure_iff_nhds]
  intro N hN
  rw [nhds_pi, Filter.mem_pi] at hN
  obtain ⟨G, hG, s, hs, hGN⟩ := hN
  -- choose the target values
  have hv : ∀ x : X, ∃ w : Icc (0 : ℝ) 1, (x ∈ I → w.val ∈ J x) ∧
      ∀ hA : x ∈ A, (x ∈ I ∨ (⟨x, hA⟩ : A) ∈ G) → angleOf w = y ⟨x, hA⟩ := by
    intro x
    by_cases hxI : x ∈ I
    · by_cases hxA : x ∈ A
      · obtain ⟨r, hrJ, hr⟩ := hy ⟨x, hxA⟩ hxI
        exact ⟨⟨r, hJI x hxI hrJ⟩, fun _ ↦ hrJ, fun _ _ ↦ hr⟩
      · obtain ⟨r, hrJ⟩ := hJn x hxI
        exact ⟨⟨r, hJI x hxI hrJ⟩, fun _ ↦ hrJ, fun hA ↦ absurd hA hxA⟩
    · by_cases hxA : x ∈ A
      · obtain ⟨w, hw⟩ := exists_angleOf_eq (y ⟨x, hxA⟩)
        exact ⟨w, fun h ↦ absurd h hxI, fun _ _ ↦ hw⟩
      · exact ⟨0, fun h ↦ absurd h hxI, fun hA ↦ absurd hA hxA⟩
  choose v hvI hvA using hv
  have hfin : (I ∪ Subtype.val '' G).Finite := hI.union (hG.image _)
  obtain ⟨f, hf⟩ := exists_cp_eq_on_finset hfin.toFinset v
  -- the neighbourhood of `f` cut out by the constraints
  let U : Set (CpUnitInterval X) :=
    (⋂ i ∈ I, {h | (h.val i).val ∈ J i}) ∩ (⋂ a ∈ G, {h | angleMap A h a ∈ s a})
  have hU : U ∈ 𝓝 f := by
    refine inter_mem ((biInter_mem hI).mpr fun i hi ↦ ?_) ((biInter_mem hG).mpr fun a ha ↦ ?_)
    · have hc : Continuous fun h : CpUnitInterval X ↦ (h.val i).val :=
        continuous_subtypeVal.comp ((continuous_apply i).comp continuous_subtypeVal)
      refine hc.continuousAt.preimage_mem_nhds ((hJo i hi).mem_nhds ?_)
      rw [hf i (by simp [hi])]
      exact hvI i hi
    · refine ((continuous_apply a).comp (continuous_angleMap A)).continuousAt.preimage_mem_nhds
        ?_
      have : angleMap A f a = y a := by
        simp only [angleMap]
        rw [hf a (by simp [ha])]
        exact hvA a a.property (Or.inr ha)
      simp only [Function.comp_apply]
      rw [this]
      exact hs a
  obtain ⟨h, hhU, hhS⟩ := mem_closure_iff_nhds.mp (hS f) U hU
  refine ⟨angleMap A h, hGN fun a ha ↦ ?_, h, ⟨hhS, fun i hi ↦ ?_⟩, rfl⟩
  · exact (mem_iInter₂.mp hhU.2) a ha
  · exact (mem_iInter₂.mp hhU.1) i hi

/-- If `S` is dense in `C_p(X, [0, 1])` and an open set `O` meets `S`, then the image of `O ∩ S`
in `𝕋^A` is somewhere dense. -/
theorem nonempty_interior_closure_angleMap [T35Space X] {S : Set (CpUnitInterval X)}
    (hS : Dense S) (A : Set X) {O : Set (CpUnitInterval X)} (hO : IsOpen O)
    (hOS : (O ∩ S).Nonempty) : (interior (closure (angleMap A '' (O ∩ S)))).Nonempty := by
  classical
  obtain ⟨f₀, hf₀O, -⟩ := hOS
  have hO' : O ∈ 𝓝 f₀ := hO.mem_nhds hf₀O
  obtain ⟨P, hP, hPO⟩ := (mem_nhds_induced Subtype.val f₀ O).mp hO'
  rw [nhds_pi, Filter.mem_pi] at hP
  obtain ⟨I, hI, t, ht, hIP⟩ := hP
  have hJ : ∀ i : X, ∃ J : Set ℝ, IsOpen J ∧ J.Nonempty ∧ J ⊆ Icc 0 1 ∧
      ∀ q : Icc (0 : ℝ) 1, q.val ∈ J → q ∈ t i := fun i ↦ exists_open_subset_of_mem_nhds (ht i)
  choose J hJo hJn hJI hJt using hJ
  have hsub := pi_subset_closure_angleMap hS A hI J (fun i _ ↦ hJo i) (fun i _ ↦ hJn i)
    (fun i _ ↦ hJI i)
  have hmono : {h ∈ S | ∀ i ∈ I, (h.val i).val ∈ J i} ⊆ O ∩ S :=
    fun h hh ↦ ⟨hPO (hIP fun i hi ↦ hJt i _ (hh.2 i hi)), hh.1⟩
  have hopen : IsOpen ((Subtype.val ⁻¹' I : Set A).pi (fun a ↦ realAngle '' J a)) :=
    isOpen_set_pi (hI.preimage Subtype.val_injective.injOn)
      fun a _ ↦ isOpenMap_realAngle _ (hJo a)
  have hne : ((Subtype.val ⁻¹' I : Set A).pi (fun a ↦ realAngle '' J a)).Nonempty :=
    ⟨fun a ↦ realAngle (hJn a).some, fun a _ ↦ ⟨_, (hJn a).some_mem, rfl⟩⟩
  obtain ⟨y, hy⟩ := hne
  exact ⟨y, interior_maximal (hsub.trans (closure_mono (image_mono hmono))) hopen hy⟩

/-- If `S` is dense in `C_p(X, [0, 1])`, then its image in `𝕋^A` is dense. -/
theorem dense_angleMap_image [T35Space X] {S : Set (CpUnitInterval X)} (hS : Dense S)
    (A : Set X) : Dense (angleMap A '' S) := by
  have h := pi_subset_closure_angleMap hS A (I := ∅) finite_empty (fun _ ↦ univ)
    (fun i hi ↦ absurd hi (notMem_empty i)) (fun i hi ↦ absurd hi (notMem_empty i))
    (fun i hi ↦ absurd hi (notMem_empty i))
  intro y
  refine closure_mono (image_mono (sep_subset _ _)) (h ?_)
  intro a ha
  exact absurd ha (notMem_empty _)

/-! ### Extraction of an extension from differences of angles -/

/-- If every point of `𝕋^A` is the difference of two points of the image of `angleMap A`, then
every function `A → [0, 1]` is the restriction of a continuous function `X → [0, 1]`. -/
theorem exists_cp_eq_on_of_forall_angle (A : Set X)
    (h : ∀ u : A → Real.Angle, ∃ g₁ g₂ : CpUnitInterval X,
      ∀ a : A, angleMap A g₁ a = u a + angleMap A g₂ a)
    (s : X → Icc (0 : ℝ) 1) : ∃ f : CpUnitInterval X, ∀ x ∈ A, f.val x = s x := by
  obtain ⟨g₁, g₂, hg⟩ := h fun a ↦ ((Real.arccos (1 - 2 * (s a : ℝ)) : ℝ) : Real.Angle)
  let c : X → ℝ := fun x ↦ (1 - Real.cos (2 * Real.pi * ((g₁.val x : ℝ) - g₂.val x))) / 2
  have hc : Continuous c := by
    have h1 : Continuous fun x ↦ (g₁.val x : ℝ) := continuous_subtypeVal.comp g₁.property
    have h2 : Continuous fun x ↦ (g₂.val x : ℝ) := continuous_subtypeVal.comp g₂.property
    exact (continuous_const.sub (Real.continuous_cos.comp
      (continuous_const.mul (h1.sub h2)))).div_const _
  have hmem : ∀ x, c x ∈ Icc (0 : ℝ) 1 := by
    intro x
    have := Real.neg_one_le_cos (2 * Real.pi * ((g₁.val x : ℝ) - g₂.val x))
    have := Real.cos_le_one (2 * Real.pi * ((g₁.val x : ℝ) - g₂.val x))
    constructor <;> simp only [c] <;> linarith
  refine ⟨⟨fun x ↦ ⟨c x, hmem x⟩, hc.subtype_mk _⟩, fun x hx ↦ ?_⟩
  have hgx := hg ⟨x, hx⟩
  simp only [angleMap, angleOf] at hgx
  have hcos : Real.cos (2 * Real.pi * ((g₁.val x : ℝ) - g₂.val x)) = 1 - 2 * (s x : ℝ) := by
    have := congrArg Real.Angle.cos (eq_sub_of_add_eq hgx.symm)
    rw [← Real.Angle.coe_sub, Real.Angle.cos_coe, Real.Angle.cos_coe, ← mul_sub] at this
    rw [← this, Real.cos_arccos]
    · linarith [(s x).property.2]
    · linarith [(s x).property.1]
  apply Subtype.ext
  simp only [c, hcos]
  ring

/-! ### Regularity -/

/-- `C_p(X, [0, 1])` is a regular space. -/
instance : RegularSpace (CpUnitInterval X) := inferInstance

end TopologyByExample.CpIntervalPseudocompact

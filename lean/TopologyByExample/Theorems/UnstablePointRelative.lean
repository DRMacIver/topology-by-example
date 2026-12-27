/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homotopy.Contractible
public import TopologyByExample.Theorems.RelativeHomotopyClasses
public import TopologyByExample.Theorems.SparseTwin005
public import TopologyByExample.Theorems.UnstablePoint
import Mathlib.Tactic.TypeStar

/-!
# Relative homotopy classes under puncturing

Avoidance for maps of a cylinder supplies both surjectivity and
injectivity on homotopy classes. A function vanishing on a given
zero set keeps the homotopies fixed there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.UnstablePoint

open scoped unitInterval

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {a : X}


open ZeroSets

/-- Every map on the cylinder over the source admits an instantaneous
deformation off the specified point. -/
def AvoidsOnCylinder (a : X) (Y : Type*) [TopologicalSpace Y] : Prop :=
  ∀ f : C(Y × I, X), ∃ G : C((Y × I) × I, X), (∀ w, G (w, 0) = f w) ∧
    ∀ w (t : I), 0 < (t : ℝ) → G (w, t) ≠ a

/-- A push avoiding the point at all positive times is precisely
avoidance for cylinders on the source space itself. -/
theorem instantPush_iff_cylinder : InstantPush a ↔ AvoidsOnCylinder a X := by
  constructor
  · rintro ⟨H, hc, h₀, hp⟩ f
    exact ⟨⟨fun w ↦ H (f w.1, w.2),
      hc.comp ((f.continuous.comp continuous_fst).prodMk continuous_snd)⟩,
      fun w ↦ h₀ _, fun _ _ h ↦ hp _ _ h⟩
  intro h
  obtain ⟨G, h₀, hp⟩ := h ⟨Prod.fst, continuous_fst⟩
  exact ⟨fun w ↦ G ((w.1, 0), w.2),
    G.continuous.comp ((continuous_fst.prodMk continuous_const).prodMk continuous_snd),
    fun x ↦ h₀ _, fun x t ht ↦ hp _ t ht⟩

/-- The punctured space. -/
abbrev Punctured (a : X) := ↥({a}ᶜ : Set X)

/-- Inclusion after removing a point. -/
def incl (a : X) : C(Punctured a, X) := ⟨Subtype.val, continuous_subtypeVal⟩

private theorem zero_time {S : Set Y} (hs : IsZeroSet S) :
    ∃ u : C(Y, I), ∀ y, u y = 0 ↔ y ∈ S := by
  obtain ⟨f, hf, rfl⟩ := hs
  let u : Y → I := fun y ↦ ⟨min |f y| 1, le_min (abs_nonneg _) zero_le_one, min_le_right _ _⟩
  refine ⟨⟨u, (hf.abs.min continuous_const).subtype_mk _⟩, fun y ↦ ?_⟩
  change u y = 0 ↔ f y = 0
  constructor
  · intro h
    apply abs_eq_zero.mp
    have hh : min |f y| 1 = 0 := congrArg Subtype.val h
    exact le_antisymm ((min_le_iff.mp hh.le).resolve_right (not_le.mpr zero_lt_one)) (abs_nonneg _)
  intro h
  exact Subtype.ext (by simp [u, h])

/-- Every map missing the removed point on a zero set deforms relative
to that set into the punctured space. -/
theorem AvoidsOnCylinder.exists_homotopicRel (h : AvoidsOnCylinder a Y)
    {S : Set Y} (hs : IsZeroSet S) (f : C(Y, X)) (hf : ∀ y ∈ S, f y ≠ a) :
    ∃ g : C(Y, Punctured a), f.HomotopicRel ((incl a).comp g) S := by
  obtain ⟨u, hu⟩ := zero_time hs
  obtain ⟨G, h₀, hp⟩ := h ⟨fun w ↦ f w.1, f.continuous.comp continuous_fst⟩
  have hz (y) : G ((y, 0), 0) = f y := h₀ _
  have hm (y) : G ((y, 0), u y) ≠ a := by
    by_cases he : u y = 0
    · rw [he, hz]
      exact hf y ((hu y).mp he)
    exact hp _ _ (unitInterval.pos_iff_ne_zero.mpr he)
  let g : C(Y, Punctured a) :=
    ⟨fun y ↦ ⟨G ((y, 0), u y), hm y⟩,
      (G.continuous.comp ((continuous_id.prodMk continuous_const).prodMk
        u.continuous)).subtype_mk _⟩
  refine ⟨g, ⟨{
    toFun := fun z ↦ G ((z.2, 0), z.1 * u z.2)
    continuous_toFun := G.continuous.comp ((continuous_snd.prodMk continuous_const).prodMk
      (continuous_fst.mul (u.continuous.comp continuous_snd)))
    map_zero_left := fun y ↦ by simp only [zero_mul, hz]
    map_one_left := fun y ↦ by simp only [one_mul]; rfl
    prop' := ?_ }⟩⟩
  intro t y hy
  change G ((y, 0), t * u y) = _
  rw [(hu _).mpr hy, mul_zero, hz]

/-- A homotopy relative to a zero set can be taken in the punctured space
when its two ends already miss the point. -/
theorem AvoidsOnCylinder.homotopicRel_iff (h : AvoidsOnCylinder a Y)
    {S : Set Y} (hs : IsZeroSet S) (f g : C(Y, Punctured a)) :
    f.HomotopicRel g S ↔ ((incl a).comp f).HomotopicRel ((incl a).comp g) S := by
  refine ⟨fun hh ↦ hh.comp_continuousMap _, ?_⟩
  rintro ⟨H⟩
  obtain ⟨u, hu⟩ := zero_time hs
  obtain ⟨G, h₀, hp⟩ := h ⟨fun w ↦ H (w.2, w.1), H.continuous.comp continuous_swap⟩
  let v (z : I × Y) := z.1 * unitInterval.symm z.1 * u z.2
  have hv : Continuous v :=
    (continuous_fst.mul (unitInterval.continuous_symm.comp continuous_fst)).mul
      (u.continuous.comp continuous_snd)
  let F (z : I × Y) := G ((z.2, z.1), v z)
  have he (t : I) (y) (ht : v (t, y) = 0) : F (t, y) = H (t, y) := by
    change G ((y, t), v (t, y)) = _
    rw [ht]
    exact h₀ _
  have hf (y) : F (0, y) = (f y).val :=
    (he 0 y (by simp [v])).trans (H.apply_zero _)
  have hg (y) : F (1, y) = (g y).val :=
    (he 1 y (by simp [v])).trans (H.apply_one _)
  have hrel (t : I) (y) (hy : y ∈ S) : F (t, y) = (f y).val :=
    (he t y (by simp [v, (hu y).mpr hy])).trans (H.eq_fst t hy)
  have hm (z : I × Y) : F z ≠ a := by
    by_cases ht : v z = 0
    · obtain ⟨t, y⟩ := z
      simp only [v, mul_eq_zero, unitInterval.symm_eq_zero, hu] at ht
      rcases ht with (rfl | rfl) | hy
      · rw [hf]
        exact (f y).property
      · rw [hg]
        exact (g y).property
      rw [hrel _ _ hy]
      exact (f y).property
    exact hp _ _ (unitInterval.pos_iff_ne_zero.mpr ht)
  exact ⟨{
    toFun := fun z ↦ ⟨F z, hm z⟩
    continuous_toFun := (G.continuous.comp (continuous_swap.prodMk hv)).subtype_mk _
    map_zero_left := fun y ↦ Subtype.ext (hf y)
    map_one_left := fun y ↦ Subtype.ext (hg y)
    prop' := fun t y hy ↦ Subtype.ext (hrel t y hy) }⟩

/-- The inclusion detects free homotopy on maps from the given source. -/
theorem AvoidsOnCylinder.homotopic_iff (h : AvoidsOnCylinder a Y)
    (f g : C(Y, Punctured a)) :
    f.Homotopic g ↔ ((incl a).comp f).Homotopic ((incl a).comp g) := by
  simpa only [ContinuousMap.homotopicRel_empty] using h.homotopicRel_iff isZeroSet_empty f g

/-- If the original space contracts, all maps of the given source to its
punctured space are homotopic. -/
theorem AvoidsOnCylinder.homotopic [ContractibleSpace X] (h : AvoidsOnCylinder a Y)
    (f g : C(Y, Punctured a)) : f.Homotopic g := by
  apply (h.homotopic_iff f g).mpr
  obtain ⟨x, hx⟩ := id_nullhomotopic X
  have h₁ : ((incl a).comp f).Homotopic (ContinuousMap.const _ x) :=
    hx.comp (ContinuousMap.Homotopic.refl ((incl a).comp f))
  exact h₁.trans (hx.comp (ContinuousMap.Homotopic.refl ((incl a).comp g))).symm

/-- Nullhomotopy in a nonempty punctured contractible space. -/
theorem AvoidsOnCylinder.nullhomotopic [ContractibleSpace X] [Nonempty (Punctured a)]
    (h : AvoidsOnCylinder a Y) (f : C(Y, Punctured a)) : f.Nullhomotopic :=
  ⟨Classical.arbitrary _, h.homotopic f _⟩

open RelativeHomotopy

/-- For every set of prescribed boundary values off the removed point,
inclusion induces a bijection on relative homotopy classes of extensions.
The boundary need only be a zero set. -/
theorem AvoidsOnCylinder.bijective (h : AvoidsOnCylinder a Y)
    {S : Set Y} (hs : IsZeroSet S) (b : S → Punctured a) :
    Function.Bijective (RelativeHomotopy.map (incl a) b) := by
  constructor
  · intro x y
    refine Quotient.inductionOn₂ x y (fun f g he ↦ ?_)
    apply (project_eq_iff (f := f) (g := g)).mpr
    apply (h.homotopicRel_iff hs _ _).mpr
    exact (project_eq_iff (f := mapExtension (incl a) f)
      (g := mapExtension (incl a) g)).mp he
  intro y
  refine Quotient.inductionOn y (fun f ↦ ?_)
  have hm (x) (hx : x ∈ S) : f.val x ≠ a := by
    rw [show f.val x = (b ⟨x, hx⟩).val from f.property ⟨x, hx⟩]
    exact (b _).property
  obtain ⟨g, hg⟩ := h.exists_homotopicRel hs f.val hm
  let g' : Extension b := ⟨g, fun x ↦ Subtype.ext
    ((hg.fst_eq_snd x.property).symm.trans (f.property x))⟩
  exact ⟨project g', (project_eq_iff (f := mapExtension (incl a) g') (g := f)).mpr hg.symm⟩

end TopologyByExample.UnstablePoint

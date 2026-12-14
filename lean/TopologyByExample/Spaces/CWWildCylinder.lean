/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWCompactLandmarks

/-!
# A mapping cylinder over the interval

A concrete model using the height and the product of the height with the
parameter on the mapping interval. Away from height zero one recovers
the parameter by division. Vertical contraction retracts onto the base,
including over any open subset of the base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Function
open scoped unitInterval

namespace TopologyByExample.Wild

/-- The mapping cylinder in a cube. -/
def cylinder (f : C(I, I)) : Set (I × I × I) :=
  range (fun x : I ↦ (x, 0, 0)) ∪ range (fun p : I × I ↦ (f p.1, p.2, p.2 * p.1))

/-- The mapping cylinder of a continuous self-map of the interval. -/
abbrev Cylinder (f : C(I, I)) := ↥(cylinder f)

variable {f : C(I, I)}

instance (f : C(I, I)) : CompactSpace (Cylinder f) := by
  apply isCompact_iff_compactSpace.mp
  exact (isCompact_range (by fun_prop)).union (isCompact_range (by fun_prop))

/-- Projection to the base. -/
def proj (p : Cylinder f) : I := p.val.1

/-- Height above the base. -/
def ht (p : Cylinder f) : I := p.val.2.1

/-- The scaled parameter. -/
def coord (p : Cylinder f) : I := p.val.2.2

/-- The copy of the target interval in the cylinder. -/
def base (f : C(I, I)) (x : I) : Cylinder f := ⟨(x, 0, 0), Or.inl ⟨x, rfl⟩⟩

/-- The image of a point of the square. -/
def sheet (f : C(I, I)) (t h : I) : Cylinder f :=
  ⟨(f t, h, h * t), Or.inr ⟨(t, h), rfl⟩⟩

@[fun_prop]
theorem continuous_proj : Continuous (proj (f := f)) := continuous_subtypeVal.fst

@[fun_prop]
theorem continuous_ht : Continuous (ht (f := f)) := continuous_subtypeVal.snd.fst

@[fun_prop]
theorem continuous_coord : Continuous (coord (f := f)) := continuous_subtypeVal.snd.snd

@[fun_prop]
theorem continuous_base : Continuous (base f) := by unfold base; fun_prop

@[fun_prop]
theorem continuous_sheet : Continuous (fun p : I × I ↦ sheet f p.1 p.2) := by
  unfold sheet
  fun_prop

@[simp]
theorem sheet_zero (t : I) : sheet f t 0 = base f (f t) := by
  apply Subtype.ext
  simp [sheet, base]

/-- Points above height zero have a unique sheet coordinate. -/
theorem sheet_rep {p : Cylinder f} (hp : ht p ≠ 0) :
    ∃ t, p = sheet f t (ht p) := by
  obtain ⟨p, (⟨x, rfl⟩ | ⟨⟨x, y⟩, rfl⟩)⟩ := p
  · exact (hp rfl).elim
  · exact ⟨x, rfl⟩

/-- Points at height zero lie on the base. -/
theorem eq_base {p : Cylinder f} (hp : ht p = 0) : p = base f (proj p) := by
  obtain ⟨p, (⟨x, rfl⟩ | ⟨⟨x, y⟩, rfl⟩)⟩ := p
  · rfl
  · change y = 0 at hp
    subst y
    exact sheet_zero x

/-- Recover the parameter as a real number, with arbitrary value zero on the base. -/
def ratio (p : Cylinder f) : ℝ := (coord p).val / (ht p).val

theorem ratio_sheet {h : I} (hh : h ≠ 0) (t : I) :
    ratio (sheet f t h) = t.val := by
  change h.val * t.val / h.val = t.val
  exact mul_div_cancel_left₀ _ (fun k ↦ hh (Subtype.ext k))

theorem continuousOn_ratio : ContinuousOn (ratio (f := f)) {p | ht p ≠ 0} :=
  (continuous_subtypeVal.comp continuous_coord).continuousOn.div
    (continuous_subtypeVal.comp continuous_ht).continuousOn
    (fun _ hp h ↦ hp (Subtype.ext h))

/-- Scaling down the cylinder. -/
def scale (s : I) (p : Cylinder f) : Cylinder f :=
  ⟨(proj p, s * ht p, s * coord p), by
    by_cases hp : ht p = 0
    · rw [eq_base hp]
      exact Or.inl ⟨proj p, by simp [proj, ht, coord, base]⟩
    obtain ⟨t, ht'⟩ := sheet_rep hp
    rw [ht']
    exact Or.inr ⟨(t, s * ht p), by simp [sheet, proj, ht, coord, mul_assoc]⟩⟩

@[fun_prop]
theorem continuous_scale : Continuous (fun q : I × Cylinder f ↦ scale q.1 q.2) := by
  unfold scale
  fun_prop

@[simp]
theorem scale_zero (p : Cylinder f) : scale 0 p = base f (proj p) := by
  apply Subtype.ext
  simp [base, scale]

@[simp]
theorem scale_one (p : Cylinder f) : scale 1 p = p := by
  apply Subtype.ext
  simp [scale, proj, ht, coord]

/-- Contract the mapping cylinder down onto the base. -/
def equivBase (f : C(I, I)) : ContinuousMap.HomotopyEquiv (Cylinder f) I where
  toFun := ⟨proj, continuous_proj⟩
  invFun := ⟨base f, continuous_base⟩
  left_inv := ⟨{
    toFun := fun p ↦ scale p.1 p.2
    continuous_toFun := continuous_scale
    map_zero_left := fun p ↦ scale_zero p
    map_one_left := fun p ↦ scale_one p }⟩
  right_inv := ⟨ContinuousMap.Homotopy.refl _⟩

/-- Every such cylinder is contractible. -/
theorem contractible (f : C(I, I)) : ContractibleSpace (Cylinder f) :=
  (equivBase f).contractibleSpace_iff.mpr PolishSpaces.unitInterval_contractible

end TopologyByExample.Wild

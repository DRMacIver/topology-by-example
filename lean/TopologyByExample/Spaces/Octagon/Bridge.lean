/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homotopy.Contractible
public import Mathlib.Topology.CompactOpen
import Mathlib.Topology.UrysohnsLemma

/-!
# The double mapping cylinder of two maps of compact spaces

Use a separate constructor for each end and a third for the open cylinder.
The quotient topology lets us define maps by prescribing two end maps and a
homotopy on their common source.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon

variable {A X Y B Z W : Type} [TopologicalSpace A] [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace B] [TopologicalSpace Z] [TopologicalSpace W]

/-- Two ends joined by a cylinder, with end identifications prescribed by two maps. -/
inductive Bridge (f : C(A, X)) (g : C(A, Y)) where
  /-- The initial end. -/
  | left (x : X)
  /-- The final end. -/
  | right (y : Y)
  /-- An interior level. -/
  | mid (t : Ioo (0 : I) 1) (a : A)

namespace Bridge

variable (f : C(A, X)) (g : C(A, Y))

/-- The closed cylinder including its end identifications. -/
def line (t : I) (a : A) : Bridge f g :=
  if h₀ : t = 0 then left (f a)
  else if h₁ : t = 1 then right (g a)
  else mid ⟨t, lt_of_le_of_ne unitInterval.nonneg' (Ne.symm h₀),
    lt_of_le_of_ne unitInterval.le_one' h₁⟩ a

@[simp]
theorem line_zero (a : A) : line f g 0 a = left (f a) := by simp [line]

@[simp]
theorem line_one (a : A) : line f g 1 a = right (g a) := by simp [line]

@[simp]
theorem line_mid (t : Ioo (0 : I) 1) (a : A) : line f g t a = mid t a := by
  simp [line, t.property.1.ne', t.property.2.ne]

/-- Map from the disjoint union of the ends and the closed cylinder. -/
def glue : X ⊕ Y ⊕ I × A → Bridge f g :=
  Sum.elim left (Sum.elim right fun p ↦ line f g p.1 p.2)

instance : TopologicalSpace (Bridge f g) :=
  TopologicalSpace.coinduced (glue f g) inferInstance

theorem quotient : IsQuotientMap (glue f g) := by
  refine ⟨⟨rfl⟩, ?_⟩
  rintro (x | y | ⟨t, a⟩)
  · exact ⟨.inl x, rfl⟩
  · exact ⟨.inr (.inl y), rfl⟩
  · exact ⟨.inr (.inr (t, a)), line_mid f g t a⟩

instance [CompactSpace A] [CompactSpace X] [CompactSpace Y] : CompactSpace (Bridge f g) :=
  (quotient f g).surjective.compactSpace (quotient f g).continuous

/-- Initial end inclusion. -/
def first : C(X, Bridge f g) :=
  ⟨left, (quotient f g).continuous.comp continuous_inl⟩

/-- Final end inclusion. -/
def last : C(Y, Bridge f g) :=
  ⟨right, (quotient f g).continuous.comp (continuous_inr.comp continuous_inl)⟩

/-- Continuous map of the closed cylinder. -/
def tube : C(I × A, Bridge f g) :=
  ⟨fun p ↦ line f g p.1 p.2, (quotient f g).continuous.comp
    (continuous_inr.comp continuous_inr)⟩

@[simp] theorem first_apply (x : X) : first f g x = left x := rfl
@[simp] theorem last_apply (y : Y) : last f g y = right y := rfl
@[simp] theorem tube_apply (t : I) (a : A) : tube f g (t, a) = line f g t a := rfl

theorem continuous_iff (k : Bridge f g → Z) :
    Continuous k ↔ Continuous (fun x ↦ k (left x)) ∧ Continuous (fun y ↦ k (right y)) ∧
      Continuous (fun p : I × A ↦ k (line f g p.1 p.2)) := by
  rw [(quotient f g).continuous_iff, continuous_sum_dom, continuous_sum_dom]
  rfl

/-- Descend end maps connected by a compatible homotopy. -/
def desc (u : C(X, Z)) (v : C(Y, Z)) (h : C(I × A, Z))
    (h₀ : ∀ a, h (0, a) = u (f a)) (h₁ : ∀ a, h (1, a) = v (g a)) :
    C(Bridge f g, Z) where
  toFun
    | left x => u x
    | right y => v y
    | mid t a => h (t, a)
  continuous_toFun := by
    refine (continuous_iff _ _ _).mpr ⟨u.continuous, v.continuous, h.continuous.congr ?_⟩
    rintro ⟨t, a⟩
    by_cases h0 : t = 0
    · subst t
      rw [line_zero]
      exact h₀ a
    by_cases h1 : t = 1
    · subst t
      rw [line_one]
      exact h₁ a
    simp [line, h0, h1]

variable {f g}

section

variable {u : C(X, Z)} {v : C(Y, Z)} {h : C(I × A, Z)}
  {h₀ : ∀ a, h (0, a) = u (f a)} {h₁ : ∀ a, h (1, a) = v (g a)}

@[simp]
theorem desc_left (x : X) : desc f g u v h h₀ h₁ (left x) = u x := rfl

@[simp]
theorem desc_right (y : Y) : desc f g u v h h₀ h₁ (right y) = v y := rfl

@[simp]
theorem desc_mid (t : Ioo (0 : I) 1) (a : A) :
    desc f g u v h h₀ h₁ (mid t a) = h (t, a) := rfl

@[simp]
theorem desc_line (t : I) (a : A) :
    desc f g u v h h₀ h₁ (line f g t a) = h (t, a) := by
  by_cases h0 : t = 0
  · subst t
    rw [line_zero, desc_left, h₀]
  by_cases h1 : t = 1
  · subst t
    rw [line_one, desc_right, h₁]
  simp [line, h0, h1]

end

/-- The vertical coordinate. -/
def height : C(Bridge f g, I) :=
  desc f g (.const _ 0) (.const _ 1) .fst (fun _ ↦ rfl) (fun _ ↦ rfl)

@[simp] theorem height_left (x : X) : height (f := f) (g := g) (left x) = 0 := rfl
@[simp] theorem height_right (y : Y) : height (f := f) (g := g) (right y) = 1 := rfl
@[simp] theorem height_mid (t : Ioo (0 : I) 1) (a : A) :
    height (f := f) (g := g) (mid t a) = t := rfl
@[simp] theorem height_line (t : I) (a : A) : height (line f g t a) = t := by
  erw [height, desc_line]
  rfl

/-- Maps of the three input spaces commuting with the gluing maps induce a map. -/
def map {f' : C(B, Z)} {g' : C(B, W)} (l : C(X, Z)) (r : C(Y, W)) (k : C(A, B))
    (hl : ∀ a, l (f a) = f' (k a)) (hr : ∀ a, r (g a) = g' (k a)) :
    C(Bridge f g, Bridge f' g') :=
  desc f g ((first f' g').comp l) ((last f' g').comp r)
    ⟨fun p ↦ line f' g' p.1 (k p.2), (tube f' g').continuous.comp
      (continuous_fst.prodMk (k.continuous.comp continuous_snd))⟩
    (fun a ↦ (line_zero f' g' _).trans (congrArg left (hl a).symm))
    (fun a ↦ (line_one f' g' _).trans (congrArg right (hr a).symm))

section

variable {f' : C(B, Z)} {g' : C(B, W)} {l : C(X, Z)} {r : C(Y, W)} {k : C(A, B)}
  {hl : ∀ a, l (f a) = f' (k a)} {hr : ∀ a, r (g a) = g' (k a)}

@[simp] theorem map_left (x : X) : map l r k hl hr (left x) = left (l x) := rfl
@[simp] theorem map_right (y : Y) : map l r k hl hr (right y) = right (r y) := rfl
@[simp] theorem map_line (t : I) (a : A) :
    map l r k hl hr (line f g t a) = line f' g' t (k a) := by rw [map, desc_line]; rfl
@[simp] theorem map_mid (t : Ioo (0 : I) 1) (a : A) :
    map l r k hl hr (mid t a) = mid t (k a) := by rw [← line_mid, map_line, line_mid]

end


private theorem distinguish [CompactSpace Z] [T2Space Z] {x y : Z} (h : x ≠ y) :
    ∃ k : C(Z, ℝ), k x = 0 ∧ k y = 1 := by
  obtain ⟨k, hx, hy, -⟩ := exists_continuous_zero_one_of_isClosed isClosed_singleton
    isClosed_singleton (disjoint_singleton.mpr h)
  exact ⟨k, hx (mem_singleton _), hy (mem_singleton _)⟩

variable (f g)

private def test (u : C(X, ℝ)) (v : C(Y, ℝ)) (w : C(A, ℝ)) : C(Bridge f g, ℝ) :=
  desc f g u v
    ⟨fun p ↦ (1 - (p.1 : ℝ)) * u (f p.2) + (p.1 : ℝ) * v (g p.2) +
      (p.1 : ℝ) * (1 - (p.1 : ℝ)) * w p.2, by fun_prop⟩
    (fun a ↦ by simp) (fun a ↦ by simp)

instance [CompactSpace X] [CompactSpace Y] [CompactSpace A]
    [T2Space X] [T2Space Y] [T2Space A] : T2Space (Bridge f g) := by
  refine ⟨fun x y h ↦ ?_⟩
  by_cases he : height x = height y
  · cases x <;> cases y <;> simp only [height_left, height_right, height_mid] at he
    case left.left a b =>
      obtain ⟨k, hk, hl⟩ := distinguish (show a ≠ b by rintro rfl; exact h rfl)
      apply separated_by_continuous (test f g k 0 0).continuous
      change k a ≠ k b
      rw [hk, hl]
      exact zero_ne_one
    case left.right => exact (zero_ne_one he).elim
    case left.mid t a => exact (t.property.1.ne he).elim
    case right.left => exact (one_ne_zero he).elim
    case right.right a b =>
      obtain ⟨k, hk, hl⟩ := distinguish (show a ≠ b by rintro rfl; exact h rfl)
      apply separated_by_continuous (test f g 0 k 0).continuous
      change k a ≠ k b
      rw [hk, hl]
      exact zero_ne_one
    case right.mid t a => exact (t.property.2.ne' he).elim
    case mid.left t a _ => exact (t.property.1.ne' he).elim
    case mid.right t a _ => exact (t.property.2.ne he).elim
    case mid.mid t a s b =>
      obtain rfl := Subtype.ext he
      obtain ⟨k, hk, hl⟩ := distinguish (show a ≠ b by rintro rfl; exact h rfl)
      apply separated_by_continuous (test f g 0 0 k).continuous
      have h0 : 0 < (t.val : ℝ) := t.property.1
      have h1 : (t.val : ℝ) < 1 := t.property.2
      simpa [test, hk, hl] using (mul_pos h0 (sub_pos.mpr h1)).ne
  exact separated_by_continuous height.continuous he

end Bridge

end TopologyByExample.CWOctagon

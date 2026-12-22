/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionBookPages
public import TopologyByExample.Spaces.BouquetCore
public import Mathlib.Topology.Homotopy.Equiv

/-!
# Attaching a book to an arbitrary loop

First add a mapping cylinder to obtain an embedded wall circle. Then attach the
pages along the common radius and identify their tops with the foot of the wall.
Advancing the height by one moves all the pages into the wall. On the cylinder
we extend this motion by turning a fraction of a revolution proportional to height.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace ContinuousMap
open scoped unitInterval
noncomputable section
namespace TopologyByExample.IndependentProjection.Book

open Bouquet Fan.Space
variable {X : Type} [TopologicalSpace X] (f : C(Circle, X))

theorem circle_zero : unitToCircle 0 = 1 := by simp [unitToCircle]
theorem circle_one : unitToCircle 1 = 1 := by simp [unitToCircle, Circle.exp_two_pi]

/-- Parametrisation of the original loop on all levels of the cylinder. -/
def base : C(Circle × I, X) := ⟨fun p ↦ f p.1, f.continuous.comp continuous_fst⟩

/-- The mapping cylinder. -/
abbrev Collar := Attach (base f) {p | p.2 = 0}

/-- Horizontal circles in the cylinder. -/
def level (z : Circle) (r : I) : Collar f := Attach.join _ _ (z, r)

theorem level_zero (z : Circle) : level f z 0 = .old (f z) :=
  Attach.seam _ _ rfl

@[fun_prop] theorem continuous_level : Continuous (fun p : Circle × I ↦ level f p.1 p.2) :=
  Attach.continuous_join _ _

/-- The outer end of the cylinder parametrised by height on every page. -/
def rim : C(E × I, Collar f) :=
  ⟨fun p ↦ level f (unitToCircle p.2) 1,
    (continuous_level f).comp
      ((continuous_unitToCircle.comp continuous_snd).prodMk continuous_const)⟩

/-- The seam consists of the common radius and all top points. -/
def seam : Set (E × I) := {p | p.1 = hub ∨ p.2 = 1}

/-- The book on `f`. -/
abbrev Space := Attach (rim f) seam

/-- Include the whole cylinder. -/
def incl : C(Collar f, Space f) := ⟨Attach.old, Attach.continuous_old _ _⟩

/-- The distinguished circle in the book. -/
def wall (z : Circle) : Space f := incl f (level f z 1)

@[fun_prop] theorem continuous_wall : Continuous (wall f) :=
  (incl f).continuous.comp ((continuous_level f).comp
    (continuous_id.prodMk continuous_const))

/-- The page parametrisation. -/
def page (e : E) (r : I) : Space f := Attach.join _ _ (e, r)

theorem page_seam {e : E} {r : I} (h : e = hub ∨ r = 1) :
    page f e r = wall f (unitToCircle r) := Attach.seam _ _ h

@[fun_prop] theorem continuous_page : Continuous (fun p : E × I ↦ page f p.1 p.2) :=
  Attach.continuous_join _ _

theorem closed_seam : IsClosed seam :=
  (isClosed_eq continuous_fst continuous_const).union (isClosed_eq continuous_snd continuous_const)

instance [T2Space X] : T2Space (Collar f) :=
  Attach.t2 _ _ (isClosed_eq continuous_snd continuous_const)

instance [T2Space X] : T2Space (Space f) := Attach.t2 _ _ closed_seam

theorem dim [FiniteDimensionalSpace X] : FiniteDimensionalSpace (Space f) := by
  have := cylinder_dim
  have := pages_dim
  have : FiniteDimensionalSpace (Collar f) :=
    Attach.dim _ _ (isClosed_eq continuous_snd continuous_const)
  exact Attach.dim _ _ closed_seam

/-- Rotate the collar, keeping the attached end fixed. -/
def turn (u : I) : Collar f → Collar f :=
  Attach.paste Attach.old (fun p ↦ level f (p.1 * unitToCircle (p.2 * u)) p.2)

theorem turn_level (u : I) (z : Circle) (r : I) :
    turn f u (level f z r) = level f (z * unitToCircle (r * u)) r := by
  refine Attach.paste_join (f := Attach.old)
    (h := fun p : Circle × I ↦ level f (p.1 * unitToCircle (p.2 * u)) p.2) ?_ (z, r)
  rintro ⟨w, s⟩ (hs : s = 0)
  simp [hs, circle_zero, level_zero, base]

theorem continuous_turn : Continuous (fun p : I × Collar f ↦ turn f p.1 p.2) := by
  apply Attach.continuous_family (F := turn f)
  · exact (Attach.continuous_old _ _).comp continuous_snd
  · change Continuous (fun p : I × Circle × I ↦ turn f p.1 (level f p.2.1 p.2.2))
    simp only [turn_level]
    exact (continuous_level f).comp
      ((continuous_snd.fst.mul (continuous_unitToCircle.comp
        (continuous_snd.snd.mul continuous_fst))).prodMk continuous_snd.snd)

/-- After a full turn all pages have reached the wall. -/
def rolled : C(Space f, Collar f) :=
  ⟨Attach.paste (turn f 1) (rim f), by
    refine Attach.continuous_paste ?_
      ((continuous_turn f).comp (continuous_const.prodMk continuous_id)) (rim f).continuous
    rintro ⟨e, r⟩ _
    change level f (unitToCircle r) 1 = turn f 1 (level f (unitToCircle r) 1)
    rw [turn_level, one_mul, circle_one, mul_one]⟩

theorem rolled_page (e : E) (r : I) :
    rolled f (page f e r) = level f (unitToCircle r) 1 := by
  refine Attach.paste_join (f := turn f 1) (h := rim f) ?_ (e, r)
  rintro ⟨_, t⟩ _
  change level f (unitToCircle t) 1 = turn f 1 (level f (unitToCircle t) 1)
  rw [turn_level, one_mul, circle_one, mul_one]

private def advance (r u : I) : I := ⟨min (r.val + u.val) 1,
  le_min (add_nonneg r.prop.1 u.prop.1) zero_le_one, min_le_right _ _⟩

private theorem advance_circle (r u : I) (h : r.val + u.val ≤ 1) :
    unitToCircle (advance r u) = unitToCircle r * unitToCircle u := by
  simp only [advance, unitToCircle, min_eq_left h, mul_add, Circle.exp_add]

private theorem advance_top (r u : I) (h : 1 ≤ r.val + u.val) :
    advance r u = 1 := Subtype.ext (min_eq_right h)

private def move (u : I) (p : E × I) : Space f :=
  if p.2.val + u.val ≤ 1 then page f p.1 (advance p.2 u)
  else wall f (unitToCircle p.2 * unitToCircle u)

private theorem move_on_wall (u : I) (p : E × I) (hp : p ∈ seam ∨ 1 ≤ p.2.val + u.val) :
    move f u p = wall f (unitToCircle p.2 * unitToCircle u) := by
  unfold move
  split_ifs with h
  · rw [← advance_circle _ _ h]
    apply page_seam
    rcases hp with (h | h) | h
    · exact Or.inl h
    · refine Or.inr (advance_top _ _ ?_)
      rw [h, Set.Icc.coe_one]
      exact le_add_of_nonneg_right u.prop.1
    · exact Or.inr (advance_top _ _ h)
  · rfl

private theorem continuous_move : Continuous (fun p : I × E × I ↦ move f p.1 p.2) := by
  have ha : Continuous (fun p : I × E × I ↦ advance p.2.2 p.1) := by
    unfold advance
    fun_prop
  refine continuous_if_le (continuous_snd.snd.subtypeVal.add continuous_fst.subtypeVal)
    continuous_const ((continuous_page f).comp (continuous_snd.fst.prodMk ha)).continuousOn
    ((continuous_wall f).comp ((continuous_unitToCircle.comp continuous_snd.snd).mul
      (continuous_unitToCircle.comp continuous_fst))).continuousOn ?_
  intro p h
  rw [← advance_circle _ _ h.le, advance_top _ _ h.ge, page_seam f (Or.inr rfl)]

private def flow (u : I) : Space f → Space f :=
  Attach.paste (fun c ↦ incl f (turn f u c)) (move f u)

private theorem flow_page (u : I) (p : E × I) : flow f u (Attach.join _ _ p) = move f u p := by
  apply Attach.paste_join
  intro a ha
  rw [move_on_wall f _ _ (Or.inl ha)]
  change _ = incl f (turn f u (level f (unitToCircle a.2) 1))
  rw [turn_level, one_mul]
  rfl

private theorem roll : (ContinuousMap.id (Space f)).Homotopic ((incl f).comp (rolled f)) := by
  refine ⟨⟨⟨fun p ↦ flow f p.1 p.2, ?_⟩, ?_, ?_⟩⟩
  · apply Attach.continuous_family (F := flow f)
    · exact (incl f).continuous.comp (continuous_turn f)
    · simp only [flow_page]
      exact continuous_move f
  · apply Attach.cases
    · intro c
      change incl f (turn f 0 c) = incl f c
      congr 1
      revert c
      apply Attach.cases
      · exact fun _ ↦ rfl
      · rintro ⟨z, r⟩
        change turn f 0 (level f z r) = level f z r
        rw [turn_level, mul_zero, circle_zero, mul_one]
    · rintro ⟨e, r⟩
      change flow f 0 (Attach.join _ _ (e, r)) = page f e r
      rw [flow_page]
      have h : advance r 0 = r := Subtype.ext (by simp [advance, min_eq_left r.prop.2])
      simp [move, h, r.prop.2]
  · apply Attach.cases
    · exact fun _ ↦ rfl
    · rintro ⟨e, r⟩
      change flow f 1 (Attach.join _ _ (e, r)) = incl f (rolled f (page f e r))
      rw [flow_page, move_on_wall _ _ _ (Or.inr (le_add_of_nonneg_left r.prop.1)),
        circle_one, mul_one, rolled_page]
      rfl

/-- The retraction onto the original space. -/
def project : C(Space f, X) :=
  (⟨Attach.paste _root_.id (base f),
    Attach.continuous_paste (fun _ _ ↦ rfl) continuous_id (base f).continuous⟩ :
      C(Collar f, X)).comp (rolled f)

theorem project_wall (z : Circle) : project f (wall f z) = f z := by
  change Attach.paste _root_.id (base f) (turn f 1 (level f z 1)) = f z
  rw [turn_level, one_mul, circle_one, mul_one]
  exact Attach.paste_join (f := _root_.id) (h := base f) (fun _ _ ↦ rfl) (z, 1)

private def shrink (u : I) : Collar f → Collar f :=
  Attach.paste Attach.old fun p ↦ level f p.1 (p.2 * σ u)

private theorem shrink_level (u : I) (z : Circle) (r : I) :
    shrink f u (level f z r) = level f z (r * σ u) := by
  refine Attach.paste_join (f := Attach.old)
    (h := fun p : Circle × I ↦ level f p.1 (p.2 * σ u)) ?_ (z, r)
  rintro ⟨w, s⟩ (hs : s = 0)
  simp [hs, level_zero, base]

/-- The book is homotopy equivalent to its original space. -/
def equiv : Space f ≃ₕ X where
  toFun := project f
  invFun := (incl f).comp ⟨Attach.old, Attach.continuous_old _ _⟩
  right_inv := Homotopic.refl _
  left_inv := by
    apply Homotopic.symm
    apply (roll f).trans
    have hs : Continuous (fun p : I × Collar f ↦ shrink f p.1 p.2) := by
      apply Attach.continuous_family (F := shrink f)
      · exact (Attach.continuous_old _ _).comp continuous_snd
      · change Continuous (fun p : I × Circle × I ↦ shrink f p.1 (level f p.2.1 p.2.2))
        simp only [shrink_level]
        exact (continuous_level f).comp (continuous_snd.fst.prodMk
          (continuous_snd.snd.mul (unitInterval.continuous_symm.comp continuous_fst)))
    refine ⟨⟨⟨fun p ↦ incl f (shrink f p.1 (rolled f p.2)),
      (incl f).continuous.comp (hs.comp (continuous_fst.prodMk
        ((rolled f).continuous.comp continuous_snd)))⟩, ?_, ?_⟩⟩
    · intro y
      change incl f (shrink f 0 (rolled f y)) = incl f (rolled f y)
      generalize rolled f y = c
      revert c
      apply Attach.cases
      · exact fun _ ↦ rfl
      rintro ⟨z, r⟩
      change incl f (shrink f 0 (level f z r)) = _
      rw [shrink_level, unitInterval.symm_zero, mul_one]
      rfl
    · intro y
      change incl f (shrink f 1 (rolled f y)) =
        incl f (.old (Attach.paste _root_.id (base f) (rolled f y)))
      generalize rolled f y = c
      revert c
      apply Attach.cases
      · exact fun _ ↦ rfl
      rintro ⟨z, r⟩
      change incl f (shrink f 1 (level f z r)) = _
      rw [shrink_level, unitInterval.symm_one, mul_zero, level_zero,
        Attach.paste_join (f := _root_.id) (h := base f) (fun _ _ ↦ rfl)]
      rfl

end TopologyByExample.IndependentProjection.Book

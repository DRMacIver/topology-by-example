/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
public import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
public import Mathlib.GroupTheory.FreeGroup.Reduce
public import Mathlib.Topology.Instances.AddCircle.Real
public import TopologyByExample.Theorems.ConeFamily.Transport
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Words and attaching maps

Realize a word by concatenating based loops. A disk attachment
kills the associated fundamental group element, and cyclic permutations
give free homotopies by rotating the circle.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PresentationMoves

/-! ## Attaching maps on the circle

A path returning to its initial point descends to the unit circle.
Based homotopies induce free homotopies, and a freely nullhomotopic
circle gives a trivial based loop. We use the inverse of the usual
fundamental group element, so concatenation multiplies left to right.
-/

section

open Function Set Topology

open scoped unitInterval

/-- One positive turn, parametrized by the closed unit interval. -/
def turn : Path (0 : UnitAddCircle) 0 where
  toFun t := (t.val : UnitAddCircle)
  continuous_toFun := (AddCircle.continuous_mk' (1 : ℝ)).comp continuous_subtypeVal
  source' := AddCircle.coe_zero _
  target' := AddCircle.coe_period _

theorem turn_surjective : Surjective turn := by
  intro z
  let t := AddCircle.equivIco (1 : ℝ) 0 z
  have ht : t.val ∈ Ico (0 : ℝ) 1 := by simpa using t.property
  exact ⟨⟨t.val, ht.1, ht.2.le⟩, AddCircle.coe_equivIco (p := (1 : ℝ)) (a := 0) (y := z)⟩

theorem turn_quotient : IsQuotientMap turn :=
  IsQuotientMap.of_surjective_continuous turn_surjective turn.continuous

theorem turn_symm (t : I) : turn (σ t) = -turn t := by
  change ((1 - t.val : ℝ) : UnitAddCircle) = _
  rw [AddCircle.coe_sub, AddCircle.coe_period, zero_sub]
  rfl

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {x : X}

/-- Descend a loop to a continuous map on the circle. -/
def loop (p : Path x x) : C(UnitAddCircle, X) :=
  ⟨AddCircle.liftIco 1 0 p.extend, AddCircle.liftIco_zero_continuous
    (p.extend_zero.trans p.extend_one.symm) p.continuous_extend.continuousOn⟩

@[simp] theorem loop_apply (p : Path x x) (t : I) : loop p (turn t) = p t := by
  have h (u : I) (hu : u.val < 1) : loop p (turn u) = p u :=
    (AddCircle.liftIco_zero_coe_apply (f := p.extend) ⟨u.property.1, hu⟩).trans
      (p.extend_extends' u)
  rcases t.property.2.eq_or_lt with ht | ht
  · have : t = 1 := Subtype.ext ht
    rw [this, turn.target, ← turn.source, h 0 zero_lt_one, p.source, p.target]
  exact h t ht

@[simp] theorem loop_zero (p : Path x x) : loop p 0 = x := by
  rw [← turn.source, loop_apply, p.source]

@[simp] theorem loop_refl (x : X) : loop (Path.refl x) = .const UnitAddCircle x := by
  ext z
  obtain ⟨t, rfl⟩ := turn_surjective z
  exact loop_apply _ t

theorem loop_map (p : Path x x) (f : C(X, Y)) :
    loop (p.map f.continuous) = f.comp (loop p) := by
  ext z
  obtain ⟨t, rfl⟩ := turn_surjective z
  rw [loop_apply, ContinuousMap.comp_apply, loop_apply]
  rfl

theorem loop_symm (p : Path x x) (z : UnitAddCircle) : loop p.symm z = loop p (-z) := by
  obtain ⟨t, rfl⟩ := turn_surjective z
  rw [loop_apply, ← turn_symm, loop_apply]
  rfl

theorem loop_homotopic {p q : Path x x} (h : p.Homotopic q) :
    (loop p).Homotopic (loop q) := by
  obtain ⟨H⟩ := h
  refine ⟨⟨⟨fun z ↦ loop (H.eval z.1) z.2, ?_⟩, ?_, ?_⟩⟩
  · apply turn_quotient.continuous_lift_prod_right
    simp only [loop_apply]
    exact H.continuous
  · intro z
    exact DFunLike.congr_fun (congrArg loop H.eval_zero) z
  · intro z
    exact DFunLike.congr_fun (congrArg loop H.eval_one) z

private theorem contract {x y : X} {p : Path x x} (u : Path x y)
    (h : (p.trans u).Homotopic (u.trans (.refl y))) :
    p.Homotopic (.refl x) := by
  refine (Path.Homotopic.trans_refl p).symm.trans ?_
  refine ((Path.Homotopic.refl p).hcomp (Path.Homotopic.trans_symm u).symm).trans ?_
  refine (Path.Homotopic.trans_assoc _ _ _).symm.trans ?_
  exact ((h.trans (Path.Homotopic.trans_refl u)).hcomp (.refl _)).trans
    (Path.Homotopic.trans_symm u)

theorem null_of_loop {p : Path x x} {y : X}
    (h : (loop p).Homotopic (.const UnitAddCircle y)) : p.Homotopic (.refl x) := by
  obtain ⟨H⟩ := h
  have hh := Path.Homotopic.map_trans_evalAt H turn
  have hr : turn.map (map_continuous (ContinuousMap.const UnitAddCircle y)) =
      Path.refl y := by ext ; rfl
  rw [hr] at hh
  have hc := (contract _ hh).pathCast (loop_zero p).symm (loop_zero p).symm
  have he : (turn.map (map_continuous (loop p))).cast (loop_zero p).symm
      (loop_zero p).symm = p := by ext t ; exact loop_apply _ _
  rw [he] at hc
  have he' : (Path.refl (loop p 0)).cast (loop_zero p).symm (loop_zero p).symm =
      Path.refl x := by ext ; exact loop_zero _
  rwa [he'] at hc

/-- Class of a based loop, with multiplication in traversal order. -/
def element (p : Path x x) : FundamentalGroup X x :=
  (FundamentalGroup.fromPath (.mk p))⁻¹

@[simp] theorem element_refl (x : X) : element (Path.refl x) = 1 :=
  inv_one

@[simp] theorem element_trans (p q : Path x x) :
    element (p.trans q) = element p * element q :=
  mul_inv_rev (FundamentalGroup.fromPath (.mk q)) (FundamentalGroup.fromPath (.mk p))

@[simp] theorem element_symm (p : Path x x) : element p.symm = (element p)⁻¹ := rfl

theorem element_map (p : Path x x) (f : C(X, Y)) :
    element (p.map f.continuous) = FundamentalGroup.map f x (element p) :=
  (map_inv (FundamentalGroup.map f x) (FundamentalGroup.fromPath (.mk p))).symm

theorem element_eq {p q : Path x x} : element p = element q ↔ p.Homotopic q := by
  rw [element, element, inv_inj]
  rw [← Path.Homotopic.Quotient.eq]
  exact ⟨congrArg FundamentalGroup.toPath, congrArg FundamentalGroup.fromPath⟩

theorem element_one {p : Path x x} : element p = 1 ↔ p.Homotopic (.refl x) := by
  rw [← element_refl x]
  exact element_eq

/-- Affine parametrization of the first half. -/
def early (t : I) : I := ⟨t.val / 2, by
  constructor <;> linarith [t.property.1, t.property.2]⟩

/-- Affine parametrization of the second half. -/
def late (t : I) : I := ⟨(t.val + 1) / 2, by
  constructor <;> linarith [t.property.1, t.property.2]⟩

@[fun_prop] theorem continuous_early : Continuous early := by unfold early; fun_prop
@[fun_prop] theorem continuous_late : Continuous late := by unfold late; fun_prop

theorem halves (s : UnitAddCircle) :
    ∃ t, s = turn (early t) ∨ s = turn (late t) := by
  obtain ⟨u, rfl⟩ := turn_surjective s
  rcases le_total u.val (1 / 2) with h | h
  · refine ⟨⟨2 * u.val, by constructor <;> linarith [u.property.1]⟩, .inl ?_⟩
    exact congrArg turn (Subtype.ext (by simp only [early]; ring))
  refine ⟨⟨2 * u.val - 1, by constructor <;> linarith [u.property.2]⟩, .inr ?_⟩
  exact congrArg turn (Subtype.ext (by simp only [late]; ring))

@[simp] theorem trans_early {x y z : X} (p : Path x y) (q : Path y z) (t : I) :
    p.trans q (early t) = p t := by
  rw [← Path.extend_extends', Path.extend_trans_of_le_half _ _
    (by simp only [early]; linarith [t.property.2])]
  rw [show 2 * (early t).val = t.val by simp only [early]; ring, p.extend_extends']

@[simp] theorem trans_late {x y z : X} (p : Path x y) (q : Path y z) (t : I) :
    p.trans q (late t) = q t := by
  rw [← Path.extend_extends', Path.extend_trans_of_half_le _ _
    (by simp only [late]; linarith [t.property.1])]
  rw [show 2 * (late t).val - 1 = t.val by simp only [late]; ring, q.extend_extends']

theorem late_symm (t : I) : late (σ t) = σ (early t) := by
  apply Subtype.ext
  simp only [late, early, unitInterval.coe_symm_eq]
  ring

theorem early_rotate (t : I) : turn (early t) + turn (early 1) = turn (late t) := by
  change ((t.val / 2 : ℝ) : UnitAddCircle) + ((1 / 2 : ℝ) : UnitAddCircle) =
    (((t.val + 1) / 2 : ℝ) : UnitAddCircle)
  rw [← AddCircle.coe_add, add_div]

theorem late_rotate (t : I) : turn (late t) + turn (early 1) = turn (early t) := by
  change (((t.val + 1) / 2 : ℝ) : UnitAddCircle) + ((1 / 2 : ℝ) : UnitAddCircle) =
    ((t.val / 2 : ℝ) : UnitAddCircle)
  rw [← AddCircle.coe_add, show (t.val + 1) / 2 + 1 / 2 = t.val / 2 + 1 by ring,
    AddCircle.coe_add, AddCircle.coe_period, add_zero]

/-- A cyclic exchange of the two factors is a free homotopy by rotation. -/
theorem rotate (p q : Path x x) :
    (loop (p.trans q)).Homotopic (loop (q.trans p)) := by
  refine ⟨⟨⟨fun z ↦ loop (p.trans q) (z.2 + turn (early z.1)), by fun_prop⟩, ?_, ?_⟩⟩
  · intro z
    change loop (p.trans q) (z + turn (early 0)) = _
    rw [show early 0 = 0 by ext; simp [early], turn.source, add_zero]
  intro z
  change loop (p.trans q) (z + turn (early 1)) = _
  obtain ⟨t, rfl | rfl⟩ := halves z
  · rw [early_rotate, loop_apply, loop_apply, trans_late, trans_early]
  rw [late_rotate, loop_apply, loop_apply, trans_late, trans_early]

end

/-! ## Realizing words by based loops

Assign a loop to each letter and read a word by concatenation. A
product in the free group becomes concatenation up to based homotopy.
The class of an attached word vanishes after inclusion of the base.
-/

section

open Function Set

open scoped unitInterval ContinuousMap

variable {X Y G J : Type*} [TopologicalSpace X] [TopologicalSpace Y] {x : X}
  (a : G → Path x x)

/-- Read letters from left to right, reversing a loop for an inverse letter. -/
def walk : List (G × Bool) → Path x x
  | [] => .refl x
  | (g, b) :: w => (if b then a g else (a g).symm).trans (walk w)

/-- Evaluate a word in the loop group. -/
def read : FreeGroup G →* FundamentalGroup X x := FreeGroup.lift (fun g ↦ element (a g))

@[simp] theorem read_of (g : G) : read a (.of g) = element (a g) :=
  FreeGroup.lift_apply_of

theorem element_walk (w : List (G × Bool)) : element (walk a w) = read a (FreeGroup.mk w) := by
  induction w with
  | nil => rfl
  | cons g w ih =>
    rcases g with ⟨g, b⟩
    cases b <;> simp [walk, ih, read]

open Classical in
/-- Realize a free group element by its reduced word. -/
def realize (v : FreeGroup G) : Path x x := walk a v.toWord

@[simp] theorem element_realize (v : FreeGroup G) : element (realize a v) = read a v := by
  classical
  rw [realize, element_walk, FreeGroup.mk_toWord]

theorem walk_realize (w : List (G × Bool)) :
    (walk a w).Homotopic (realize a (FreeGroup.mk w)) :=
  element_eq.mp ((element_walk a w).trans (element_realize _ _).symm)

theorem realize_mul (u v : FreeGroup G) :
    (realize a (u * v)).Homotopic ((realize a u).trans (realize a v)) := by
  rw [← element_eq]
  simp

theorem realize_inv (u : FreeGroup G) :
    (realize a u⁻¹).Homotopic (realize a u).symm := by
  rw [← element_eq]
  simp

theorem realize_of (g : G) : (realize a (.of g)).Homotopic (a g) := by
  rw [← element_eq, element_realize, read_of]

theorem realize_one : (realize a 1).Homotopic (Path.refl x) := by
  rw [← element_one, element_realize, map_one]

theorem realize_map (f : C(X, Y)) (v : FreeGroup G) :
    (realize a v).map f.continuous = realize (fun g ↦ (a g).map f.continuous) v := by
  classical
  unfold realize
  generalize FreeGroup.toWord v = w
  induction w with
  | nil => rfl
  | cons g w ih =>
    rcases g with ⟨g, b⟩
    cases b <;> simp [walk, Path.map_trans, ih]

/-- The attaching map of a word. -/
abbrev attachMap (v : FreeGroup G) := loop (realize a v)

/-- Attach a disk along each word. -/
abbrev Attach (r : J → FreeGroup G) := ConeFamily.Space (attachMap a ∘ r)

theorem attachMap_conj (u v : FreeGroup G) :
    (attachMap a (u * v * u⁻¹)).Homotopic (attachMap a v) := by
  refine (loop_homotopic (realize_mul _ _ _)).trans ((rotate _ _).trans ?_)
  apply loop_homotopic
  rw [← element_eq]
  simp [← mul_assoc]

theorem attachMap_map (f : C(X, Y)) (v : FreeGroup G) :
    f.comp (attachMap a v) = attachMap (fun g ↦ (a g).map f.continuous) v := by
  rw [attachMap, ← loop_map, realize_map]

open ConeFamily

/-- The base inclusion after attaching all the indicated relators. -/
abbrev inclusion (r : J → FreeGroup G) : C(X, Attach a r) := incl _

theorem attach_null (r : J → FreeGroup G) (j : J) :
    ((inclusion a r).comp (attachMap a (r j))).Homotopic
      (.const UnitAddCircle (tip (attachMap a ∘ r) j)) :=
  ⟨⟨cell _ j, cell_zero _ j, cell_one _ j⟩⟩

/-- The relators die in the fundamental group of the resulting space. -/
theorem attach_kills (r : J → FreeGroup G) :
    Subgroup.normalClosure (range r) ≤
      ((FundamentalGroup.map (inclusion a r) x).comp (read a)).ker := by
  apply Subgroup.normalClosure_le_normal
  rintro _ ⟨j, rfl⟩
  rw [SetLike.mem_coe, MonoidHom.mem_ker, MonoidHom.comp_apply, ← element_realize,
    ← element_map, element_one]
  refine null_of_loop (y := tip (attachMap a ∘ r) j) ?_
  rw [loop_map]
  exact attach_null a r j

/-- Substituting equivalent attaching words over an arbitrary prior map. -/
theorem attachMap_homotopic {u v : FreeGroup G} (f : C(X, Y))
    (h : FundamentalGroup.map f x (read a u) = FundamentalGroup.map f x (read a v)) :
    (f.comp (attachMap a u)).Homotopic (f.comp (attachMap a v)) := by
  rw [attachMap, attachMap, ← loop_map, ← loop_map]
  apply loop_homotopic
  rwa [← element_eq, element_map, element_map, element_realize, element_realize]

variable {H : Type*}

/-- Substitute words for generators up to based homotopy. -/
theorem realize_substitute (b : H → Path x x) (f : G → FreeGroup H) (u : FreeGroup G)
    (h : ∀ g, element (a g) = read b (f g)) :
    (realize a u).Homotopic (realize b (FreeGroup.lift f u)) := by
  have he : read a = (read b).comp (FreeGroup.lift f) := by
    apply FreeGroup.ext_hom
    intro g
    rw [MonoidHom.comp_apply, read_of, FreeGroup.lift_apply_of, h]
  rw [← element_eq, element_realize, element_realize, he, MonoidHom.comp_apply]

/-- Renaming generators has the corresponding effect on loops. -/
theorem realize_rename (f : H → G) (u : FreeGroup H) :
    (realize (a ∘ f) u).Homotopic (realize a (FreeGroup.map f u)) := by
  rw [FreeGroup.map_eq_lift]
  exact realize_substitute (a ∘ f) a (FreeGroup.of ∘ f) u
    (fun g ↦ (read_of a (f g)).symm)

end

end TopologyByExample.PresentationMoves

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EdgeGraph.Tree
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Eliminating families of single-letter relations

A family of disks attached along distinct branches of a bouquet
can be contracted at once. Further attachments see those letters
erased from their words.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EdgeGraph

/-! ## Eliminating a family of single-letter relations

Attach one disk to each selected circle of a bouquet. The result
deformation retracts to the bouquet of the remaining circles.
Additional disks see their words projected by deleting the selected
letters, up to a homotopy of the remaining attaching maps.
-/

section

open Function Topology

open PresentationMoves ConeFamily
open scoped ContinuousMap unitInterval

namespace Eliminate

/-- Straight-line contraction of the diamond to its leftmost point. -/
def shrink (t : I) (z : Diamond) : Diamond :=
  ⟨((1 - t.val) * z.val.1 - t.val, (1 - t.val) * z.val.2), by
    change |(1 - t.val) * z.val.1 - t.val| + |(1 - t.val) * z.val.2| ≤ 1
    refine le_trans (add_le_add_left (abs_sub _ _) _) ?_
    rw [abs_mul, abs_mul, abs_of_nonneg t.property.1,
      abs_of_nonneg (sub_nonneg.mpr t.property.2)]
    linarith [mul_le_mul_of_nonneg_left z.property (sub_nonneg.mpr t.property.2)]⟩

@[fun_prop] theorem continuous_shrink : Continuous (uncurry shrink) := by
  unfold uncurry shrink
  fun_prop

@[simp] theorem shrink_left (t : I) : shrink t Diamond.left = Diamond.left := by
  apply Subtype.ext
  simp [shrink, Diamond.left]

@[simp] theorem shrink_zero (z : Diamond) : shrink 0 z = z := by
  apply Subtype.ext
  simp [shrink]

@[simp] theorem shrink_one (z : Diamond) : shrink 1 z = Diamond.left := by
  apply Subtype.ext
  simp [shrink, Diamond.left]

theorem rim_zero : Diamond.rim 0 = Diamond.left := loop_zero _

variable {A E J : Type*} (k : A → E)

/-- Selected letters. -/
abbrev selected (e : E) : Prop := e ∈ Set.range k

/-- The literal branch maps of the selected letters. -/
abbrev attach (i : A) := Bouquet.branch (k i)

/-- All unselected circles with one closed disk per selected letter. -/
abbrev First := Space (attach k)

/-- Characteristic map of an individual disk, based at the leftmost
point of the diamond. -/
def disk (i : A) : C(Diamond, First k) :=
  Diamond.cone_quotient.lift (cell (attach k) i) (by
    rintro ⟨t, s⟩ ⟨u, s'⟩ h
    obtain ⟨rfl, rfl | rfl⟩ := Diamond.cone_eq h
    · exact vertex_eq _ _ _ _
    rfl)

@[simp] theorem disk_cone (i : A) (z : I × UnitAddCircle) :
    disk k i (Diamond.cone z) = cell (attach k) i z := by
  change ((disk k i).comp Diamond.cone) z = _
  rw [disk, Diamond.cone_quotient.lift_comp]

@[simp] theorem disk_rim (i : A) (s : UnitAddCircle) :
    disk k i (Diamond.rim s) = incl (attach k) (Bouquet.branch (k i) s) := by
  rw [← Diamond.cone_zero, disk_cone, cell_zero]

@[simp] theorem disk_left (i : A) :
    disk k i Diamond.left = incl (attach k) (Bouquet.vertex E) := by
  rw [← rim_zero, disk_rim, Bouquet.branch_zero]

/-- Send the unselected circles into the first stage. -/
def sectionMap : C(Bouquet (Letters (selected k)), First k) :=
  (incl (attach k)).comp (Bouquet.map Subtype.val)

/-- Collapse the disks and retain the other circles. -/
def retract : C(First k, Bouquet (Letters (selected k))) :=
  paste (Bouquet.send (turn (selected k)))
    (fun _ ↦ .const _ (Bouquet.vertex _)) (by
      intro i s
      change _ = loop (turn (selected k) (k i)) s
      rw [turn_tree (selected k) (e := k i) ⟨i, rfl⟩, loop_refl]
      rfl) (fun _ _ _ ↦ rfl)

theorem retract_section : (retract k).comp (sectionMap k) = .id _ := by
  refine ContinuousMap.ext (Bouquet.cases rfl fun e s ↦ ?_)
  change loop (turn (selected k) e.val) s = Bouquet.branch e s
  rw [turn_letter, Bouquet.loop_generator]

/-- Track every point of a disk during the contraction. -/
def onDisk (i : A) : C(Diamond, C(I, First k)) :=
  (⟨fun z : Diamond × I ↦ disk k i (shrink z.2 z.1),
    (disk k i).continuous.comp (continuous_shrink.comp continuous_swap)⟩ :
      C(Diamond × I, First k)).curry

open Classical in
/-- The contraction restricted to an old circle, fixed on those
circles not selected. -/
def onCircle (e : E) : C(UnitAddCircle, C(I, First k)) :=
  if h : selected k e then (onDisk k h.choose).comp Diamond.rim
  else ⟨fun s ↦ .const I (incl (attach k) (Bouquet.branch e s)), by fun_prop⟩

theorem onCircle_other (e : E) (h : ¬ selected k e) (s : UnitAddCircle) (t : I) :
    onCircle k e s t = incl (attach k) (Bouquet.branch e s) := by
  rw [onCircle, dite_eq_right h]
  rfl

theorem onCircle_vertex (e : E) :
    onCircle k e 0 = .const I (incl (attach k) (Bouquet.vertex E)) := by
  apply ContinuousMap.ext
  intro t
  by_cases h : selected k e
  · rw [onCircle, dite_eq_left h]
    change disk k _ (shrink t (Diamond.rim 0)) = _
    rw [rim_zero, shrink_left, disk_left]
    rfl
  rw [onCircle_other k e h, Bouquet.branch_zero]
  rfl

/-- The contraction restricted to the old bouquet. -/
def onBase : C(Bouquet E, C(I, First k)) :=
  Bouquet.paste _ (onCircle k) (onCircle_vertex k)

variable (hk : Injective k)

include hk in
theorem onCircle_at (i : A) (s : UnitAddCircle) :
    onCircle k (k i) s = onDisk k i (Diamond.rim s) := by
  have h : selected k (k i) := ⟨i, rfl⟩
  rw [onCircle, dite_eq_left h, hk h.choose_spec]
  rfl

/-- Paste the contractions into a continuous map to the space of tracks. -/
def motion : C(First k, C(I, First k)) :=
  paste (onBase k) (fun i ↦ (onDisk k i).comp Diamond.cone)
    (fun i s ↦ by
      rw [ContinuousMap.comp_apply, Diamond.cone_zero]
      exact (onCircle_at k hk i s).symm)
    (fun i s s' ↦ by
      rw [ContinuousMap.comp_apply, ContinuousMap.comp_apply, Diamond.cone_one _ s'])

theorem motion_zero (z : First k) : motion k hk z 0 = z := by
  induction z using ConeFamily.cases (attach k)
  · rename_i x
    induction x using Bouquet.cases
    · rfl
    rename_i e s
    change onCircle k e s 0 = _
    by_cases h : selected k e
    · obtain ⟨i, rfl⟩ := h
      rw [onCircle_at k hk]
      change disk k i (shrink 0 (Diamond.rim s)) = _
      rw [shrink_zero, disk_rim]
    exact onCircle_other k e h _ _
  rename_i i y
  change disk k i (shrink 0 (Diamond.cone y)) = _
  rw [shrink_zero, disk_cone]

theorem motion_one (z : First k) :
    motion k hk z 1 = sectionMap k (retract k z) := by
  induction z using ConeFamily.cases (attach k)
  · rename_i x
    induction x using Bouquet.cases
    · rfl
    rename_i e s
    change onCircle k e s 1 = sectionMap k (loop (turn (selected k) e) s)
    by_cases h : selected k e
    · rw [turn_tree _ h, loop_refl]
      obtain ⟨i, rfl⟩ := h
      rw [onCircle_at k hk]
      change disk k i (shrink 1 (Diamond.rim s)) = _
      rw [shrink_one, disk_left]
      rfl
    let a : Letters (selected k) := ⟨e, h⟩
    rw [onCircle_other k e h, turn_letter _ a, Bouquet.loop_generator]
    rfl
  rename_i i y
  change disk k i (shrink 1 (Diamond.cone y)) = _
  rw [shrink_one, disk_left]
  rfl

/-- The first stage retracts onto the bouquet of unselected circles. -/
def equivalence : First k ≃ₕ Bouquet (Letters (selected k)) where
  toFun := retract k
  invFun := sectionMap k
  left_inv := ContinuousMap.Homotopic.symm
    ⟨⟨⟨fun z ↦ motion k hk z.2 z.1, (motion k hk).uncurry.continuous.comp continuous_swap⟩,
      motion_zero k hk, motion_one k hk⟩⟩
  right_inv := by rw [retract_section]

theorem read_turn :
    read (turn (selected k)) = (read Bouquet.generator).comp (projection (selected k)) := by
  apply FreeGroup.ext_hom
  intro e
  rw [read_of, MonoidHom.comp_apply, element_turn]

theorem projected (v : FreeGroup E) :
    ((Bouquet.send (turn (selected k))).comp (attachMap Bouquet.generator v)).Homotopic
      (attachMap Bouquet.generator (projection (selected k) v)) := by
  let a := turn (selected k)
  have he : (fun e ↦ (Bouquet.generator e).map (Bouquet.send a).continuous) = a :=
    funext (Bouquet.send_generator _)
  have eq : (Bouquet.send a).comp (attachMap Bouquet.generator v) = attachMap a v :=
    (attachMap_map _ _ _).trans (congrArg (fun b ↦ attachMap b v) he)
  rw [eq]
  apply loop_homotopic
  rw [← element_eq, element_realize, element_realize, read_turn, MonoidHom.comp_apply]

include hk in
/-- Remove the selected generators together with the defining
one-letter relations, erasing those letters from all other words. -/
theorem eliminate (r : J → FreeGroup E) :
    Nonempty (Complex (Sum.elim r (FreeGroup.of ∘ k)) ≃ₕ
      Complex (projection (selected k) ∘ r)) := by
  let l := Sum.elim r (FreeGroup.of ∘ k)
  let p := attachMap Bouquet.generator ∘ r
  let q := Sum.elim (attach k) p
  have h : ∀ i, (attachMap Bouquet.generator (l i)).Homotopic (q (Equiv.sumComm J A i)) := by
    rintro (j | i)
    · exact .refl _
    change (attachMap Bouquet.generator (FreeGroup.of (k i))).Homotopic (Bouquet.branch (k i))
    rw [← Bouquet.loop_generator]
    exact loop_homotopic (realize_of _ _)
  obtain ⟨d⟩ := ConeFamily.equivalent (q := q ∘ (Equiv.sumComm J A)) h
  let u := (reindex q (Equiv.sumComm J A)).trans (stages (attach k) p)
  refine ⟨d.trans (u.toHomotopyEquiv.trans (Classical.choice ?_))⟩
  apply base_equivalence _ (equivalence k hk)
  intro j
  exact projected k (r j)

end Eliminate

end

end TopologyByExample.EdgeGraph

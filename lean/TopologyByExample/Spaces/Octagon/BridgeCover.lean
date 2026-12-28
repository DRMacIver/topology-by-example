/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.BridgeSheets

/-!
# Coverings of double mapping cylinders

For a map of cylinders which is a pullback at both ends, an open set
has open image provided this holds on the two ends and on the common
source. Together with local injectivity this gives a covering in the
compact Hausdorff setting.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon.Bridge

variable {A B X Y Z W : Type} [TopologicalSpace A] [TopologicalSpace B]
  [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z] [TopologicalSpace W]
  {f : C(A, X)} {g : C(A, Y)} {f' : C(B, Z)} {g' : C(B, W)}
  {l : C(X, Z)} {r : C(Y, W)} {k : C(A, B)}
  (hl : Lifts f f' l k) (hr : Lifts g g' r k)

theorem lift_line (x : Bridge f g) (t : I) (b : B)
    (h : map l r k hl.square hr.square x = line f' g' t b) :
    ∃ a, k a = b ∧ line f g t a = x := by
  cases x with
  | left x =>
    obtain ⟨rfl, hx⟩ := line_eq_left.mp h.symm
    obtain ⟨a, ha, hb⟩ := hl.lift x b hx.symm
    exact ⟨a, hb, (line_zero _ _ _).trans (congrArg left ha)⟩
  | right y =>
    obtain ⟨rfl, hy⟩ := line_eq_right.mp h.symm
    obtain ⟨a, ha, hb⟩ := hr.lift y b hy.symm
    exact ⟨a, hb, (line_one _ _ _).trans (congrArg right ha)⟩
  | mid s a =>
    rw [map_mid] at h
    have ht := congrArg height h
    rw [height_mid, height_line] at ht
    subst t
    rw [line_mid] at h
    exact ⟨a, (mid.inj h).2, line_mid _ _ _ _⟩

theorem first_image (E : Set (Bridge f g)) :
    first f' g' ⁻¹' (map l r k hl.square hr.square '' E) = l '' (first f g ⁻¹' E) := by
  ext x
  constructor
  · rintro ⟨z, hz, h⟩
    cases z <;> simp only [map_left, map_right, map_mid, first_apply, left.injEq, reduceCtorEq] at h
    exact ⟨_, hz, h⟩
  rintro ⟨y, hy, rfl⟩
  exact ⟨left y, hy, rfl⟩

theorem last_image (E : Set (Bridge f g)) :
    last f' g' ⁻¹' (map l r k hl.square hr.square '' E) = r '' (last f g ⁻¹' E) := by
  ext x
  constructor
  · rintro ⟨z, hz, h⟩
    cases z <;> simp only [map_left, map_right, map_mid, last_apply, right.injEq, reduceCtorEq] at h
    exact ⟨_, hz, h⟩
  rintro ⟨y, hy, rfl⟩
  exact ⟨right y, hy, rfl⟩

theorem tube_image (E : Set (Bridge f g)) :
    tube f' g' ⁻¹' (map l r k hl.square hr.square '' E) =
      Prod.map id (k : A → B) '' (tube f g ⁻¹' E) := by
  ext ⟨t, b⟩
  constructor
  · rintro ⟨z, hz, h⟩
    obtain ⟨a, rfl, rfl⟩ := lift_line hl hr z t b h
    exact ⟨(t, a), hz, rfl⟩
  rintro ⟨⟨s, a⟩, ha, h⟩
  rw [← h]
  exact ⟨line f g s a, ha, map_line _ _⟩

theorem map_open (lo : IsOpenMap l) (ro : IsOpenMap r) (ko : IsOpenMap k) :
    IsOpenMap (map l r k hl.square hr.square) := by
  intro E he
  rw [isOpen_iff, first_image hl hr, last_image hl hr, tube_image hl hr]
  obtain ⟨hu, hv, ht⟩ := (isOpen_iff E).mp he
  exact ⟨lo _ hu, ro _ hv, (IsOpenMap.id.prodMap ko) _ ht⟩

theorem map_covering [CompactSpace (Bridge f g)] [T2Space (Bridge f g)] [T2Space (Bridge f' g')]
    (li : IsLocalHomeomorph l) (ri : IsLocalHomeomorph r) (ko : IsOpenMap k) :
    IsCoveringMap (map l r k hl.square hr.square) :=
  isLocalHomeomorph_iff_isCoveringMap.mp
    (local_homeo (map_open hl hr li.isOpenMap ri.isOpenMap ko)
      (map_locally_injective hl hr li.isLocallyInjective ri.isLocallyInjective))

end TopologyByExample.CWOctagon.Bridge

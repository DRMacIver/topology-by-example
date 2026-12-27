/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BlowUp.BlowHom
public import TopologyByExample.Spaces.BlowUp.BlowSimplex
public import TopologyByExample.Spaces.CWConnectedSumDecomposition

/-!
# A marked ball from a top cell

A cell of maximal dimension is open in a finite decomposition of a
Hausdorff space. When its dimension is even and some boundary point
maps to a vertex, it supplies the data for a complex blow-up. Other
cells of the same dimension are allowed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology

namespace TopologyByExample.CWConnectedSum.Decomposition

open BlowUp

variable {X ι : Type} [TopologicalSpace X] (c : Decomposition X ι) (i : ι)

/-- The fiber of a label is the open cell of that label. -/
theorem image_disk : c.param i '' ball 0 1 = {x | c.label x = i} := by
  ext x
  constructor
  · rintro ⟨v, hv, rfl⟩
    exact c.interior i v hv
  · intro hx
    obtain ⟨j, v, hv, rfl⟩ := c.onto x
    have he : j = i := (c.interior j v hv).symm.trans hx
    subst j
    exact ⟨v, hv, rfl⟩

variable (ht : ∀ j, c.dim j ≤ c.dim i)

include ht in
theorem avoid_top (j : ι) (h : j ≠ i) {v : Fin (c.dim j) → ℝ} (hv : v ∈ closedBall 0 1) :
    c.label (c.param j v) ≠ i := by
  rcases (mem_closedBall.mp hv).lt_or_eq with e | e
  · rwa [c.interior j v e]
  intro he
  have hl := c.lower j v e
  rw [he] at hl
  exact (ht j).not_gt hl

include ht in
/-- The complement of a top cell is a finite union of compact closed cells. -/
theorem isOpen_top [T2Space X] [Finite ι] : IsOpen {x | c.label x = i} := by
  have h : {x | c.label x = i}ᶜ =
      ⋃ j : {j // j ≠ i}, c.param j.val '' closedBall 0 1 := by
    ext x
    constructor
    · intro hx
      obtain ⟨j, v, hv, rfl⟩ := c.onto x
      have he : j ≠ i := fun e ↦ hx ((c.interior j v hv).trans e)
      exact mem_iUnion.mpr ⟨⟨j, he⟩, v, ball_subset_closedBall hv, rfl⟩
    · intro hx
      obtain ⟨j, v, hv, rfl⟩ := mem_iUnion.mp hx
      exact c.avoid_top i ht _ j.property hv
  rw [← isClosed_compl_iff, h]
  exact isClosed_iUnion_of_finite fun j ↦
    ((isCompact_closedBall _ _).image_of_continuousOn (c.cont j.val)).isClosed

variable (hv : ∃ v ∈ sphere (0 : Fin (c.dim i) → ℝ) 1, c.dim (c.label (c.param i v)) = 0)

include hv in
private theorem marked {n : ℕ} (he : c.dim i = n) :
    ∃ f : (Fin n → ℝ) → X, ContinuousOn f (closedBall 0 1) ∧ InjOn f (ball 0 1) ∧
      f '' ball 0 1 = {x | c.label x = i} ∧
      (∀ v ∈ sphere 0 1, c.dim (c.label (f v)) < n) ∧
      ∃ v ∈ sphere 0 1, c.dim (c.label (f v)) = 0 := by
  subst n
  exact ⟨c.param i, c.cont i, c.inj i, c.image_disk i, c.lower i, hv⟩

include ht hv in
/-- A positive even-dimensional top cell with a boundary vertex may be
blown up, using the remaining cells outside the open ball. -/
theorem exists_ball [T2Space X] [Finite ι] {m : ℕ} (he : c.dim i = 2 * (m + 1)) :
    ∃ b : Ball X (m + 1), Nonempty (Outside b) ∧ inside b = {x | c.label x = i} := by
  obtain ⟨f, hc, hi, him, hl, v, h, hv'⟩ := c.marked i hv he
  let e := ballCoordinates (m + 1)
  have heq : (fun x ↦ f (e x)) '' ball 0 1 = {x | c.label x = i} :=
    (image_coordinates f).trans him
  have hb (x : E (m + 1)) (hx : x ∈ sphere 0 1) : c.dim (c.label (f (e x))) < c.dim i :=
    (hl _ ((ballCoordinates_sphere x).mpr hx)).trans_eq he.symm
  let b : Ball X (m + 1) :=
    { map := fun x ↦ f (e x)
      cont := hc.comp e.continuous.continuousOn (by
        intro x hx
        rcases (mem_closedBall.mp hx).lt_or_eq with h' | h'
        · exact ball_subset_closedBall ((ballCoordinates_ball x).mpr h')
        · exact sphere_subset_closedBall ((ballCoordinates_sphere x).mpr h'))
      inj := fun x hx y hy h' ↦ e.injective
        (hi ((ballCoordinates_ball x).mpr hx) ((ballCoordinates_ball y).mpr hy) h')
      isOpen_image := heq.symm ▸ c.isOpen_top i ht
      sep := by
        intro x hx
        rw [heq]
        exact fun h' ↦ (hb x hx).ne (congrArg c.dim h') }
  let s : sphere (0 : E (m + 1)) 1 := ⟨e.symm v, (ballCoordinates_sphere _).mp
    (show e (e.symm v) ∈ sphere 0 1 by rwa [Homeomorph.apply_symm_apply])⟩
  have hs : c.dim (c.label (b.map s.val)) = 0 := by
    change c.dim (c.label (f (e (e.symm v)))) = 0
    rwa [Homeomorph.apply_symm_apply]
  have hi' : inside b = {x | c.label x = i} := heq
  refine ⟨b, ⟨⟨s, {j // j ≠ i}, inferInstance, fun j ↦ c.dim j.val, fun j ↦ c.param j.val,
    fun j ↦ c.cont _, fun j ↦ c.inj _, ?_, ?_, ?_, ?_, ?_, ?_⟩⟩, hi'⟩
  · intro j k x y hx hy eq
    exact Subtype.ext ((c.interior _ x hx).symm.trans
      ((congrArg c.label eq).trans (c.interior _ y hy)))
  · intro j x hx
    change c.param _ x ∉ inside b
    rw [hi']
    exact c.avoid_top i ht _ j.property hx
  · intro x hx
    obtain ⟨j, w, hw, rfl⟩ := c.onto x
    change c.param j w ∉ inside b at hx
    rw [hi'] at hx
    have hj : j ≠ i := fun e' ↦ hx ((c.interior j w hw).trans e')
    exact ⟨⟨j, hj⟩, w, hw, rfl⟩
  · intro j k x y hx hy eq
    have h' := c.lower j.val x hx
    rwa [eq, c.interior k.val y hy] at h'
  · intro u j w hw eq
    have h' : c.dim (c.label (b.map u.val)) < c.dim i := hb _ u.property
    rwa [eq, c.interior j.val w hw, he] at h'
  · intro j w hw eq
    rwa [eq, c.interior j.val w hw] at hs

end TopologyByExample.CWConnectedSum.Decomposition

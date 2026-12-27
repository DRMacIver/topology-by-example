/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWConnectedSumDecomposition

/-!
# Products of finite cell decompositions with a marked top disk

The product characteristic disks have the maximum norm. A pair of boundary
points mapping to vertices marks a direction in a top disk of the product,
as required for the cylinder construction of a connected sum.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology

namespace TopologyByExample.CWConnectedSum

variable {X Y ι κ : Type} [TopologicalSpace X] [TopologicalSpace Y]

namespace Decomposition

/-- Label points by their unique open disk in a family of characteristic maps. -/
def ofDisks (d : ι → ℕ) (f : (i : ι) → (Fin (d i) → ℝ) → X)
    (cont : ∀ i, ContinuousOn (f i) (closedBall 0 1))
    (inj : ∀ i, InjOn (f i) (ball 0 1))
    (same : ∀ i j v w, v ∈ ball 0 1 → w ∈ ball 0 1 → f i v = f j w → i = j)
    (onto : ∀ x, ∃ i v, v ∈ ball 0 1 ∧ f i v = x)
    (lower : ∀ i j v w, v ∈ sphere 0 1 → w ∈ ball 0 1 → f i v = f j w → d j < d i) :
    Decomposition X ι := by
  refine ⟨d, fun x ↦ (onto x).choose, f, cont, inj, onto, ?_, ?_⟩
  · intro i v hv
    obtain ⟨w, hw, he⟩ := (onto (f i v)).choose_spec
    exact same _ i w v hw hv he
  · intro i v hv
    obtain ⟨w, hw, he⟩ := (onto (f i v)).choose_spec
    exact lower i _ v w hv hw he.symm

variable (c : Decomposition X ι) (g : Decomposition Y κ)

theorem le_of_closed (i : ι) {v : Fin (c.dim i) → ℝ} (h : v ∈ closedBall 0 1) :
    c.dim (c.label (c.param i v)) ≤ c.dim i := by
  rcases (mem_closedBall.mp h).lt_or_eq with hv | hv
  · rw [c.interior i v hv]
  · exact (c.lower i v hv).le

/-- Product decomposition using the maximum norm. -/
def prod : Decomposition (X × Y) (ι × κ) where
  dim p := c.dim p.1 + g.dim p.2
  label x := (c.label x.1, g.label x.2)
  param p v := (c.param p.1 (splitDisk _ _ v).1, g.param p.2 (splitDisk _ _ v).2)
  cont p := by
    have hc := (splitDisk (c.dim p.1) (g.dim p.2)).continuous
    exact ((c.cont _).comp hc.fst.continuousOn (fun _ h ↦ ((split_closed _ _ _).mp h).1)).prodMk
      ((g.cont _).comp hc.snd.continuousOn (fun _ h ↦ ((split_closed _ _ _).mp h).2))
  inj p v hv w hw he := by
    obtain ⟨hv₁, hv₂⟩ := (split_ball (c.dim p.1) (g.dim p.2) v).mp hv
    obtain ⟨hw₁, hw₂⟩ := (split_ball (c.dim p.1) (g.dim p.2) w).mp hw
    exact (splitDisk _ _).injective (Prod.ext (c.inj _ hv₁ hw₁ (congrArg Prod.fst he))
      (g.inj _ hv₂ hw₂ (congrArg Prod.snd he)))
  onto x := by
    obtain ⟨i, v, hv, he⟩ := c.onto x.1
    obtain ⟨j, w, hw, hf⟩ := g.onto x.2
    refine ⟨(i, j), (splitDisk _ _).symm (v, w), ?_, ?_⟩
    · rw [split_ball (c.dim i) (g.dim j), IsometryEquiv.apply_symm_apply]
      exact ⟨hv, hw⟩
    · simp only [IsometryEquiv.apply_symm_apply, he, hf]
  interior p v hv := by
    obtain ⟨h, h'⟩ := (split_ball (c.dim p.1) (g.dim p.2) v).mp hv
    exact Prod.ext (c.interior _ _ h) (g.interior _ _ h')
  lower p v hv := by
    obtain ⟨h, h'⟩ := (split_closed (c.dim p.1) (g.dim p.2) v).mp
      (sphere_subset_closedBall hv)
    rcases split_sphere (c.dim p.1) (g.dim p.2) hv with hl | hr
    · exact Nat.add_lt_add_of_lt_of_le (c.lower _ _ hl) (g.le_of_closed _ h')
    · exact Nat.add_lt_add_of_le_of_lt (c.le_of_closed _ h) (g.lower _ _ hr)

/-- Transport the disks and their labels by a homeomorphism. -/
def map (e : X ≃ₜ Y) : Decomposition Y ι where
  dim := c.dim
  label := c.label ∘ e.symm
  param i := e ∘ c.param i
  cont i := e.continuous.comp_continuousOn (c.cont i)
  inj i := fun _ hv _ hw h ↦ c.inj i hv hw (e.injective h)
  onto y := by
    obtain ⟨i, v, hv, he⟩ := c.onto (e.symm y)
    exact ⟨i, v, hv, (congrArg e he).trans (e.apply_symm_apply _)⟩
  interior i v hv := by
    simpa only [Function.comp_apply, Homeomorph.symm_apply_apply] using c.interior i v hv
  lower i v hv := by
    simpa only [Function.comp_apply, Homeomorph.symm_apply_apply] using c.lower i v hv

end Decomposition

/-- A finite decomposition with a marked direction of a top disk going to a vertex. -/
structure Marked (X : Type) [TopologicalSpace X] (d : ℕ) where
  /-- Cell indices. -/
  ι : Type
  /-- Finiteness of the decomposition. -/
  finite : Finite ι
  /-- The characteristic disks with their labels. -/
  cells : Decomposition X ι
  /-- Chosen cell. -/
  top : ι
  /-- Its dimension. -/
  degree : cells.dim top = d
  /-- It is of maximal dimension. -/
  bound : ∀ i, cells.dim i ≤ d
  /-- A point of the boundary mapping to a vertex. -/
  vertex : ∃ v ∈ sphere (0 : Fin (cells.dim top) → ℝ) 1,
    cells.dim (cells.label (cells.param top v)) = 0

namespace Marked

variable {d k : ℕ} (a : Marked X d)

attribute [instance] finite

/-- The product of two marked disks, marked at a pair of vertices. -/
def prod (b : Marked Y k) : Marked (X × Y) (d + k) where
  ι := a.ι × b.ι
  finite := inferInstance
  cells := a.cells.prod b.cells
  top := (a.top, b.top)
  degree := congrArg₂ (· + ·) a.degree b.degree
  bound p := Nat.add_le_add (a.bound p.1) (b.bound p.2)
  vertex := by
    let i := a.top
    let j := b.top
    let e := splitDisk (a.cells.dim i) (b.cells.dim j)
    obtain ⟨v, hv, he⟩ := a.vertex
    obtain ⟨w, hw, hf⟩ := b.vertex
    refine ⟨e.symm (v, w), ?_, ?_⟩
    · change dist (e.symm (v, w)) 0 = 1
      rw [split_dist (a.cells.dim i) (b.cells.dim j)]
      change max (dist (e (e.symm (v, w))).1 0) (dist (e (e.symm (v, w))).2 0) = 1
      simp only [IsometryEquiv.apply_symm_apply, mem_sphere.mp hv, mem_sphere.mp hw, max_self]
    · simp only [Decomposition.prod, e, i, j, IsometryEquiv.apply_symm_apply, he, hf, add_zero]

/-- Carry the marking along a homeomorphism. -/
def map (e : X ≃ₜ Y) : Marked Y d where
  ι := a.ι
  finite := a.finite
  cells := a.cells.map e
  top := a.top
  degree := a.degree
  bound := a.bound
  vertex := by
    obtain ⟨v, hv, he⟩ := a.vertex
    refine ⟨v, hv, ?_⟩
    change a.cells.dim (a.cells.label (e.symm (e (a.cells.param a.top v)))) = 0
    rwa [Homeomorph.symm_apply_apply]

end Marked
end TopologyByExample.CWConnectedSum

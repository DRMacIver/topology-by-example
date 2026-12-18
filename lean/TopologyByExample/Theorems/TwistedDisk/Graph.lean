/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwistedDisk.Data
public import TopologyByExample.Theorems.SparseTwin017

/-!
# Compactness and fibres of the twisted disk

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.TwistedDisk

open FilippovDiskConstructions

/-- Rotations which obstruct the designated paths and pass all the closed-set tests. -/
structure Plan extends Selection where
  /-- Rotation as a function of positive radius, with arbitrary values elsewhere. -/
  u : Request → ℝ → Circle
  cont : ∀ i, ContinuousOn (u i) (Ioi 0)
  rich : ∀ i, ∀ s ∈ tests i, Rich (p i) (u i) s
  block : ∀ i, ∀ z : unitInterval → Circle, Continuous z →
    (∀ t, i.val t ≠ p i → z t = dir (p i) (u i) (i.val t)) → False

namespace Plan

variable (P : Plan)

/-- The defining relations impose no condition at the centre of a rotation. -/
def graph : Set (ClosedDisk × (Request → Circle)) :=
  {x | ∀ i, x.1.val ≠ P.p i → x.2 i = dir (P.p i) (P.u i) x.1.val}

/-- The twisted disk of a plan. -/
abbrev Space := ↥P.graph

theorem continuousAt_dir (i : Request) {q : ℂ} (hq : q ≠ P.p i) :
    ContinuousAt (dir (P.p i) (P.u i)) q := by
  apply ContinuousAt.mul
  · exact ((P.cont i).continuousAt (isOpen_Ioi.mem_nhds (dist_pos.mpr hq))).tendsto.comp
      ((continuous_id.dist (continuous_const (y := P.p i))).tendsto q)
  · apply (show IsInducing ((↑) : Circle → ℂ) from .subtypeVal).continuousAt_iff.mpr
    have h := continuousAt_id (x := q) |>.sub (continuousAt_const (y := P.p i))
    apply (h.div (Complex.continuous_ofReal.continuousAt.comp h.norm)
      (Complex.ofReal_ne_zero.mpr (norm_ne_zero_iff.mpr (sub_ne_zero.mpr hq)))).congr
    filter_upwards [eventually_ne_nhds hq] with x hx
    change _ = ((radial (P.p i) x : Circle) : ℂ)
    exact congrArg (fun z : Circle ↦ (z : ℂ))
      (show (unitDir (P.p i) x hx : Circle) = radial (P.p i) x from (dite_eq_left hx).symm)

theorem closed_graph : IsClosed P.graph := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  simp only [graph, mem_compl_iff, mem_ofPred_eq, not_forall] at hx
  obtain ⟨i, hi, hne⟩ := hx
  have hq : Continuous (fun x : ClosedDisk × (Request → Circle) ↦ x.1.val) :=
    continuous_subtypeVal.comp continuous_fst
  have hz : Continuous (fun x : ClosedDisk × (Request → Circle) ↦ x.2 i) :=
    (continuous_apply i).comp continuous_snd
  have hd : ContinuousAt (fun y : ClosedDisk × (Request → Circle) ↦
      dir (P.p i) (P.u i) y.1.val) x :=
    (P.continuousAt_dir i hi).tendsto.comp (hq.tendsto x)
  filter_upwards [(hq.tendsto x).eventually_ne hi,
    (hz.continuousAt.ne_iff_eventually_ne hd).mp hne]
    with y hy hy'
  exact fun h ↦ hy' (h i hy)

instance : CompactSpace P.Space := isCompact_iff_compactSpace.mp P.closed_graph.isCompact

variable {P}

/-- Projection to the disk. -/
def base (x : P.Space) : ClosedDisk := x.val.1

/-- Projection to the complex plane. -/
def pos (x : P.Space) : ℂ := (base x).val

/-- The coordinate belonging to one centre. -/
def coord (i : Request) (x : P.Space) : Circle := x.val.2 i

theorem continuous_base : Continuous (base (P := P)) := continuous_fst.comp continuous_subtypeVal

theorem continuous_pos : Continuous (pos (P := P)) := continuous_subtypeVal.comp continuous_base

theorem continuous_coord (i : Request) : Continuous (coord (P := P) i) :=
  (continuous_apply i).comp (continuous_snd.comp continuous_subtypeVal)

theorem coord_eq (x : P.Space) (i : Request) (h : pos x ≠ P.p i) :
    coord i x = dir (P.p i) (P.u i) (pos x) := x.property i h

theorem ext {x y : P.Space} (h : pos x = pos y)
    (hc : ∀ i, pos x = P.p i → coord i x = coord i y) : x = y := by
  apply Subtype.ext
  refine Prod.ext (Subtype.ext h) (funext fun i ↦ ?_)
  change coord i x = coord i y
  by_cases hi : pos x = P.p i
  · exact hc i hi
  rw [coord_eq x i hi, coord_eq y i (h ▸ hi), h]

theorem ext_centre {x y : P.Space} (i : Request) (hx : pos x = P.p i)
    (hy : pos y = P.p i) (hc : coord i x = coord i y) : x = y := by
  refine ext (hx.trans hy.symm) fun j hj ↦ ?_
  rwa [P.inj (hj.symm.trans hx)]

variable (P)

theorem lift_exists (q : ClosedDisk) (a : Circle) :
    ∃ x : P.Space, base x = q ∧ ∀ i, q.val = P.p i → coord i x = a := by
  classical
  let z := fun i ↦ if q.val = P.p i then a else dir (P.p i) (P.u i) q.val
  refine ⟨⟨(q, z), fun i hi ↦ ite_eq_right hi⟩, rfl, fun i hi ↦ ?_⟩
  exact ite_eq_left hi

theorem onto : Function.Surjective (base (P := P)) := fun q ↦ by
  obtain ⟨x, h, _⟩ := P.lift_exists q 1
  exact ⟨x, h⟩

theorem range_pos : range (pos (P := P)) = Metric.closedBall 0 1 := by
  ext q
  refine ⟨fun ⟨x, hx⟩ ↦ hx ▸ (base x).property, fun hq ↦ ?_⟩
  obtain ⟨x, hx⟩ := P.onto ⟨q, hq⟩
  exact ⟨x, congrArg Subtype.val hx⟩

end Plan

end TopologyByExample.TwistedDisk

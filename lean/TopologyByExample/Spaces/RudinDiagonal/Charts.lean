/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinDiagonal.Atlas
import all TopologyByExample.Spaces.LeafBundle002
import all TopologyByExample.Theorems.EuclideanCharts

/-!
# The translation version of Rudin's surface

Keep the original pair of squares, the collapsed coordinates and
the upper chart. The preimage formula for a lower overlap is a
translation in the vertical coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.RudinDiagonal

open RudinManifold RudinManifold.Panel TopologicalSpace

/-- Upper chart at `none`, centred charts at the real abscissae. -/
def face : Option I → Panel
  | none => sheet none
  | some a => (panel a).p

theorem good (i : Option I) : Good (face i) := by
  cases i with
  | none => exact sheet_good none
  | some a => exact (panel a).good

theorem inherits_lower {i : Option I} {x : I} (h : x ∈ supp (face i)) :
    Agrees (face i) (panel x).p x := by
  cases i with
  | none => exact (Bool.false_ne_true h).elim
  | some a => exact agrees a x h

/-- All parametrisations preserve the same difference on any lower
fibre that occurs in them. -/
theorem difference {i : Option I} {x : I} (h : (face i x).1 = true) (y z : I) :
    height ((face i x).2 y) - height ((face i x).2 z) = height y - height z := by
  obtain ⟨e, hd, he⟩ := inherits_lower (i := i) (x := x) h
  rw [he.eq_of_nhds]
  simp only [reparam, (panel x).anchor, Function.comp_apply, id_eq, hd]

/-- Use a distinct type for the topology of the new atlas. -/
def Surface := RudinManifold.Space

/-- Parametrisation in a chart. -/
def param (i : Option I) : D → Surface := run (face i)

/-- Position in the upper or lower square. -/
def point (b : Bool) : D → Surface := incl b

/-- The continuous collapse to the ordinary half-strip. -/
def projection : Surface → I × ℝ := flat

instance : Nontrivial Surface := inferInstanceAs (Nontrivial RudinManifold.Space)

instance : TopologicalSpace Surface :=
  ⨆ i, TopologicalSpace.coinduced (param i) inferInstance

theorem anchor (x y : I) : param (some x) (x, y) = point true (x, y) := by
  simp only [param, run, face, (panel x).anchor, id_eq, point]
  rfl

theorem cover (z : Surface) : ∃ i d, param i d = z := by
  rcases z with ⟨_ | _, x, y⟩
  · exact ⟨none, (x, y), rfl⟩
  exact ⟨some x, (x, y), anchor _ _⟩

theorem continuous_param (i : Option I) : Continuous (param i) :=
  continuous_iSup_rng (i := i) continuous_coinduced_rng

theorem continuous_projection : Continuous projection := by
  apply continuous_iSup_dom.mpr
  intro i
  exact continuous_coinduced_dom.mpr (continuous_fst.prodMk (good i).cont)

private theorem overlap {i j : Option I} {x y z : I} (hb : (face i x).1 = true)
    (he : run (face i) (x, y) = run (face j) (x, z))
    {s : Set D} (hs : s ∈ 𝓝 (x, y)) :
    run (face j) ⁻¹' (run (face i) '' s) ∈ 𝓝 (x, z) := by
  have hb' : (face j x).1 = true := (congrArg Space.below he).symm.trans hb
  obtain ⟨e, _, he'⟩ := inherits_lower (i := i) (x := x) hb
  obtain ⟨f, _, hf'⟩ := inherits_lower (i := j) (x := x) hb'
  have heq : (face i x).2 y = (face j x).2 z := congrArg (fun a ↦ a.pos.2) he
  simp only [he'.eq_of_nhds, hf'.eq_of_nhds, reparam, (panel x).anchor,
    Function.comp_apply, id_eq] at heq
  let g : D → D := fun d ↦ (d.1, e.symm (f d.2))
  have hg : Continuous g := continuous_fst.prodMk
    (e.symm.continuous.comp (f.continuous.comp continuous_snd))
  have hg' : g (x, z) = (x, y) := by simp only [← heq, OrderIso.symm_apply_apply, g]
  have ht : Tendsto g (𝓝 (x, z)) (𝓝 (x, y)) := hg' ▸ hg.tendsto _
  filter_upwards [ht hs, (continuous_fst.tendsto (x, z)).eventually he',
    (continuous_fst.tendsto (x, z)).eventually hf'] with d hd h₁ h₂
  refine ⟨g d, hd, ?_⟩
  simp only [run, h₁, reparam, Function.comp_apply, OrderIso.apply_symm_apply, h₂, g]

/-- Each parametrisation identifies its square with an open subspace. -/
theorem embedding (i : Option I) : IsOpenEmbedding (param i) := by
  refine .of_continuous_injective_isOpenMap (continuous_param i) (run_inj (good i)) ?_
  intro s hs
  apply isOpen_iSup_iff.mpr
  intro j
  apply isOpen_coinduced.mpr
  rw [isOpen_iff_mem_nhds]
  rintro ⟨x, z⟩ ⟨⟨u, y⟩, hy, he⟩
  change run (face i) (u, y) = run (face j) (x, z) at he
  have h : u = x := congrArg (fun t ↦ t.pos.1) he
  subst u
  cases hb : (face i x).1 with
  | false => exact upper_overlap (good i) (good j) hb he (hs.mem_nhds hy)
  | true => exact overlap hb he (hs.mem_nhds hy)

/-- These are plane charts. -/
theorem euclidean : LocalModels.Fixed false Surface := by
  refine ⟨2, fun z ↦ ?_⟩
  obtain ⟨i, d, rfl⟩ := cover z
  exact (((LocalModels.self d).change plane).change
    _root_.Homeomorph.finTwoArrow.symm).push (embedding i)

end TopologyByExample.RudinDiagonal

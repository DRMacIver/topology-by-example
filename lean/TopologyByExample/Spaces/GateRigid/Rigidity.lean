/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateRigid.Germ

/-!
# Rigidity of the parameter projection on the small-circle locus

Changing a parameter would force some unrestricted coordinate to map
into its rim. This is incompatible with agreement on the small circles,
since the first projection on the target rim is a square, while the
source rim deforms to an even map inside the unrestricted coordinate.
Consequently the locus agreeing with the identity on almost all tests
preserves every parameter. For a deformation starting at the identity
this locus contains the entire initial parameter slice and is clopen
relative to the domain of the projected map.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter Function
open scoped unitInterval

namespace TopologyByExample.GateRigid

open Gate

variable {A : Set (B × I)} {r : C(A, B)}

/-- The first coordinate of a map into the rim cannot have the
homotopy class of squaring after restricting its domain to the rim. -/
theorem no_rim_collapse (f : C(Cell, Cell))
    (hout : ∀ m, ((f m).1 : ℂ) = (f m).2 ^ 2)
    (hh : square.Homotopic ⟨fun z ↦ (f (rim z)).1,
      (f.continuous.comp continuous_rim).fst⟩) : False := by
  let k : C(I × Circle, Cell) := f.comp ⟨shrink, continuous_shrink⟩
  let l : C(Circle, Cell) := k.comp ⟨fun z ↦ (1, z), continuous_const.prodMk continuous_id⟩
  let a : C(Circle, Circle) := ⟨fun z ↦ (l z).1, l.continuous.fst⟩
  let g : C(Circle, ℂ) := ⟨fun z ↦ (l z).2, l.continuous.snd⟩
  have he (z) : g (-z) = g z := by
    change (f (shrink (1, -z))).2 = (f (shrink (1, z))).2
    rw [shrink_one_neg]
  have hs (z) : (a z : ℂ) = g z ^ 2 := hout (shrink (1, z))
  apply not_homotopic_even_square he hs
  apply hh.trans
  refine ⟨{
    toContinuousMap := ⟨fun p ↦ (k p).1, k.continuous.fst⟩
    map_zero_left := fun z ↦ ?_
    map_one_left := fun z ↦ rfl
  }⟩
  change (f (shrink (0, z))).1 = _
  rw [shrink_zero]
  rfl

private theorem no_collapse {j : Index} {w : Parameters × I} (hp : Pass r w j)
    (hin : Inside j w.1)
    (ha : ∀ m, (changeOne w.1 j m (.inl hin), w.2) ∈ A)
    (hout : ∀ m, ¬ Inside j (projection (r ⟨(changeOne w.1 j m (.inl hin), w.2), ha m⟩))) :
    False := by
  obtain ⟨h, hh⟩ := hp
  let e : C(Cell, A) := ⟨fun m ↦ ⟨(changeOne w.1 j m (.inl hin), w.2), ha m⟩,
    ((continuous_changeOne (j := j) continuous_const continuous_id
      (fun _ ↦ .inl hin)).prodMk continuous_const).subtype_mk _⟩
  exact no_rim_collapse ((coordinate j).comp (r.comp e)) (fun m ↦ restricted (hout m)) hh

/-- Separate two real values by a closed rational interval around the first. -/
theorem rational_interval {x y : ℝ} (h : x ≠ y) :
    ∃ a b : ℚ, x ∈ Icc (a : ℝ) (b : ℝ) ∧ y ∉ Icc (a : ℝ) (b : ℝ) := by
  rcases h.lt_or_gt with he | he
  · obtain ⟨a, ha⟩ := exists_rat_lt x
    obtain ⟨b, hb, hb'⟩ := exists_rat_btwn he
    exact ⟨a, b, ⟨ha.le, hb.le⟩, fun hy ↦ hb'.not_ge hy.2⟩
  obtain ⟨a, ha, ha'⟩ := exists_rat_btwn he
  obtain ⟨b, hb⟩ := exists_rat_gt x
  exact ⟨a, b, ⟨ha'.le, hb.le⟩, fun hy ↦ ha.not_ge hy.1⟩

/-- Agreement on the cofinite family of test circles forces exact equality
of parameter sequences. -/
theorem locus_projection (ha : IsOpen A) {w : Parameters × I} (hw : w ∈ locus r) :
    projection (r ⟨base w, hw.1⟩) = w.1 := by
  funext i
  apply NNReal.eq
  by_contra he
  obtain ⟨a, b, hin, hout⟩ := rational_interval (Ne.symm he)
  let J (k : ℕ) : Index := (i, a, b, k)
  have hj : Injective J := fun _ _ h ↦ congrArg (fun j : Index ↦ j.2.2.2) h
  let O := {v : A | ¬ Inside (J 0) (projection (r v))}
  have ho : IsOpen O := by
    have hc : Continuous (fun v : A ↦ (projection (r v) i : ℝ)) :=
      NNReal.continuous_coe.comp ((continuous_apply i).comp
        (projection.continuous.comp r.continuous))
    exact (isClosed_Icc.preimage hc).isOpen_compl
  obtain ⟨U, hu, hu'⟩ := IsInducing.subtypeVal.isOpen_iff.mp ho
  have hU : base w ∈ U := by
    change (⟨base w, hw.1⟩ : A) ∈ Subtype.val ⁻¹' U
    rw [hu']
    exact hout
  obtain ⟨V, hv, hg⟩ := neighbourhood ((ha.inter hu).mem_nhds ⟨hw.1, hU⟩)
  obtain ⟨k, hk, hp⟩ := (hj.tendsto_cofinite.eventually (hg.and hw.2)).exists
  have h (m : Cell) := hk w (mem_of_mem_nhds hv) m (.inl hin)
  apply no_collapse hp hin (fun m ↦ (h m).1)
  intro m
  have hm : (⟨_, (h m).1⟩ : A) ∈ Subtype.val ⁻¹' U := (h m).2
  rw [hu'] at hm
  exact hm

/-- For a deformation admitting a projection to the thickening on an
open set, the initial identity extends to a relatively clopen part
of the parameter section on which every parameter is preserved. -/
theorem exists_locus {Y : Type*} [TopologicalSpace Y] {D : Set Y} (hd : IsOpen D)
    (q : C(D, B)) (F : C(B × I, Y)) (h₀ : ∀ b, F (b, 0) ∈ D)
    (he : ∀ b, q ⟨F (b, 0), h₀ b⟩ = b) :
    ∃ W : Set (Parameters × I), IsOpen W ∧
      IsClosed ({z | F (sectionMap z.1, z.2) ∈ D}ᶜ ∪ W) ∧
      (∀ x, (x, 0) ∈ W) ∧
      ∀ z ∈ W, ∃ h, projection (q ⟨F (sectionMap z.1, z.2), h⟩) = z.1 := by
  let A := F ⁻¹' D
  have ha : IsOpen A := hd.preimage F.continuous
  let r : C(A, B) := q.comp ⟨_, F.continuous.restrictPreimage⟩
  refine ⟨locus r, isOpen_locus r ha, isClosed_locus r ha, initial r h₀ he, ?_⟩
  exact fun z hz ↦ ⟨hz.1, locus_projection ha hz⟩

end TopologyByExample.GateRigid

/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.OpenProblems.Solutions.HilbertCubeSlices

/-!
# A nowhere dense slice and a transverse arc cannot lie in a group subspace

Take the union of the middle slice in coordinate zero and the arc on which every
other coordinate is one. Following the truncation argument of
TBE-OP-0467, assume both lie in a group subspace. Translate the arc by the group difference
between a retraction to the middle slice and its truncation in one distant coordinate.
The translation moves the zeroth coordinate by less than a quarter, uniformly on the cube.

Use the zeroth coordinate of a test self-map as a parameter along the arc. Its fixed-point
equation forces the translated point onto the middle slice. The other coordinates then force
the translated point to equal the retraction. Group cancellation would make the truncated point
equal a point of the arc, although their distant coordinates are zero and one.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Function Topology
open scoped unitInterval
open TopologyByExample.OpenProblems.QagtPartQ3

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5792

private abbrev Q := ℕ → I
private noncomputable def half : I := ⟨1 / 2, by constructor <;> norm_num⟩
private def sheet (i : ℕ) (c : I) : Set Q := {x | x i = c}

private theorem closed_sheet (i : ℕ) (c : I) : IsClosed (sheet i c) :=
  isClosed_eq (continuous_apply _) continuous_const

private theorem thin_sheet (i : ℕ) (c : I) : IsNowhereDense (sheet i c) := by
  rw [IsNowhereDense, (closed_sheet i c).closure_eq]
  change interior ((Function.eval i : Q → I) ⁻¹' {c}) = ∅
  rw [← (isOpenMap_eval i).preimage_interior_eq_interior_preimage (continuous_apply i),
    interior_singleton]
  rfl

private def pin (x : Q) (v : I) : Q := Function.update x 0 v
private theorem continuous_pin : Continuous (fun p : Q × I ↦ pin p.1 p.2) := continuous_update 0

private def edge (t : I) : Q := pin (fun _ ↦ 1) t
private noncomputable def cross : Set Q := sheet 0 half ∪ range edge

private theorem closed_edge : IsClosed (range edge) := (isCompact_range
  (continuous_pin.comp (continuous_const.prodMk continuous_id) : Continuous edge)).isClosed

private theorem thin_edge : IsNowhereDense (range edge) := by
  apply (thin_sheet 1 1).mono
  rintro _ ⟨t, rfl⟩
  norm_num [sheet, edge, pin]

private theorem no_group : ¬ IsGroupwiseEmbedded cross := by
  classical
  rintro ⟨Z, incl, grp, hgrp⟩
  let R (x : Q) : Z := ⟨pin x half, incl (.inl (by simp [sheet, pin]))⟩
  let E (p : Q × Q) : Z := ⟨pin (fun i ↦ min (p.2 i) (p.1 i)) half,
    incl (.inl (by simp [sheet, pin]))⟩
  let Y (x : Q) : Z := ⟨pin (fun _ ↦ 1) (x 0), incl (.inr ⟨x 0, rfl⟩)⟩
  have hR : Continuous R := (continuous_pin.comp
    (continuous_id.prodMk continuous_const)).subtype_mk _
  have hE : Continuous E := by
    have hm : Continuous (fun p : Q × Q ↦ fun i ↦ min (p.2 i) (p.1 i)) :=
      continuous_pi fun i ↦
        ((continuous_apply i).comp continuous_snd).min ((continuous_apply i).comp continuous_fst)
    exact (continuous_pin.comp (hm.prodMk continuous_const)).subtype_mk _
  have hY : Continuous Y := (continuous_pin.comp
    (continuous_const.prodMk (continuous_apply 0))).subtype_mk _
  let H (p : Q × Q) : Z := R p.2 * (E p)⁻¹ * Y p.2
  have hH : Continuous H := ((hR.comp continuous_snd).mul hE.inv).mul (hY.comp continuous_snd)
  let top : Q := fun _ ↦ 1
  have same (x : Q) : E (top, x) = R x := by
    apply Subtype.ext
    change pin (fun i ↦ min (x i) 1) half = pin x half
    congr 1
    funext i
    exact min_eq_left (x i).property.2
  let err (p : Q × Q) : ℝ := ((H p).val 0).val - (p.2 0).val
  have herr : Continuous err := (continuous_subtypeVal.comp ((continuous_apply 0).comp
    (continuous_subtypeVal.comp hH))).sub (continuous_subtypeVal.comp
    ((continuous_apply 0).comp continuous_snd))
  let O : Set (Q × Q) := err ⁻¹' Ioo (-(1 / 4)) (1 / 4)
  have hin : ({top} : Set Q) ×ˢ univ ⊆ O := by
    rintro ⟨s,x⟩ ⟨hs,-⟩
    change s = top at hs
    subst s
    change (((R x * (E (top, x))⁻¹ * Y x).val 0).val - (x 0).val) ∈ Ioo (-(1 / 4)) (1 / 4)
    rw [same, mul_inv_cancel, one_mul]
    norm_num [Y, pin]
  obtain ⟨U, V, hU, _, hu, hv, tube⟩ :=
    generalized_tube_lemma isCompact_singleton isCompact_univ (isOpen_Ioo.preimage herr) hin
  let mask (n i : ℕ) : I := if i = n + 2 then 0 else 1
  have lim : Tendsto mask atTop (𝓝 top) := by
    apply tendsto_pi_nhds.mpr
    intro i
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_ge_atTop i] with n hn
    simp [mask, top, show i ≠ n + 2 by omega]
  have hm : ∀ᶠ n in atTop, mask n ∈ U := lim (hU.mem_nhds (hu (mem_singleton _)))
  obtain ⟨n, hn⟩ := hm.exists
  let A (x : Q) := H (mask n, x)
  have hA : Continuous A := hH.comp (continuous_const.prodMk continuous_id)
  have small (x : Q) : err (mask n, x) ∈ Ioo (-(1 / 4)) (1 / 4) :=
    tube ⟨hn, hv (mem_univ x)⟩
  let feedback (x : Q) : I := ⟨1 / 2 - err (mask n, x), by
    obtain ⟨hl, hr⟩ := small x
    constructor <;> linarith⟩
  have hfb : Continuous feedback := (continuous_const.sub
    (herr.comp (continuous_const.prodMk continuous_id))).subtype_mk _
  let F (x : Q) := pin (A x).val (feedback x)
  have hF : Continuous F := continuous_pin.comp ((continuous_subtypeVal.comp hA).prodMk hfb)
  obtain ⟨x, hx⟩ := PolishSpaces.fixedPointProperty_hilbertCube.out F hF
  have hzero := congrArg (fun z : Q ↦ (z 0).val) hx
  change (pin (A x).val (feedback x) 0).val = (x 0).val at hzero
  simp only [pin, Function.update_self] at hzero
  change 1 / 2 - (((A x).val 0).val - (x 0).val) = (x 0).val at hzero
  have heq : R x * (E (mask n, x))⁻¹ * Y x = R x := by
    apply Subtype.ext
    funext i
    by_cases hi : i = 0
    · subst i
      apply Subtype.ext
      change ((A x).val 0).val = (pin x half 0).val
      simp only [pin, Function.update_self]
      change _ = 1 / 2
      linarith
    · have h := congrFun hx i
      change pin (A x).val (feedback x) i = x i at h
      change (A x).val i = pin x half i
      simpa [pin, hi] using h
  have hc : (E (mask n, x))⁻¹ * Y x = 1 := by
    apply mul_left_cancel (a := R x)
    rwa [← mul_assoc, mul_one]
  have he : Y x = E (mask n, x) := by simpa using congrArg (fun z : Z ↦ E (mask n, x) * z) hc
  have bad := congrArg (fun z : Z ↦ (z.val (n + 2)).val) he
  simp [Y, E, pin, mask] at bad

/-- The middle slice together with the transverse edge refutes the nowhere dense assertion. -/
theorem disproved : ¬ ArhangelskiiVanMillHilbertCubeNowhereDenseClosedGroupwise := by
  intro h
  have hc : IsClosed cross := (closed_sheet 0 half).union closed_edge
  have thin : IsNowhereDense cross := (thin_sheet 0 half).union thin_edge
  exact no_group (h cross hc (by simpa only [IsNowhereDense, hc.closure_eq] using thin))

private theorem two_pieces :
    IsGroupwiseEmbedded (sheet 0 half) ∧ IsGroupwiseEmbedded (range edge) := by
  obtain ⟨f, hf, cover⟩ := HilbertCubeSlices.exists_embedding half (by norm_num [half])
  obtain ⟨Z, hin, group⟩ := HilbertCubeSlices.groupwiseEmbedded_pseudoInterior f hf
  refine ⟨⟨Z, cover.trans hin, group⟩, ?_⟩
  obtain ⟨g, hg, all⟩ := HilbertCubeSlices.exists_embedding 1 (by norm_num)
  let e : Q ≃ₜ Q := Homeomorph.piCongrLeft (Y := fun _ : ℕ ↦ I) (Equiv.swap 0 1)
  obtain ⟨W, hw, grp⟩ :=
    HilbertCubeSlices.groupwiseEmbedded_pseudoInterior (e ∘ g) (e.isEmbedding.comp hg)
  refine ⟨W, fun z hz ↦ hw ?_, grp⟩
  have hone : z 1 = 1 := by
    obtain ⟨u, rfl⟩ := hz
    norm_num [edge, pin]
  have hzero : (e.symm z) 0 = 1 := by
    simpa [e, Homeomorph.piCongrLeft_symm_apply] using hone
  obtain ⟨x, hx, he⟩ := all hzero
  exact ⟨x, hx, by simp [Function.comp_apply, he]⟩

/-- In the Hilbert cube, two compact groupwise embedded subspaces can have a union that
is not groupwise embedded (Arhangel’skii and van Mill, Question 4.4). -/
theorem finite_union_disproved : ¬ ArhangelskiiVanMillGroupwiseEmbeddedUnion := by
  intro h
  exact no_group (h ℕ _ _ inferInstance (closed_sheet 0 half).isCompact closed_edge.isCompact
    two_pieces.1 two_pieces.2)

end TopologyByExample.OpenProblems.Solutions.TbeOp5792

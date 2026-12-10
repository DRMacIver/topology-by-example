/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# A closed Hilbert cube slab is not groupwise embedded

We answer Question 4.2 of Arhangel'skii and van Mill, *Groupwise embedded subspaces of
Tychonoff cubes*, Questions and Answers in General Topology 40 (2022), 107–112, negatively.
Retract the Hilbert cube onto the slab where the first coordinate is at most one half.
Truncating a single distant coordinate is uniformly close to the identity on the slab.
If a group subspace contained the slab, the Hilbert cube fixed-point property applied to
a small group translation of that truncation error would force a prescribed point of
the slab to occur in the truncated image.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Function Topology
open scoped unitInterval
open TopologyByExample.OpenProblems.QagtPartQ3

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0467

private abbrev Q := ℕ → I
private noncomputable def half : I := ⟨1 / 2, by constructor <;> norm_num⟩
private def slab : Set Q := {x | x 0 ≤ half}
private noncomputable def cap (x : Q) (i : ℕ) : I := if i = 0 then min (x i) half else x i
private def topPoint : Q := fun _ ↦ 1
private def farPoint : Q := fun i ↦ if i = 0 then 0 else 1

private theorem cap_cont : Continuous cap := by
  apply continuous_pi
  intro i
  by_cases hi : i = 0
  · simpa [cap, hi] using
      (continuous_apply (0 : ℕ) (A := fun _ ↦ I)).min (continuous_const (y := half))
  · simpa [cap, hi] using (continuous_apply i (A := fun _ ↦ I))

private theorem cap_of_mem {x : Q} (hx : x ∈ slab) : cap x = x := by
  change x 0 ≤ half at hx
  funext i
  by_cases hi : i = 0
  · subst i
    simp [cap, min_eq_left hx]
  · simp [cap, hi]

private theorem no_group : ¬ IsGroupwiseEmbedded slab := by
  classical
  rintro ⟨Z, hZ, grp, hgrp⟩
  let R (x : Q) : Z := ⟨cap x, hZ (by change cap x 0 ≤ half; simp [cap])⟩
  let E (p : Q × Q) : Z := ⟨fun i ↦ min ((cap p.2) i) (p.1 i), hZ (by
    change min (cap p.2 0) (p.1 0) ≤ half
    exact (min_le_left _ _).trans (by simp [cap]))⟩
  have hR : Continuous R := cap_cont.subtype_mk _
  have hE : Continuous E := by
    apply Continuous.subtype_mk
    exact continuous_pi fun i ↦
      ((continuous_apply i).comp (cap_cont.comp continuous_snd)).min
        ((continuous_apply i).comp continuous_fst)
  have same (x : Q) : E (topPoint, x) = R x := by
    apply Subtype.ext
    funext i
    exact min_eq_left (cap x i).property.2
  let y : Z := ⟨farPoint, hZ (by change farPoint 0 ≤ half; norm_num [farPoint, half])⟩
  -- At the all-ones mask the two factors cancel and the result is the interior point y.
  let H (p : Q × Q) : Z := R p.2 * (E p)⁻¹ * y
  have hH : Continuous H := ((hR.comp continuous_snd).mul hE.inv).mul continuous_const
  let O := {p : Q × Q | ((H p).val 0).val < (1 / 2 : ℝ)}
  have hO : IsOpen O := isOpen_lt (continuous_subtypeVal.comp
      ((continuous_apply 0).comp (continuous_subtypeVal.comp hH))) continuous_const
  have hin : ({topPoint} : Set Q) ×ˢ (univ : Set Q) ⊆ O := by
    rintro ⟨s, x⟩ ⟨hs, _⟩
    have hst : s = topPoint := hs
    subst s
    change ((R x * (E (topPoint, x))⁻¹ * y).val 0).val < 1 / 2
    rw [same, mul_inv_cancel, one_mul]
    norm_num [y, farPoint]
  -- Compactness makes one choice of mask work on the whole cube.
  obtain ⟨U, V, hU, _, hs, hV, htube⟩ :=
    generalized_tube_lemma isCompact_singleton isCompact_univ hO hin
  let mask (n i : ℕ) : I := if i = n + 1 then 0 else 1
  have lim : Tendsto mask atTop (𝓝 topPoint) := by
    apply tendsto_pi_nhds.mpr
    intro i
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_ge_atTop i] with n hn
    simp [mask, topPoint, show i ≠ n + 1 by omega]
  have hmask : ∀ᶠ n in atTop, mask n ∈ U := lim (hU.mem_nhds (hs (mem_singleton _)))
  obtain ⟨n, hn⟩ := hmask.exists
  let F (x : Q) : Q := (H (mask n, x)).val
  have hF : Continuous F :=
    continuous_subtypeVal.comp (hH.comp (continuous_const.prodMk continuous_id))
  obtain ⟨x, hx⟩ := PolishSpaces.fixedPointProperty_hilbertCube.out F hF
  have hxs : x ∈ slab := by
    have h := htube (show (mask n, x) ∈ U ×ˢ V from ⟨hn, hV (mem_univ x)⟩)
    change ((F x) 0).val < (1 / 2 : ℝ) at h
    rw [hx] at h
    exact h.le
  -- At a fixed point the cap is inactive, so group cancellation forces E to hit y.
  have heq : R x * (E (mask n, x))⁻¹ * y = R x := by
    apply Subtype.ext
    exact hx.trans (cap_of_mem hxs).symm
  have he : E (mask n, x) = y := by
    have hc : (E (mask n, x))⁻¹ * y = 1 := by
      apply mul_left_cancel (a := R x)
      rwa [← mul_assoc, mul_one]
    simpa using (congrArg (fun z : Z ↦ E (mask n, x) * z) hc).symm
  have bad := congrArg (fun z : Z ↦ (z.val (n + 1)).val) he
  simp [E, mask, y, farPoint] at bad

/-- The proper closed slab cut out by the zeroth coordinate cannot be contained in any
topological-group subspace of the Hilbert cube. -/
theorem disproved : ¬ ArhangelskiiVanMillHilbertCubeProperClosedGroupwise := by
  intro h
  apply no_group (h slab (isClosed_le (continuous_apply _) continuous_const) ?_)
  intro hall
  have ht : topPoint ∈ slab := hall ▸ mem_univ _
  change (1 : ℝ) ≤ 1 / 2 at ht
  linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp0467

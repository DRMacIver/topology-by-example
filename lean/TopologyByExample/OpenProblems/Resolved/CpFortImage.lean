/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpFortSignals
import TopologyByExample.Theorems.CompactHausdorffExamples

/-!
# An image of a dense subspace of Cₚ on an Eberlein compactum

Take the ratio of the marker detector to the sum of the detector,
the given tag and the value at infinity, all taken in absolute value.
The common domain is dense because it contains every function with
nonzero value at infinity. For the special functions with one active
marker and all earlier tags active, the numerator and the tag are
never simultaneously zero. Their images are exactly the ordinal tails.
A nonzero constant function realizes the empty tail.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set OnePoint

namespace TopologyByExample.OpenProblems.Resolved.CpFort

private theorem dense {S : Set (CpSpace X)} (hs : ∀ f : CpSpace X, f.val ∞ ≠ 0 → f ∈ S) :
    Dense S := by
  intro f
  let g (t : ℝ) : CpSpace X :=
    ⟨fun x ↦ f.val x + (t - f.val ∞), f.property.add continuous_const⟩
  have hg : Continuous g := (continuous_pi fun x ↦
    (continuous_const (y := f.val x)).add (continuous_id.sub continuous_const)).subtype_mk _
  have he : g (f.val ∞) = f := Subtype.ext (funext fun x ↦ by simp [g])
  refine mem_closure_iff.mpr fun U ho hu ↦ ?_
  obtain ⟨t, ht, hU⟩ := (dense_compl_singleton (0 : ℝ)).exists_mem_open
    (ho.preimage hg) ⟨f.val ∞, by rwa [mem_preimage, he]⟩
  exact ⟨g t, hU, hs _ (by change f.val ∞ + (t - f.val ∞) ≠ 0; simpa using ht)⟩

private theorem image :
    ∃ (S : Set (CpSpace X)) (f : S → OmegaOne → ℝ),
      Dense S ∧ Continuous f ∧ ∀ x, cut x ∈ range f := by
  choose p hp he using detector
  let den (g : CpSpace X) (i : OmegaOne) := |p i g| + |g.val (point i true)| + |g.val ∞|
  let S := {g : CpSpace X | ∀ i, den g i ≠ 0}
  let f (g : S) (i : OmegaOne) := |p i g.val| / den g.val i
  have ev (x : X) : Continuous (fun g : CpSpace X ↦ g.val x) :=
    (continuous_apply x).comp continuous_subtypeVal
  refine ⟨S, f, dense ?_, continuous_pi fun i ↦ ?_, ?_⟩
  · intro g h i
    exact (add_pos_of_nonneg_of_pos (add_nonneg (abs_nonneg _) (abs_nonneg _))
      (abs_pos.mpr h)).ne'
  · have hd : Continuous (fun g : CpSpace X ↦ den g i) :=
      ((hp i).abs.add (ev (point i true)).abs).add (ev ∞).abs
    exact (((hp i).abs.comp continuous_subtypeVal).div (hd.comp continuous_subtypeVal)
      (fun g ↦ g.property i))
  · refine OnePoint.forall.mpr ⟨?_, fun β ↦ ?_⟩
    · let g : CpSpace X := ⟨fun _ ↦ 1, continuous_const⟩
      have hz (i : OmegaOne) : p i g = 0 :=
        not_ne_iff.mp fun h ↦ by simpa [g] using (he i g).mp h
      have hS : g ∈ S := by
        intro i
        unfold den
        rw [hz]
        norm_num [g]
      refine ⟨⟨g, hS⟩, funext fun i ↦ ?_⟩
      change |p i g| / den g i = cut ∞ i
      rw [hz, abs_zero, zero_div, cut_zero]
    · obtain ⟨g, hinf, hm, ht⟩ := signal β
      have hpm (i : OmegaOne) : p i g ≠ 0 ↔ β ≤ i := by
        rw [he i g, hinf]
        simp [hm]
      have hS : g ∈ S := by
        intro i
        unfold den
        rcases le_or_gt β i with h | h
        · exact (add_pos_of_pos_of_nonneg
            (add_pos_of_pos_of_nonneg (abs_pos.mpr ((hpm i).mpr h)) (abs_nonneg _))
            (abs_nonneg _)).ne'
        · exact (add_pos_of_pos_of_nonneg
            (add_pos_of_nonneg_of_pos (abs_nonneg _) (abs_pos.mpr ((ht i).mpr h)))
            (abs_nonneg _)).ne'
      refine ⟨⟨g, hS⟩, funext fun i ↦ ?_⟩
      change |p i g| / den g i = cut β i
      rw [cut_eq]
      split
      next hi =>
        have hz : g.val (point i true) = 0 :=
          not_ne_iff.mp fun h ↦ hi.not_gt ((ht i).mp h)
        unfold den
        rw [hinf, hz, abs_zero, add_zero, add_zero,
          div_self ((abs_pos.mpr ((hpm i).mpr hi)).ne')]
      next hi =>
        have hz : p i g = 0 := not_ne_iff.mp fun h ↦ hi ((hpm i).mp h)
        rw [hz, abs_zero, zero_div]

/-- TBE-OP-2327, negative in ZFC. -/
public theorem op2327 : ¬ TkachukCpVol4.EberleinDenseCpImageCompactCountablyTight := by
  intro h
  obtain ⟨S, f, hs, hf, hr⟩ := image
  obtain ⟨B, hb, hnt⟩ := obstruction _ hr
  exact hnt (h X (range f) S inferInstance CompactHausdorff.fort_eberleinCompact hs
    inferInstance ⟨rangeFactorization f, hf.rangeFactorization, rangeFactorization_surjective⟩ B hb)

end TopologyByExample.OpenProblems.Resolved.CpFort

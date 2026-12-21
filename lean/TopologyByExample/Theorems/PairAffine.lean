/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCover
public import Mathlib.Topology.CompactOpen
import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Tactic.Ring

/-!
# Separating countably many pairs in the Hilbert cube

Continuous affine functions form a closed subspace of the continuous
real-valued functions. Separating the two entries of a given pair is an
open dense condition, since one can perturb the function by a small
multiple of a coordinate on which those entries differ. Baire's theorem
allows countably many pairs to be separated simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.HilbertPairs

private def affineFunctions : Set C(Cube, ℝ) :=
  {f | ∀ (t : I) (x y : Cube), f (fun n ↦ Icc.convexComb (x n) (y n) t) =
    (1 - (t : ℝ)) * f x + (t : ℝ) * f y}

private theorem closed_affine : IsClosed affineFunctions := by
  simp only [affineFunctions, ofPred_forall]
  refine isClosed_iInter fun t ↦ isClosed_iInter fun x ↦ isClosed_iInter fun y ↦ ?_
  exact isClosed_eq (continuous_eval_const _)
    ((continuous_const.mul (continuous_eval_const x)).add
      (continuous_const.mul (continuous_eval_const y)))

private def separates (p : Total) : Set affineFunctions :=
  {f | f.val p.val.1 ≠ f.val p.val.2}

private theorem open_separates (p : Total) : IsOpen (separates p) :=
  isOpen_ne_fun ((continuous_eval_const p.val.1).comp continuous_subtypeVal)
    ((continuous_eval_const p.val.2).comp continuous_subtypeVal)

private def perturb (f : affineFunctions) (n : ℕ) (r : ℝ) : affineFunctions :=
  ⟨⟨fun x ↦ f.val x + r * x n,
    f.val.continuous.add (continuous_const.mul (continuous_subtypeVal.comp (continuous_apply n)))⟩,
    by
      intro t x y
      change f.val (fun i ↦ Icc.convexComb (x i) (y i) t) +
        r * (Icc.convexComb (x n) (y n) t : ℝ) =
        (1 - (t : ℝ)) * (f.val x + r * x n) + (t : ℝ) * (f.val y + r * y n)
      rw [f.property t x y, Icc.coe_convexComb]
      ring⟩

private theorem continuous_perturb (f : affineFunctions) (n : ℕ) : Continuous (perturb f n) := by
  apply Continuous.subtype_mk
  apply ContinuousMap.continuous_of_continuous_uncurry
  change Continuous (fun p : ℝ × Cube ↦ f.val p.2 + p.1 * p.2 n)
  exact (f.val.continuous.comp continuous_snd).add
    (continuous_fst.mul (continuous_subtypeVal.comp ((continuous_apply n).comp continuous_snd)))

private theorem dense_separates (p : Total) : Dense (separates p) := by
  refine dense_iff_inter_open.mpr ?_
  rintro U ho ⟨f, hf⟩
  by_cases h : f.val p.val.1 = f.val p.val.2
  · obtain ⟨n, hn⟩ := Function.ne_iff.mp p.property
    have hz : perturb f n 0 = f := by
      apply Subtype.ext
      ext x
      change f.val x + (0 : ℝ) * x n = f.val x
      simp
    have hu : perturb f n ⁻¹' U ∈ 𝓝 (0 : ℝ) :=
      (ho.preimage (continuous_perturb f n)).mem_nhds (by rwa [mem_preimage, hz])
    obtain ⟨r, hr, hrU⟩ := Filter.nonempty_of_mem
      (inter_mem (self_mem_nhdsWithin : Ioi (0 : ℝ) ∈ 𝓝[>] 0) (mem_nhdsWithin_of_mem_nhds hu))
    refine ⟨perturb f n r, hrU, ?_⟩
    change f.val p.val.1 + r * p.val.1 n ≠ f.val p.val.2 + r * p.val.2 n
    rw [h]
    exact fun he ↦ hn (Subtype.ext (mul_left_cancel₀ (ne_of_gt hr) (add_left_cancel he)))
  exact ⟨f, hf, h⟩

/-- One continuous affine function separates both entries of every pair in a
countable collection, in either ordering. -/
public theorem exists_affine (S : Set Space) (hc : S.Countable) :
    ∃ f : C(Cube, ℝ), (∀ (t : I) (x y : Cube), f (fun n ↦ Icc.convexComb (x n) (y n) t) =
      (1 - (t : ℝ)) * f x + (t : ℝ) * f y) ∧
      ∀ p : Total, project p ∈ S → f p.val.1 ≠ f p.val.2 := by
  have : CompleteSpace affineFunctions := closed_affine.completeSpace_coe
  have : Nonempty affineFunctions := ⟨⟨0, by intro t x y; simp⟩⟩
  choose lift hl using quotient_covering.surjective
  have hd := dense_biInter_of_isOpen (f := fun s ↦ separates (lift s))
    (fun _ _ ↦ open_separates _) hc (fun _ _ ↦ dense_separates _)
  obtain ⟨f, hf⟩ := hd.nonempty
  refine ⟨f.val, f.property, fun p hp ↦ ?_⟩
  have hi := mem_iInter₂.mp hf (project p) hp
  rcases project_eq_iff.mp (hl (project p)) with he | he <;> rw [he] at hi
  · exact hi
  · exact fun h ↦ hi h.symm

end TopologyByExample.HilbertPairs

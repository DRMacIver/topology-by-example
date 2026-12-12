/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpIntervalSquare.PivotalCoordinates

/-!
# Matching coordinates across a continuous right inverse

Suppose a continuous map between two pointwise function spaces has a continuous right inverse.
Apply the finite control lemma in each direction. At least one reverse control set must contain
the original output coordinate. Otherwise a function supported away from all of the reverse
controls contradicts the right inverse identity. Labelling the two matched coordinates gives
a countable cover by closed relations, each single-valued in both directions.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.CpIntervalSquare

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private def zeroFn (X : Type) [TopologicalSpace X] : CpSpace X :=
  ⟨fun _ ↦ 0, continuous_const⟩

private def rescale (G : CpSpace Y → CpSpace X) (k : ℕ) (f : CpSpace Y) : CpSpace X :=
  ⟨fun x ↦ ((k : ℝ) + 2) * ((G f).val x - (G (zeroFn Y)).val x),
    continuous_const.mul ((G f).prop.sub (G (zeroFn Y)).prop)⟩

private theorem continuous_rescale (G : CpSpace Y → CpSpace X) (hG : Continuous G) (k : ℕ) :
    Continuous (rescale G k) :=
  (continuous_pi (fun x ↦ continuous_const.mul
    ((((continuous_apply x).comp continuous_subtypeVal).comp hG).sub continuous_const))).subtype_mk
      _

/-- If `H` admits a continuous right inverse, countably many closed partial matchings between
the bases cover its output base. Each matching has injective projections in both directions. -/
theorem closed_matching_cover [T35Space X] [T35Space Y]
    [SeparableSpace C(X, ℝ)] [SeparableSpace C(Y, ℝ)]
    (H : CpSpace X → CpSpace Y) (hH : Continuous H)
    (G : CpSpace Y → CpSpace X) (hG : Continuous G) (hs : RightInverse G H) :
    ∃ R : (Code × ℕ × Code) → Set (Y × X), (∀ j, IsClosed (R j)) ∧
      (∀ j y x x', (y, x) ∈ R j → (y, x') ∈ R j → x = x') ∧
      (∀ j x y y', (y, x) ∈ R j → (y', x) ∈ R j → y = y') ∧
      (∀ y, ∃ j x, (y, x) ∈ R j) := by
  classical
  let R (j : Code × ℕ × Code) : Set (Y × X) :=
    {p | pivot H j.1 p} ∩ Prod.swap ⁻¹' {p | pivot (rescale G j.2.1) j.2.2 p}
  refine ⟨R, fun j ↦ (closed_pivot H j.1).inter ((closed_pivot _ _).preimage
    (continuous_snd.prodMk continuous_fst)), ?_, ?_, ?_⟩
  · exact fun j y x x' h h' ↦ unique H j.1 h.1 h'.1
  · exact fun j x y y' h h' ↦ unique (rescale G j.2.1) j.2.2 h.2 h'.2
  intro y
  obtain ⟨k, S, ctrl, lab⟩ := forward H hH (G (zeroFn Y))
    (fun z ↦ congrArg (fun f : CpSpace Y ↦ f.val z) (hs (zeroFn Y))) y
  have hz (x : X) : (rescale G k (zeroFn Y)).val x = 0 := by simp [rescale]
  choose n T rev labels using fun x : S ↦
    forward (rescale G k) (continuous_rescale G hG k) (zeroFn Y) hz x.val
  let A : Set Y := ⋃ x : S, ↑(T x)
  have hit : y ∈ A := by
    by_contra miss
    have fin : A.Finite := finite_iUnion fun x ↦ (T x).finite_toSet
    obtain ⟨v, hv, hy, hA⟩ := CompletelyRegularSpace.completely_regular_isOpen y Aᶜ
      fin.isClosed.isOpen_compl miss
    let g : CpSpace Y := ⟨fun t ↦ 2 * (1 - (v t).val),
      continuous_const.mul (continuous_const.sub (continuous_subtypeVal.comp hv))⟩
    have hg (z : Y) (zh : z ∈ A) : g.val z = 0 := by
      have h : v z = 1 := hA (by simpa only [compl_compl] using zh)
      simp [g, h]
    have bound := ctrl (G g) (fun x hx ↦ by
      let i : S := ⟨x, hx⟩
      have hb := rev i g (fun z hz ↦ by
        rw [hg z (mem_iUnion.mpr ⟨i, hz⟩)]
        change dist (0 : ℝ) 0 < 1 / ((n i : ℝ) + 1)
        rw [dist_self]
        positivity)
      change |((k : ℝ) + 2) * ((G g).val x - (G (zeroFn Y)).val x)| ≤ 1 at hb
      rw [abs_mul, abs_of_pos (by positivity : 0 < (k : ℝ) + 2)] at hb
      rw [Real.dist_eq, lt_div_iff₀ (by positivity)]
      by_cases he : |(G g).val x - (G (zeroFn Y)).val x| = 0
      · simp [he]
      · have hp := lt_of_le_of_ne (abs_nonneg _) (Ne.symm he)
        nlinarith)
    rw [hs g] at bound
    norm_num [g, hy] at bound
  obtain ⟨x, hx⟩ := mem_iUnion.mp hit
  obtain ⟨c, hc⟩ := lab x.val x.prop
  obtain ⟨d, hd⟩ := labels x y hx
  exact ⟨(c, k, d), x.val, hc, hd⟩

end TopologyByExample.OpenProblems.Solutions.CpIntervalSquare

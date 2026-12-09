/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.TkachukCpVol4
public import TopologyByExample.Theorems.GridProperties

/-!
# Extending functions on a pseudocompact space over its Stone–Čech compactification

For a pseudocompact space `P` every continuous real function `f` is bounded, so it extends to a
continuous function `ext f` on `StoneCech P`. We record the extension, its uniqueness, the
restriction `ofBeta` of a continuous function on `StoneCech P`, and a Hewitt-type statement: if
`P` is pseudocompact, countably many closed subsets of `StoneCech P` that cover the image of `P`
cover all of `StoneCech P`.

These are standard facts (Hewitt's characterization of pseudocompactness through `G_δ`-subsets
of the Stone–Čech compactification, cited by M. Krupski, arXiv:2211.13266, is of this kind;
Hewitt's paper was not read); the proofs here are the agents' own, not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3216

variable {P : Type*} [TopologicalSpace P]

/-- The canonical map of a space into its Stone–Čech compactification. -/
local notation "ι" => (stoneCechUnit : P → StoneCech P)

/-- A continuous function on a pseudocompact space is bounded. -/
theorem exists_bound [PseudocompactSpace P] (f : CpSpace P) : ∃ M : ℝ, ∀ x, |f.val x| ≤ M := by
  obtain ⟨⟨a, ha⟩, ⟨b, hb⟩⟩ :=
    PseudocompactSpace.bddAbove_and_bddBelow_range (X := P) ⟨f.val, f.property⟩
  refine ⟨max a (-b), fun x => abs_le.2 ⟨?_, ?_⟩⟩
  · have := hb ⟨x, rfl⟩
    simp only [ContinuousMap.coe_mk] at this
    linarith [le_max_right a (-b)]
  · exact (ha ⟨x, rfl⟩).trans (le_max_left _ _)

/-- A chosen bound for a continuous function on a pseudocompact space. -/
noncomputable def bound [PseudocompactSpace P] (f : CpSpace P) : ℝ :=
  Classical.choose (exists_bound f)

/-- The chosen bound bounds the function. -/
theorem abs_le_bound [PseudocompactSpace P] (f : CpSpace P) (x : P) : |f.val x| ≤ bound f :=
  Classical.choose_spec (exists_bound f) x

/-- The function `f` viewed as a map into the compact interval `[-bound f, bound f]`. -/
noncomputable def toIcc [PseudocompactSpace P] (f : CpSpace P) : P → Icc (-bound f) (bound f) :=
  fun x => ⟨f.val x, abs_le.1 (abs_le_bound f x)⟩

/-- The function viewed in its bounding interval is continuous. -/
theorem continuous_toIcc [PseudocompactSpace P] (f : CpSpace P) : Continuous (toIcc f) :=
  f.property.subtype_mk _

/-- The continuous extension of a continuous function on a pseudocompact space `P` to its
Stone–Čech compactification. -/
noncomputable def ext [PseudocompactSpace P] (f : CpSpace P) : StoneCech P → ℝ :=
  fun p => Subtype.val (stoneCechExtend (continuous_toIcc f) p)

/-- The extension to the Stone–Čech compactification is continuous. -/
theorem continuous_ext [PseudocompactSpace P] (f : CpSpace P) : Continuous (ext f) :=
  continuous_subtypeVal.comp (continuous_stoneCechExtend _)

/-- The extension agrees with the function on the image of `P`. -/
@[simp]
theorem ext_unit [PseudocompactSpace P] (f : CpSpace P) (x : P) : ext f (ι x) = f.val x := by
  simp [ext, stoneCechExtend_stoneCechUnit, toIcc]

/-- Two continuous functions on `StoneCech P` agreeing on the image of `P` are equal. -/
theorem eq_of_unit {F G : StoneCech P → ℝ} (hF : Continuous F) (hG : Continuous G)
    (h : ∀ x, F (ι x) = G (ι x)) : F = G :=
  Continuous.ext_on denseRange_stoneCechUnit hF hG (by rintro _ ⟨x, rfl⟩; exact h x)

/-- Uniqueness of the extension. -/
theorem ext_eq [PseudocompactSpace P] (f : CpSpace P) {F : StoneCech P → ℝ} (hF : Continuous F)
    (h : ∀ x, F (ι x) = f.val x) : ext f = F :=
  eq_of_unit (continuous_ext f) hF (fun x => by rw [ext_unit, h])

/-- The restriction to `P` of a continuous function on `StoneCech P`. -/
def ofBeta {F : StoneCech P → ℝ} (hF : Continuous F) : CpSpace P :=
  ⟨F ∘ ι, hF.comp continuous_stoneCechUnit⟩

/-- Values of the restriction. -/
@[simp]
theorem ofBeta_val {F : StoneCech P → ℝ} (hF : Continuous F) (x : P) :
    (ofBeta hF).val x = F (ι x) := rfl

/-- Extending the restriction of a continuous function on `StoneCech P` gives it back. -/
@[simp]
theorem ext_ofBeta [PseudocompactSpace P] {F : StoneCech P → ℝ} (hF : Continuous F) :
    ext (ofBeta hF) = F :=
  ext_eq _ hF (fun _ => rfl)

/-- The constant function in `C_p(P)`. -/
def constCp (c : ℝ) : CpSpace P := ⟨fun _ => c, continuous_const⟩

/-- The extension of a constant function is constant. -/
@[simp]
theorem ext_constCp [PseudocompactSpace P] (c : ℝ) : ext (constCp (P := P) c) = fun _ => c :=
  ext_eq _ continuous_const (fun _ => rfl)

/-- Urysohn's lemma in the compact Hausdorff space `StoneCech P`. -/
theorem exists_urysohn {s t : Set (StoneCech P)} (hs : IsClosed s) (ht : IsClosed t)
    (hst : Disjoint s t) :
    ∃ u : StoneCech P → ℝ, Continuous u ∧ EqOn u 0 s ∧ EqOn u 1 t ∧ ∀ p, u p ∈ Icc (0 : ℝ) 1 := by
  obtain ⟨u, h0, h1, h01⟩ := exists_continuous_zero_one_of_isClosed hs ht hst
  exact ⟨u, u.continuous, h0, h1, h01⟩

/-- Hewitt-type lemma: for a pseudocompact `P`, countably many closed subsets of `StoneCech P`
covering the image of `P` cover `StoneCech P`. -/
theorem iUnion_eq_univ_of_closed [PseudocompactSpace P] (C : ℕ → Set (StoneCech P))
    (hC : ∀ k, IsClosed (C k)) (hP : ∀ x, ∃ k, ι x ∈ C k) : (⋃ k, C k) = univ := by
  refine eq_univ_of_forall fun p => ?_
  by_contra hp
  simp only [mem_iUnion, not_exists] at hp
  have hu : ∀ k, ∃ u : StoneCech P → ℝ, Continuous u ∧ u p = 0 ∧ EqOn u 1 (C k) ∧
      ∀ q, u q ∈ Icc (0 : ℝ) 1 := fun k => by
    obtain ⟨u, hu, h0, h1, h01⟩ := exists_urysohn isClosed_singleton (hC k)
      (disjoint_singleton_left.2 (hp k))
    exact ⟨u, hu, h0 rfl, h1, h01⟩
  choose u hu hu0 hu1 hu01 using hu
  set w : StoneCech P → ℝ := fun q => ∑' k, (1 / 2 : ℝ) ^ k * u k q with hw
  have hsum : Summable (fun k : ℕ => (1 / 2 : ℝ) ^ k) :=
    summable_geometric_of_lt_one (by norm_num) (by norm_num)
  have hbd : ∀ k q, ‖(1 / 2 : ℝ) ^ k * u k q‖ ≤ (1 / 2 : ℝ) ^ k := fun k q => by
    rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (by positivity)]
    have := hu01 k q
    rw [abs_of_nonneg this.1]
    exact mul_le_of_le_one_right (by positivity) this.2
  have hwc : Continuous w :=
    continuous_tsum (fun k => continuous_const.mul (hu k)) hsum hbd
  have hwp : w p = 0 := by simp [hw, hu0]
  have hpos : ∀ x, 0 < w (ι x) := fun x => by
    obtain ⟨k, hk⟩ := hP x
    have hs : Summable (fun j => (1 / 2 : ℝ) ^ j * u j (ι x)) :=
      Summable.of_norm_bounded hsum (fun j => hbd j _)
    refine lt_of_lt_of_le ?_ (hs.le_tsum k (fun j _ => mul_nonneg (by positivity)
      (hu01 j _).1))
    rw [hu1 k hk, Pi.one_apply, mul_one]
    positivity
  -- `1 / w` is continuous and unbounded on `P`
  have hc : Continuous fun x => 1 / w (ι x) :=
    continuous_const.div (hwc.comp continuous_stoneCechUnit) (fun x => (hpos x).ne')
  obtain ⟨M, hM⟩ := exists_bound (P := P) ⟨_, hc⟩
  have hopen : IsOpen {q | w q < 1 / (|M| + 1)} := isOpen_lt hwc continuous_const
  have hmem : p ∈ {q | w q < 1 / (|M| + 1)} := by
    simp only [mem_ofPred_eq, hwp]; positivity
  obtain ⟨_, hq, ⟨x, rfl⟩⟩ := denseRange_stoneCechUnit.inter_open_nonempty _ hopen ⟨p, hmem⟩
  have h1 := hM x
  simp only [mem_ofPred_eq] at hq
  have hx := hpos x
  rw [abs_of_pos (by positivity)] at h1
  have : |M| + 1 < 1 / w (ι x) := by
    rw [lt_div_iff₀ hx]
    calc (|M| + 1) * w (ι x) < (|M| + 1) * (1 / (|M| + 1)) :=
          mul_lt_mul_of_pos_left hq (by positivity)
      _ = 1 := by field_simp
  linarith [le_abs_self M]

end TopologyByExample.OpenProblems.Solutions.TbeOp3216

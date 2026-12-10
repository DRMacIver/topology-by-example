/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SorgenfreyLine
import Mathlib.Topology.Baire.Lemmas

/-!
# Countable power of the Sorgenfrey line is a Baire space

We prove `BaireSpace (ℕ → SorgenfreyLine)` by a nested-box construction: at each step `n`, given
a basic open box `∏_{i ∈ I} [a i, b i)` inside `U ∩ ⋂_{k < n} f k`, we intersect with the dense
open set `f n` and shrink every active right endpoint strictly so that the coordinatewise supremum
of the left endpoints lies strictly below every right endpoint and hence in every box.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.SpaceProperties.SorgenfreyPowerBaire

private abbrev S := SorgenfreyLine
private abbrev ofR (r : ℝ) : S := SorgenfreyLine.toReal.symm r

private structure Box where
  supp : Finset ℕ
  lo : ℕ → ℝ
  hi : ℕ → ℝ
  lt : ∀ i, lo i < hi i

private def Box.set (B : Box) : Set (ℕ → S) :=
  {x | ∀ i ∈ B.supp, x i ∈ Ico (ofR (B.lo i)) (ofR (B.hi i))}

private theorem Box.isOpen (B : Box) : IsOpen B.set := by
  have heq :
      B.set = ⋂ i ∈ B.supp, (fun x : ℕ → S ↦ x i) ⁻¹' Ico (ofR (B.lo i)) (ofR (B.hi i)) := by
    ext x
    simp [Box.set]
  rw [heq]
  exact isOpen_biInter_finset fun i _ ↦
    (SorgenfreyLine.isOpen_Ico _ _).preimage (continuous_apply i)

private theorem Box.nonempty (B : Box) : B.set.Nonempty := by
  refine ⟨fun i ↦ ofR (B.lo i), fun i _ ↦ ?_⟩
  exact ⟨le_rfl, SorgenfreyLine.toReal_lt_toReal.mp (by simpa [ofR] using B.lt i)⟩

private theorem exists_box_subset {U : Set (ℕ → S)} (hU : IsOpen U) {x : ℕ → S} (hx : x ∈ U) :
    ∃ B : Box, (∀ i, B.lo i = SorgenfreyLine.toReal (x i)) ∧ B.set ⊆ U := by
  obtain ⟨I, u, hu, huU⟩ := isOpen_pi_iff.mp hU x hx
  have hex (i : ℕ) : ∃ r : ℝ, SorgenfreyLine.toReal (x i) < r ∧
      (i ∈ I → Ico (x i) (ofR r) ⊆ u i) := by
    by_cases hi : i ∈ I
    · obtain ⟨y, hxy, hyu⟩ := SorgenfreyLine.isOpen_iff.mp (hu i hi).1 (x i) (hu i hi).2
      refine ⟨SorgenfreyLine.toReal y, SorgenfreyLine.toReal_lt_toReal.mpr hxy, fun _ ↦ ?_⟩
      simpa [ofR] using hyu
    · exact ⟨SorgenfreyLine.toReal (x i) + 1, lt_add_one _, fun h ↦ absurd h hi⟩
  choose hi hlt hsub using hex
  refine ⟨⟨I, fun i ↦ SorgenfreyLine.toReal (x i), hi, hlt⟩, fun _ ↦ rfl, fun y hy ↦ ?_⟩
  refine huU fun i hiI ↦ hsub i hiI ?_
  simpa [ofR] using hy i hiI

private theorem refine_box (B : Box) {W : Set (ℕ → S)} (hWo : IsOpen W) (hWd : Dense W) :
    ∃ B' : Box, B.supp ⊆ B'.supp ∧ B'.set ⊆ B.set ∩ W ∧
      (∀ i ∈ B.supp, B.lo i ≤ B'.lo i ∧ B'.hi i < B.hi i) := by
  obtain ⟨x, hxB, hxW⟩ := hWd.inter_open_nonempty B.set B.isOpen B.nonempty
  obtain ⟨B₀, hB₀lo, hB₀sub⟩ := exists_box_subset (B.isOpen.inter hWo) ⟨hxB, hxW⟩
  classical
  let supp' : Finset ℕ := B.supp ∪ B₀.supp
  let lo' : ℕ → ℝ := B₀.lo
  let hi' : ℕ → ℝ := fun i ↦
    if i ∈ B.supp then min (B₀.hi i) ((lo' i + B.hi i) / 2) else B₀.hi i
  have hlt' (i : ℕ) : lo' i < hi' i := by
    dsimp only [hi']
    split_ifs with hiB
    · refine lt_min (B₀.lt i) ?_
      have hxlt : lo' i < B.hi i := by
        dsimp only [lo']
        rw [hB₀lo i]
        have := SorgenfreyLine.toReal_lt_toReal.mpr (hxB i hiB).2
        simpa [ofR] using this
      linarith
    · exact B₀.lt i
  refine ⟨⟨supp', lo', hi', hlt'⟩, Finset.subset_union_left, fun y hy ↦ hB₀sub fun i hi0 ↦ ?_,
    fun i hiB ↦ ?_⟩
  · have hyi := hy i (Finset.mem_union_right _ hi0)
    refine ⟨hyi.1, lt_of_lt_of_le hyi.2 ?_⟩
    apply SorgenfreyLine.toReal_le_toReal.mp
    simp only [ofR, RingEquiv.apply_symm_apply, hi']
    split_ifs
    · exact min_le_left _ _
    · exact le_rfl
  · refine ⟨?_, ?_⟩
    · rw [hB₀lo i]
      have := SorgenfreyLine.toReal_le_toReal.mpr (hxB i hiB).1
      simpa [ofR] using this
    · dsimp only [hi']
      split_ifs
      have hxlt : lo' i < B.hi i := by
        dsimp only [lo']
        rw [hB₀lo i]
        have := SorgenfreyLine.toReal_lt_toReal.mpr (hxB i hiB).2
        simpa [ofR] using this
      exact lt_of_le_of_lt (min_le_right _ _) (by linarith)

/-- The countable power `ℕ → SorgenfreyLine` is a Baire space. -/
public theorem baireSpace : BaireSpace (ℕ → SorgenfreyLine) := by
  refine ⟨fun f hfo hfd ↦ ?_⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨x₀, hx₀⟩
  obtain ⟨B₀, -, hB₀U⟩ := exists_box_subset hUo hx₀
  let step : ℕ → Box → Box := fun n B ↦ (refine_box B (hfo n) (hfd n)).choose
  have hstep_spec (n : ℕ) (B : Box) :
      B.supp ⊆ (step n B).supp ∧ (step n B).set ⊆ B.set ∩ f n ∧
        (∀ i ∈ B.supp, B.lo i ≤ (step n B).lo i ∧ (step n B).hi i < B.hi i) :=
    (refine_box B (hfo n) (hfd n)).choose_spec
  let seq : ℕ → Box := Nat.rec B₀ step
  have hseq_supp (n : ℕ) : (seq n).supp ⊆ (seq (n + 1)).supp := (hstep_spec n (seq n)).1
  have hseq_sub (n : ℕ) : (seq (n + 1)).set ⊆ (seq n).set ∩ f n := (hstep_spec n (seq n)).2.1
  have hseq_mono_supp {m n : ℕ} (hmn : m ≤ n) : (seq m).supp ⊆ (seq n).supp := by
    induction hmn with
    | refl => exact Subset.rfl
    | step _ ih => exact Subset.trans ih (hseq_supp _)
  have hseq_lo_le {m n : ℕ} (hmn : m ≤ n) {i : ℕ} (hi : i ∈ (seq m).supp) :
      (seq m).lo i ≤ (seq n).lo i := by
    induction hmn with
    | refl => exact le_rfl
    | step hle ih =>
      exact le_trans ih ((hstep_spec _ (seq _)).2.2 i (hseq_mono_supp hle hi)).1
  have hseq_hi_lt {m n : ℕ} (hmn : m < n) {i : ℕ} (hi : i ∈ (seq m).supp) :
      (seq n).hi i < (seq m).hi i := by
    induction hmn with
    | refl => exact ((hstep_spec m (seq m)).2.2 i hi).2
    | step hle ih =>
      exact lt_trans ((hstep_spec _ (seq _)).2.2 i (hseq_mono_supp (Nat.le_of_lt hle) hi)).2 ih
  have hseq_lo_lt_hi (m n : ℕ) {i : ℕ} (hi_m : i ∈ (seq m).supp) (hi_n : i ∈ (seq n).supp) :
      (seq n).lo i < (seq m).hi i := by
    rcases le_total m n with hmn | hnm
    · rcases eq_or_lt_of_le hmn with rfl | hlt
      · exact (seq m).lt i
      · exact lt_trans ((seq n).lt i) (hseq_hi_lt hlt hi_m)
    · exact lt_of_le_of_lt (hseq_lo_le hnm hi_n) ((seq m).lt i)
  classical
  let x : ℕ → S := fun i ↦
    if h : ∃ m, i ∈ (seq m).supp then
      ofR (sSup {r : ℝ | ∃ n, i ∈ (seq n).supp ∧ r = (seq n).lo i})
    else ofR 0
  have hx_mem (m : ℕ) : x ∈ (seq m).set := by
    intro i hi
    have hex : ∃ k, i ∈ (seq k).supp := ⟨m, hi⟩
    have hx_eq : SorgenfreyLine.toReal (x i) =
        sSup {r : ℝ | ∃ n, i ∈ (seq n).supp ∧ r = (seq n).lo i} := by
      change SorgenfreyLine.toReal (if h : ∃ k, i ∈ (seq k).supp then _ else _) = _
      split_ifs
      simp [ofR]
    have hne : {r : ℝ | ∃ n, i ∈ (seq n).supp ∧ r = (seq n).lo i}.Nonempty :=
      ⟨(seq m).lo i, m, hi, rfl⟩
    have hbdd : BddAbove {r : ℝ | ∃ n, i ∈ (seq n).supp ∧ r = (seq n).lo i} := by
      refine ⟨(seq (m + 1)).hi i, ?_⟩
      rintro _ ⟨n, hn, rfl⟩
      exact le_of_lt (hseq_lo_lt_hi (m + 1) n (hseq_supp m hi) hn)
    refine ⟨SorgenfreyLine.toReal_le_toReal.mp ?_, SorgenfreyLine.toReal_lt_toReal.mp ?_⟩
    · rw [hx_eq]
      simpa [ofR] using le_csSup hbdd ⟨m, hi, rfl⟩
    · rw [hx_eq]
      have hle : sSup {r : ℝ | ∃ n, i ∈ (seq n).supp ∧ r = (seq n).lo i} ≤ (seq (m + 1)).hi i :=
        csSup_le hne fun _ ⟨n, hn, hr⟩ ↦ hr ▸ le_of_lt (hseq_lo_lt_hi (m + 1) n (hseq_supp m hi) hn)
      have hlt : (seq (m + 1)).hi i < (seq m).hi i := hseq_hi_lt (Nat.lt_succ_self m) hi
      simpa [ofR] using lt_of_le_of_lt hle hlt
  exact ⟨x, hB₀U (hx_mem 0), mem_iInter.mpr fun n ↦ (hseq_sub n (hx_mem (n + 1))).2⟩

end TopologyByExample.SpaceProperties.SorgenfreyPowerBaire

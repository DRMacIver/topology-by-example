/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpPiConvergence

/-!
# A countable π-base from the markers

An open box meeting the image contains the entire part of the image
picked out by some nonempty open condition on the markers alone.
Indeed, at vertices approximating a point of the box, high values of
the corresponding markers force all output coordinates close to the
lower corners. Only countably many marker coordinates are needed.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CpPi

private theorem cylinder (d : Data) (hd : DenseRange d) (a : Source)
    (O : Set ((ℕ → ℝ) × (ℝ → ℝ))) (ho : IsOpen O) (ha : code d a ∈ O) :
    ∃ W : Set (ℕ → ℝ), IsOpen W ∧ (marks d ⁻¹' W).Nonempty ∧
      ∀ b : Source, marks d b ∈ W → code d b ∈ O := by
  classical
  obtain ⟨U, V, hu, hv, h₁, h₂, hsub⟩ :=
    isOpen_prod_iff.mp ho (marks d a) (output d a) ha
  obtain ⟨l, N, hl, hN, hw, hm, hc⟩ := visits d hd a
  have hgood := hm.eventually (hu.eventually_mem h₁)
  have h : ∃ i, (fun j ↦ marker d j (N i)) ∈ U ∧
      ∀ b, 1 - width (N i) < marks d b (N i) → output d b ∈ V := by
    by_contra! h
    have : Nonempty Source := ⟨a⟩
    choose! b hb hbad using h
    have hout : Tendsto (fun i ↦ output d (b i)) l (𝓝 (output d a)) := by
      apply tendsto_pi_nhds.mpr
      intro x
      have herr : ∀ᶠ i in l,
          |output d (b i) x - corner d x (N i)| ≤ 2 * width (N i) :=
        hgood.mono fun i hi ↦ bound d x (N i) _ _ (b i).1.property (hb i hi)
      have hlo := (hc x).sub (hw.const_mul 2)
      have hhi := (hc x).add (hw.const_mul 2)
      rw [mul_zero, sub_zero] at hlo
      rw [mul_zero, add_zero] at hhi
      refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hlo hhi ?_ ?_
      · filter_upwards [herr] with i hi
        linarith only [(abs_le.mp hi).1]
      · filter_upwards [herr] with i hi
        linarith only [(abs_le.mp hi).2]
    obtain ⟨i, hi, hi'⟩ := (hgood.and (hout.eventually (hv.eventually_mem h₂))).exists
    exact hbad i hi hi'
  obtain ⟨i, hi, hV⟩ := h
  refine ⟨U ∩ {z | 1 - width (N i) < z (N i)},
    hu.inter (isOpen_lt continuous_const (continuous_apply _)), ?_,
    fun b hb ↦ hsub ⟨hb.1, hV b hb.2⟩⟩
  let b : Source := (⟨(N i : ℝ), Nat.cast_pos.mpr (hN i)⟩, a.2)
  have he : marks d b = fun j ↦ marker d j (N i) := funext fun j ↦ line_nat _ _
  refine ⟨b, ?_⟩
  rw [mem_preimage, he]
  exact ⟨hi, show 1 - width (N i) < marker d (N i) (N i) by
    rw [marker_self]
    exact sub_lt_self _ (width_pos _)⟩

public theorem small (d : Data) (hd : DenseRange d) :
    topPiWeight (range (code d)) ≤ ℵ₀ := by
  let Y := range (code d)
  let m : Y → (ℕ → ℝ) := fun y ↦ y.val.1
  have hm : Continuous m := continuous_fst.comp continuous_subtypeVal
  obtain ⟨B, hc, -, hb⟩ := exists_countable_basis (ℕ → ℝ)
  let P : Set (Set Y) := {U ∈ (fun W ↦ m ⁻¹' W) '' B | U.Nonempty}
  have hp : P.Countable := (hc.image _).mono fun _ h ↦ h.1
  refine le_trans ?_ (mk_le_aleph0_iff.mpr hp.to_subtype)
  unfold topPiWeight
  apply csInf_le'
  refine ⟨P, ?_, ?_, rfl⟩
  · rintro _ ⟨⟨W, hw, rfl⟩, hne⟩
    exact ⟨(hb.isOpen hw).preimage hm, hne⟩
  · intro V hV hne
    obtain ⟨O, ho, rfl⟩ := isOpen_induced_iff.mp hV
    obtain ⟨⟨_, a, rfl⟩, ha⟩ := hne
    obtain ⟨W, hw, ⟨b, hbw⟩, hs⟩ := cylinder d hd a O ho ha
    obtain ⟨U, hu, hbu, hus⟩ := hb.exists_subset_of_mem_open (show marks d b ∈ W from hbw) hw
    refine ⟨m ⁻¹' U, ⟨mem_image_of_mem _ hu, ⟨⟨code d b, mem_range_self b⟩, hbu⟩⟩, ?_⟩
    rintro ⟨_, z, rfl⟩ hz
    exact hs z (hus hz)

end TopologyByExample.OpenProblems.Resolved.CpPi

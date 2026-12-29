/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BiconnectedMarkers.Box
public import Mathlib.Analysis.SpecialFunctions.Exp
import TopologyByExample.Theorems.SparseTwin010
import TopologyByExample.Theorems.Consolidated.OcaTrivial

/-!
# Prescribing vertical coordinates along a common scalar translate

A comeagre set of simultaneous assignments has continuum many
members on a suitable line in the direction of the constant function.
On that line each old affine parabola condition at a fixed coordinate
forbids at most one parameter. This leaves a fresh assignment on every
prescribed countable set of coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.BiconnectedMarkers

open TopologicalSpace
open Cardinal hiding univ


open BiconnectedGroups

/-- A point on the vertical axis lying above the given diagonal value. -/
def above (u : I → I → Plane) (i : I) (s : ℝ) : Plane :=
  (0,max 0 (parabola (u i i)) + 2 + Real.exp s)

theorem above_high (u : I → I → Plane) (i : I) (s : ℝ) :
    above u i s ∈ discreteOpen u i := by
  simp only [discreteOpen,above,parabola,mem_ofPred_eq]
  linarith [Real.exp_pos s]

theorem above_cont (u : I → I → Plane) (i : I) : Continuous (above u i) :=
  continuous_const.prodMk (continuous_const.add Real.continuous_exp)

private theorem few_bad (u : I → I → Plane) (i : I) (y : Plane) {q : ℚ} (hq : q ≠ 0)
    {r s : ℝ} (hr : parabola (q • above u i r + y) = 0)
    (hs : parabola (q • above u i s + y) = 0) : r = s := by
  apply Real.exp_injective
  apply mul_left_cancel₀ (show (q : ℝ) ≠ 0 by exact_mod_cast hq)
  simp [above,parabola,Rat.smul_def] at hr hs
  linarith

theorem single_fresh (u : I → I → Plane) (H : Space Plane) (hh : #H < 𝔠)
    (i : I) (n : ℕ) : ∃ s ∈ entry ℝ n i, Fresh parabola H i (above u i s) := by
  obtain ⟨r,hr⟩ := entry_ne ℝ n i
  obtain ⟨a,b,⟨ha,hb⟩,hs⟩ :=
    mem_nhds_iff_exists_Ioo_subset.mp ((entry_open ℝ n i).mem_nhds hr)
  have hm : 𝔠 ≤ #(Ioo a b) := (mk_Ioo_real (ha.trans hb)).ge
  let bad (p : H × {q : ℚ // q ≠ 0}) :=
    {s : Ioo a b | parabola (p.2.val • above u i s.val + p.1.val i) = 0}
  have hc : #(H × {q : ℚ // q ≠ 0}) < 𝔠 := by
    rw [mk_prod,lift_id,lift_id]
    exact mul_lt_of_lt aleph0_lt_continuum.le hh (mk_le_aleph0.trans_lt aleph0_lt_continuum)
  have hf (p) : (bad p).Countable :=
    Set.Subsingleton.countable fun _ hx _ hy ↦
      Subtype.ext (few_bad u i (p.1.val i) p.2.property hx hy)
  obtain ⟨s,hs'⟩ := cardinal_exclusion bad hm hc hf
  exact ⟨s.val,hs s.property,fun y hy q hq ↦ hs' (⟨y,hy⟩,⟨q,hq⟩)⟩

private theorem translations {W : ℕ → Set (I → ℝ)} (ho : ∀ n, IsOpen (W n))
    (hd : ∀ n, Dense (W n)) :
    ∃ (z : I → ℝ) (t : (ℕ → Bool) → ℝ), Injective t ∧
      ∀ p n, (fun i ↦ z i + t p) ∈ W n := by
  let shift (p : (I → ℝ) × ℝ) := fun i ↦ p.1 i + p.2
  have hc : Continuous shift := continuous_pi fun i ↦
    ((continuous_apply i).comp continuous_fst).add continuous_snd
  have hd' (n) : Dense (shift ⁻¹' W n) := by
    refine dense_iff_inter_open.mpr fun U hu hU ↦ ?_
    obtain ⟨⟨x,r⟩,hx⟩ := hU
    let g (z : I → ℝ) := (fun i ↦ z i - r,r)
    have hg : Continuous g :=
      (continuous_pi fun i ↦ (continuous_apply i).sub continuous_const).prodMk continuous_const
    obtain ⟨z,hz,hU⟩ := (hd n).exists_mem_open (hu.preimage hg)
      ⟨fun i ↦ x i + r,by simpa [g]⟩
    exact ⟨g z,hU,by simpa [g,shift]⟩
  have : BaireSpace (I → ℝ) := ProductRealBaire.baireSpace
  obtain ⟨z,hz⟩ := (dense_of_mem_residual ((countable_iInter_mem).mpr fun n ↦
    Solutions.OcaTrivial.dense_sections_of_isOpen_of_dense ((ho n).preimage hc) (hd' n))).nonempty
  let S (n : ℕ) := {x : Unit → ℝ | shift (z,x ()) ∈ W n}
  have hs (n) : IsClosed (S n)ᶜ ∧ IsNowhereDense (S n)ᶜ := by
    apply isClosed_compl_and_isNowhereDense_compl.mpr
    exact ⟨(ho n).preimage (hc.comp (continuous_const.prodMk (continuous_apply ()))),
      (show Dense {t | shift (z,t) ∈ W n} from mem_iInter.mp hz n).preimage (isOpenMap_eval ())⟩
  obtain ⟨t,ht,hh⟩ := mycielski (A := fun _ : ℕ ↦ Unit) (fun n ↦ (S n)ᶜ)
    (fun n ↦ (hs n).1) (fun n ↦ (hs n).2)
  exact ⟨z,t,ht,fun p n ↦ not_not.mp (hh n (fun _ ↦ p) (injective_of_subsingleton _))⟩

theorem simultaneous (u : I → I → Plane) {J : Set I} (hj : J.Countable)
    (H : Space Plane) (hh : #H < 𝔠) {W : ℕ → Set (I → ℝ)}
    (ho : ∀ n, IsOpen (W n)) (hd : ∀ n, Dense (W n)) :
    ∃ z, (∀ n, z ∈ W n) ∧ ∀ i ∈ J, Fresh parabola H i (above u i (z i)) := by
  obtain ⟨z,t,ht,hz⟩ := translations ho hd
  let bad (b : J × H × {q : ℚ // q ≠ 0}) :=
    {s | parabola (b.2.2.val • above u b.1.val (z b.1.val + t s) + b.2.1.val b.1.val) = 0}
  have hb (b) : (bad b).Countable := by
    refine Set.Subsingleton.countable fun _ hx _ hy ↦ ht
      (add_left_cancel (a := z b.1.val) ?_)
    exact few_bad u b.1.val (b.2.1.val b.1.val) b.2.2.property hx hy
  have : Countable J := hj.to_subtype
  have hc : #(J × H × {q : ℚ // q ≠ 0}) < 𝔠 := by
    rw [mk_prod,mk_prod,lift_id,lift_id,lift_id,lift_id]
    exact mul_lt_of_lt aleph0_lt_continuum.le (mk_le_aleph0.trans_lt aleph0_lt_continuum)
      (mul_lt_of_lt aleph0_lt_continuum.le hh (mk_le_aleph0.trans_lt aleph0_lt_continuum))
  have hm : 𝔠 ≤ #(ℕ → Bool) := by
    rw [mk_arrow,lift_id,lift_id,mk_nat,mk_bool]
    exact le_rfl
  obtain ⟨p,hp⟩ := cardinal_exclusion bad hm hc hb
  exact ⟨_,hz p,fun i hi y hy q hq ↦ hp (⟨i,hi⟩,⟨y,hy⟩,⟨q,hq⟩)⟩

end TopologyByExample.OpenProblems.Resolved.BiconnectedMarkers

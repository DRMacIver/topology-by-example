/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HeLimits

/-!
# A diagonal argument for compactness of the parameter space


This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

open Topology

namespace TopologyByExample.HeDcpo

open He


namespace Param

variable {s : ℚ}

private def budget (s : ℚ) (i : Coord) := width (u s - p s) (weight i) - 1

private theorem budget_small (s : ℚ) (n : ℕ) : {i | budget s i ≤ n}.Finite := by
  have hp := sub_pos.mpr (p_lt s)
  obtain ⟨m,hm⟩ := exists_nat_gt (((n : ℝ) + 2) / (u s - p s))
  apply (finite_weight m).subset
  intro i hi
  change weight i ≤ m
  by_contra! h
  have he : n + 2 ≤ ⌊(u s - p s) * weight i⌋₊ := by
    apply Nat.le_floor
    push_cast
    rw [mul_comm]
    exact ((div_lt_iff₀ hp).mp hm).le.trans
      (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr h.le) hp.le)
  change 2 ^ ⌊(u s - p s) * weight i⌋₊ - 1 ≤ n at hi
  have := @Nat.lt_two_pow_self ⌊(u s - p s) * weight i⌋₊
  omega

private theorem budget_large (s : ℚ) (i : Coord) :
    (budget s i + 1) * width (p s) (weight i) ≤ width (u s) (weight i) := by
  have hp : 0 ≤ p s := by linarith [p_low s, ε_pos]
  have h := width_mul (sub_nonneg.mpr (p_lt s).le) hp (weight i)
  rw [sub_add_cancel] at h
  apply le_trans _ h
  apply Nat.mul_le_mul_right
  exact (Nat.sub_add_cancel (show 1 ≤ width (u s - p s) (weight i) by
    exact Nat.one_le_two_pow)).le

private def seqFilter := Ultrafilter.of (atTop : Filter ℕ)

private theorem seq_hits (v : ℕ → Param s)
    (hc : ∀ i, ∀ n ≥ budget s i, (v n).mask i = (v (budget s i)).mask i)
    {U : Set HeDcpo} (ho : IsOpen U) (hz : (lim seqFilter v).x ∈ U) :
    ∃ r, (v r).x ∈ U := by
  let w := lim seqFilter v
  obtain ⟨a,ha⟩ := later fun n ↦ max w.rank (v n).rank
  apply hits seqFilter v ((le_max_left _ _).trans_lt (ha 0))
    (fun n ↦ (le_max_right _ _).trans_lt (ha n)) _ ho hz
  intro i
  let k := budget s i
  obtain ⟨S,hS,hm,hw,hk⟩ := w.base a (v k).rank i
  have hsub : (v k).mask i ⊆ S := by
    by_cases hi : s = i.1
    · rw [mask,ite_eq_left hi]
      exact hk hi
    obtain ⟨n,hn,he⟩ := ((lim_g seqFilter v i).and
      ((eventually_ge_atTop k).filter_mono (Ultrafilter.of_le _))).exists
    rw [← hc i n he, mask, ite_eq_right hi,hn]
    simpa only [w,mask,ite_eq_right hi] using hw
  let D := (Finset.range k).biUnion fun n ↦ (v n).mask i
  refine ⟨D ∪ S,?_,fun e ↦ (hm e).trans Finset.subset_union_right,
    hw.trans Finset.subset_union_right,fun n ↦ ?_⟩
  · have hd : D.card ≤ k * width (p s) (weight i) := by
      apply Finset.card_biUnion_le.trans
      apply le_trans (Finset.sum_le_sum (fun n _ ↦ (v n).mask_bound i))
      simp
    apply (Finset.card_union_le _ _).trans
    apply (add_le_add hd hS).trans
    rw [← Nat.succ_mul]
    exact budget_large s i
  · rcases lt_or_ge n k with h|h
    · exact Finset.Subset.trans (fun _ hx ↦
        Finset.mem_biUnion.mpr ⟨n,Finset.mem_range.mpr h,hx⟩) Finset.subset_union_left
    rw [hc i n h]
    exact hsub.trans Finset.subset_union_right


variable {α : Type} (f : Ultrafilter α) (v : α → Param s)

private theorem approximate {U : Set HeDcpo} (ho : IsOpen U)
    (hbad : ∀ᶠ r in (f : Filter α), (v r).x ∉ U) (F : Finset HeDcpo) :
    ∃ q : Param s, q.g = (lim f v).g ∧ q.x ∉ U ∧
      ∀ y ∈ F, (y ∈ q.E ↔ y ∈ (lim f v).E) := by
  obtain ⟨m,hm⟩ := array_choice f (fun r ↦ (v r).mask)
  have hf := (eventually_all_finite F.finite_toSet).mpr fun y _ ↦ lim_agree f v y
  have hex (n : ℕ) := ((hbad.and hf).and
    ((eventually_all_finite (budget_small s n)).mpr fun i _ ↦
      (hm i).and (lim_g f v i))).exists
  choose r hr hr' using hex
  let q := fun n ↦ v (r n)
  refine ⟨lim seqFilter q,?_,?_,?_⟩
  · funext i
    obtain ⟨n,hn,he⟩ := ((lim_g seqFilter q i).and
      ((eventually_ge_atTop (budget s i)).filter_mono (Ultrafilter.of_le _))).exists
    exact hn.symm.trans (hr' n i he).2
  · intro h
    obtain ⟨n,hn⟩ := seq_hits q (fun i n he ↦
      (hr' n i he).1.trans (hr' _ i (le_refl (budget s i))).1.symm) ho h
    exact (hr n).1 hn
  · intro y hy
    obtain ⟨n,hn⟩ := (lim_agree seqFilter q y).exists
    exact hn.symm.trans ((hr n).2 y hy)

/-- The point assigned to the limiting parameter is a limit in the Scott topology. -/
theorem tendsto_x : Tendsto (fun r ↦ (v r).x) (f : Filter α) (𝓝 (lim f v).x) := by
  refine tendsto_nhds.mpr fun U ho hz ↦ ?_
  by_contra hn
  have hb : ∀ᶠ r in (f : Filter α), (v r).x ∉ U := Ultrafilter.eventually_not.mpr hn
  choose q hg hout he using approximate f v ho hb
  let μ := Ultrafilter.of (atTop : Filter (Finset HeDcpo))
  have heq : lim μ q = lim f v := by
    apply Param.ext
    · funext i
      obtain ⟨F,hF⟩ := (lim_g μ q i).exists
      rw [← hF,hg]
    · ext y
      obtain ⟨F,hF,hF'⟩ := ((lim_agree μ q y).and
        ((eventually_ge_atTop ({y} : Finset HeDcpo)).filter_mono (Ultrafilter.of_le _))).exists
      exact hF.symm.trans (he F y (hF' (Finset.mem_singleton_self _)))
  obtain ⟨F,hF⟩ := fixed_hits μ q (fun F ↦ by rw [heq,hg]) ho (heq.symm ▸ hz)
  exact hout F hF

end Param

end TopologyByExample.HeDcpo

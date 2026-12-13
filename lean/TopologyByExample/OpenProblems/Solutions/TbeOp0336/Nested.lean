/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0336.Circle
public import TopologyByExample.OpenProblems.Solutions.TbeOp0088.Lifting

/-!
# Nesting subcontinua in the even-degree circle limit

A compact connected set omitting a point of a circle lifts to a compact interval
of the line. Applying the scalar bending estimate to two intersecting such lifts
rules out incomparability of subcontinua in the limit.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0336

open TreeLike SequentialInverseLimit TbeOp0502

private theorem short {A : Set ℝ} (ha : IsPreconnected A) (hne : p '' A ≠ univ) :
    diam A ≤ 2 := by
  refine diam_le_of_forall_dist_le (by norm_num) ?_
  have aux (x : ℝ) (hx : x ∈ A) (y : ℝ) (hy : y ∈ A) : y - x ≤ 2 := by
    by_contra! h
    have ht : Icc x (x + 2) ⊆ A :=
      (Icc_subset_Icc_right (show x + 2 ≤ y by linarith)).trans (ha.Icc_subset hx hy)
    apply hne
    exact univ_subset_iff.mp ((AddCircle.coe_image_Icc_eq (2 : ℝ) x) ▸ image_mono
      (f := p) ht)
  intro x hx y hy
  rw [Real.dist_eq, abs_sub_le_iff]
  exact ⟨aux y hy x hx, aux x hx y hy⟩

/-- Lift a proper connected compact part of the circle through any given real representative. -/
private theorem lift_part {A : Set Circ} (ha : IsCompact A) (hc : IsPreconnected A)
    (hne : A ≠ univ) {t : ℝ} (ht : p t ∈ A) :
    ∃ I : Set ℝ, IsCompact I ∧ IsConnected I ∧ t ∈ I ∧ p '' I = A := by
  obtain ⟨z, hz⟩ := not_forall.mp (mt eq_univ_of_forall hne)
  obtain ⟨a, _, rfl⟩ := AddCircle.eq_coe_Ico z
  let g (x : Circ) : ℝ := (AddCircle.equivIco 2 a x).val
  have hg : ContinuousOn g A := fun x hx =>
    (continuous_subtypeVal.continuousAt.comp
      (AddCircle.continuousAt_equivIco 2 a (ne_of_mem_of_not_mem hx hz))).continuousWithinAt
  let f (x : Circ) := g x - g (p t) + t
  have hf : ContinuousOn f A := (hg.sub continuousOn_const).add continuousOn_const
  refine ⟨f '' A, ha.image_of_continuousOn hf, (show IsConnected A from
    ⟨⟨_, ht⟩, hc⟩).image f hf, ⟨_, ht, by simp [f]⟩, ?_⟩
  have he : p ∘ f = id := by
    funext x
    change p (g x - g (p t) + t) = x
    have hg' (y : Circ) : p (g y) = y := AddCircle.coe_equivIco
    simp only [p, AddCircle.coe_add, AddCircle.coe_sub] at *
    rw [hg', hg', sub_add_cancel]
  rw [image_image, show (fun x => p (f x)) = id from he, image_id]

private theorem misses {a : Circ} {s : Set Circ} (h : a ∉ s) : s ≠ univ :=
  fun e => h (e.symm ▸ mem_univ a)

variable (v : Scalar) {A B : Set (Sol v)}

private theorem late {x : Sol v} (ha : IsCompact A) (hx : x ∉ A) :
    ∃ m, ∀ n ≥ m, coord v n x ∉ coord v n '' A := by
  obtain ⟨m, U, _, hxU, hU⟩ := exists_projection_nhds (X := fun _ => Circ)
    (constSys (bond v)) ha.isClosed.isOpen_compl hx
  refine ⟨m, ?_⟩
  rintro n hmn ⟨y, hy, he⟩
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hmn
  have hh : coord v m y = coord v m x := by
    rw [← iter_coord v m k y, he, iter_coord]
  exact hU (show coord v m y ∈ U from hh.symm ▸ (show coord v m x ∈ U from hxU)) hy

private theorem block {m : ℕ} {x : Sol v} (ha : IsCompact A)
    (hx : coord v m x ∉ coord v m '' A) :
    ∃ ε > 0, ∀ I J : Set ℝ, ∀ δ : ℝ, δ < ε →
      coord v m x ∈ p '' I → p '' J = coord v m '' A →
      ¬ (∀ a ∈ I, ∃ b ∈ J, |a - b| ≤ δ) := by
  obtain ⟨ε, hε, hb⟩ := Metric.isOpen_iff.mp
    (ha.image (coord v m).continuous).isClosed.isOpen_compl _ hx
  refine ⟨ε, hε, ?_⟩
  rintro I J δ hd ⟨a, ha', he⟩ hJ hs
  obtain ⟨b, hb', hdist⟩ := hs a ha'
  suffices p b ∈ ball (coord v m x) ε from
    hb this (hJ ▸ mem_image_of_mem p hb')
  rw [mem_ball, ← he, dist_comm, dist_eq_norm, ← AddCircle.coe_sub]
  exact (QuotientAddGroup.norm_mk_le_norm.trans (Real.norm_eq_abs _).le).trans_lt
    (hdist.trans_lt hd)

private theorem at_iter (m n : ℕ) {I : Set ℝ} (he : p '' I = coord v (m + n) '' A) :
    p '' (v.u^[n] '' I) = coord v m '' A := by
  rw [← image_comp, show p ∘ v.u^[n] = (bond v : Circ → Circ)^[n] ∘ p from
    funext fun x => (iter_coe v x n).symm, image_comp, he, ← image_comp,
    show (bond v : Circ → Circ)^[n] ∘ coord v (m + n) = coord v m from funext (iter_coord v m n)]

/-- Intersecting compact connected subsets are comparable by inclusion. -/
theorem nested : HasNestedSubcontinua (Sol v) := by
  intro A B ha hca hb hcb hi
  by_contra! h
  obtain ⟨x, hxa, hxb⟩ := not_subset.mp h.1
  obtain ⟨y, hyb, hya⟩ := not_subset.mp h.2
  obtain ⟨r, hr⟩ := late v hb hxb
  obtain ⟨s, hs⟩ := late v ha hya
  let m := max r s
  have hx := hr m (le_max_left ..)
  have hy := hs m (le_max_right ..)
  obtain ⟨ε, he, he'⟩ := block v hb hx
  obtain ⟨η, hf, hf'⟩ := block v ha hy
  obtain ⟨δ, hd, hd'⟩ := exists_between (lt_min he hf)
  obtain ⟨n, hn⟩ := v.bends 4 δ (by norm_num) hd
  obtain ⟨z, hza, hzb⟩ := hi
  obtain ⟨t, _, ht⟩ := AddCircle.eq_coe_Ico (coord v (m + n) z)
  have ha' := ha.image (coord v (m + n)).continuous
  have hb' := hb.image (coord v (m + n)).continuous
  obtain ⟨I, ci, hi, ti, ei⟩ := lift_part ha'
    (hca.image _ (coord v (m + n)).continuous.continuousOn)
    (misses (hs (m + n) ((le_max_right r s).trans (Nat.le_add_right m n))))
    (show p t ∈ _ from ⟨z, hza, ht.symm⟩)
  obtain ⟨J, cj, hj, tj, ej⟩ := lift_part hb'
    (hcb.image _ (coord v (m + n)).continuous.continuousOn)
    (misses (hr (m + n) ((le_max_left r s).trans (Nat.le_add_right m n))))
    (show p t ∈ _ from ⟨z, hzb, ht.symm⟩)
  have ia := at_iter v m n ei
  have jb := at_iter v m n ej
  have hc := v.cont.iterate n
  have h1 := short (hi.image _ hc.continuousOn).2 (ia.symm ▸ misses hy)
  have h2 := short (hj.image _ hc.continuousOn).2 (jb.symm ▸ misses hx)
  have bd : diam (v.u^[n] '' (I ∪ J)) ≤ 4 := by
    rw [image_union]
    exact (Bend.spread_bound (ci.image hc) (cj.image hc)
      ⟨_, mem_image_of_mem _ ti, mem_image_of_mem _ tj⟩).trans (by linarith)
  rcases hn I J ci hi cj hj ⟨_, ti, tj⟩ bd with h | h
  · exact he' _ _ _ (lt_min_iff.mp hd').1 (ia.symm ▸ mem_image_of_mem _ hxa) jb h
  · exact hf' _ _ _ (lt_min_iff.mp hd').2 (jb.symm ▸ mem_image_of_mem _ hyb) ia h

end TopologyByExample.OpenProblems.Solutions.TbeOp0336

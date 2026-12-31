/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.Weighted.Average
public import TopologyByExample.Forcing.CreatureQSet.Step
import TopologyByExample.Forcing.HitSystems.Weighted.Prune
import TopologyByExample.Forcing.PartitionForcing.Different.Fusion

/-!
# Masses on the levels of a tree

Given masses at the nodes of a finite level, average them backwards. At an earlier node
passing a test there are enough good children for thinning. The chosen mass on the first
level is an average over all nodes at that level, at a precision fixed by the full tree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski.Weighted

open TransitiveModel PPointLimit PartitionForcing PartitionForcing.Different
open CreatureQSet MeasuredQSet

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V] {D : Params M}
  {T Y p a q c Z t : ZFSet.{u}} {g F : ZFSet.{u} → ZFSet.{u}} {n l j L : ℕ} {τ : ℝ}

/-- A mass passing a test leaves enough children passing it at the next tolerance. -/
private def Passes (D : Params M) (T q t : ZFSet.{u}) (n : ℕ) (τ : ℝ)
    (g : ZFSet.{u} → ZFSet.{u}) (G : ZFSet.{u}) : Prop :=
  ∀ P : ZFSet.{u} → Prop, prob G P ≤ tolerance τ (lh t) →
    ∃ O : Set ℕ, O.Nonempty ∧ O ⊆ nums (lab q t) ∧
      (∀ d ∈ O, prob (g (snoc t (zfNat d))) P ≤ tolerance τ (lh t + 1)) ∧
      (zfNat (lh t) ∈ T → D.BigAt (lh t) n O)

/-- One step of the backwards averaging. -/
private theorem exists_passes (hq : D.Step T Y p a (n + 1) l q) (hth : D.sys.Thins)
    (hτ : 0 < τ) (hl : 1 ≤ l) (ht : t ∈ q) (htl : l ≤ lh t)
    (hg : ∀ d ∈ nums (lab q t), g (snoc t (zfNat d)) ∈ masses V ∧
      Miss V Z c (support (g (snoc t (zfNat d))))) :
    ∃ G ∈ masses V, Miss V Z c (support G) ∧ Passes D T q t n τ g G := by
  classical
  have hfin : (nums (lab q t)).Finite :=
    (Set.finite_Iio (D.N (lh t))).subset fun _ hd ↦ Params.lt_of_lab hq.cond.sub ht hd
  let s := hfin.toFinset
  have hs (i : ℕ) : i ∈ s ↔ i ∈ nums (lab q t) := hfin.mem_toFinset
  obtain ⟨d, hd⟩ := hq.cond.next t ht
  have hne : s.Nonempty := ⟨d, (hs d).mpr (mem_nums_lab.mpr hd)⟩
  let f (i : ℕ) := g (snoc t (zfNat i))
  obtain ⟨G, hG, hGs, hGm⟩ := exists_average (f := f) hne
    (fun i hi ↦ (hg i ((hs i).mp hi)).1) (loss_pos hτ (lh t))
  refine ⟨G, hG, fun x hx ↦ ?_, fun P hp ↦ ?_⟩
  · obtain ⟨i, hi, hx⟩ := hGs x hx
    exact (hg i ((hs i).mp hi)).2 x hx
  let b := s.filter fun i ↦ prob (f i) P ≤ tolerance τ (lh t + 1)
  have hb : s.card ≤ 16 * Num.C (lh t) * b.card :=
    many_good (s := s) (f := f) hτ (hl.trans htl) P
      ((hGm P).trans (mul_le_mul_of_nonneg_right (add_le_add_left hp _) (Nat.cast_nonneg _)))
  have hsub : b ⊆ s := Finset.filter_subset _ _
  have htest (i) (hi : i ∈ b) := (Finset.mem_filter.mp hi).2
  by_cases hT : zfNat (lh t) ∈ T
  · have hbig : D.BigAt (lh t) (n + 1) s := by
      rw [show (s : Set ℕ) = nums (lab q t) from Set.ext hs]
      exact hq.big t ht htl hT
    obtain ⟨O, hO, hO'⟩ := hth (O := s) (O' := b) hbig hsub hb
    exact ⟨O, Params.BigAt.nonempty (D := D) hO', fun i hi ↦ (hs i).mp (hsub (hO hi)),
      fun i hi ↦ htest i (hO hi), fun _ ↦ hO'⟩
  · have hnb : b.Nonempty := by
      by_contra hno
      rw [Finset.not_nonempty_iff_eq_empty.mp hno, Finset.card_empty, mul_zero] at hb
      exact hne.card_pos.not_ge hb
    exact ⟨b, hnb, fun i hi ↦ (hs i).mp (hsub hi), htest, fun h ↦ (hT h).elim⟩

/-- Continue backwards up to the prescribed level. -/
private theorem assign (hq : D.Step T Y p a (n + 1) l q) (hth : D.sys.Thins)
    (hτ : 0 < τ) (hl : 1 ≤ l)
    (hF : ∀ v ∈ q, lh v = L → F v ∈ masses V ∧ Miss V Z c (support (F v)))
    (j : ℕ) (hlj : l ≤ j) (hj : j ≤ L) :
    ∃ g : ZFSet.{u} → ZFSet.{u},
      (∀ t ∈ q, lh t = j → g t ∈ masses V ∧ Miss V Z c (support (g t))) ∧
      (∀ v ∈ q, lh v = L → g v = F v) ∧
      ∀ t ∈ q, j ≤ lh t → lh t < L → Passes D T q t n τ g (g t) := by
  classical
  rcases hj.eq_or_lt with rfl | hj
  · exact ⟨F, hF, fun _ _ _ ↦ rfl, fun _ _ hj hl ↦ (hl.not_ge hj).elim⟩
  obtain ⟨g, hg, hgF, hgp⟩ := assign hq hth hτ hl hF (j + 1) (by omega) hj
  have hex (t) (ht : t ∈ q) (hjt : lh t = j) :
      ∃ G ∈ masses V, Miss V Z c (support G) ∧ Passes D T q t n τ g G := by
    refine exists_passes hq hth hτ hl ht (hjt ▸ hlj) fun d hd ↦
      hg _ (mem_nums_lab.mp hd) ?_
    rw [Params.lh_snoc (hq.cond.tree.seq ht), hjt]
  choose! G hG hGs hGp using hex
  let f (t : ZFSet.{u}) := if lh t = j then G t else g t
  refine ⟨f, fun t ht hjt ↦ ?_, fun v hv hvL ↦ ?_, fun t ht hjt htL ↦ ?_⟩
  · rw [show f t = G t from ite_eq_left hjt]
    exact ⟨hG t ht hjt, hGs t ht hjt⟩
  · exact (show f v = g v from ite_eq_right (by omega)).trans (hgF v hv hvL)
  have h : Passes D T q t n τ g (f t) := by
    by_cases h : lh t = j
    · rw [show f t = G t from ite_eq_left h]; exact hGp t ht h
    · rw [show f t = g t from ite_eq_right h]; exact hgp t ht (by omega) htL
  intro P hP
  obtain ⟨O, ho, hsub, hpass, hb⟩ := h P hP
  refine ⟨O, ho, hsub, fun d hd ↦ ?_, hb⟩
  have hne : lh (snoc t (zfNat d)) ≠ j := by
    rw [Params.lh_snoc (hq.cond.tree.seq ht)]; omega
  simpa only [f, ite_eq_right hne] using hpass d hd
termination_by L - j

/-- The precision needed for a test at the beginning of a step. -/
@[expose] noncomputable def precision (D : Params M) (l k : ℕ) : ℕ :=
  4 * (D.finite_level l).toFinset.card * (k + 1) - 1

/-- A single mass suffices to meet all the tests of a finite level. Each heavy subset
admits a thinning whose surviving nodes all assign heavy weight to it. -/
theorem exists_pruned_hits (hq : D.Step T Y p a (n + 1) l q) (hqV : q ∈ V)
    (hth : D.sys.Thins) (hl : 1 ≤ l) (hlL : l ≤ L)
    (hF : ∀ v ∈ q, lh v = L → F v ∈ masses V ∧ Miss V Z c (support (F v))) (k : ℕ) :
    ∃ G ∈ masses V, Miss V Z c (support G) ∧ ∀ E, Heavy (precision D l k) G E →
      ∃ r ∈ V, D.Step T Y p a n l r ∧ r ⊆ q ∧ ∀ v ∈ r, lh v = L → Heavy k (F v) E := by
  let τ := 1 / ((k : ℝ) + 1)
  have hτ : 0 < τ := by unfold τ; positivity
  obtain ⟨g, hg, hgF, hgp⟩ := assign hq hth hτ hl hF l le_rfl hlL
  have fin : {t | t ∈ q ∧ lh t = l}.Finite :=
    (D.finite_level l).subset fun _ ht ↦ ⟨hq.cond.sub ht.1, ht.2⟩
  let s := fin.toFinset
  have hs (t) : t ∈ s ↔ t ∈ q ∧ lh t = l := fin.mem_toFinset
  have hb : s.card ≤ (D.finite_level l).toFinset.card :=
    Finset.card_le_card fun t ht ↦ (D.finite_level l).mem_toFinset.mpr
      ⟨hq.cond.sub ((hs t).mp ht).1, ((hs t).mp ht).2⟩
  obtain ⟨v, hv, -, hvl⟩ := hq.cond.tree.exists_above hq.cond.ne (n := l) (by rw [lh_empty]; omega)
  have hne : s.Nonempty := ⟨v, (hs v).mpr ⟨hv, hvl⟩⟩
  obtain ⟨G, hG, hGs, hGm⟩ := exists_aggregate (f := g) hne
    (fun i hi ↦ (hg i ((hs i).mp hi).1 ((hs i).mp hi).2).1) hb k
  refine ⟨G, hG, fun x hx ↦ ?_, fun E he ↦ ?_⟩
  · obtain ⟨i, hi, hx⟩ := hGs x hx
    obtain ⟨hi, hil⟩ := (hs i).mp hi
    exact (hg i hi hil).2 x hx
  let A (t : ZFSet.{u}) := prob (g t) (· ∉ E) ≤ tolerance τ (lh t)
  have hlow (t) (ht : t ∈ q) (htl : lh t = l) : A t :=
    (hGm E he t ((hs t).mpr ⟨ht, htl⟩)).trans (half_le_tolerance hτ _)
  obtain ⟨r, hrV, hr, hrs, hall⟩ := exists_prune hq hqV hlL hlow fun t ht htl htL hA ↦ by
    obtain ⟨O, ho, hsub, hpass, hbig⟩ := hgp t ht htl htL (· ∉ E) hA
    refine ⟨O, ho, hsub, fun d hd ↦ ?_, hbig⟩
    unfold A
    rw [Params.lh_snoc (hq.cond.tree.seq ht)]
    exact hpass d hd
  refine ⟨r, hrV, hr, hrs, fun v hv hvL ↦ ?_⟩
  have hp := (hall v hv hvL).trans (tolerance_le hτ _)
  rw [hgF v (hrs hv) hvL, prob_compl (hF _ (hrs hv) hvL).1] at hp
  exact (heavy_iff_prob (hF _ (hrs hv) hvL).1).mpr (sub_le_comm.mp hp)

end TopologyByExample.Forcing.SubOstaszewski.Weighted

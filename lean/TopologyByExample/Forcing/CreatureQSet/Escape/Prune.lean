/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Escape.Signs
public import TopologyByExample.Forcing.CreatureQSet.Step
public import TopologyByExample.Forcing.PartitionTight.Closure
import Mathlib.Data.Set.Finite.Lattice
import TopologyByExample.Forcing.Cardinals.FiniteSequences
import TopologyByExample.Forcing.PartitionForcing.Different.Fusion

/-!
# Gluing decisions at a finite level

Selecting a different finite block over each node of a level still
removes only finitely many immediate successors. A tree belonging to a
countable elementary submodel therefore remains in the submodel after
this pruning, even when the decisions were made externally.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CreatureQSet.Params

open TransitiveModel PartitionForcing PartitionForcing.Different PartitionTight PPointLimit

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : Set ZFSet.{u}} [TransitiveModel V]
  {D : Params M} {p q S T Y a C X H N θ v w i : ZFSet.{u}} {l n K : ℕ}

/-- A report persists above the node and on stronger trees. -/
theorem Reports.mono (h : Reports C X p w i) (hp : D.IsTree p) (hq : q ⊆ p) (hv : v ∈ q)
    (hw : w ∈ p) (hwv : w ⊆ v) : Reports C X q v i := by
  obtain ⟨r, hr, hi, hs⟩ := h
  refine ⟨r, hr, hi, fun x hx ↦ hs ?_⟩
  obtain ⟨hx, h⟩ := mem_subtreeAt.mp hx
  refine mem_subtreeAt.mpr ⟨hq hx, ?_⟩
  exact h.elim (fun hxv ↦ finSeqs_prefix_linear (hp.seq (hq hx)) (hp.seq hw)
    (hp.seq (hq hv)) hxv hwv) fun hvx ↦ .inr fun _ h ↦ hvx (hwv h)

/-- All nodes of a tree belonging to the submodel belong to it. -/
theorem IsTree.sub_model (hp : D.IsTree p) (hm : Model V θ N) (hpN : p ∈ N) : p ⊆ N :=
  hm.countable_subset hpN (isCountableIn_of_subset (hm.trans hpN) (finSeqs_mem_of_mem omega_mem)
    (fun _ h ↦ hp.seq h) isCountableIn_finSeqs_omega)

/-- Keep a nonempty set of labels at each node, changing only a finite block. -/
theorem IsCond.prune_finite (hp : D.IsCond T Y p) (hm : Model V θ N) (hpN : p ∈ N)
    (A : ZFSet.{u} → Set ℕ) (ha : ∀ t ∈ p, (A t).Nonempty ∧ A t ⊆ nums (lab p t))
    (hsmall : ∀ t ∈ p, lh t < l ∨ K ≤ lh t → A t = nums (lab p t)) :
    ∃ q ∈ N, D.IsCond T Y q ∧ q ⊆ p ∧ (∀ t ∈ p, lh t ≤ l → t ∈ q) ∧
      ∀ t ∈ q, nums (lab q t) = A t := by
  let B := ZFSet.sep (fun w ↦ ∃ t ∈ p, ∃ d : ℕ, w = snoc t (zfNat d) ∧ d ∉ A t) p
  have bound (w) (hw : w ∈ B) : l < lh w ∧ lh w ≤ K := by
    obtain ⟨hw, t, ht, d, rfl, hd⟩ := ZFSet.mem_sep.mp hw
    have : ¬(lh t < l ∨ K ≤ lh t) := fun h ↦ hd (hsmall t ht h ▸ mem_nums_lab.mpr hw)
    rw [lh_snoc (hp.tree.seq ht)]
    omega
  have hf : {w | w ∈ B}.Finite := by
    have h : (⋃ j ∈ Set.Iio (K + 1), {t | t ∈ D.full ∧ lh t = j}).Finite :=
      (Set.finite_lt_nat (K + 1)).biUnion fun j _ ↦ D.finite_level j
    exact h.subset fun w hw ↦ Set.mem_iUnion₂.mpr
      ⟨lh w, Nat.lt_succ_of_le (bound w hw).2, hp.sub (ZFSet.mem_sep.mp hw).1, rfl⟩
  have hBN := hm.finite_mem hpN hf fun _ hw ↦ hp.tree.sub_model hm hpN (ZFSet.mem_sep.mp hw).1
  let q := ZFSet.sep (fun t ↦ ∀ w ∈ B, ¬∀ x ∈ w, x ∈ t) p
  have hne : ∃ x, x ∈ N := ⟨p, hpN⟩
  have hqN : q ∈ N := sep_mem_model hm hpN (by bdef hne)
  have hq : q ⊆ p := ZFSet.sep_subset
  have hl (t) (ht : t ∈ p) (hlt : lh t ≤ l) : t ∈ q := by
    refine ZFSet.mem_sep.mpr ⟨ht, fun w hw hwt ↦ ?_⟩
    exact (bound w hw).1.not_ge
      ((lh_mono (hp.tree.seq (ZFSet.mem_sep.mp hw).1) (hp.tree.seq ht) hwt).trans hlt)
  have labq (t) (ht : t ∈ q) : nums (lab q t) = A t := by
    refine Set.ext fun d ↦ mem_nums_lab.trans
      ⟨fun h ↦ Classical.byContradiction fun h' ↦ ?_, fun hd ↦ ?_⟩
    · exact (ZFSet.mem_sep.mp h).2 _ (ZFSet.mem_sep.mpr
        ⟨hq h, t, hq ht, d, rfl, h'⟩) fun _ h ↦ h
    refine ZFSet.mem_sep.mpr ⟨mem_nums_lab.mp ((ha t (hq ht)).2 hd), fun w hw h ↦ ?_⟩
    rcases (sub_snoc_iff (hp.tree.seq (ZFSet.mem_sep.mp hw).1) (hp.tree.seq (hq ht))).mp h
      with h | rfl
    · exact (ZFSet.mem_sep.mp ht).2 w hw h
    obtain ⟨_, s, hs, e, he, he'⟩ := ZFSet.mem_sep.mp hw
    obtain ⟨rfl, rfl⟩ := (snoc_eq_iff (hp.tree.seq (hq ht)) (hp.tree.seq hs)).mp he
    exact he' hd
  refine ⟨q, hqN, ⟨fun _ h ↦ hp.sub (hq h), hl _ hp.ne (by rw [lh_empty]; omega),
    fun t ht s hs hst ↦ ZFSet.mem_sep.mpr ⟨hp.down _ (hq ht) _ hs hst,
      fun w hw hws ↦ (ZFSet.mem_sep.mp ht).2 w hw fun _ h ↦ hst (hws _ h)⟩,
    ?_, ?_, ?_⟩, hq, hl, labq⟩
  · intro t ht
    obtain ⟨d, hd⟩ := (ha t (hq ht)).1
    exact ⟨d, mem_nums_lab.mp (by rwa [labq t ht])⟩
  · intro n
    obtain ⟨k, hk⟩ := hp.big n
    refine ⟨max K k, fun t ht h hT ↦ ?_⟩
    rw [labq t ht, hsmall t (hq ht) (.inr (by omega))]
    exact hk t (hq ht) (by omega) hT
  · intro α hα
    obtain ⟨k, hk⟩ := hp.right α hα
    refine ⟨max K k, fun t ht h hT ↦ ?_⟩
    obtain ⟨d, hd, hd'⟩ := hk t (hq ht) (by omega) hT
    exact ⟨d, mem_nums_lab.mp (by
      rw [labq t ht, hsmall t (hq ht) (.inr (by omega))]
      exact mem_nums_lab.mpr hd), hd'⟩

/-- Every node at a common level reports some hit. -/
def Got (C X H q : ZFSet.{u}) : Prop :=
  ∃ K : ℕ, ∀ v ∈ q, lh v = K → ∃ i ∈ H, Reports C X q v i

/-- Glue the separate decisions above every node of the starting level. -/
theorem Layer.glue (h : D.Layer T Y S a (n + 3) l p)
    (hm : Model V θ N) (hpN : p ∈ N)
    (hcan : ∀ u ∈ p, lh u = l → ∃ i ∈ H, D.Can V T Y C X p u a n l i) :
    ∃ q ∈ N, D.Layer T Y S a n l q ∧ Got C X H q := by
  classical
  have hp := h.cond.tree
  unfold Can at hcan
  choose! i hi L hl G _ hg hr using hcan
  let K := max l ((D.finite_level l).toFinset.sup L)
  have hmax (u) (hu : u ∈ p) (he : lh u = l) : L u ≤ K :=
    le_max_of_le_right (Finset.le_sup ((D.finite_level l).mem_toFinset.mpr ⟨hp.sub hu, he⟩))
  have cut (t) (ht : t ∈ p) (h₁ : l ≤ lh t) : ∃ w ∈ p, w ⊆ t ∧ lh w = l := by
    obtain ⟨w, hw, hwt, he⟩ := exists_cut (hp.seq ht) h₁
    exact ⟨w, hp.down t ht w hw hwt, hwt, he⟩
  choose! w hw hs he using cut
  let A (t : ZFSet.{u}) := if l ≤ lh t ∧ lh t < L (w t) then nums (sectionOf (G (w t)) t)
    else nums (lab p t)
  have big (t) (ht : t ∈ p) (h₁ : l ≤ lh t) :
      (A t).Nonempty ∧ A t ⊆ nums (lab p t) ∧
        (zfNat (lh t) ∈ T → D.BigAt (lh t) n (A t) ∧
          ∀ α ∈ a, ∃ d ∈ A t, D.Right Y α (lh t) d) := by
    unfold A
    split
    · next h₂ =>
      obtain ⟨hsub, ⟨d, hd, hdω⟩, hri⟩ := hg _ (hw t ht h₁) (he t ht h₁) _ ht h₁ h₂.2
      obtain ⟨d, rfl⟩ := mem_omega_iff.mp hdω
      exact ⟨⟨d, hd⟩, fun _ h ↦ hsub h, fun hT ↦ ⟨(hri hT).1, fun α hα ↦
        ⟨d, hd, (hri hT).2 d hd α hα⟩⟩⟩
    · obtain ⟨d, hd⟩ := hp.next t ht
      exact ⟨⟨d, mem_nums_lab.mpr hd⟩, Set.Subset.rfl, fun hT ↦
        ⟨(h.big _ ht h₁ hT).mono (by omega), h.offers _ ht h₁ hT⟩⟩
  have small (t) (ht : t ∈ p) (hs : lh t < l ∨ K ≤ lh t) : A t = nums (lab p t) :=
    ite_eq_right fun ⟨h₁, h₂⟩ ↦ by have := hmax _ (hw t ht h₁) (he t ht h₁); omega
  obtain ⟨q, hqN, hq, hqp, hql, ha⟩ := h.cond.prune_finite hm hpN A (fun t ht ↦ by
    rcases lt_or_ge (lh t) l with h₁ | h₁
    · rw [small t ht (.inl h₁)]
      obtain ⟨d, hd⟩ := hp.next t ht
      exact ⟨⟨d, mem_nums_lab.mpr hd⟩, Set.Subset.rfl⟩
    · exact ⟨(big t ht h₁).1, (big t ht h₁).2.1⟩) small
  refine ⟨q, hqN, ⟨h.toStep.trans hq hqp hql (fun t ht h₁ hT ↦ ?_),
    fun t ht h₁ hT ↦ ?_⟩, K, fun v hv hvK ↦ ?_⟩
  · rw [ha t ht]
    exact ((big _ (hqp ht) h₁).2.2 hT).1
  · rw [ha t ht]
    exact ((big _ (hqp ht) h₁).2.2 hT).2
  have hlv : l ≤ lh v := hvK ▸ le_max_left _ _
  have hu := hw v (hqp hv) hlv
  have hul := he v (hqp hv) hlv
  have huL := hl _ hu hul
  obtain ⟨s, hss, hsv, hLs⟩ := exists_cut (hp.seq (hqp hv)) ((hmax _ hu hul).trans hvK.ge)
  have hsq := hq.down _ hv _ hss hsv
  have hus := sub_of_lh (hp.seq hu) hss (hp.seq (hqp hv)) (hs v (hqp hv) hlv) hsv (by omega)
  refine ⟨_, hi _ hu hul, Reports.mono (hr _ hu hul s (hqp hsq) hLs hus ?_) hp hqp hv
    (hqp hsq) hsv⟩
  intro t ht hut d hds
  have hlt := lh_mono (hp.seq hu) (hp.seq ht) hut
  rw [hul] at hlt
  have hd := snoc_mem_finSeqs (hp.seq ht) (zfNat_mem_omega.{u} d)
  have hdt := lh_mono hd hss hds
  rw [lh_snoc (hp.seq ht)] at hdt
  have htq := hq.down _ hsq _ (hp.seq ht) (fun _ hx ↦ hds (subset_snoc _ _ hx))
  have hde := mem_nums_lab.mpr (hq.down _ hsq _ hd hds)
  have hwt := hw t ht hlt
  have hwtl := he t ht hlt
  have hwv : w t = w v := eq_of_lh (hp.seq hwt) (hp.seq hu)
    (sub_of_lh (hp.seq hwt) (hp.seq hu) (hp.seq ht) (hs t ht hlt) hut (by omega)) (by omega)
  rw [ha t htq] at hde
  unfold A at hde
  rwa [hwv, ite_eq_left ⟨hlt, by omega⟩] at hde

end TopologyByExample.Forcing.CreatureQSet.Params

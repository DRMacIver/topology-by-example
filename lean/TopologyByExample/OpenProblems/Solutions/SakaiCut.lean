/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.OpenProblems.Definitions

/-!
# Cuts of the split interval parametrized by a Lindelöf space

Following Sakai's separation argument, a uniformly separated family of jump cuts
on a fixed interval can realize only countably many cuts. We use the closed projection
of the possible cuts to the parameter space.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.SakaiCut

open Set Topology TopologicalSpace DoubleArrow

private abbrev I := unitInterval

private theorem left_window {t : I} (ht : 0 < t) {U : Set DoubleArrow}
    (hU : IsOpen U) (hx : lower t ht ∈ U) :
    ∃ l < t, ∀ z, l < proj z → proj z < t → z ∈ U := by
  obtain ⟨w, hw, hsub⟩ := exists_Ioc_subset_of_mem_nhds (hU.mem_nhds hx)
    ⟨upper 0 zero_lt_one, by simpa using ht⟩
  refine ⟨proj w, ?_, fun z hz hzt ↦ hsub ⟨lt_of_proj_lt hz, (lt_of_proj_lt hzt).le⟩⟩
  induction w using DoubleArrow.induction <;> simpa using hw

private theorem right_window {t : I} (ht : t < 1) {U : Set DoubleArrow}
    (hU : IsOpen U) (hx : upper t ht ∈ U) :
    ∃ r > t, ∀ z, t < proj z → proj z < r → z ∈ U := by
  obtain ⟨w, hw, hsub⟩ := exists_Ico_subset_of_mem_nhds (hU.mem_nhds hx)
    ⟨lower 1 zero_lt_one, by simpa using ht⟩
  refine ⟨proj w, ?_, fun z htz hz ↦
    hsub ⟨(lt_of_proj_lt (p := upper t ht) htz).le, lt_of_proj_lt hz⟩⟩
  induction w using DoubleArrow.induction <;> simpa using hw

private def cut {X : Type} (f : X → DoubleArrow → ℝ) (a b : I) (p q : ℝ)
    (x : X) (t : I) : Prop :=
  (∀ z, a < proj z → proj z < t → f x z ≤ p) ∧
  (∀ z, t < proj z → proj z < b → q ≤ f x z)

private theorem cut_at_twins {X : Type} {f : X → DoubleArrow → ℝ} (hf : ∀ x, Continuous (f x))
    {a b t : I} {p q : ℝ} {x : X} (h : cut f a b p q x t) (ha : a < t) (hb : t < b) :
    f x (lower t (unitInterval.nonneg'.trans_lt ha)) ≤ p ∧
    q ≤ f x (upper t (hb.trans_le unitInterval.le_one')) := by
  constructor
  · by_contra! hn
    obtain ⟨l, hl, hh⟩ := left_window _ (isOpen_lt continuous_const (hf x)) hn
    obtain ⟨u, hu, hut⟩ := exists_between (max_lt ha hl)
    obtain ⟨z, hz⟩ := surjective_proj u
    have hp := hh z (hz ▸ (max_lt_iff.mp hu).2) (hz ▸ hut)
    exact hp.not_ge (h.1 z (hz ▸ (max_lt_iff.mp hu).1) (hz ▸ hut))
  · by_contra! hn
    obtain ⟨r, hr, hh⟩ := right_window _ (isOpen_lt (hf x) continuous_const) hn
    obtain ⟨u, htu, hu⟩ := exists_between (lt_min hb hr)
    obtain ⟨z, hz⟩ := surjective_proj u
    have hq := hh z (hz ▸ htu) (hz ▸ (lt_min_iff.mp hu).2)
    exact hq.not_ge (h.2 z (hz ▸ htu) (hz ▸ (lt_min_iff.mp hu).1))

private theorem closed_cuts {X : Type} [TopologicalSpace X] (f : X → DoubleArrow → ℝ)
    (hf : ∀ z, Continuous fun x ↦ f x z) (a b l r : I) (p q : ℝ) :
    IsClosed {w : X × I | w.2 ∈ Icc l r ∧ cut f a b p q w.1 w.2} := by
  change IsClosed ((Prod.snd ⁻¹' Icc l r) ∩
    ({w : X × I | ∀ z, a < proj z → proj z < w.2 → f w.1 z ≤ p} ∩
    {w : X × I | ∀ z, w.2 < proj z → proj z < b → q ≤ f w.1 z}))
  refine (isClosed_Icc.preimage continuous_snd).inter (IsClosed.inter ?_ ?_)
  · rw [ofPred_forall]
    refine isClosed_iInter fun z ↦ ?_
    by_cases ha : a < proj z
    · simp only [ha, forall_const, imp_iff_not_or, not_lt]
      exact (isClosed_le continuous_snd (continuous_const (y := proj z))).union
        (isClosed_le ((hf z).comp continuous_fst) (continuous_const (y := p)))
    · simp [ha]
  · rw [ofPred_forall]
    refine isClosed_iInter fun z ↦ ?_
    by_cases hz : proj z < b
    · simp only [hz, forall_const, imp_iff_not_or, not_lt]
      exact (isClosed_le (continuous_const (y := proj z)) continuous_snd).union
        (isClosed_le (continuous_const (y := q)) ((hf z).comp continuous_fst))
    · simp [hz]

private theorem countable_cuts {X : Type} [TopologicalSpace X] [LindelofSpace X]
    (f : X → DoubleArrow → ℝ) (hz : ∀ z, Continuous fun x ↦ f x z)
    (hx : ∀ x, Continuous (f x)) {a b l r : I} {p q : ℝ}
    (hal : a < l) (hrb : r < b) (hpq : p < q) :
    {t ∈ Icc l r | ∃ x, cut f a b p q x t}.Countable := by
  classical
  let S := {w : X × I | w.2 ∈ Icc l r ∧ cut f a b p q w.1 w.2}
  have hS : IsClosed S := closed_cuts f hz a b l r p q
  let V (t : Icc l r) : Set X :=
    {x | f x (lower t.val (unitInterval.nonneg'.trans_lt (hal.trans_le t.property.1))) < q ∧
      p < f x (upper t.val ((t.property.2.trans_lt hrb).trans_le unitInterval.le_one'))}
  have hV (t : Icc l r) : IsOpen (V t) :=
    (isOpen_lt (hz _) continuous_const).inter (isOpen_lt continuous_const (hz _))
  have hcover : Prod.fst '' S ⊆ ⋃ t, V t := by
    rintro x ⟨⟨_, t⟩, ⟨ht, hc⟩, rfl⟩
    have h := cut_at_twins hx hc (hal.trans_le ht.1) (ht.2.trans_lt hrb)
    exact mem_iUnion.mpr ⟨⟨t, ht⟩, h.1.trans_lt hpq, hpq.trans_le h.2⟩
  have hL := (isClosedMap_fst_of_compactSpace _ hS).isLindelof
  obtain ⟨T, hTc, hT⟩ := hL.elim_countable_subcover V hV hcover
  apply (hTc.image Subtype.val).mono
  rintro t ⟨ht, x, hc⟩
  obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.mp (hT (mem_image_of_mem Prod.fst (show (x, t) ∈ S from
    ⟨ht, hc⟩)))
  refine ⟨s, hs, ?_⟩
  apply le_antisymm <;> by_contra! hlt
  · exact hxs.1.not_ge (hc.2 _ hlt (s.property.2.trans_lt hrb))
  · exact hxs.2.not_ge (hc.1 _ (hal.trans_le s.property.1) hlt)


/-- The split interval cannot be embedded in the pointwise function space of a
Lindelöf domain (Sakai, 1992, Corollary 2). -/
theorem not_embedding {X : Type} [TopologicalSpace X] [LindelofSpace X]
    (e : DoubleArrow → CpSpace X) (he : Topology.IsEmbedding e) : False := by
  classical
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense I
  have : Countable D := hDc.to_subtype
  let f (s : Bool) (x : X) (z : DoubleArrow) : ℝ := if s then (e z).val x else -(e z).val x
  have hfz (s : Bool) (z : DoubleArrow) : Continuous fun x ↦ f s x z := by
    cases s
    · exact (e z).property.neg
    · exact (e z).property
  have hfx (s : Bool) (x : X) : Continuous (f s x) := by
    have H : Continuous fun z : DoubleArrow ↦ (e z).val x :=
      (continuous_apply x).comp (continuous_subtypeVal.comp he.continuous)
    cases s
    · exact H.neg
    · exact H
  let A (a b l r : D) (p q : ℚ) (s : Bool) : Set I :=
    if a.val < l.val ∧ r.val < b.val ∧ p < q then
      {t ∈ Icc l.val r.val | ∃ x, cut (f s) a.val b.val p q x t} else ∅
  have hA (a b l r : D) (p q : ℚ) (s : Bool) : (A a b l r p q s).Countable := by
    dsimp [A]
    split_ifs with h
    · exact countable_cuts (f s) (hfz s) (hfx s) h.1 h.2.1 (by exact_mod_cast h.2.2)
    · exact countable_empty
  apply UnitInterval.not_countable_Ioo (zero_lt_one' I)
  apply (countable_iUnion fun a ↦ countable_iUnion fun b ↦ countable_iUnion fun l ↦
    countable_iUnion fun r ↦ countable_iUnion fun p ↦ countable_iUnion fun q ↦
    countable_iUnion fun s ↦ hA a b l r p q s).mono
  rintro t ⟨ht0, ht1⟩
  have hne : e (lower t ht0) ≠ e (upper t ht1) := he.injective.ne lower_covBy_upper.lt.ne
  obtain ⟨x, hx⟩ : ∃ x : X, (e (lower t ht0)).val x ≠ (e (upper t ht1)).val x := by
    by_contra! hall
    exact hne (Subtype.ext (funext hall))
  obtain ⟨s, hs⟩ : ∃ s : Bool, f s x (lower t ht0) < f s x (upper t ht1) := by
    rcases hx.lt_or_gt with h | h
    · exact ⟨true, h⟩
    · exact ⟨false, neg_lt_neg h⟩
  obtain ⟨p, hp₁, hp₂⟩ := exists_rat_btwn hs
  obtain ⟨q, hpq, hq₂⟩ := exists_rat_btwn hp₂
  obtain ⟨lo, hlo, hleft⟩ := left_window ht0 (isOpen_lt (hfx s x) continuous_const) hp₁
  obtain ⟨hi, hhi, hright⟩ := right_window ht1 (isOpen_lt continuous_const (hfx s x)) hq₂
  obtain ⟨a, haD, hloa, hat⟩ := hDd.exists_between hlo
  obtain ⟨l, hlD, hal, hlt⟩ := hDd.exists_between hat
  obtain ⟨b, hbD, htb, hbhi⟩ := hDd.exists_between hhi
  obtain ⟨r, hrD, htr, hrb⟩ := hDd.exists_between htb
  simp only [mem_iUnion]
  refine ⟨⟨a, haD⟩, ⟨b, hbD⟩, ⟨l, hlD⟩, ⟨r, hrD⟩, p, q, s, ?_⟩
  have hpq' : p < q := by exact_mod_cast hpq
  simp only [A, hal, hrb, hpq', and_self, ite_true, mem_ofPred_eq, mem_Icc]
  exact ⟨⟨hlt.le, htr.le⟩, x, fun z hz hzt ↦ (hleft z (hloa.trans hz) hzt).le,
    fun z htz hz ↦ (hright z htz (hz.trans hbhi)).le⟩

end TopologyByExample.OpenProblems.Solutions.SakaiCut

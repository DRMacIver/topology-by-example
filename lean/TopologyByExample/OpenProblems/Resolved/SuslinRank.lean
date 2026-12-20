/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.SetTheory.Cardinal.Pigeonhole
public import Mathlib.SetTheory.Ordinal.Rank
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory

/-!
# Two formulations of the Suslin hypothesis at the second uncountable cardinal

An increasing ordinal labelling makes a tree order well-founded. Its rank gives a
labelling with exactly one predecessor at each earlier level. If chains and antichains
have size less than a regular cardinal κ and the tree has at least κ nodes, its ranks
are exactly the ordinals below the initial ordinal of κ.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Function
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.SuslinRank

open EncyclopediaAndHandbook PorterWoodsMonkSetTheory

variable {T : Type} [PartialOrder T] {κ : Cardinal.{0}}

omit [PartialOrder T] in
private theorem ordinal_labels_card {o : Ordinal.{0}} (f : T → Ordinal.{0})
    (hf : ∀ β < o, ∃ x, f x = β) : o.card ≤ #T := by
  let e : Iio o ≃o o.ToType := Ordinal.ToType.mk
  choose g hg using fun i : o.ToType => hf (e.symm i).val (e.symm i).property
  rw [← Cardinal.mk_toType]
  exact Cardinal.mk_le_of_injective (f := g) fun i j h =>
    e.symm.injective (Subtype.ext ((hg i).symm.trans ((congrArg f h).trans (hg j))))

private theorem rank_pred [WellFoundedLT T] (x : T) (β : Ordinal.{0})
    (hβ : β < WellFounded.rank (· < ·) x) :
    ∃ y < x, WellFounded.rank (· < ·) y = β := by
  induction x using WellFoundedLT.induction with
  | ind x ih =>
    rw [WellFounded.rank_eq, Ordinal.lt_iSup_iff] at hβ
    obtain ⟨⟨y, hy⟩, h⟩ := hβ
    rcases (Order.lt_succ_iff.1 h).eq_or_lt with he | hl
    · exact ⟨y, hy, he.symm⟩
    · obtain ⟨z, hz, he⟩ := ih y hy hl
      exact ⟨z, hz.trans hy, he⟩

private theorem small_fibre {I : Type*} [PartialOrder I] {f : T → I} (hf : StrictMono f)
    (ha : ∀ A : Set T, (∀ x ∈ A, ∀ y ∈ A, x ≠ y → ¬ x ≤ y ∧ ¬ y ≤ x) → #A < κ)
    (i : I) : #{x : T | f x = i} < κ := by
  refine ha _ fun x hx y hy hne => ?_
  have h : f x = f y := hx.trans hy.symm
  exact ⟨fun hle => (hf (lt_of_le_of_ne hle hne)).ne h,
    fun hle => (hf (lt_of_le_of_ne hle hne.symm)).ne h.symm⟩

/-- For a regular cardinal, a well-founded tree order with sufficiently many nodes and
small chains and antichains can be equipped with the usual Suslin tree height function. -/
theorem exists_suslin_height [WellFoundedLT T] (hκ : κ.IsRegular) (hs : κ ≤ #T)
    (hpred : ∀ x y z : T, y < x → z < x → y ≤ z ∨ z ≤ y)
    (hc : ∀ C : Set T, (∀ x ∈ C, ∀ y ∈ C, x ≤ y ∨ y ≤ x) → #C < κ)
    (ha : ∀ A : Set T, (∀ x ∈ A, ∀ y ∈ A, x ≠ y → ¬ x ≤ y ∧ ¬ y ≤ x) → #A < κ) :
    ∃ ht : T → κ.ord.ToType, IsKappaSuslinTree κ ht := by
  let r : T → Ordinal.{0} := WellFounded.rank (· < ·)
  have hr : StrictMono r := WellFoundedLT.rank_strictMono
  have bound (x : T) : r x < κ.ord := by
    rw [Cardinal.lt_ord]
    refine lt_of_le_of_lt (ordinal_labels_card (fun y : Iio x => r y) ?_)
      (hc (Iio x) fun y hy z hz => hpred x y z hy hz)
    intro β hβ
    obtain ⟨y, hy, he⟩ := rank_pred x β hβ
    exact ⟨⟨y, hy⟩, he⟩
  have full (β : Ordinal.{0}) (hβ : β < κ.ord) : ∃ x, r x = β := by
    by_contra hn
    have hb (x : T) : r x < β := by
      by_contra! hx
      exact hn (WellFounded.mem_range_rank_of_le hx)
    let f : T → β.ToType := fun x => Ordinal.ToType.mk ⟨r x, hb x⟩
    have hf : StrictMono f := fun _ _ h => Ordinal.ToType.mk.strictMono (hr h)
    obtain ⟨i, hi⟩ := Cardinal.infinite_pigeonhole_card f κ hs hκ.aleph0_le
      (by rw [hκ.cof_ord, Cardinal.mk_toType]; exact Cardinal.lt_ord.1 hβ)
    exact (small_fibre hf ha i).not_ge hi
  let e : Iio κ.ord ≃o κ.ord.ToType := Ordinal.ToType.mk
  let ht : T → κ.ord.ToType := fun x => e ⟨r x, bound x⟩
  have hh : StrictMono ht := fun _ _ h => e.strictMono (hr h)
  refine ⟨ht, ⟨fun _ _ h => hh h, ?_, ?_⟩, hc, ha⟩
  · intro x i hi
    have hi' : (e.symm i).val < r x := (e.symm_apply_lt).2 hi
    obtain ⟨y, hy, he⟩ := rank_pred x _ hi'
    have hyi : ht y = i := e.eq_symm_apply.1 (Subtype.ext he)
    refine ⟨y, ⟨hy, hyi⟩, ?_⟩
    rintro z ⟨hz, hzi⟩
    by_contra hne
    rcases hpred x z y hz hy with h | h
    · exact (hh (lt_of_le_of_ne h hne)).ne (hzi.trans hyi.symm)
    · exact (hh (lt_of_le_of_ne h (Ne.symm hne))).ne (hyi.trans hzi.symm)
  · intro i
    obtain ⟨x, hx⟩ := full (e.symm i).val (e.symm i).property
    exact ⟨⟨x, e.eq_symm_apply.1 (Subtype.ext hx)⟩, small_fibre hh ha i⟩

private theorem comparable_pred {ht : T → κ.ord.ToType} (h : IsKappaTree κ ht)
    {x y z : T} (hy : y < x) (hz : z < x) (hle : ht y ≤ ht z) : y ≤ z := by
  rcases hle.eq_or_lt with he | hl
  · exact ((h.2.1 x _ (h.1 x z hz)).unique ⟨hy, he⟩ ⟨hz, rfl⟩).le
  · obtain ⟨w, ⟨hw, he⟩, _⟩ := h.2.1 z _ hl
    have : y = w := (h.2.1 x _ (h.1 x y hy)).unique ⟨hy, rfl⟩ ⟨hw.trans hz, he⟩
    exact this.le.trans hw.le

/-- TBE-OP-0255 is the negation of TBE-OP-0061. -/
theorem gchImpliesNotSuslinHypothesisAlephTwo_iff :
    GchImpliesNotSuslinHypothesisAlephTwo ↔ ¬ OmegaTwoSuslinHypothesisConsistentWithGCH := by
  let κ : Cardinal.{0} := Cardinal.aleph 2
  constructor
  · rintro h ⟨hg, hno⟩
    obtain ⟨X, _, ht, htree, hc, ha⟩ := h hg
    let e : Iio κ.ord ≃o κ.ord.ToType := Ordinal.ToType.mk
    let f : X → Ordinal.{0} := fun x => (e.symm (ht x)).val
    have hf : StrictMono f := fun x y hxy => e.symm.strictMono (htree.1 y x hxy)
    have hp (x y z : X) (hy : y < x) (hz : z < x) : y ≤ z ∨ z ≤ y :=
      (le_total (ht y) (ht z)).imp (comparable_pred htree hy hz) (comparable_pred htree hz hy)
    have hs (α : Ordinal.{0}) (hα : α < κ.ord) : ∃ x, f x = α := by
      obtain ⟨x, hx⟩ := (htree.2.2 (e ⟨α, hα⟩)).1
      exact ⟨x, by simp only [f, hx, e.symm_apply_apply]⟩
    rcases hno X f hp (fun _ _ hxy => hf hxy) hs (small_fibre hf ha) with
        ⟨B, hB, he⟩ | ⟨A, hA, he⟩
    · exact (hc B hB).ne he
    · exact (ha A hA).ne he
  · intro hn hg
    by_contra h
    apply hn
    refine ⟨hg, ?_⟩
    intro X _ f hp hf hs _
    by_contra hno
    have hc (C : Set X) (hC : ∀ x ∈ C, ∀ y ∈ C, x ≤ y ∨ y ≤ x) : #C < κ := by
      by_contra! hle
      obtain ⟨B, hb, he⟩ := Cardinal.le_mk_iff_exists_subset.1 hle
      exact hno (.inl ⟨B, fun x hx y hy => hC x (hb hx) y (hb hy), he⟩)
    have ha (A : Set X) (hA : ∀ x ∈ A, ∀ y ∈ A, x ≠ y → ¬ x ≤ y ∧ ¬ y ≤ x) : #A < κ := by
      by_contra! hle
      obtain ⟨B, hb, he⟩ := Cardinal.le_mk_iff_exists_subset.1 hle
      exact hno (.inr ⟨B, fun x hx y hy => hA x (hb hx) y (hb hy), he⟩)
    have hx : κ ≤ #X := by simpa only [Cardinal.card_ord] using ordinal_labels_card f hs
    have hw : WellFoundedLT X :=
      Subrelation.wf (fun {x y} hxy => hf x y hxy) (InvImage.wf f wellFounded_lt)
    have hκ : κ.IsRegular := by
      simpa only [one_add_one_eq_two] using Cardinal.isRegular_aleph_add_one.{0} 1
    obtain ⟨ht, ht'⟩ := exists_suslin_height hκ hx hp hc ha
    exact h ⟨X, inferInstance, ht, ht'⟩

end TopologyByExample.OpenProblems.Resolved.SuslinRank

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PowerRowsDecisions
public import TopologyByExample.Spaces.WideDecisions
import all TopologyByExample.Spaces.WideDecisions
import all TopologyByExample.Spaces.WideReflection

/-!
# Reflecting a pattern of rows

For a sequence of finite sets of columns and associated tuples of rows, find
a cut at which earlier columns are distinguished and every later finite
match can be reflected simultaneously in all the slots.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Cardinal

namespace TopologyByExample.PowerRows

open WideLindelof OrdinalCombinatorics Order

/-- The least index, used when a pattern has no witness above the cut. -/
local instance : OrderBot I := WellFoundedLT.toOrderBot I

variable {n : ℕ} (E : I → Finset Column) (Y : I → Fin n → Row) (S : Set I)

private def fits (p : Pattern n) (i : I) : Prop :=
  ∀ j, Fits E (fun k ↦ Y k j) (p j) i

private def previous (b : I) (p : Pattern n) : Prop :=
  ∀ j, (p j : Set Rule) ⊆ known E b

private theorem countable_previous (b : I) : {p : Pattern n | previous E b p}.Countable := by
  let H := {t : Condition | (t : Set Rule) ⊆ known E b}
  have hH : H.Countable := by
    refine ((countable_ofPred_finite_subset (known_countable E b)).preimage
      (f := fun t : Condition ↦ (t : Set Rule)) Finset.coe_injective).mono ?_
    exact fun t ht ↦ ⟨t.finite_toSet, ht⟩
  let _ : Countable H := hH.to_subtype
  refine (countable_range (fun f : Fin n → H ↦ (fun j ↦ (f j).val : Pattern n))).mono ?_
  exact fun p hp ↦ ⟨fun j ↦ ⟨p j, hp j⟩, rfl⟩

private theorem bound (b : I) : ∃ d : I, ∀ p, previous E b p →
    (∃ i ∈ S, b < i ∧ fits E Y p i) → ∃ i ∈ S, b < i ∧ i < d ∧ fits E Y p i := by
  classical
  have hi (p : Pattern n) : ∃ i, (∃ j ∈ S, b < j ∧ fits E Y p j) →
      i ∈ S ∧ b < i ∧ fits E Y p i := by
    by_cases h : ∃ j ∈ S, b < j ∧ fits E Y p j
    · exact ⟨h.choose, fun _ ↦ h.choose_spec⟩
    exact ⟨⊥, fun h' ↦ (h h').elim⟩
  choose w hw using hi
  obtain ⟨d, hd⟩ := exists_bound_of_countable ((countable_previous E b).image w)
  refine ⟨d, fun p hp he ↦ ?_⟩
  obtain ⟨hs, hb, hf⟩ := hw p he
  exact ⟨w p, hs, hb, hd (mem_image_of_mem w hp), hf⟩

private structure Joint (d : I) : Prop where
  cut : Reflects E (fun _ _ ↦ false) S d
  reflect : ∀ b < d, ∀ p, previous E b p →
    (∃ i ∈ S, b < i ∧ fits E Y p i) → ∃ i ∈ S, b < i ∧ i < d ∧ fits E Y p i

private theorem joint : ∃ d, Joint E Y S d := by
  choose f hf hg using WideLindelof.stage E (fun _ _ ↦ false) S
  choose g h using bound E Y S
  have hcf : Order.cof I ≠ ℵ₀ := by
    simpa only [I, OmegaOne, RudinDowker.cof_index, Nat.cast_zero, zero_add] using
      Cardinal.aleph0_lt_aleph_one.ne'
  have hc : IsClub {a : I | ∀ b < a, max (f b) (g b) < a} :=
    IsClub.diag hcf (fun b ↦ isClub_Ioi (max (f b) (g b)))
  obtain ⟨d, hd, hfg⟩ := ((isClub_Ioi (⊥ : I)).inter hcf hc).nonempty
  have hf' (b : I) (hb : b < d) := (max_lt_iff.mp (hfg b hb)).1
  refine ⟨d, ⟨hd, ?_, ?_⟩, ?_⟩
  · intro x hx y hy he
    obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp hx
    obtain ⟨j, hj, hy⟩ := mem_iUnion₂.mp hy
    obtain ⟨a, ha, hinj⟩ := hf (max i j)
    exact hinj (mem_iUnion₂.mpr ⟨i, le_max_left i j, hx⟩)
      (mem_iUnion₂.mpr ⟨j, le_max_right i j, hy⟩)
      (cut_mono (ha.trans (hf' _ (max_lt hi hj))).le he)
  · intro b hb p hp he
    obtain ⟨i, hs, hi, hi', hf⟩ := hg b p hp he
    exact ⟨i, hs, hi, hi'.trans (hf' b hb), hf⟩
  intro b hb p hp he
  obtain ⟨i, hs, hi, hi', hm⟩ := h b p hp he
  exact ⟨i, hs, hi, hi'.trans (max_lt_iff.mp (hfg b hb)).2, hm⟩

/-- Simultaneously lock the entries on the cones around the support at stage i. -/
def locks (d i : I) : Pattern n := fun j ↦ lock d (E i) (Y i j)

variable {E Y S} {d : I}

private theorem coherent (hd : Joint E Y S d)
    (hs : S.Pairwise fun i j ↦ Disjoint (E i) (E j))
    {j : I} (hj : j ∈ S) (hdj : d ≤ j) :
    ConsistentAt (Y j) (locks E Y d '' (S ∩ Iio d)) := by
  classical
  intro p hp
  choose a ha he using WideLindelof.bound_rule hd.cut hs
  let b := Finset.univ.sup (fun k ↦ (p k).sup a)
  have hb : b < d := (Finset.sup_lt_iff hd.cut.pos).mpr fun k _ ↦
    (Finset.sup_lt_iff hd.cut.pos).mpr fun r _ ↦ ha r
  let q : Pattern n := fun k ↦ (p k).filter (· ∈ known E b)
  have hq : previous E b q := fun k _ hr ↦ (Finset.mem_filter.mp hr).2
  have hf : fits E Y q j := fun k r hr _ _ ↦ hp k r (Finset.mem_filter.mp hr).1 _
  obtain ⟨i, hi, hbi, hid, hfit⟩ := hd.reflect b hb q hq ⟨j, hj, hb.trans_le hdj, hf⟩
  refine ⟨_, ⟨i, ⟨hi, hid⟩, rfl⟩, fun k ↦ ?_⟩
  have hinj := hd.cut.inj.mono (show (E i : Set Column) ⊆ ⋃ t ∈ Iio d, (E t : Set Column)
    from fun _ hx ↦ mem_iUnion₂.mpr ⟨i, hid, hx⟩)
  have ht (r) (hr : r ∈ p k) : a r ≤ b :=
    (Finset.le_sup hr).trans (Finset.le_sup (f := fun k ↦ (p k).sup a) (Finset.mem_univ k))
  obtain ⟨v, hv, hv'⟩ := compatible (y := Y i k) hinj (hp k) (fun r hr x hx ho ↦ by
    obtain ⟨hknown, hcone⟩ := he r b (ht r hr) i hi hbi hid x hx ho
    exact hfit k r (Finset.mem_filter.mpr ⟨hr, hknown⟩) x hx hcone)
  exact aligned_of_realizes hv hv'

/-- Some late tuple follows the pattern prescribed on an earlier support,
provided the supports are disjoint and tuples of distinct late rows occur cofinally. -/
theorem earlier {m : Matrix} (h : Prepared m)
    (hs : S.Pairwise fun i j ↦ Disjoint (E i) (E j))
    (hl : ∀ b : I, ∃ j ∈ S, b < j ∧ ∃ e : Fin n → I, Injective e ∧
      (∀ k, b < e k) ∧ Y j = m.row ∘ e) :
    ∃ i ∈ S, ∃ j ∈ S, i < j ∧ ∀ k, ∀ x ∈ E i, Y j k x = Y i k x := by
  classical
  obtain ⟨d, hd⟩ := joint E Y S
  let Q := locks E Y d '' (S ∩ Iio d)
  have hc : Q.Countable := ((to_countable (Iio d)).mono inter_subset_right).image _
  have hu : UniformHeight Q d := by
    rintro _ ⟨i, _, rfl⟩ k r hr
    obtain ⟨x, _, rfl⟩ := Finset.mem_image.mp hr
    rfl
  have hr : ∀ q ∈ Q, ∀ k, ∃ w, Realizes w (q k) := by
    rintro _ ⟨i, ⟨_, hi⟩, rfl⟩ k
    have hinj := hd.cut.inj.mono (show (E i : Set Column) ⊆ ⋃ t ∈ Iio d, (E t : Set Column)
      from fun _ hx ↦ mem_iUnion₂.mpr ⟨i, hi, hx⟩)
    obtain ⟨z, _, hz⟩ := compatible (y := Y i k) hinj (w := Y i k) (p := ∅)
      (by simp [Realizes]) (by simp)
    exact ⟨z, hz⟩
  obtain ⟨b, hb⟩ := simultaneous h hc hu hr
  obtain ⟨j, hj, he, e, hinj, hl', hY⟩ := hl (max d b)
  have hdj := (max_lt_iff.mp he).1
  have hmatch : ∃ q ∈ Q, Meets (Y j) q := by
    rw [hY]
    exact hb e hinj (fun k ↦ (max_lt_iff.mp (hl' k)).2)
      (hY ▸ coherent hd hs hj hdj.le)
  obtain ⟨_, ⟨i, ⟨hi, hi'⟩, rfl⟩, hm⟩ := hmatch
  exact ⟨i, hi, j, hj, lt_trans hi' hdj, fun k ↦ (hm k).agree⟩

end TopologyByExample.PowerRows

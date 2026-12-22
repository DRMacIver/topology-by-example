/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactSelectionOracle
import all TopologyByExample.Theorems.GapFilterCH
import Mathlib.Order.Filter.CountablyGenerated

/-!
# Adding a common lower bound to the filter

First choose a cofinal sequence whose labels eventually contain every finite
part of the endpoint label. Keep a subsequence and adjoin a common lower bound
to the filter while preserving each earlier selection requirement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Order

namespace TopologyByExample.LabelledLadders

open OrdinalCombinatorics

/-- A pool with cofinal approximations supplies a ladder converging on all finite tests. -/
theorem Ready.exists_ladder {a : I} {B : I → Set ℕ} {x : I} {S : Set I}
    (h : Ready a B x S) :
    ∃ L : Ladder a, range L.point ⊆ S ∧
      ∀ t : Finset ℕ, (t : Set ℕ) ⊆ B x → ∀ᶠ n in atTop, (t : Set ℕ) ⊆ B (L.point n) := by
  classical
  obtain ⟨e, he⟩ := (to_countable (Iio a)).exists_surjective ⟨⊥, h.1.bot_lt⟩
  let t (n : ℕ) := (Finset.range n).filter (· ∈ B x)
  have pick (n : ℕ) (b : Iio a) :
      ∃ c : Iio a, c.val ∈ S ∧ b < c ∧ (t n : Set ℕ) ⊆ B c.val := by
    have ht : (t n : Set ℕ) ⊆ B x := fun _ hi ↦ (Finset.mem_filter.mp hi).2
    obtain ⟨y, hy, ha, hb, ht'⟩ := h.2.2 _ ht b b.property
    exact ⟨⟨y, ha⟩, hy, hb, ht'⟩
  choose f hf hb ht using pick
  let g : ℕ → Iio a := Nat.rec (f 0 (e 0)) fun n p ↦ f (n + 1) (max p (e (n + 1)))
  have spec (n) : (g n).val ∈ S ∧ e n < g n ∧ (t n : Set ℕ) ⊆ B (g n).val := by
    cases n with
    | zero => exact ⟨hf _ _, hb _ _, ht _ _⟩
    | succ n => exact ⟨hf _ _, (le_max_right _ _).trans_lt (hb _ _), ht _ _⟩
  have mono : StrictMono g := strictMono_nat_of_lt_succ fun n ↦
    (le_max_left _ _).trans_lt (hb (n + 1) (max (g n) (e (n + 1))))
  refine ⟨⟨fun n ↦ (g n).val, fun n ↦ (g n).property, fun _ _ h ↦ mono h, ?_⟩,
    range_subset_iff.mpr (fun n ↦ (spec n).1), ?_⟩
  · intro b hb'
    obtain ⟨n, hn⟩ := he ⟨b, hb'⟩
    have hh := (spec n).2.1
    rw [hn] at hh
    exact ⟨n, hh⟩
  intro s hs
  filter_upwards [eventually_gt_atTop (s.sup id)] with n hn
  intro i hi
  exact (spec n).2.2 (Finset.mem_filter.mpr
    ⟨Finset.mem_range.mpr ((Finset.le_sup (f := id) hi).trans_lt hn), hs hi⟩)

open GapFilter

private theorem fuse (T : Stage) (D : Set ℕ) (A : ℕ → Set ℕ)
    (hd : D ∈ T.F) (ha : ∀ n, A n ∈ T.F)
    (hc : ∀ t : Finset ℕ, (t : Set ℕ) ⊆ D → ∀ᶠ n in atTop, (t : Set ℕ) ⊆ A n) :
    ∃ U : Stage, Extends T U ∧ ∃ g : ℕ → ℕ, StrictMono g ∧
      ∃ C ∈ U.F, ∀ n, C ⊆ A (g n) := by
  let := T.gen
  let : Countable T.Q := T.count.to_subtype
  let : Nonempty T.Q := ⟨⟨singletons, T.one⟩⟩
  obtain ⟨B, hB⟩ := T.F.exists_antitone_basis
  obtain ⟨e, he⟩ := exists_surjective_nat (T.Q × ℕ)
  have hi (k : ℕ) : (⋂ j ∈ Iic k, A j) ∈ T.F :=
    (biInter_mem (finite_Iic k)).mpr fun j _ ↦ ha j
  choose W hw hsub using fun i k ↦ T.pos _ (e i).1.property _
    (inter_mem (inter_mem (hB.mem (e i).2) hd) (hi k))
  choose m hm using fun i k ↦ eventually_atTop.mp (hc (W i k)
    (fun _ h ↦ (hsub i k h).1.2))
  let g : ℕ → ℕ := Nat.rec 0 fun i k ↦ max (k + 1) (m i k)
  have hg : StrictMono g :=
    strictMono_nat_of_lt_succ fun i ↦ (Nat.lt_succ_self (g i)).trans_le (le_max_left _ _)
  let C := ⋃ i, (W i (g i) : Set ℕ)
  have hC (n : ℕ) : C ⊆ A (g n) := by
    intro x hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    rcases le_or_gt n i with h | h
    · exact mem_iInter₂.mp (hsub i (g i) hi).2 _ (hg.monotone h)
    exact hm i (g i) (g n) ((le_max_right _ _).trans (hg.monotone h)) hi
  let G := T.F ⊓ Filter.principal C
  have hp : ∀ P ∈ T.Q, Positive G P := by
    intro P hP V hV
    obtain ⟨j, hj⟩ := hB.mem_iff.mp (mem_inf_principal.mp hV)
    obtain ⟨i, hi⟩ := he (⟨P, hP⟩, j)
    refine ⟨W i (g i), by simpa only [hi] using hw i (g i), ?_⟩
    intro x hx
    have hb : x ∈ B j := by simpa only [hi] using (hsub i (g i) hx).1.1
    exact hj hb (mem_iUnion.mpr ⟨i, hx⟩)
  let U : Stage := { T with
    F := G
    gen := inferInstanceAs (T.F ⊓ Filter.principal C).IsCountablyGenerated
    cof := inf_le_left.trans T.cof
    pos := hp }
  exact ⟨U, ⟨inf_le_left, Subset.rfl⟩, g, hg, C, le_principal_iff.mp inf_le_right, hC⟩

/-- A successful request has an infinite row. All rows preserve the commitments
of the filter, have bounded initial parts finite and converge on label tests. -/
private structure Attaches (T : Stage) (a : I) (B : I → Set ℕ)
    (x : I) (S : Set I) (U : Stage) (R : Set I) : Prop where
  ext : Extends T U
  below : R ⊆ Iio a
  thin : ∀ b < a, (R ∩ Iio b).Finite
  pool : R ⊆ S
  hit : Ready a B x S → R.Infinite
  shared : ∃ C ∈ U.F, ∀ i ∈ R, C ⊆ B i
  approx : ∀ t : Finset ℕ, (t : Set ℕ) ⊆ B x → {i ∈ R | ¬(t : Set ℕ) ⊆ B i}.Finite

private theorem attach (T : Stage) (a : I) (B : I → Set ℕ) (x : I) (S : Set I)
    (hB : ∀ i < a, B i ∈ T.F) :
    ∃ U R, Attaches T a B x S U R := by
  by_cases h : Ready a B x S
  · obtain ⟨L, hl, hc⟩ := h.exists_ladder
    obtain ⟨U, he, g, hg, C, hC, hsub⟩ := fuse T (B x) (fun n ↦ B (L.point n))
      (hB x h.2.1) (fun n ↦ hB _ (L.below n)) hc
    let y (n : ℕ) := L.point (g n)
    have hy : StrictMono y := L.strictMono.comp hg
    refine ⟨U, range y, he, range_subset_iff.mpr (fun n ↦ L.below _), ?_,
      range_subset_iff.mpr (fun n ↦ hl (mem_range_self (g n))),
      fun _ ↦ infinite_range_of_injective hy.injective, ⟨C, hC, ?_⟩, ?_⟩
    · intro b hb
      obtain ⟨n, hn⟩ := L.cofinal b hb
      refine ((finite_Iio n).image y).subset ?_
      rintro _ ⟨⟨j, rfl⟩, hj⟩
      exact ⟨j, (hg.id_le j).trans_lt (L.strictMono.lt_iff_lt.mp
        ((show y j < b from hj).trans hn)), rfl⟩
    · rintro _ ⟨n, rfl⟩
      exact hsub n
    intro t ht
    obtain ⟨n, hn⟩ := eventually_atTop.mp (hc t ht)
    refine ((finite_Iio n).image y).subset ?_
    rintro _ ⟨⟨j, rfl⟩, hj⟩
    exact ⟨j, lt_of_not_ge (fun hnj ↦ hj (hn _ (hnj.trans (hg.id_le j)))), rfl⟩
  exact ⟨T, ∅, ⟨le_rfl, Subset.rfl⟩, empty_subset _, fun _ _ ↦
    finite_empty.subset inter_subset_left, empty_subset _, fun hh ↦ (h hh).elim,
    ⟨univ, univ_mem, fun _ hi ↦ hi.elim⟩, fun _ _ ↦ finite_empty.subset fun _ hi ↦ hi.1⟩

end TopologyByExample.LabelledLadders

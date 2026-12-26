/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Spaces.CrossTopology
import Mathlib.Order.OrderIsoNat
import Mathlib.SetTheory.Cardinal.Arithmetic
import Mathlib.Tactic.TypeStar

/-!
# Weak bases for cofinite spaces and the cross topology

A well-order provides only one initial segment per cut. We use the cuts of countable
cofinality to ensure that every infinite set meets all the terms of a suitable tail
family. Repeating those tests at points in arbitrarily late blocks detects openness
in the cofinite topology.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample.CrossTopology

variable {X Y : Type*}

/-- Combining weak bases at the two coordinates gives a weak base for the cross topology. -/
theorem weak [TopologicalSpace X] [TopologicalSpace Y]
    [hx : RadialMore.Weak X] [hy : RadialMore.Weak Y] :
    RadialMore.Weak (Space X Y) := by
  obtain ⟨B, hb, hm, ho⟩ := hx.out
  obtain ⟨C, hc, hn, hp⟩ := hy.out
  refine ⟨fun p n ↦ row p.snd '' B p.fst n ∪ col p.fst '' C p.snd n,
    fun p n ↦ .inl ⟨p.fst, hb _ _, rfl⟩, fun p _ _ h ↦
      union_subset_union (image_mono (hm _ h)) (image_mono (hn _ h)), fun U ↦ ?_⟩
  rw [isOpen_iff]
  constructor
  · rintro ⟨hu, hv⟩ p h
    obtain ⟨i, hi⟩ := (ho _).mp (hv p.snd) p.fst h
    obtain ⟨j, hj⟩ := (hp _).mp (hu p.fst) p.snd h
    exact ⟨max i j, union_subset
      (image_subset_iff.mpr ((hm _ (le_max_left _ _)).trans hi))
      (image_subset_iff.mpr ((hn _ (le_max_right _ _)).trans hj))⟩
  intro h
  constructor
  · intro x
    apply (hp _).mpr
    intro y hy
    obtain ⟨n, hn⟩ := h (col x y) hy
    exact ⟨n, image_subset_iff.mp (subset_union_right.trans hn)⟩
  intro y
  apply (ho _).mpr
  intro x hx
  obtain ⟨n, hn⟩ := h (row y x) hx
  exact ⟨n, image_subset_iff.mp (subset_union_left.trans hn)⟩

private def below [LinearOrder X] (u : ℕ → X) : Set X := {x | ∃ n, x < u n}

private def cut [LinearOrder X] : Option X → Set X
  | none => univ
  | some x => Iio x

private theorem exists_cut [LinearOrder X] (wf : WellFounded ((· < ·) : X → X → Prop))
    (u : ℕ → X) : ∃ a, cut a = below u := by
  by_cases h : (below u)ᶜ.Nonempty
  · let x := wf.min _ h
    refine ⟨some x, ?_⟩
    ext y
    change y < x ↔ ∃ n, y < u n
    constructor
    · intro hy
      by_contra hn
      exact wf.not_lt_min _ (show y ∈ (below u)ᶜ from hn) hy
    rintro ⟨n, hn⟩
    exact hn.trans_le (le_of_not_gt fun he ↦ wf.min_mem _ h ⟨n, he⟩)
  exact ⟨none, (eq_univ_of_forall fun y ↦ by_contra fun hn ↦ h ⟨y, hn⟩).symm⟩

private theorem tail_test [LinearOrder X] (a : Option X) :
    ∃ T : ℕ → Set X, Antitone T ∧ (∀ x, ∀ᶠ n in atTop, x ∉ T n) ∧
      ∀ u : ℕ → X, StrictMono u → cut a = below u → ∀ n, ∃ m, u m ∈ T n := by
  by_cases h : ∃ v : ℕ → X, StrictMono v ∧ cut a = below v
  · obtain ⟨v, hv, he⟩ := h
    refine ⟨fun n ↦ cut a ∩ Ioi (v n), fun _ _ h ↦
      inter_subset_inter_right _ (Ioi_subset_Ioi (hv.monotone h)), ?_, ?_⟩
    · intro x
      by_cases hx : x ∈ cut a
      · obtain ⟨k, hk⟩ := (show x ∈ below v by rwa [← he])
        exact (eventually_ge_atTop k).mono fun n hn hx ↦
          (hk.trans_le (hv.monotone hn)).not_ge (le_of_lt hx.2)
      exact Eventually.of_forall fun n h ↦ hx h.1
    intro u hu h n
    have hmem : v n ∈ cut a := by
      rw [he]
      exact ⟨n + 1, hv (Nat.lt_succ_self _)⟩
    obtain ⟨m, hm⟩ := (show v n ∈ below u by rwa [← h])
    rw [h]
    exact ⟨m, ⟨m + 1, hu (Nat.lt_succ_self _)⟩, hm⟩
  exact ⟨fun _ ↦ ∅, antitone_const, fun _ ↦ Eventually.of_forall fun _ ↦ notMem_empty _,
    fun u hu he ↦ (h ⟨u, hu, he⟩).elim⟩

private theorem tests (X : Type*) :
    ∃ T : Option X → ℕ → Set X, (∀ a, Antitone (T a)) ∧
      (∀ a x, ∀ᶠ n in atTop, x ∉ T a n) ∧
      ∀ D : Set X, D.Infinite → ∃ a, ∀ n, ∃ x ∈ D, x ∈ T a n := by
  classical
  let _ : LinearOrder X := linearOrderOfSTO WellOrderingRel
  have wf : WellFounded ((· < ·) : X → X → Prop) := IsWellOrder.wf (r := WellOrderingRel)
  choose T hm ht hs using (tail_test (X := X))
  refine ⟨T, hm, ht, fun D hD ↦ ?_⟩
  have : Infinite D := hD.to_subtype
  obtain ⟨u, hu | hu⟩ := Infinite.exists_strictMono_or_strictAnti D
  · let v (n : ℕ) : X := (u n).val
    obtain ⟨a, ha⟩ := exists_cut wf v
    refine ⟨a, fun n ↦ ?_⟩
    obtain ⟨m, hm⟩ := hs a v (fun _ _ h ↦ hu h) ha n
    exact ⟨v m, (u m).property, hm⟩
  let v (n : ℕ) : X := (u n).val
  have h : (range v).Nonempty := range_nonempty _
  obtain ⟨i, hi⟩ := wf.min_mem _ h
  have hl : v (i + 1) < v i := hu (Nat.lt_succ_self _)
  rw [hi] at hl
  exact (wf.not_lt_min _ (show v (i + 1) ∈ range v from ⟨_, rfl⟩) hl).elim

private theorem blocks (X : Type*) [Infinite X] : Nonempty (X ≃ ℕ × Option X) := by
  apply Cardinal.eq.mp
  rw [mk_prod, mk_nat, lift_aleph0, lift_uzero, mk_option, mk_add_one_eq, aleph0_mul_mk_eq]

/-- Every infinite cofinite space has a countable weak base at every point. -/
theorem weak_cofinite (A : Type*) [Infinite A] : RadialMore.Weak (_root_.CofiniteTopology A) := by
  let X := _root_.CofiniteTopology A
  obtain ⟨e⟩ := blocks X
  obtain ⟨T, hm, ht, hs⟩ := tests X
  let B (x : X) (n : ℕ) : Set X :=
    insert x ({y | n ≤ (e y).1} ∪ T (e x).2 n)
  refine ⟨B, fun x n ↦ mem_insert _ _, fun x _ _ h ↦ insert_subset_insert
    (union_subset_union (fun _ hy ↦ h.trans hy) (hm _ h)), fun U ↦ ?_⟩
  rw [_root_.CofiniteTopology.isOpen_iff]
  constructor
  · intro h x hx
    have hout (y : X) (hy : y ∈ Uᶜ) : ∀ᶠ n in atTop, y ∉ B x n := by
      filter_upwards [eventually_gt_atTop (e y).1, ht (e x).2 y] with n hn hny
      rintro (rfl | h | h)
      · exact hy hx
      · exact hn.not_ge h
      exact hny h
    obtain ⟨n, hn⟩ := ((h ⟨x, hx⟩).eventually_all.mpr hout).exists
    exact ⟨n, fun y hy ↦ by_contra fun h ↦ hn y h hy⟩
  intro h hu
  by_contra hinf
  obtain ⟨a, ha⟩ := hs Uᶜ hinf
  obtain ⟨x, hx⟩ := hu
  obtain ⟨n, hn⟩ := h x hx
  let y := e.symm (n, a)
  have hey : e y = (n, a) := e.apply_symm_apply _
  have hy : y ∈ U := hn (.inr (.inl (by change n ≤ (e y).1; rw [hey])))
  obtain ⟨m, hm⟩ := h y hy
  obtain ⟨z, hz, ht⟩ := ha m
  exact hz (hm (.inr (.inr (by rwa [hey]))))

end TopologyByExample.CrossTopology

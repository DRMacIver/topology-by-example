/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Uncountable.Basic
import all TopologyByExample.Theorems.Transversal.FiniteCutoffs.Capture
import all TopologyByExample.Theorems.Transversal.FiniteCutoffs.Deletion
import all TopologyByExample.Theorems.Transversal.Tests

/-!
# Finite deletions for countably many path labels

A countable family of sets with infinite traces on only finitely many
rows can obstruct all partial hits whose labels tend to specified tuples.
If no such family works for all tuples, positive boxes yield a large
passing set by combining traces at increasing depths.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Transversal.UncountableCutoff

open Paths

variable {Y : Type} {T : FiniteCutoffs.Tests ℕ Y} {s : ℕ → Set Y}
    {S : Set Path} {z : ℕ → Path}

/-- Tuples at which a countable family of nonlarge sets detects every
sequence in a passing set whose labels tend to one of the tuples. -/
private def smallSets (T : FiniteCutoffs.Tests ℕ Y) (s : ℕ → Set Y) :
    Set (Set (ℕ → Path)) :=
  {P | ∃ E : Set (Set Y), E.Countable ∧ (∀ B ∈ E, ¬Large s B) ∧
    ∀ z ∈ P, ∀ A, T.Passes A → ∀ x : ℕ → Y, (∀ n, x n ∈ A) →
      Tendsto (T.label ∘ x) atTop (𝓝 z) → ∃ B ∈ E, ∀ᶠ n in atTop, x n ∈ B}

/-- Countably many detecting families can be combined. -/
private theorem smallLaw : SmallLaw (smallSets T s) := by
  constructor
  · exact ⟨∅, countable_empty, fun B hb ↦ (notMem_empty B hb).elim,
      fun z hz ↦ (notMem_empty z hz).elim⟩
  · rintro P Q h ⟨E, he, hl, hd⟩
    exact ⟨E, he, hl, fun z hz ↦ hd z (h hz)⟩
  intro I _ P hp
  choose E he hl hd using hp
  refine ⟨⋃ i, E i, countable_iUnion he, ?_, ?_⟩
  · intro B hb
    obtain ⟨i, hi⟩ := mem_iUnion.mp hb
    exact hl i B hi
  intro z hz A ha x hx ht
  obtain ⟨i, hi⟩ := mem_iUnion.mp hz
  obtain ⟨B, hb, hev⟩ := hd i z hi A ha x hx ht
  exact ⟨B, mem_iUnion.mpr ⟨i, hb⟩, hev⟩

/-- At depth n the first n labels must agree through n bits and the
point must be accepted at each of the corresponding paths. -/
private def test (T : FiniteCutoffs.Tests ℕ Y) (z : ℕ → Path) (n : ℕ) : Set Y :=
  {y | ∀ i < n, (∀ j < n, T.label y i j = z i j) ∧ y ∈ T.accept i (z i)}

/-- A nonlarge test would detect the whole box by itself. -/
private theorem large_test (safe : ∀ i z, z ∈ S → ∀ y, y ∈ T.accept i z)
    {n : ℕ} (hp : box S z n ∉ smallSets T s) : Large s (test T z n) := by
  by_contra hn
  refine hp ⟨{test T z n}, countable_singleton _, ?_, ?_⟩
  · rintro B (rfl : B = _)
    exact hn
  intro w hw A ha x hx ht
  refine ⟨test T z n, mem_singleton _, (finite_Iio n).eventually_all.mpr fun i hi ↦ ?_⟩
  have agree (m : ℕ) : ∀ᶠ r in atTop, ∀ j < m, T.label (x r) i j = w i j := by
    have ho := PiNat.isOpen_cylinder (fun _ ↦ Bool) (w i) m
    filter_upwards [(tendsto_pi_nhds.mp ht i).eventually
      (ho.eventually_mem (PiNat.self_mem_cylinder _ _))] with r hr
    exact PiNat.mem_cylinder_iff.mp hr
  obtain ⟨m, hm⟩ := ha.2 i (w i)
  filter_upwards [agree n, agree m] with r hr hr'
  refine ⟨fun j hj ↦ (hr j hj).trans ((hw i hi).1 j hj), ?_⟩
  by_cases h : z i ∈ S
  · exact safe i _ h _
  rw [← (hw i hi).2 h]
  exact hm _ (hx r) hr'

/-- A fixed acceptance condition is automatic on all late traces in
a suitable prefix neighbourhood. Each early trace passes separately. -/
private theorem gather {t : ℕ → Set Y} (ht : ∀ n, T.Passes (t n))
    (hp : ∀ n, t n ⊆ test T z n) (he : ∀ n, ∀ m ≤ n, t n ⊆ T.tail m) :
    T.Passes (⋃ n, t n) := by
  refine ⟨fun m ↦ ?_, fun i w ↦ ?_⟩
  · refine ((finite_Iio m).biUnion fun n _ ↦ (ht n).1 m).subset fun y hy ↦ ?_
    obtain ⟨n, hn⟩ := mem_iUnion.mp hy.1
    exact mem_iUnion₂.mpr ⟨n, lt_of_not_ge fun h ↦ hy.2 (he n m h hn), hn, hy.2⟩
  have late : ∃ k, ∀ n > k, ∀ y ∈ t n,
      (∀ j ≤ k, T.label y i j = w j) → y ∈ T.accept i w := by
    by_cases hw : z i = w
    · subst w
      exact ⟨i, fun n hn y hy _ ↦ (hp n hy i hn).2⟩
    obtain ⟨j, hj⟩ := Function.ne_iff.mp hw
    refine ⟨max i j, fun n hn y hy h ↦ ?_⟩
    have h' := (hp n hy i ((le_max_left _ _).trans_lt hn)).1 j
      ((le_max_right _ _).trans_lt hn)
    exact (hj (h'.symm.trans (h j (le_max_right _ _)))).elim
  obtain ⟨k, hk⟩ := late
  have ev (n) : ∀ᶠ l in atTop, ∀ y ∈ t n,
      (∀ j < l, T.label y i j = w j) → y ∈ T.accept i w := by
    obtain ⟨l, hl⟩ := (ht n).2 i w
    exact (eventually_ge_atTop l).mono fun _ hn y hy h ↦
      hl y hy fun j hj ↦ h j (hj.trans_le hn)
  obtain ⟨l, hkl, hev⟩ := ((eventually_gt_atTop k).and
    ((finite_Iic k).eventually_all.mpr fun n _ ↦ ev n)).exists
  refine ⟨l, fun y hy h ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hy
  rcases le_or_gt n k with hnk | hnk
  · exact hev n hnk y hn h
  exact hk n hnk y hn fun j hj ↦ h j (hj.trans_lt hkl)

/-- Choose an infinite trace in a late row at every depth, imposing
the first tail conditions by deleting finitely many points. -/
private theorem capture (hs : ∀ r, T.Passes (s r)) (hz : ∀ n, Large s (test T z n)) :
    ∃ A, T.Passes A ∧ Large s A := by
  have hlarge (n) : {r | (s r ∩ test T z n).Infinite}.Infinite := hz n
  choose r hr hl using fun n ↦ (hlarge n).exists_gt n
  choose t ht hi he using fun n ↦
    FiniteCutoffs.Tests.retain ((hs (r n)).mono inter_subset_left) (hr n) n
  refine ⟨⋃ n, t n, gather (fun n ↦ (hs (r n)).mono ((ht n).trans inter_subset_left))
    (fun n ↦ (ht n).trans inter_subset_right) he, infinite_iff_exists_gt.mpr fun n ↦ ?_⟩
  exact ⟨r n, (hi n).mono fun y hy ↦ ⟨(ht n hy).1, mem_iUnion.mpr ⟨n, hy⟩⟩, hl n⟩

/-- In the absence of a large passing set, finitely many deletions per
row suffice to make every passing set meet just finitely many rows. -/
theorem thin (h : PositiveBoxes S) (T : FiniteCutoffs.Tests ℕ Y) {s : ℕ → Set Y}
    (safe : ∀ i z, z ∈ S → ∀ y, y ∈ T.accept i z) (hs : ∀ r, T.Passes (s r))
    (hn : ¬∃ A, T.Passes A ∧ Large s A) :
    ∃ t : ℕ → Set Y, (∀ r, t r ⊆ s r ∧ (s r \ t r).Finite) ∧
      ∀ A, T.Passes A → {r | (t r ∩ A).Nonempty}.Finite := by
  have hu : univ ∈ smallSets T s := by
    by_contra hne
    obtain ⟨z, hz⟩ := h _ smallLaw hne
    exact hn (capture hs fun n ↦ large_test safe (hz n))
  obtain ⟨E, he, hl, hd⟩ := hu
  obtain ⟨t, ht, hm⟩ := FiniteCutoffs.Tests.trim_tests he hl
  refine ⟨t, ht, fun A ha ↦ not_infinite.mp fun hh ↦ ?_⟩
  choose r hr hgt using fun n ↦ hh.exists_gt n
  choose p hp using fun n ↦ (show (t (r n) ∩ A).Nonempty from hr n)
  obtain ⟨z, φ, hφ, hc⟩ := CompactSpace.tendsto_subseq (T.label ∘ p)
  obtain ⟨B, hb, hev⟩ := hd z (mem_univ z) A ha (p ∘ φ) (fun n ↦ (hp (φ n)).2) hc
  have hr' : Tendsto r atTop atTop := tendsto_atTop_mono (fun n ↦ (hgt n).le) tendsto_id
  obtain ⟨n, hn, hd⟩ := (hev.and ((hr'.comp hφ.tendsto_atTop).eventually (hm B hb))).exists
  exact disjoint_left.mp hd (hp (φ n)).1 hn

end TopologyByExample.Alpha.Transversal.UncountableCutoff

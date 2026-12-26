/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.GammaSelection
import all TopologyByExample.Theorems.CoverGames

/-!
# Large selections and finite groups of open sets

In a Rothberger space with countable ω-subcovers one can select a large cover from
a sequence of ω-covers. If the space also satisfies `U_fin(𝒪, Ω)`, each enumeration of
that cover can be grouped into finite intervals such that every finite set is
covered by the union of arbitrarily late intervals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.SelectionPrinciples

variable {X : Type*} [TopologicalSpace X]

/-- In a Rothberger space with countable ω-subcovers, one can select a member from each of a
sequence of open ω-covers so that every point lies in infinitely many distinct selected sets. -/
theorem Rothberger.exists_large_selection (hr : Rothberger X)
    (hl : CoverGames.CountableSubcover .omega X) (U : ℕ → Set (Set X))
    (hu : ∀ n, U n ∈ omegaCovers X) :
    ∃ f : ℕ → Set X, (∀ n, f n ∈ U n) ∧ IsOpenCover (range f) ∧
      ∀ x, {u ∈ range f | x ∈ u}.Infinite := by
  classical
  have hthin (n) : ∃ V ⊆ U n, V.Countable ∧ V ∈ omegaCovers X := by
    obtain ⟨V, hV, hc, hcov⟩ := hl.out (U n) (by
      refine ⟨(hu n).1.nonempty, (hu n).1.isOpen, fun _ ↦ (hu n).1.not_univ, fun s hs ↦ ?_⟩
      have hs : s.Finite := hs
      simpa only [hs.coe_toFinset] using (hu n).2.finite_subset hs.toFinset)
    exact ⟨V, hV, hc, mem_omegaCovers_of_forall_finset_subset
      (fun u h ↦ (hu n).1.isOpen u (hV h)) (fun h ↦ (hu n).1.not_univ (hV h))
      (fun s ↦ hcov s s.finite_toSet)⟩
  choose V hV hc hv using hthin
  obtain ⟨v, hv'⟩ := countable_iff_exists_subset_range.mp (countable_iUnion hc)
  let W (n : ℕ) := V n \ (v '' Iio n)
  have hw (n) : W n ∈ openCovers X := by
    obtain ⟨u, hm, -⟩ := (hv n).2.finite_subset_avoid ∅ ((finite_Iio n).image v)
    refine ⟨⟨⟨u, hm⟩, fun x ↦ ?_, fun h ↦ (hv n).1.not_univ h.1⟩,
      fun u h ↦ (hv n).1.isOpen u h.1⟩
    obtain ⟨u, h, hx⟩ := (hv n).2.finite_subset_avoid {x} ((finite_Iio n).image v)
    exact ⟨u, h, hx (Finset.mem_singleton_self x)⟩
  choose g hg hcov using fun n ↦ hr (fun i ↦ W (Nat.pair n i)) fun _ ↦ hw _
  let f (j : ℕ) := g j.unpair.1 j.unpair.2
  have hf (j) : f j ∈ W j := by simpa only [Nat.pair_unpair] using hg j.unpair.1 j.unpair.2
  have hits (x : X) (m : ℕ) : ∃ j ≥ m, x ∈ f j := by
    obtain ⟨_, ⟨i, rfl⟩, hx⟩ := (hcov m).covers x
    exact ⟨Nat.pair m i, Nat.left_le_pair _ _, by simpa only [f, Nat.unpair_pair] using hx⟩
  have hm (j) : f j ∈ U j := hV j (hf j).1
  refine ⟨f, hm, isOpenCover_range_selection (fun n ↦ (hu n).1) hm
    (fun x ↦ (hits x 0).imp fun _ h ↦ h.2), fun x hx ↦ ?_⟩
  choose! k hk using fun u (h : u ∈ range f) ↦ hv' (by
    obtain ⟨i, rfl⟩ := h
    exact mem_iUnion.mpr ⟨i, (hf i).1⟩ : u ∈ ⋃ n, V n)
  obtain ⟨m, hm⟩ := (hx.image k).bddAbove
  obtain ⟨j, hj, hu⟩ := hits x (m + 1)
  exact (hf j).2 ⟨k (f j), lt_of_le_of_lt (hm (mem_image_of_mem _ ⟨mem_range_self j, hu⟩))
    hj, hk _ (mem_range_self j)⟩

private theorem tail_bounds (h : UFinite (openCovers X) (omegaCovers X))
    (u : ℕ → Set X) (ho : ∀ i, IsOpen (u i)) (hp : ∀ i, u i ≠ univ)
    (ht : ∀ x m, ∃ i ≥ m, x ∈ u i) :
    ∃ b : ℕ → ℕ, ∀ s : Finset X, ∀ m, ∃ n ≥ m, (s : Set X) ⊆ ⋃ i ∈ Ico n (b n), u i := by
  classical
  let V (n : ℕ) := u '' Ici n
  have hv (n) : V n ∈ openCovers X := by
    refine ⟨⟨⟨u n, n, Nat.le_refl n, rfl⟩, fun x ↦ ?_, fun ⟨i, _, hi⟩ ↦ hp i hi⟩,
      fun _ ⟨i, _, hi⟩ ↦ hi ▸ ho i⟩
    obtain ⟨i, hi, hx⟩ := ht x n
    exact ⟨u i, ⟨i, hi, rfl⟩, hx⟩
  have sel : ∃ F : ℕ → Finset (Set X), (∀ n, ↑(F n) ⊆ V n) ∧
      ∀ s : Finset X, ∀ m, ∃ n ≥ m, (s : Set X) ⊆ ⋃₀ (F n : Set (Set X)) := by
    by_cases H : ∃ N, NoFiniteSubcover (V N)
    · obtain ⟨N, hN⟩ := H
      obtain ⟨F, hf, hc⟩ := h (fun n ↦ V (max N n)) (fun _ ↦ hv _) fun n A hA ↦
        hN A (hA.trans (image_mono (Ici_subset_Ici.mpr (le_max_left _ _))))
      refine ⟨F, fun n ↦ (hf n).trans (image_mono (Ici_subset_Ici.mpr (le_max_right _ _))),
        fun s m ↦ ?_⟩
      obtain ⟨_, ⟨⟨n, rfl⟩, hn⟩, hs⟩ := hc.2.finite_subset_avoid s
        ((finite_Iio m).image fun n ↦ ⋃₀ (F n : Set (Set X)))
      exact ⟨n, not_lt.mp fun h ↦ hn ⟨n, h, rfl⟩, hs⟩
    simp only [NoFiniteSubcover, not_exists, not_forall, exists_prop, ne_eq,
      not_not] at H
    choose F hf he using H
    exact ⟨F, hf, fun s m ↦ ⟨m, le_rfl, (he m).symm ▸ subset_univ _⟩⟩
  obtain ⟨F, hf, hc⟩ := sel
  choose! k hk he using fun n v (hv : v ∈ F n) ↦ hf n hv
  refine ⟨fun n ↦ (F n).sup (k n) + 1, fun s m ↦ ?_⟩
  obtain ⟨n, hn, hs⟩ := hc s m
  refine ⟨n, hn, hs.trans ?_⟩
  rintro x ⟨v, hv, hx⟩
  exact mem_iUnion₂.mpr ⟨k n v, ⟨hk n v hv, Nat.lt_succ_of_le (Finset.le_sup hv)⟩,
    (he n v hv).symm ▸ hx⟩

/-- Let `u` be a sequence of proper open sets in which every point occurs infinitely often. In a
space with `U_fin(𝒪, Ω)` the sequence has consecutive finite blocks such that every finite set is
covered by the unions of arbitrarily late blocks. -/
theorem UFinite.exists_large_intervals (h : UFinite (openCovers X) (omegaCovers X))
    (u : ℕ → Set X) (ho : ∀ i, IsOpen (u i)) (hp : ∀ i, u i ≠ univ)
    (ht : ∀ x m, ∃ i ≥ m, x ∈ u i) :
    ∃ a : ℕ → ℕ, StrictMono a ∧ ∀ s : Finset X, ∀ m, ∃ n ≥ m,
      (s : Set X) ⊆ ⋃ i ∈ Ico (a n) (a (n + 1)), u i := by
  classical
  obtain ⟨b, hb⟩ := tail_bounds h u ho hp ht
  let t : ℕ → ℕ := Nat.rec 0 fun _ k ↦ max k ((Finset.range k).sup b) + 1
  have ht' : StrictMono t := strictMono_nat_of_lt_succ fun _ ↦
    Nat.lt_succ_of_le (le_max_left _ _)
  have hits (s : Finset X) (m : ℕ) : ∃ k ≥ m,
      (s : Set X) ⊆ ⋃ i ∈ Ico (t k) (t (k + 2)), u i := by
    obtain ⟨n, hn, hs⟩ := hb s (t m)
    obtain ⟨k, hk, h1, h2⟩ := ht'.tendsto_atTop.exists_le_lt_succ hn
    have h3 : b n ≤ t (k + 2) :=
      (Finset.le_sup (f := b) (Finset.mem_range.mpr h2)).trans
        ((le_max_right _ _).trans (Nat.le_succ _))
    exact ⟨k, hk, hs.trans (biUnion_subset_biUnion_left (Ico_subset_Ico h1 h3))⟩
  let a (c n : ℕ) := t (2 * n + c)
  have ha (c : ℕ) : StrictMono (a c) := fun _ _ hij ↦ ht' (by omega)
  by_contra! hnone
  obtain ⟨s, m, hs⟩ := hnone _ (ha 0)
  obtain ⟨r, l, hr⟩ := hnone _ (ha 1)
  obtain ⟨k, hk, H⟩ := hits (s ∪ r) (2 * (m + l))
  rcases show k = 2 * (k / 2) + 0 ∨ k = 2 * (k / 2) + 1 by omega with he | he
  · apply hs (k / 2) (by omega)
    have hsub : (s : Set X) ⊆ ↑(s ∪ r) := fun _ h ↦ Finset.mem_union_left _ h
    unfold a
    rw [← he, show 2 * (k / 2 + 1) + 0 = k + 2 by omega]
    exact hsub.trans H
  · apply hr (k / 2) (by omega)
    have hsub : (r : Set X) ⊆ ↑(s ∪ r) := fun _ h ↦ Finset.mem_union_right _ h
    unfold a
    rw [← he, show 2 * (k / 2 + 1) + 1 = k + 2 by omega]
    exact hsub.trans H

end TopologyByExample.SelectionPrinciples

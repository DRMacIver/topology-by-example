/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeltaClosedFamilyBounds

/-!
# Diagonalisation along a long closed family

For each sequence of indices choose a cluster point of the selected points.
Record for each point the least strict upper bound allowing such a
representation. A countable diagonal argument prescribes this bound
simultaneously for the cluster points of countably many sequences.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.DeltaSetSpace.LongFamily

universe u

variable {X I : Type u} [TopologicalSpace X] [LinearOrder I] (L : LongFamily X I)

include L in
private theorem unbounded_fibre (f : I → ℕ) : ∃ n, ∀ i, ∃ j, i ≤ j ∧ f j = n := by
  by_contra! h
  choose b hb using h
  obtain ⟨j, hj⟩ := L.bound b
  exact hb (f j) j (hj _).le rfl

private def Cofinal (δ : I) (d : ℕ → I) : Prop :=
  StrictMono d ∧ (∀ n, d n < δ) ∧ ∀ i < δ, ∃ n, i < d n

variable [WellFoundedLT I]

include L in
private theorem diagonal [Nonempty I] (a : I → I) (z : I → I → I) (t : (ℕ → I) → X) :
    ∃ (δ : I) (d : ℕ → I), Cofinal δ d ∧ ∀ n,
      a (d n) < d (n + 1) ∧ (∀ i ≤ d n, z i (d n) < d (n + 1)) ∧
      ∀ s : ℕ → I, (∀ k, s k ≤ d n) → L.r (t s) < d (n + 1) := by
  have step (j : I) : ∃ b, j < b ∧ a j < b ∧ (∀ i ≤ j, z i j < b) ∧
      ∀ s : ℕ → I, (∀ k, s k ≤ j) → L.r (t s) < b := by
    obtain ⟨u, hu⟩ := L.boundSeq j fun s ↦ z (s 0) j
    obtain ⟨v, hv⟩ := L.boundSeq j fun s ↦ L.r (t fun k ↦ (s k).val)
    obtain ⟨w, hw⟩ := L.bound fun _ ↦ max j (a j)
    refine ⟨max w (max u v), ?_, ?_, fun i hi ↦ ?_, fun s hs ↦ ?_⟩
    · exact ((le_max_left ..).trans_lt (hw 0)).trans_le (le_max_left ..)
    · exact ((le_max_right ..).trans_lt (hw 0)).trans_le (le_max_left ..)
    · exact (hu (fun _ ↦ ⟨i, hi⟩)).trans_le ((le_max_left ..).trans (le_max_right ..))
    exact (hv (fun k ↦ ⟨s k, hs k⟩)).trans_le ((le_max_right ..).trans (le_max_right ..))
  choose b hb using step
  let d : ℕ → I := Nat.rec (Classical.arbitrary I) fun _ i ↦ b i
  have hm : StrictMono d := strictMono_nat_of_lt_succ fun n ↦ (hb (d n)).1
  obtain ⟨δ, hδ, hmin⟩ := wellFounded_lt.has_min {i | ∀ n, d n < i} (L.bound d)
  refine ⟨δ, d, ⟨hm, hδ, fun i hi ↦ ?_⟩, fun n ↦ (hb (d n)).2⟩
  by_contra! hn
  exact hmin i (fun n ↦ (hm n.lt_succ_self).trans_le (hn n.succ)) hi

private def Represents (t : (ℕ → I) → X) (y : X) (i : I) : Prop :=
  ∃ s : ℕ → I, t s = y ∧ ∀ n, s n < i

omit [TopologicalSpace X] in
private theorem representation_bounds [Nonempty I] (t : (ℕ → I) → X) :
    ∃ b : X → I, ∀ y i, Represents t y i → Represents t y (b y) ∧ b y ≤ i := by
  have pick (y : X) : ∃ j, ∀ i, Represents t y i → Represents t y j ∧ j ≤ i := by
    by_cases h : ∃ i, Represents t y i
    · obtain ⟨j, hj, hm⟩ := wellFounded_lt.has_min {i | Represents t y i} h
      exact ⟨j, fun i hi ↦ ⟨hj, le_of_not_gt (hm _ hi)⟩⟩
    exact ⟨Classical.arbitrary I, fun i hi ↦ (h ⟨i, hi⟩).elim⟩
  exact Classical.skolem.mp pick

omit [WellFoundedLT I] in
private theorem cofinal_choices [Nonempty I] :
    ∃ H : I → ℕ → I, ∀ δ, (∃ d, Cofinal δ d) → Cofinal δ (H δ) := by
  have pick (δ : I) : ∃ d, (∃ s, Cofinal δ s) → Cofinal δ d := by
    by_cases h : ∃ d, Cofinal δ d
    · exact ⟨h.choose, fun _ ↦ h.choose_spec⟩
    exact ⟨fun _ ↦ Classical.arbitrary I, fun h' ↦ (h h').elim⟩
  exact Classical.skolem.mp pick

omit [WellFoundedLT I] in
private theorem high_sublevel (hd : DeltaSetSpace X) (b : X → I) (H : I → ℕ → I)
    (hH : ∀ δ, (∃ d, Cofinal δ d) → Cofinal δ (H δ)) (i : I) :
    ∃ (n : ℕ) (A : Set X), IsClosed A ∧ (∀ j, ∃ k, j ≤ k ∧ L.x k ∈ A) ∧
      ∀ y ∈ A, i < b y → (∃ d, Cofinal (b y) d) → i < H (b y) n := by
  have step (y : X) : ∃ n, i < b y → (∃ d, Cofinal (b y) d) → i < H (b y) n := by
    by_cases h : i < b y ∧ ∃ d, Cofinal (b y) d
    · obtain ⟨n, hn⟩ := (hH _ h.2).2.2 i h.1
      exact ⟨n, fun _ _ ↦ hn⟩
    exact ⟨0, fun hi hc ↦ (h ⟨hi, hc⟩).elim⟩
  choose f hf using step
  obtain ⟨g, hg, hc⟩ := iff_majorants.mp hd f
  obtain ⟨n, hn⟩ := L.unbounded_fibre (g ∘ L.x)
  refine ⟨n, _, hc n, fun j ↦ ?_, fun y hy hi h ↦ ?_⟩
  · obtain ⟨k, hk, he⟩ := hn j
    exact ⟨k, hk, he.le⟩
  exact (hf y hi h).trans_le ((hH _ h).1.monotone ((hg y).trans hy))

include L in
/-- Long closed families cannot exist in a countably compact Δ-space. -/
theorem impossible [CountablyCompactSpace X] [Nonempty I] (hd : DeltaSetSpace X) : False := by
  classical
  choose t _ ht using fun s : ℕ → I ↦
    CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt (L.x ∘ s)
      (Eventually.of_forall fun _ ↦ mem_univ _)
  obtain ⟨b, hb⟩ := representation_bounds t
  obtain ⟨H, hH⟩ := cofinal_choices (I := I)
  choose n A hc hz hhigh using L.high_sublevel hd b H hH
  obtain ⟨k, hk⟩ := L.unbounded_fibre n
  choose a ha he using hk
  choose z hle hm using fun i j ↦ hz (a i) j
  obtain ⟨δ, d, hd', hs⟩ := L.diagonal a z t
  have hδ := hH δ ⟨d, hd'⟩
  obtain ⟨m, hm'⟩ := hd'.2.2 _ (hδ.2.1 k)
  let s (j : ℕ) := z (d m) (d (m + j))
  let y := t s
  have hA : y ∈ A (a (d m)) :=
    closure_minimal (image_subset_iff.mpr fun j _ ↦ hm _ _) (hc _)
      (mapClusterPt_atTop_iff_forall_mem_closure.mp (ht s) 0)
  have hyr : δ ≤ L.r y := by
    by_contra! hy
    obtain ⟨j, hj⟩ := hd'.2.2 _ hy
    refine L.miss y (closure_minimal ?_ (L.closed _)
      (mapClusterPt_atTop_iff_forall_mem_closure.mp (ht s) j))
    rintro _ ⟨i, hi, rfl⟩
    exact L.mem _ _ ((hj.le.trans (hd'.1.monotone
      ((show j ≤ i from hi).trans (Nat.le_add_left i m)))).trans (hle _ _))
  have hy : Represents t y δ := by
    refine ⟨s, rfl, fun j ↦ ?_⟩
    exact ((hs (m + j)).2.1 _ (hd'.1.monotone (Nat.le_add_right m j))).trans
      (hd'.2.1 _)
  obtain ⟨⟨s', hs', hs''⟩, hby⟩ := hb y _ hy
  have heq : b y = δ := by
    refine hby.antisymm (le_of_not_gt fun h ↦ ?_)
    obtain ⟨j, hj⟩ := hd'.2.2 _ h
    have hlt := (hs j).2.2 s' fun k ↦ ((hs'' k).trans hj).le
    rw [hs'] at hlt
    exact hyr.not_gt (hlt.trans (hd'.2.1 _))
  have hhigh' := hhigh (a (d m)) y hA
  rw [heq, he] at hhigh'
  exact hm'.not_ge ((ha _).trans
    (hhigh' ((hs m).1.trans (hd'.2.1 _)) ⟨d, hd'⟩).le)

end TopologyByExample.DeltaSetSpace.LongFamily

namespace TopologyByExample.DeltaSetSpace

/-- Every countably compact Δ-space is compact. -/
theorem compact_of_countablyCompact {X : Type*} [TopologicalSpace X] [CountablyCompactSpace X]
    (hd : DeltaSetSpace X) : CompactSpace X := by
  by_contra hn
  obtain ⟨M⟩ := FreeFamily.exists_of_not_compact hn
  obtain ⟨I, _, _, ⟨L⟩⟩ := M.longFamily hd
  obtain ⟨x, -⟩ := M.nonempty _ M.univ_mem
  have : Nonempty I := ⟨L.r x⟩
  exact L.impossible hd

end TopologyByExample.DeltaSetSpace

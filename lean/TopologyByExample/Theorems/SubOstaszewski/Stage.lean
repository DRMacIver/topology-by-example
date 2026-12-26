/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SubOstaszewski.System

/-!
# One stage of the construction of a dense system

Let countably many points carry a system of neighbourhoods, and let `d` be a point above them. The
compact open sets of the system are covered by a disjoint sequence of compact open sets `K j`. A
set `a` of natural numbers gives neighbourhoods of `d`, namely `d` with the sets `K j` for `j ∈ a`
and `j ≥ n`. If `a` and its complement both meet the set of those `j` for which `K j` meets `h`,
infinitely often, then `d` is in the closure of `h`, and `h` is still not contained in a finite
union of sets of the system. The second clause allows the construction to continue.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

universe u

namespace TopologyByExample.NeighbourhoodSystem

variable {X : Type u} [LinearOrder X]

/-- Requirements on the row `R` added at a point `d`. The relation `H` lists the sets to be
kept dense, each with the index from which it is considered. -/
structure IsStage (N : X → ℕ → Set X) (H : X → Set X → Prop) (d : X) (R : ℕ → Set X) : Prop where
  /-- The sets contain the point. -/
  mem (n : ℕ) : d ∈ R n
  /-- The point is the largest member of its sets. -/
  le {n : ℕ} {b : X} (hb : b ∈ R n) : b ≤ d
  /-- The sets decrease. -/
  anti {m n : ℕ} (h : m ≤ n) : R n ⊆ R m
  /-- The point is separated from each smaller point. -/
  disjoint {b : X} (hb : b < d) : ∃ n, Disjoint (R n) (N b n)
  /-- Differences are finite unions of earlier sets. -/
  sdiff (m n : ℕ) : ∃ s : Finset (X × ℕ), (∀ p ∈ s, p.1 < d) ∧ R m \ R n = ⋃ p ∈ s, N p.1 p.2
  /-- The listed sets accumulate at the point. -/
  meets {b : X} {h : Set X} (hH : H b h) (hb : b ≤ d) (n : ℕ) : (R n ∩ h).Nonempty
  /-- The listed sets are not covered by finitely many sets of the system. -/
  avoids {b : X} {h : Set X} (hH : H b h) (hb : b ≤ d) (s : Finset (X × ℕ))
    (hs : ∀ p ∈ s, p.1 < d) : ∃ x ∈ h, x ∉ R 0 ∧ ∀ p ∈ s, x ∉ N p.1 p.2

variable {N : X → ℕ → Set X} {H : X → Set X → Prop} {d : X}

/-- A stage whose row belongs to the system satisfies the conditions of a system. -/
theorem IsStage.isRow (h : IsStage N H d (N d)) : IsRow N d :=
  ⟨h.mem, h.le, h.anti, h.disjoint, h.sdiff⟩

/-- The requirements at `d` concern only the earlier sets of the system. -/
theorem IsStage.congr {N' : X → ℕ → Set X} {R : ℕ → Set X} (h : IsStage N H d R)
    (hN : ∀ a < d, N a = N' a) : IsStage N' H d R := by
  refine ⟨h.mem, h.le, h.anti, fun {b} hb ↦ hN b hb ▸ h.disjoint hb, fun m n ↦ ?_, h.meets,
    fun hH hb s hs ↦ ?_⟩
  · obtain ⟨s, hs, he⟩ := h.sdiff m n
    exact ⟨s, hs, he.trans (Set.iUnion₂_congr fun p hp ↦ by rw [hN _ (hs p hp)])⟩
  · obtain ⟨x, hx, hx0, hxs⟩ := h.avoids hH hb s hs
    exact ⟨x, hx, hx0, fun p hp ↦ hN _ (hs p hp) ▸ hxs p hp⟩

/-- After the stages below `d`, no listed set is covered by finitely many sets of the system. -/
theorem exists_notMem_of_stages (hN : ∀ a < d, IsStage N H a (N a))
    (hH : ∀ b h, H b h → h.Nonempty ∧ ∀ c < b, ∃ x ∈ h, c < x) {b : X} {h : Set X}
    (hb : H b h) (s : Finset (X × ℕ)) (hs : ∀ p ∈ s, p.1 < d) :
    ∃ x ∈ h, ∀ p ∈ s, x ∉ N p.1 p.2 := by
  classical
  rcases s.eq_empty_or_nonempty with rfl | hne
  · obtain ⟨x, hx⟩ := (hH b h hb).1
    exact ⟨x, hx, by simp⟩
  obtain ⟨q, hq, hmax⟩ := s.exists_max_image Prod.fst hne
  rcases le_or_gt b q.1 with hbq | hbq
  · obtain ⟨x, hx, hx0, hxs⟩ := (hN _ (hs q hq)).avoids hb hbq (s.filter (·.1 < q.1))
      fun p hp ↦ (Finset.mem_filter.mp hp).2
    refine ⟨x, hx, fun p hp hxp ↦ ?_⟩
    rcases (hmax p hp).lt_or_eq with hlt | he
    · exact hxs p (Finset.mem_filter.mpr ⟨hp, hlt⟩) hxp
    · exact hx0 ((hN _ (hs q hq)).anti (Nat.zero_le _) (he ▸ hxp))
  · obtain ⟨x, hx, hlt⟩ := (hH b h hb).2 _ hbq
    exact ⟨x, hx, fun p hp hxp ↦
      (((hN _ (hs p hp)).le hxp).trans (hmax p hp)).not_gt hlt⟩

/-- The members of a sequence of sets of the system, made disjoint. -/
@[expose] def piece (N : X → ℕ → Set X) (c : ℕ → X × ℕ) (j : ℕ) : Set X :=
  {x | x ∈ N (c j).1 (c j).2 ∧ ∀ i < j, x ∉ N (c i).1 (c i).2}

/-- The row given by a set of natural numbers. -/
@[expose] def splitRow (N : X → ℕ → Set X) (c : ℕ → X × ℕ) (a : Set ℕ) (d : X) (n : ℕ) : Set X :=
  {x | x = d ∨ ∃ j ∈ a, n ≤ j ∧ x ∈ piece N c j}

variable {c : ℕ → X × ℕ}

omit [LinearOrder X] in
/-- The pieces are disjoint. -/
theorem piece_unique {i j : ℕ} {x : X} (hi : x ∈ piece N c i) (hj : x ∈ piece N c j) : i = j := by
  rcases lt_trichotomy i j with h | h | h
  · exact (hj.2 i h hi.1).elim
  · exact h
  · exact (hi.2 j h hj.1).elim

/-- Each point below `d` is in a piece. -/
theorem exists_mem_piece (hc : ∀ x < d, ∃ i, x ∈ N (c i).1 (c i).2) {x : X}
    (hx : x < d) : ∃ j, x ∈ piece N c j := by
  classical
  have h : ∃ j, x ∈ N (c j).1 (c j).2 := hc x hx
  exact ⟨Nat.find h, Nat.find_spec h, fun i hi ↦ Nat.find_min h hi⟩

/-- A listed set meets infinitely many pieces. -/
theorem exists_piece_inter (hc : ∀ x < d, ∃ i, x ∈ N (c i).1 (c i).2)
    (hcd : ∀ i, (c i).1 < d) (hS : ∀ a < d, IsStage N H a (N a))
    (hH : ∀ b h, H b h → h.Nonempty ∧ ∀ c < b, ∃ x ∈ h, c < x) {b : X} {h : Set X}
    (hb : H b h) (hh : ∀ x ∈ h, x < d) (m : ℕ) : ∃ j, m ≤ j ∧ (piece N c j ∩ h).Nonempty := by
  classical
  obtain ⟨x, hx, hxs⟩ := exists_notMem_of_stages hS hH hb ((Finset.range m).image c) (by
    simp only [Finset.mem_image, Finset.mem_range]
    rintro p ⟨i, -, rfl⟩
    exact hcd i)
  obtain ⟨j, hj⟩ := exists_mem_piece hc (hh x hx)
  refine ⟨j, le_of_not_gt fun hlt ↦ ?_, x, hj, hx⟩
  exact hxs _ (Finset.mem_image_of_mem c (Finset.mem_range.mpr hlt)) hj.1

/-- The pieces are compact and open. -/
theorem isCompact_piece [WellFoundedLT X] (hN : IsSystem N) (j : ℕ) :
    @IsCompact X (topology N hN) (piece N c j) ∧ IsOpen[topology N hN] (piece N c j) := by
  let _ := topology N hN
  have := hN.t2Space
  have he : piece N c j =
      N (c j).1 (c j).2 \ ⋃ i ∈ Finset.range j, N (c i).1 (c i).2 := by
    ext x
    simp [piece]
  have hK : IsCompact (⋃ i ∈ Finset.range j, N (c i).1 (c i).2) :=
    (Finset.range j).isCompact_biUnion fun i _ ↦ hN.isCompact _ _
  rw [he]
  exact ⟨(hN.isCompact _ _).diff (isOpen_biUnion fun i _ ↦ hN.isOpen _ _),
    (hN.isOpen _ _).sdiff hK.isClosed⟩

/-- Finitely many of the enumerated sets cover each earlier set of the system. -/
theorem exists_cover [WellFoundedLT X] (hN : IsSystem N)
    (hc : ∀ x < d, ∃ i, x ∈ N (c i).1 (c i).2) {b : X} (hb : b < d) (n : ℕ) :
    ∃ k, ∀ x ∈ N b n, ∃ i < k, x ∈ N (c i).1 (c i).2 := by
  let _ := topology N hN
  obtain ⟨t, ht⟩ := (hN.isCompact b n).elim_finite_subcover (fun i ↦ N (c i).1 (c i).2)
    (fun i ↦ hN.isOpen _ _) fun x hx ↦ mem_iUnion.mpr (hc x (((hN b).le hx).trans_lt hb))
  refine ⟨t.sup id + 1, fun x hx ↦ ?_⟩
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (ht hx)
  exact ⟨i, Nat.lt_succ_of_le (Finset.le_sup (f := id) hi), hxi⟩

/-- The row given by a set which splits the listed sets satisfies the requirements. -/
theorem isStage_splitRow [WellFoundedLT X] (hN : IsSystem N)
    (hc : ∀ x < d, ∃ i, x ∈ N (c i).1 (c i).2) (hcd : ∀ i, (c i).1 < d) {a : Set ℕ}
    (ha : ∀ b h, H b h → b ≤ d → ∀ m, (∃ j ∈ a, m ≤ j ∧ (piece N c j ∩ h).Nonempty) ∧
      ∃ j ∉ a, m ≤ j ∧ (piece N c j ∩ h).Nonempty) :
    IsStage N H d (splitRow N c a d) := by
  classical
  have hlt {j : ℕ} {x : X} (hx : x ∈ piece N c j) : x < d := ((hN _).le hx.1).trans_lt (hcd j)
  refine ⟨fun n ↦ Or.inl rfl, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rintro n b (rfl | ⟨j, -, -, hj⟩)
    · exact le_rfl
    · exact (hlt hj).le
  · rintro m n hmn x (rfl | ⟨j, hja, hnj, hj⟩)
    · exact Or.inl rfl
    · exact Or.inr ⟨j, hja, hmn.trans hnj, hj⟩
  · intro b hb
    obtain ⟨k, hk⟩ := exists_cover hN hc hb 0
    refine ⟨k, disjoint_left.mpr ?_⟩
    rintro x (rfl | ⟨j, -, hij, hj⟩) hxb
    · exact ((hN b).le hxb).not_gt hb
    · obtain ⟨i, hi, hxi⟩ := hk _ ((hN b).anti (Nat.zero_le _) hxb)
      exact hj.2 i (hi.trans_le hij) hxi
  · intro m n
    let _ := topology N hN
    have hpiece (j : ℕ) := isCompact_piece (c := c) hN j
    let t := (Finset.range n).filter fun j ↦ m ≤ j ∧ j ∈ a
    have he : splitRow N c a d m \ splitRow N c a d n = ⋃ j ∈ t, piece N c j := by
      ext x
      simp only [splitRow, mem_sdiff, mem_ofPred_eq, not_or, not_exists, not_and, mem_iUnion, t,
        Finset.mem_filter, Finset.mem_range, exists_prop]
      constructor
      · rintro ⟨rfl | ⟨j, hja, hmj, hj⟩, hxd, hx⟩
        · exact (hxd rfl).elim
        · exact ⟨j, ⟨not_le.mp fun h ↦ hx j hja h hj, hmj, hja⟩, hj⟩
      · rintro ⟨j, ⟨hjn, hmj, hja⟩, hj⟩
        exact ⟨Or.inr ⟨j, hja, hmj, hj⟩, (hlt hj).ne,
          fun i _ hni hi ↦ (piece_unique hi hj ▸ hni).not_gt hjn⟩
    rw [he]
    obtain ⟨s, hs, hse⟩ := hN.exists_finset_of_isCompact
      (t.isCompact_biUnion fun j _ ↦ (hpiece j).1) (isOpen_biUnion fun j _ ↦ (hpiece j).2)
    refine ⟨s, fun p hp ↦ ?_, hse⟩
    obtain ⟨j, -, hj⟩ := mem_iUnion₂.mp (hs p hp)
    exact hlt hj
  · intro b h hH hb n
    obtain ⟨j, hja, hnj, x, hx, hxh⟩ := (ha b h hH hb n).1
    exact ⟨x, Or.inr ⟨j, hja, hnj, hx⟩, hxh⟩
  · intro b h hH hb s hs
    choose! i hi using fun (p : X × ℕ) (hp : p.1 < d) ↦ exists_cover hN hc hp p.2
    obtain ⟨j, hja, hmj, x, hx, hxh⟩ := (ha b h hH hb (s.sup i)).2
    refine ⟨x, hxh, ?_, fun p hp hxp ↦ ?_⟩
    · rintro (rfl | ⟨k, hka, -, hk⟩)
      · exact (hlt hx).ne rfl
      · exact hja (piece_unique hk hx ▸ hka)
    · obtain ⟨k, hk, hxk⟩ := hi p (hs p hp) x hxp
      exact hx.2 k ((hk.trans_le (Finset.le_sup hp)).trans_le hmj) hxk

end TopologyByExample.NeighbourhoodSystem

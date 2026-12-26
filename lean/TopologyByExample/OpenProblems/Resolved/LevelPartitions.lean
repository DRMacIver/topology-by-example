/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LevelTopology

/-!
# Partitions coherent with countably many earlier partitions

Suppose that suitable data are given below `α < ω₁`. We construct a partition of the countable set
of points of level less than `α` into compact open sets such that, for `β < α`, all but finitely
many members of the partition at `β` lie inside members of the new partition, and then disjoint sets
of natural numbers which meet countably many given infinite sets in infinite sets.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set Filter Topology Order

namespace TopologyByExample.OpenProblems.Resolved.LevelTopology

open RankedSpaces

/-- The set of countable ordinals. -/
local notation "Ω₁" => OrdinalCombinatorics.OmegaOne

/-- Compact open sets of points of level less than `α`. -/
private structure CO (f : Ω₁ → Datum) (α : Ω₁) (P : Set (Ω₁ × ℕ)) : Prop where
  isCompact : IsCompact (X := Sp f) P
  isOpen : IsOpen (X := Sp f) P
  lt : ∀ x ∈ P, x.1 < α

/-- The set `L` splits no member of the partition at `β`. -/
private def NoSplit (f : Ω₁ → Datum) (β : Ω₁) (L : Set (Ω₁ × ℕ)) (n : ℕ) : Prop :=
  part (f β) β n ⊆ L ∨ Disjoint (part (f β) β n) L

private theorem CO.union {f : Ω₁ → Datum} {α : Ω₁} {P Q : Set (Ω₁ × ℕ)} (hP : CO f α P)
    (hQ : CO f α Q) : CO f α (P ∪ Q) where
  isCompact := IsCompact.union (X := Sp f) hP.isCompact hQ.isCompact
  isOpen := IsOpen.union (X := Sp f) hP.isOpen hQ.isOpen
  lt x hx := hx.elim (hP.lt x) (hQ.lt x)

private theorem CO.biUnion {f : Ω₁ → Datum} {α : Ω₁} {ι : Type} {s : Set ι} (hs : s.Finite)
    {P : ι → Set (Ω₁ × ℕ)} (hP : ∀ i ∈ s, CO f α (P i)) : CO f α (⋃ i ∈ s, P i) where
  isCompact := hs.isCompact_biUnion (X := Sp f) fun i hi ↦ (hP i hi).isCompact
  isOpen := isOpen_biUnion (X := Sp f) fun i hi ↦ (hP i hi).isOpen
  lt x hx := by
    obtain ⟨i, hi, hx⟩ := mem_iUnion₂.1 hx
    exact (hP i hi).lt x hx

variable {S : Ω₁ → Set (Ω₁ × ℕ)} {f : Ω₁ → Datum} {α : Ω₁}

private theorem part_unique {d : Datum} {β : Ω₁} {n n' : ℕ} {y : Ω₁ × ℕ} (h : y ∈ part d β n)
    (h' : y ∈ part d β n') : n = n' := h.2.symm.trans h'.2

private theorem Sys.co_part (H : Sys S f (Iio α)) {β : Ω₁} (hβ : β < α) (n : ℕ) :
    CO f α (part (f β) β n) :=
  ⟨(H.good β hβ).isCompact n, (H.good β hβ).isOpen n, fun _ hx ↦ hx.1.trans hβ⟩

private theorem Sys.finite_split_nb (H : Sys S f (Iio α)) {β : Ω₁} (hβ : β < α) {x : Sp f}
    (hx : (x : Ω₁ × ℕ).1 < α) (m : ℕ) : {n | ¬ NoSplit f β (nb f x m) n}.Finite := by
  rcases lt_or_ge (x : Ω₁ × ℕ).1 β with hxβ | hxβ
  · obtain ⟨t, ht⟩ := (H.isCompact_nb x m).elim_finite_subcover (part (f β) β)
      (H.good β hβ).isOpen fun y hy ↦ mem_iUnion.2 ⟨(f β).1 y, by
        rcases eq_or_ne y x with rfl | hne
        · exact hxβ
        · exact (fst_lt_of_mem_nb hy hne).trans hxβ, rfl⟩
    refine t.finite_toSet.subset fun n hn ↦ ?_
    by_contra hnt
    refine hn (Or.inr (disjoint_left.2 fun y hy hy' ↦ ?_))
    obtain ⟨n', hn', hyn'⟩ := mem_iUnion₂.1 (ht hy')
    exact hnt (part_unique hy hyn' ▸ hn')
  · have hfin : {n | ¬ ∃ m, part (f β) β n ⊆ part (f (x : Ω₁ × ℕ).1) (x : Ω₁ × ℕ).1 m}.Finite := by
      rcases hxβ.eq_or_lt with heq | hlt
      · refine finite_empty.subset fun n hn ↦ hn ⟨n, ?_⟩
        rw [← heq]
      · exact (H.good _ hx).coherent β hlt
    refine hfin.subset fun n hn hm ↦ hn ?_
    obtain ⟨m', hm'⟩ := hm
    by_cases hB : m' ∈ (f (x : Ω₁ × ℕ).1).2 (x : Ω₁ × ℕ).2 ∧ m ≤ m'
    · exact Or.inl fun y hy ↦ mem_nb.2 (Or.inr ⟨m', hB.1, hB.2, hm' hy⟩)
    · refine Or.inr (disjoint_left.2 fun y hy hy' ↦ ?_)
      obtain rfl | ⟨n', h1, h2, h3⟩ := mem_nb.1 hy'
      · exact (hm' hy).1.false
      · exact hB (part_unique (hm' hy) h3 ▸ ⟨h1, h2⟩)

private theorem Sys.finite_split (H : Sys S f (Iio α)) {β : Ω₁} (hβ : β < α) {L : Set (Ω₁ × ℕ)}
    (hL : CO f α L) : {n | ¬ NoSplit f β L n}.Finite := by
  choose! m hm using isOpen_iff.1 hL.isOpen
  obtain ⟨t, htL, ht⟩ := hL.isCompact.elim_nhds_subcover (X := Sp f) (fun x ↦ nb f x (m x))
    fun x _ ↦ H.mem_nhds_iff.2 ⟨m x, Subset.rfl⟩
  refine (t.finite_toSet.biUnion fun x hx ↦
    H.finite_split_nb hβ (hL.lt x (htL x hx)) (m x)).subset fun n hn ↦ ?_
  obtain ⟨y, hy, hyL⟩ := not_disjoint_iff.1 fun h ↦ hn (Or.inr h)
  obtain ⟨x, hx, hyx⟩ := mem_iUnion₂.1 (ht hyL)
  refine mem_iUnion₂.2 ⟨x, hx, fun h ↦ ?_⟩
  rcases h with h | h
  · exact hn (Or.inl (h.trans (hm x (htL x hx))))
  · exact disjoint_left.1 h hy hyx

private theorem Sys.exists_noSplit (H : Sys S f (Iio α)) {C : Set (Ω₁ × ℕ)} (hC : CO f α C)
    (E : Finset Ω₁) (hE : ∀ β ∈ E, β < α) :
    ∃ L, CO f α L ∧ C ⊆ L ∧ ∀ β ∈ E, ∀ n, NoSplit f β L n := by
  rcases E.eq_empty_or_nonempty with rfl | hne
  · exact ⟨C, hC, Subset.rfl, by simp⟩
  obtain ⟨μ, hμE, hμ⟩ := E.exists_max_image id hne
  have hμα := hE μ hμE
  let Z (β : Ω₁) : Set ℕ := {n | ¬ ∃ m, part (f β) β n ⊆ part (f μ) μ m}
  have hZ (β) (hβ : β ∈ E) : (Z β).Finite := by
    rcases (hμ β hβ).eq_or_lt with heq | hlt
    · refine finite_empty.subset fun n hn ↦ hn ⟨n, ?_⟩
      rw [show β = μ from heq]
    · exact (H.good μ hμα).coherent β hlt
  let C' := C ∪ ⋃ β ∈ (E : Set Ω₁), ⋃ n ∈ Z β, part (f β) β n
  have hC' : CO f α C' := hC.union (CO.biUnion E.finite_toSet fun β hβ ↦
    CO.biUnion (hZ β hβ) fun n _ ↦ H.co_part (hE β hβ) n)
  have hfin := H.finite_split hμα hC'
  let L := C' ∪ ⋃ n ∈ {n | ¬ NoSplit f μ C' n}, part (f μ) μ n
  have hL (m) : NoSplit f μ L m := by
    by_cases hm : NoSplit f μ C' m
    · rcases hm with h | h
      · exact Or.inl (h.trans subset_union_left)
      · by_cases hm' : ¬ NoSplit f μ C' m
        · exact (hm' (Or.inr h)).elim
        refine Or.inr (disjoint_left.2 fun y hy hy' ↦ ?_)
        rcases hy' with hy' | hy'
        · exact disjoint_left.1 h hy hy'
        · obtain ⟨n, hn, hyn⟩ := mem_iUnion₂.1 hy'
          exact hm' (part_unique hy hyn ▸ hn)
    · exact Or.inl fun y hy ↦ Or.inr (mem_iUnion₂.2 ⟨m, hm, hy⟩)
  refine ⟨L, hC'.union (CO.biUnion hfin fun n _ ↦ H.co_part hμα n),
    subset_union_left.trans subset_union_left, fun β hβ n ↦ ?_⟩
  by_cases hn : n ∈ Z β
  · exact Or.inl fun y hy ↦ Or.inl (Or.inr (mem_iUnion₂.2 ⟨β, hβ, mem_iUnion₂.2 ⟨n, hn, hy⟩⟩))
  · obtain ⟨m, hm⟩ := not_not.1 hn
    exact (hL m).imp hm.trans fun h ↦ h.mono_left hm

private theorem infinite_level (δ : Ω₁) : {x : Ω₁ × ℕ | x.1 = δ}.Infinite :=
  infinite_of_injective_forall_mem (f := fun k : ℕ ↦ (δ, k))
    (fun _ _ h ↦ congrArg Prod.snd h) fun _ ↦ rfl

/-- One step of the construction of the partition. -/
private theorem Sys.exists_next (H : Sys S f (Iio α)) (x : Ω₁ × ℕ) (E : Finset Ω₁)
    {L : Set (Ω₁ × ℕ)} (hL : CO f α L) : ∃ L', CO f α L' ∧ L ⊆ L' ∧ (x.1 < α → x ∈ L') ∧
      (∀ δ < α, (∀ β < α, β ≤ δ) → ∃ y ∈ L', y ∉ L ∧ y.1 = δ) ∧
      ∀ β ∈ E, β < α → ∀ n, NoSplit f β L' n := by
  classical
  have h1 : ∃ C, CO f α C ∧ L ⊆ C ∧ (x.1 < α → x ∈ C) := by
    by_cases hx : x.1 < α
    · refine ⟨L ∪ nb f x 0, hL.union ⟨H.isCompact_nb x 0, H.isOpen_nb x 0, fun y hy ↦ ?_⟩,
        subset_union_left, fun _ ↦ Or.inr (self_mem_nb f x 0)⟩
      rcases eq_or_ne y x with rfl | hne
      · exact hx
      · exact (fst_lt_of_mem_nb hy hne).trans hx
    · exact ⟨L, hL, Subset.rfl, fun h ↦ (hx h).elim⟩
  obtain ⟨C, hC, hLC, hxC⟩ := h1
  have h2 : ∃ C', CO f α C' ∧ C ⊆ C' ∧
      ∀ δ < α, (∀ β < α, β ≤ δ) → ∃ y ∈ C', y ∉ L ∧ y.1 = δ := by
    by_cases hδ : ∃ δ < α, ∀ β < α, β ≤ δ
    swap
    · exact ⟨C, hC, Subset.rfl, fun δ h h' ↦ (hδ ⟨δ, h, h'⟩).elim⟩
    obtain ⟨δ, hδα, hδ⟩ := hδ
    have hfin : {y ∈ L | y.1 = δ}.Finite := by
      rcases {y ∈ L | y.1 = δ}.eq_empty_or_nonempty with h | ⟨y, hyL, hy⟩
      · exact h ▸ finite_empty
      obtain ⟨z, hzL, hz, hzf⟩ := CoherentLevels.exists_top (S := Sp f)
        (r := fun y ↦ (y : Ω₁ × ℕ).1) H.exists_nhds hL.isCompact ⟨y, hyL⟩
      have hzδ : (z : Ω₁ × ℕ).1 = δ := (hδ _ (hL.lt z hzL)).antisymm (hy ▸ hz y hyL)
      exact hzδ ▸ hzf
    obtain ⟨y, hy, hyL⟩ := (infinite_level δ).exists_notMem_finite hfin
    have hyδ : y.1 = δ := hy
    refine ⟨C ∪ nb f y 0, hC.union ⟨H.isCompact_nb y 0, H.isOpen_nb y 0, fun z hz ↦ ?_⟩,
      subset_union_left, fun δ' h h' ↦ ⟨y, Or.inr (self_mem_nb f y 0), fun h ↦ hyL ⟨h, hy⟩, ?_⟩⟩
    · rcases eq_or_ne z y with rfl | hne
      · exact hyδ ▸ hδα
      · exact (fst_lt_of_mem_nb hz hne).trans (hyδ ▸ hδα)
    · exact hyδ.trans ((h' δ hδα).antisymm (hδ δ' h))
  obtain ⟨C', hC', hCC', hnew⟩ := h2
  obtain ⟨L', hL', hCL', hs⟩ := H.exists_noSplit hC' (E.filter (· < α))
    fun β hβ ↦ (Finset.mem_filter.1 hβ).2
  refine ⟨L', hL', (hLC.trans hCC').trans hCL', fun hx ↦ hCL' (hCC' (hxC hx)), fun δ h h' ↦ ?_,
    fun β hβ hβα ↦ hs β (Finset.mem_filter.2 ⟨hβ, hβα⟩)⟩
  obtain ⟨y, hy, hyL, hyδ⟩ := hnew δ h h'
  exact ⟨y, hCL' hy, hyL, hyδ⟩

/-- An increasing exhaustion. -/
private theorem Sys.exists_exhaustion (H : Sys S f (Iio α)) :
    ∃ L : ℕ → Set (Ω₁ × ℕ), L 0 = ∅ ∧ (∀ n, CO f α (L n)) ∧ Monotone L ∧
      (∀ x : Ω₁ × ℕ, x.1 < α → ∃ n, x ∈ L n) ∧
      (∀ δ < α, (∀ β < α, β ≤ δ) → ∀ n, ∃ y ∈ L (n + 1), y ∉ L n ∧ y.1 = δ) ∧
      ∀ β < α, ∃ m, ∀ n ≥ m, ∀ k, NoSplit f β (L n) k := by
  classical
  have hα : (Iio α).Countable := to_countable _
  have : Nonempty Ω₁ := ⟨α⟩
  obtain ⟨b, hb⟩ := countable_iff_exists_subset_range.1 hα
  obtain ⟨x, hx⟩ : ∃ x : ℕ → Ω₁ × ℕ, {y : Ω₁ × ℕ | y.1 < α} ⊆ range x := by
    refine countable_iff_exists_subset_range.1 ((hα.prod (countable_univ (α := ℕ))).mono ?_)
    exact fun y hy ↦ ⟨hy, mem_univ _⟩
  have h0 : CO f α ∅ := ⟨isCompact_empty (X := Sp f), isOpen_empty (X := Sp f),
    fun _ h ↦ h.elim⟩
  choose g hg hLg hxg htop hs using fun (n : ℕ) (L : {L // CO f α L}) ↦
    H.exists_next (x n) ((Finset.range (n + 1)).image b) L.property
  let L (n : ℕ) : {L // CO f α L} := Nat.rec ⟨∅, h0⟩ (fun n L ↦ ⟨g n L, hg n L⟩) n
  let M (n : ℕ) : Set (Ω₁ × ℕ) := (L n).val
  refine ⟨M, rfl, fun n ↦ (L n).property, monotone_nat_of_le_succ fun n ↦ ?_,
    fun y hy ↦ ?_, fun δ h h' n ↦ ?_, fun β hβ ↦ ?_⟩
  · exact hLg n (L n)
  · obtain ⟨n, rfl⟩ := hx hy
    exact ⟨n + 1, hxg n (L n) hy⟩
  · exact htop n (L n) δ h h'
  · obtain ⟨i, rfl⟩ := hb hβ
    refine ⟨i + 1, fun n hn k ↦ ?_⟩
    obtain ⟨n, rfl⟩ : ∃ n', n = n' + 1 := ⟨n - 1, by omega⟩
    exact hs n (L n) (b i) (Finset.mem_image_of_mem _ (Finset.mem_range.2 (by omega))) hβ k

/-- Disjoint sets which meet infinite sets in infinite sets. -/
private theorem exists_disjoint (A : ℕ → Set ℕ) : ∃ B : ℕ → Set ℕ,
    (∀ k k' n, n ∈ B k → n ∈ B k' → k = k') ∧
      ∀ j, (A j).Infinite → ∀ k, {n ∈ B k | n ∈ A j}.Infinite := by
  have h (t N : ℕ) : ∃ n > N, (A t.unpair.2.unpair.2).Infinite → n ∈ A t.unpair.2.unpair.2 := by
    by_cases ht : (A t.unpair.2.unpair.2).Infinite
    · obtain ⟨n, hn, hN⟩ := ht.exists_gt N
      exact ⟨n, hN, fun _ ↦ hn⟩
    · exact ⟨N + 1, N.lt_succ_self, fun h ↦ (ht h).elim⟩
  choose c hc hcA using h
  let e (t : ℕ) : ℕ := Nat.rec (c 0 0) (fun t n ↦ c (t + 1) n) t
  have he : StrictMono e := strictMono_nat_of_lt_succ fun t ↦ hc (t + 1) (e t)
  have heA (t) (ht : (A t.unpair.2.unpair.2).Infinite) : e t ∈ A t.unpair.2.unpair.2 := by
    cases t with
    | zero => exact hcA 0 0 ht
    | succ t => exact hcA (t + 1) (e t) ht
  refine ⟨fun k ↦ {n | ∃ t, t.unpair.1 = k ∧ e t = n}, ?_, fun j hj k ↦ ?_⟩
  · rintro k k' n ⟨t, rfl, rfl⟩ ⟨t', rfl, ht'⟩
    rw [he.injective ht']
  · refine infinite_of_injective_forall_mem (f := fun i ↦ e (Nat.pair k (Nat.pair i j)))
      (fun i i' h ↦ ?_) fun i ↦ ⟨⟨_, by simp, rfl⟩, ?_⟩
    · have h1 := (Nat.pair_eq_pair.1 (he.injective h)).2
      exact (Nat.pair_eq_pair.1 h1).1
    · have := heA (Nat.pair k (Nat.pair i j))
      simp only [Nat.unpair_pair] at this
      exact this hj

/-- One stage of the recursion. -/
theorem Sys.exists_gd (H : Sys S f (Iio α)) : ∃ d, Gd S f α d := by
  classical
  have := H.t2Space
  obtain ⟨L, hL0, hL, hmono, hcov, htop, hs⟩ := H.exists_exhaustion
  let c (y : Ω₁ × ℕ) : ℕ := if h : ∃ n, y ∈ L (n + 1) then Nat.find h else 0
  have hc (B : ℕ → Set ℕ) (n : ℕ) : part (c, B) α n = L (n + 1) \ L n := by
    ext y
    constructor
    · rintro ⟨hy, hyn⟩
      have h : ∃ n, y ∈ L (n + 1) := by
        obtain ⟨m, hm⟩ := hcov y hy
        exact ⟨m, hmono m.le_succ hm⟩
      replace hyn : Nat.find h = n := (dite_eq_left h).symm.trans hyn
      obtain ⟨h1, h2⟩ := (Nat.find_eq_iff h).1 hyn
      refine ⟨h1, fun h3 ↦ ?_⟩
      cases n with
      | zero => exact (hL0 ▸ h3 : y ∈ (∅ : Set (Ω₁ × ℕ)))
      | succ n => exact h2 n n.lt_succ_self h3
    · rintro ⟨hy, hyn⟩
      have h : ∃ n, y ∈ L (n + 1) := ⟨n, hy⟩
      refine ⟨(hL _).lt y hy, (dite_eq_left h).trans ((Nat.find_eq_iff h).2 ⟨hy, fun m hm h' ↦ ?_⟩)⟩
      exact hyn (hmono hm h')
  have hα : (Iio α).Countable := to_countable _
  have : Nonempty Ω₁ := ⟨α⟩
  obtain ⟨b, hb⟩ := countable_iff_exists_subset_range.1 hα
  have hK (n) : CO f α (L (n + 1) \ L n) :=
    ⟨IsCompact.diff (X := Sp f) (hL (n + 1)).isCompact (hL n).isOpen,
      IsOpen.sdiff (X := Sp f) (hL (n + 1)).isOpen (hL n).isCompact.isClosed,
      fun y hy ↦ (hL _).lt y hy.1⟩
  -- each level is met by infinitely many sets
  have hinf (σ) (hσ : σ < α) : {n | ∃ x ∈ L (n + 1) \ L n, x.1 = σ}.Infinite := by
    intro hfin
    have hP := CO.biUnion hfin fun n _ ↦ hK n
    have hσP : {x : Ω₁ × ℕ | x.1 = σ} ⊆
        ⋃ n ∈ {n | ∃ x ∈ L (n + 1) \ L n, x.1 = σ}, L (n + 1) \ L n := by
      intro y hy
      have hyα : y.1 < α := lt_of_eq_of_lt hy hσ
      have h1 : y ∈ part (c, fun _ ↦ ∅) α (c y) := ⟨hyα, rfl⟩
      rw [hc] at h1
      exact mem_iUnion₂.2 ⟨c y, ⟨y, h1, hy⟩, h1⟩
    obtain ⟨z, hzP, hz, hzf⟩ := CoherentLevels.exists_top (S := Sp f)
      (r := fun y ↦ (y : Ω₁ × ℕ).1) H.exists_nhds hP.isCompact ⟨(σ, 0), hσP rfl⟩
    refine (infinite_level (z : Ω₁ × ℕ).1) (hzf.subset fun y hy ↦ ⟨?_, hy⟩)
    have hyz : y.1 = (z : Ω₁ × ℕ).1 := hy
    have hσz : σ ≤ (z : Ω₁ × ℕ).1 := hz (σ, 0) (hσP rfl)
    rcases hσz.eq_or_lt with heq | hlt
    · exact hσP (hyz.trans heq.symm)
    by_contra hyP
    obtain ⟨w, hw, hwσ⟩ := H.exists_mem (x := y) (hyz ▸ hP.lt z hzP)
      (hP.isCompact.isClosed.isOpen_compl.mem_nhds hyP) (hyz ▸ hlt)
    exact hw (hσP hwσ)
  obtain ⟨B, hB, hBA⟩ := exists_disjoint fun j ↦ Nat.casesOn j
    {n | ((L (n + 1) \ L n) ∩ S α).Nonempty} fun j ↦ {n | ∃ x ∈ L (n + 1) \ L n, x.1 = b j}
  refine ⟨(c, B), fun n ↦ ?_, fun n ↦ ?_, fun β hβ ↦ ?_, fun δ h h' n ↦ ?_, hB, fun k σ hσ ↦ ?_, ?_⟩
  · exact hc B n ▸ (hK n).isCompact
  · exact hc B n ▸ (hK n).isOpen
  · simp only [hc]
    obtain ⟨m, hm⟩ := hs β hβ
    have hfin : (⋃ i ∈ (Finset.range m : Set ℕ), {n | ¬ NoSplit f β (L i) n}).Finite :=
      (Finset.finite_toSet _).biUnion fun i _ ↦ H.finite_split hβ (hL i)
    refine hfin.subset fun n hn ↦ ?_
    by_contra hn'
    have hns (i) : NoSplit f β (L i) n := by
      rcases lt_or_ge i m with h | h
      · by_contra hsp
        exact hn' (mem_iUnion₂.2 ⟨i, Finset.mem_coe.2 (Finset.mem_range.2 h), hsp⟩)
      · exact hm i h n
    refine hn ?_
    rcases (part (f β) β n).eq_empty_or_nonempty with h | ⟨y, hy⟩
    · exact ⟨0, h ▸ empty_subset _⟩
    have h1 : y ∈ part (c, fun _ ↦ ∅) α (c y) := ⟨hy.1.trans hβ, rfl⟩
    rw [hc] at h1
    refine ⟨c y, fun z hz ↦ ⟨?_, fun hz' ↦ ?_⟩⟩
    · exact (hns _).elim (fun h ↦ h hz) fun h ↦ (disjoint_left.1 h hy h1.1).elim
    · exact (hns _).elim (fun h ↦ h1.2 (h hy)) fun h ↦ disjoint_left.1 h hz hz'
  · rw [hc]
    obtain ⟨y, hy, hyL, hyδ⟩ := htop δ h h' n
    exact ⟨y, ⟨hy, hyL⟩, hyδ⟩
  · obtain ⟨j, rfl⟩ := hb hσ
    simp only [hc]
    exact hBA (j + 1) (hinf _ hσ) k
  · simp only [hc]
    exact fun k h ↦ hBA 0 h k

end TopologyByExample.OpenProblems.Resolved.LevelTopology

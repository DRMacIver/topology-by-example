/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.ProperForcingAxiom

/-!
# Conditions for trees with levels of size at most `ℵ₁`

Let `T` be a tree whose levels are indexed by a linear order `κ` without countable unbounded
subsets and have at most `ℵ₁` nodes. This file defines the countable and the finite parts of the
conditions of a partial order for `T`. The countable part (a *side*) is a countable increasing
sequence of levels together with countably many cofinal branches with disjoint tails; the finite
part colours nodes on the chosen levels, outside the tails, by natural numbers so that comparable
nodes get different colours. Sides are closed under unions of increasing sequences.

The partial order is a one step version of the composition of a countably closed collapse with the
partial order of J. E. Baumgartner, J. Malitz and W. Reinhardt that specialises a tree; see
J. E. Baumgartner, *Applications of the proper forcing axiom*, Handbook of Set-Theoretic
Topology (1984), Section 7.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ThinTrees

/-- Every countable subset has a strict upper bound. -/
def CountablyBounded (X : Type) [LT X] : Prop :=
  ∀ S : Set X, S.Countable → ∃ x, ∀ s ∈ S, s < x

/-- Trees with levels indexed by `κ`, each with at most `ℵ₁` nodes. -/
structure IsThinTree {T κ : Type} [PartialOrder T] [LinearOrder κ] (ht : T → κ) : Prop where
  lt : ∀ {s t : T}, s < t → ht s < ht t
  exists_le : ∀ t : T, ∀ x ≤ ht t, ∃ s ≤ t, ht s = x
  total : ∀ {s s' t : T}, s ≤ t → s' ≤ t → s ≤ s' ∨ s' ≤ s
  bounded : CountablyBounded κ
  card_le : ∀ x, #(ht ⁻¹' {x}) ≤ ℵ₁

variable {I κ T : Type} [LinearOrder I] [LinearOrder κ] [PartialOrder T] {ht : T → κ}

namespace IsThinTree

theorem mono (hT : IsThinTree ht) {s t : T} (h : s ≤ t) : ht s ≤ ht t := by
  rcases h.eq_or_lt with rfl | h
  exacts [le_rfl, (hT.lt h).le]

theorem le_of_ht_le (hT : IsThinTree ht) {s s' t : T} (h : s ≤ t) (h' : s' ≤ t)
    (hs : ht s ≤ ht s') : s ≤ s' := by
  rcases hT.total h h' with h1 | h1
  · exact h1
  · rcases h1.eq_or_lt with rfl | h2
    · exact le_rfl
    · exact absurd (hT.lt h2) hs.not_gt

theorem eq_of_ht_eq (hT : IsThinTree ht) {s s' t : T} (h : s ≤ t) (h' : s' ≤ t)
    (hs : ht s = ht s') : s = s' :=
  (hT.le_of_ht_le h h' hs.le).antisymm (hT.le_of_ht_le h' h hs.ge)

/-- The nodes of a chain on countably many levels form a countable set. -/
theorem countable_chain (hT : IsThinTree ht) {B : Set T} (hB : IsChain (· ≤ ·) B) {Λ : Set κ}
    (hΛ : Λ.Countable) : {t ∈ B | ht t ∈ Λ}.Countable := by
  refine MapsTo.countable_of_injOn (f := ht) (t := Λ) (fun t ht' ↦ ht'.2) ?_ hΛ
  intro s hs t ht' hst
  rcases hB.total hs.1 ht'.1 with h | h
  · exact hT.eq_of_ht_eq h le_rfl hst
  · exact hT.eq_of_ht_eq le_rfl h hst

end IsThinTree

variable (ht) in
/-- A cofinal branch, given by its node on each level. -/
structure IsBranch (β : κ → T) : Prop where
  ht_eq : ∀ x, ht (β x) = x
  mono : Monotone β

/-- The order of the chosen levels together with their indices. -/
def Below (u v : I × κ) : Prop := u.1 < v.1 ∧ u.2 < v.2

theorem Below.trans {u v w : I × κ} (h : Below u v) (h' : Below v w) : Below u w :=
  ⟨h.1.trans h'.1, h.2.trans h'.2⟩

variable (I ht) in
/-- The countable part of a condition. -/
structure Side where
  /-- The chosen levels with their indices. -/
  levels : Set (I × κ)
  /-- The chosen branches, each with the level on which its tail begins. -/
  tails : Set ((κ → T) × κ)
  countable_levels : levels.Countable
  countable_tails : tails.Countable
  chain : ∀ u ∈ levels, ∀ v ∈ levels, u = v ∨ Below u v ∨ Below v u
  branch : ∀ r ∈ tails, IsBranch ht r.1
  mem : ∀ r ∈ tails, ∃ u ∈ levels, u.2 = r.2
  split : ∀ r ∈ tails, ∀ s ∈ tails, r ≠ s → r.1 (max r.2 s.2) ≠ s.1 (max r.2 s.2)

/-- A larger side has new levels only above the old ones, and new tails only beginning above the old
levels. -/
instance instPreorderSide : Preorder (Side I ht) where
  le σ τ := (σ.levels ⊆ τ.levels ∧ ∀ v ∈ τ.levels, v ∉ σ.levels → ∀ u ∈ σ.levels, Below u v) ∧
    σ.tails ⊆ τ.tails ∧ ∀ r ∈ τ.tails, r ∉ σ.tails → ∀ u ∈ σ.levels, u.2 < r.2
  le_refl σ := ⟨⟨subset_rfl, fun _ h h' ↦ (h' h).elim⟩, subset_rfl, fun _ h h' ↦ (h' h).elim⟩
  le_trans σ τ υ h h' := by
    refine ⟨⟨h.1.1.trans h'.1.1, fun v hv hvσ u hu ↦ ?_⟩, h.2.1.trans h'.2.1,
      fun r hr hrσ u hu ↦ ?_⟩
    · by_cases hvτ : v ∈ τ.levels
      · exact h.1.2 v hvτ hvσ u hu
      · exact h'.1.2 v hv hvτ u (h.1.1 hu)
    · by_cases hrτ : r ∈ τ.tails
      · exact h.2.2 r hrτ hrσ u hu
      · exact h'.2.2 r hr hrτ u (h.1.1 hu)

namespace Side

variable {σ τ : Side I ht}

theorem levels_subset (h : σ ≤ τ) : σ.levels ⊆ τ.levels := h.1.1

theorem tails_subset (h : σ ≤ τ) : σ.tails ⊆ τ.tails := h.2.1

theorem below_of_notMem (h : σ ≤ τ) {u v : I × κ} (hv : v ∈ τ.levels) (hv' : v ∉ σ.levels)
    (hu : u ∈ σ.levels) : Below u v := h.1.2 v hv hv' u hu

theorem lt_of_notMem (h : σ ≤ τ) {u : I × κ} {r : (κ → T) × κ} (hr : r ∈ τ.tails)
    (hr' : r ∉ σ.tails) (hu : u ∈ σ.levels) : u.2 < r.2 := h.2.2 r hr hr' u hu

/-- The set of chosen levels. -/
def heights (σ : Side I ht) : Set κ := Prod.snd '' σ.levels

theorem countable_heights (σ : Side I ht) : σ.heights.Countable := σ.countable_levels.image _

theorem heights_subset (h : σ ≤ τ) : σ.heights ⊆ τ.heights := image_mono h.1.1

theorem mem_heights_or (h : σ ≤ τ) {x : κ} (hx : x ∈ τ.heights) :
    x ∈ σ.heights ∨ ∀ y ∈ σ.heights, y < x := by
  obtain ⟨v, hv, rfl⟩ := hx
  by_cases hv' : v ∈ σ.levels
  · exact .inl ⟨v, hv', rfl⟩
  · refine .inr ?_
    rintro _ ⟨u, hu, rfl⟩
    exact (below_of_notMem h hv hv' hu).2

/-- An increasing sequence of sides has a union. -/
theorem exists_iSup (f : ℕ → Side I ht) (hf : Monotone f) :
    ∃ τ : Side I ht, (∀ n, f n ≤ τ) ∧ τ.levels = ⋃ n, (f n).levels := by
  have hl {n m : ℕ} (h : n ≤ m) : (f n).levels ⊆ (f m).levels := levels_subset (hf h)
  have ht' {n m : ℕ} (h : n ≤ m) : (f n).tails ⊆ (f m).tails := tails_subset (hf h)
  refine ⟨⟨⋃ n, (f n).levels, ⋃ n, (f n).tails, countable_iUnion fun n ↦ (f n).countable_levels,
    countable_iUnion fun n ↦ (f n).countable_tails, fun u hu v hv ↦ ?_, fun r hr ↦ ?_,
    fun r hr ↦ ?_, fun r hr s hs hrs ↦ ?_⟩, fun n ↦ ⟨⟨subset_iUnion (fun n ↦ (f n).levels) n,
    fun v hv hv' u hu ↦ ?_⟩, subset_iUnion (fun n ↦ (f n).tails) n, fun r hr hr' u hu ↦ ?_⟩, rfl⟩
  · obtain ⟨n, hn⟩ := mem_iUnion.1 hu
    obtain ⟨m, hm⟩ := mem_iUnion.1 hv
    exact (f (max n m)).chain u (hl (le_max_left _ _) hn) v (hl (le_max_right _ _) hm)
  · obtain ⟨n, hn⟩ := mem_iUnion.1 hr
    exact (f n).branch r hn
  · obtain ⟨n, hn⟩ := mem_iUnion.1 hr
    obtain ⟨u, hu, h⟩ := (f n).mem r hn
    exact ⟨u, mem_iUnion.2 ⟨n, hu⟩, h⟩
  · obtain ⟨n, hn⟩ := mem_iUnion.1 hr
    obtain ⟨m, hm⟩ := mem_iUnion.1 hs
    exact (f (max n m)).split r (ht' (le_max_left _ _) hn) s (ht' (le_max_right _ _) hm) hrs
  · obtain ⟨m, hm⟩ := mem_iUnion.1 hv
    rcases le_total m n with h | h
    · exact (hv' (hl h hm)).elim
    · exact below_of_notMem (hf h) hm hv' hu
  · obtain ⟨m, hm⟩ := mem_iUnion.1 hr
    rcases le_total m n with h | h
    · exact (hr' (ht' h hm)).elim
    · exact lt_of_notMem (hf h) hm hr' hu

/-- A new level can be added above all others. -/
theorem exists_level (hI : CountablyBounded I) (σ : Side I ht) {x : κ}
    (hx : ∀ y ∈ σ.heights, y < x) (i₀ : I) :
    ∃ τ : Side I ht, σ ≤ τ ∧ ∃ i, i₀ < i ∧ τ.levels = insert (i, x) σ.levels := by
  obtain ⟨i, hi⟩ := hI (insert i₀ (Prod.fst '' σ.levels)) ((σ.countable_levels.image _).insert _)
  have hb (u) (hu : u ∈ σ.levels) : Below u (i, x) :=
    ⟨hi _ (mem_insert_of_mem _ (mem_image_of_mem _ hu)), hx _ (mem_image_of_mem _ hu)⟩
  refine ⟨⟨insert (i, x) σ.levels, σ.tails, σ.countable_levels.insert _, σ.countable_tails, ?_,
    σ.branch, fun r hr ↦ ?_, σ.split⟩, ⟨⟨subset_insert _ _, ?_⟩, subset_rfl,
    fun r hr hr' ↦ (hr' hr).elim⟩, i, hi _ (mem_insert _ _), rfl⟩
  · rintro u (rfl | hu) v (rfl | hv)
    exacts [.inl rfl, .inr (.inr (hb v hv)), .inr (.inl (hb u hu)), σ.chain u hu v hv]
  · obtain ⟨u, hu, h⟩ := σ.mem r hr
    exact ⟨u, mem_insert_of_mem _ hu, h⟩
  · rintro v (rfl | hv) hv' u hu
    exacts [hb u hu, (hv' hv).elim]

/-- A side can be extended so that a given cofinal branch gets a tail. -/
theorem exists_tail (hT : IsThinTree ht) (hI : CountablyBounded I) [Nonempty I] (σ : Side I ht)
    {β : κ → T} (hβ : IsBranch ht β) : ∃ τ : Side I ht, σ ≤ τ ∧ ∃ x, (β, x) ∈ τ.tails := by
  classical
  by_cases h : ∃ x, (β, x) ∈ σ.tails
  · exact ⟨σ, le_rfl, h⟩
  push Not at h
  have h1 (r : (κ → T) × κ) : ∃ y, r ∈ σ.tails → β y ≠ r.1 y := by
    by_cases hr : r ∈ σ.tails
    · by_contra hc
      push Not at hc
      refine h r.2 ?_
      rwa [show β = r.1 from funext fun y ↦ (hc y).2]
    · obtain ⟨x, -⟩ := hT.bounded ∅ countable_empty
      exact ⟨x, fun h ↦ (hr h).elim⟩
  choose y hy using h1
  obtain ⟨x, hx⟩ := hT.bounded (σ.heights ∪ y '' σ.tails)
    (σ.countable_heights.union (σ.countable_tails.image _))
  obtain ⟨τ, hτ, i, -, hτl⟩ := exists_level hI σ (fun y hy ↦ hx y (.inl hy))
    (Classical.arbitrary I)
  obtain ⟨ρ, hρl, hρt⟩ : ∃ ρ : Side I ht, ρ.levels = insert (i, x) σ.levels ∧
      ρ.tails = insert (β, x) σ.tails := by
    have hd (r) (hr : r ∈ σ.tails) : r.2 < x := by
      obtain ⟨u, hu, h⟩ := σ.mem r hr
      exact hx _ (.inl ⟨u, hu, h⟩)
    have hs (r) (hr : r ∈ σ.tails) : β x ≠ r.1 x := by
      intro he
      have hyx : y r ≤ x := (hx _ (.inr (mem_image_of_mem _ hr))).le
      refine hy r hr (hT.eq_of_ht_eq (hβ.mono hyx) (he ▸ (σ.branch r hr).mono hyx) ?_)
      rw [hβ.ht_eq, (σ.branch r hr).ht_eq]
    refine ⟨⟨insert (i, x) σ.levels, insert (β, x) σ.tails, σ.countable_levels.insert _,
      σ.countable_tails.insert _, hτl ▸ τ.chain, ?_, ?_, ?_⟩, rfl, rfl⟩
    · rintro r (rfl | hr)
      exacts [hβ, σ.branch r hr]
    · rintro r (rfl | hr)
      · exact ⟨_, mem_insert _ _, rfl⟩
      · obtain ⟨u, hu, h⟩ := σ.mem r hr
        exact ⟨u, mem_insert_of_mem _ hu, h⟩
    · rintro r (rfl | hr) s (rfl | hs') hrs
      · exact (hrs rfl).elim
      · simpa only [max_eq_left (hd s hs').le] using hs s hs'
      · simpa only [max_eq_right (hd r hr).le] using (hs r hr).symm
      · exact σ.split r hr s hs' hrs
  refine ⟨ρ, ⟨⟨hρl ▸ subset_insert _ _, fun v hv hv' u hu ↦ ?_⟩, hρt ▸ subset_insert _ _,
    fun r hr hr' u hu ↦ ?_⟩, x, hρt ▸ mem_insert _ _⟩
  · exact below_of_notMem hτ (hτl ▸ hρl ▸ hv) hv' hu
  · rw [hρt] at hr
    rcases hr with rfl | hr
    exacts [hx _ (.inl (mem_image_of_mem _ hu)), (hr' hr).elim]

/-- A coloured set of nodes that can be the finite part of a condition with the side `σ`. -/
structure Fits (σ : Side I ht) (q : Set (T × ℕ)) : Prop where
  level : ∀ x ∈ q, ht x.1 ∈ σ.heights
  free : ∀ x ∈ q, ∀ r ∈ σ.tails, r.2 < ht x.1 → r.1 (ht x.1) ≠ x.1
  not_lt : ∀ x ∈ q, ∀ y ∈ q, x.2 = y.2 → ¬ x.1 < y.1

theorem Fits.mono {q : Set (T × ℕ)} (h : σ.Fits q) (hst : σ ≤ τ) : τ.Fits q := by
  refine ⟨fun x hx ↦ heights_subset hst (h.level x hx), fun x hx r hr hlt ↦ ?_, h.not_lt⟩
  by_cases hr' : r ∈ σ.tails
  · exact h.free x hx r hr' hlt
  · obtain ⟨u, hu, hux⟩ := h.level x hx
    exact absurd (hux ▸ lt_of_notMem hst hr hr' hu) hlt.not_gt

/-- A side can be extended so that from then on no coloured node on a new level belongs to a given
chain. -/
theorem exists_confine (hT : IsThinTree ht) (hI : CountablyBounded I) [Nonempty I] (σ : Side I ht)
    {B : Set T} (hB : IsChain (· ≤ ·) B) : ∃ τ : Side I ht, σ ≤ τ ∧
      ∀ ρ, τ ≤ ρ → ∀ q, ρ.Fits q → ∀ x ∈ q, x.1 ∈ B → ht x.1 ∈ τ.heights := by
  by_cases hb : ∃ γ, ∀ t ∈ B, ht t < γ
  · obtain ⟨γ, hγ⟩ := hb
    obtain ⟨x, hx⟩ := hT.bounded (insert γ σ.heights) (σ.countable_heights.insert _)
    obtain ⟨τ, hτ, i, -, hτl⟩ := exists_level hI σ (fun y hy ↦ hx y (mem_insert_of_mem _ hy))
      (Classical.arbitrary I)
    refine ⟨τ, hτ, fun ρ hρ q hq t ht' htB ↦ ?_⟩
    refine (mem_heights_or hρ (hq.level t ht')).resolve_right fun h ↦ ?_
    have h1 : x < ht t.1 := h x ⟨(i, x), hτl ▸ mem_insert _ _, rfl⟩
    exact absurd ((hx γ (mem_insert _ _)).trans h1) (hγ _ htB).not_gt
  · push Not at hb
    choose t htB ht' using hb
    have h1 (y : κ) : ∃ s ≤ t y, ht s = y := hT.exists_le _ _ (ht' y)
    choose β hβt hβh using h1
    have hup (y : κ) {s : T} (hs : s ∈ B) : ∃ v, t y ≤ v ∧ s ≤ v := by
      rcases hB.total (htB y) hs with h | h
      exacts [⟨s, h, le_rfl⟩, ⟨t y, le_rfl, h⟩]
    have hβ : IsBranch ht β := by
      refine ⟨hβh, fun y y' hy ↦ ?_⟩
      obtain ⟨v, h1, h2⟩ := hup y (htB y')
      exact hT.le_of_ht_le ((hβt y).trans h1) ((hβt y').trans h2) (by rwa [hβh, hβh])
    obtain ⟨τ, hτ, x, hx⟩ := exists_tail hT hI σ hβ
    refine ⟨τ, hτ, fun ρ hρ q hq s hs hsB ↦ ?_⟩
    refine (mem_heights_or hρ (hq.level s hs)).resolve_right fun h ↦ ?_
    obtain ⟨u, hu, hux⟩ := τ.mem _ hx
    refine hq.free s hs _ (tails_subset hρ hx) (h _ ⟨u, hu, hux⟩) ?_
    obtain ⟨v, h1, h2⟩ := hup (ht s.1) hsB
    exact hT.eq_of_ht_eq ((hβt _).trans h1) h2 (hβh _)

/-- The same for finitely many chains. -/
theorem exists_confine_finite (hT : IsThinTree ht) (hI : CountablyBounded I) [Nonempty I]
    (σ : Side I ht) {ℬ : Set (Set T)} (hf : ℬ.Finite) (hℬ : ∀ B ∈ ℬ, IsChain (· ≤ ·) B) :
    ∃ τ : Side I ht, σ ≤ τ ∧ ∀ B ∈ ℬ, ∀ ρ, τ ≤ ρ → ∀ q, ρ.Fits q → ∀ x ∈ q, x.1 ∈ B →
      ht x.1 ∈ τ.heights := by
  induction ℬ, hf using Set.Finite.induction_on with
  | empty => exact ⟨σ, le_rfl, by simp⟩
  | @insert B ℬ _ _ ih =>
    obtain ⟨τ, hτ, h⟩ := ih fun B hB ↦ hℬ B (mem_insert_of_mem _ hB)
    obtain ⟨υ, hυ, h'⟩ := exists_confine hT hI τ (hℬ B (mem_insert _ _))
    refine ⟨υ, hτ.trans hυ, ?_⟩
    rintro B' (rfl | hB') ρ hρ q hq x hx hxB
    · exact h' ρ hρ q hq x hx hxB
    · exact heights_subset hυ (h B' hB' ρ (hυ.trans hρ) q hq x hx hxB)

end Side

variable (I ht) in
/-- A condition: a side and a finite coloured set of nodes. -/
structure Cond where
  /-- The countable part. -/
  side : Side I ht
  /-- The coloured nodes. -/
  colours : Set (T × ℕ)
  finite : colours.Finite
  fits : side.Fits colours

/-- Both parts of a condition can be extended. -/
instance instPreorderCond : Preorder (Cond I ht) where
  le p q := p.side ≤ q.side ∧ p.colours ⊆ q.colours
  le_refl _ := ⟨le_rfl, subset_rfl⟩
  le_trans _ _ _ h h' := ⟨h.1.trans h'.1, h.2.trans h'.2⟩

end TopologyByExample.OpenProblems.Resolved.ThinTrees

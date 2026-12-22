/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Compactness.Paracompact

/-!
# Locally compact spaces obtained by replacing isolated points by compact spaces

The construction includes both finite trees as in Gruenhage and Koszmider, Fund. Math.
149 (1996), 143–166, Proposition 2, and compacta obtained from a Suslin line.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.GruenhageKoszmider

/-- A compact space with a separating family of clopens including the whole space. -/
structure Layer (B : Type) where
  /-- The points of this level. -/
  Pt : Type
  /-- The topology of the level. -/
  [top : TopologicalSpace Pt]
  /-- Every level is compact. -/
  [compact : CompactSpace Pt]
  /-- Every level is Hausdorff. -/
  [haus : T2Space Pt]
  /-- Complete normality inside the level. -/
  [normal : CompletelyNormalSpace Pt]
  /-- The family of clopens. -/
  cone : B → Set Pt
  /-- All members are clopen. -/
  clopen : ∀ w, IsClopen (cone w)
  /-- One index for the full level. -/
  base : B
  /-- The clopen at this index covers the level. -/
  root : cone base = univ
  /-- The clopens separate points. -/
  separates : ∀ x y, (∀ w, x ∈ cone w ↔ y ∈ cone w) → x = y

attribute [instance] Layer.top Layer.compact Layer.haus Layer.normal

/-- Almost disjoint supports and clopen sets. The last condition uses finite sets of
representatives on each level. -/
structure System (A : Type) where
  /-- The common set of labels of the clopens. -/
  Label : Type
  /-- The compact levels replacing the natural numbers. -/
  L : ℕ → Layer Label
  /-- The levels meeting the neighbourhoods of each tip. -/
  X : A → Set ℕ
  /-- Each support is unbounded. -/
  unbounded : ∀ a k, ∃ n ≥ k, n ∈ X a
  /-- Each partition of tips can be separated by a set of levels modulo finite sets. -/
  split : ∀ S : Set A, ∃ u : Set ℕ, ∀ a, ∃ k, ∀ n ≥ k, n ∈ X a → (n ∈ u ↔ a ∈ S)
  /-- Labels assigned to a tip, used only on its support. -/
  word : A → ℕ → Label
  /-- The labels name nonempty cones. -/
  nonempty : ∀ a n, n ∈ X a → ((L n).cone (word a n)).Nonempty
  /-- At a given level different tips use different words. -/
  inj : ∀ n, InjOn (fun a ↦ word a n) {a | n ∈ X a}
  /-- Any subset of the tips has finitely many representatives per level whose cones
  together cover each tip's cones on all sufficiently late levels. -/
  cover : ∀ S : Set A, ∃ F : ℕ → Set A, (∀ n, (F n).Finite) ∧
    (∀ n, F n ⊆ {b | b ∈ S ∧ n ∈ X b}) ∧
    ∀ a ∈ S, ∃ k, ∀ n ≥ k, n ∈ X a →
      (L n).cone (word a n) ⊆ ⋃ b ∈ F n, (L n).cone (word b n)

variable {A : Type} (G : System A)

/-- The open subspace, with a tip for each index and a tree on each level. -/
inductive Space (G : System A) where
  /-- A member of the closed discrete remainder. -/
  | tip : A → Space G
  /-- A point of the compact space at level `n`. -/
  | node : (n : ℕ) → (G.L n).Pt → Space G

namespace Space

variable {G}

/-- A basic neighbourhood of a tip. -/
def tail (G : System A) (a : A) (k : ℕ) : Set (Space G) :=
  {z | match z with
    | tip b => b = a
    | node n x => k ≤ n ∧ n ∈ G.X a ∧ x ∈ (G.L n).cone (G.word a n)}

@[simp]
theorem tip_mem (a b : A) (k : ℕ) : tip b ∈ tail G a k ↔ b = a := Iff.rfl

theorem node_mem (a : A) (k n : ℕ) (x : (G.L n).Pt) :
    node n x ∈ tail G a k ↔ k ≤ n ∧ n ∈ G.X a ∧ x ∈ (G.L n).cone (G.word a n) :=
  Iff.rfl

theorem tail_anti (a : A) {k l : ℕ} (h : k ≤ l) : tail G a l ⊆ tail G a k := by
  rintro (b | ⟨n, x⟩) hx
  · exact hx
  · exact ⟨h.trans hx.1, hx.2⟩

instance : TopologicalSpace (Space G) where
  IsOpen U := (∀ n, IsOpen (node n ⁻¹' U)) ∧ ∀ a, tip a ∈ U → ∃ k, tail G a k ⊆ U
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ _ ↦ ⟨0, subset_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun n ↦ (hU.1 n).inter (hV.1 n), ?_⟩
    rintro a ⟨ha, ha'⟩
    obtain ⟨k, hk⟩ := hU.2 a ha
    obtain ⟨l, hl⟩ := hV.2 a ha'
    exact ⟨max k l, subset_inter ((tail_anti _ (le_max_left k l)).trans hk)
      ((tail_anti _ (le_max_right k l)).trans hl)⟩
  isOpen_sUnion U hU := by
    refine ⟨fun n ↦ ?_, fun a ha ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun V hV ↦ (hU V hV).1 n
    · obtain ⟨V, hV, haV⟩ := mem_sUnion.1 ha
      obtain ⟨k, hk⟩ := (hU V hV).2 a haV
      exact ⟨k, hk.trans (subset_sUnion_of_mem hV)⟩

theorem isOpen_iff {U : Set (Space G)} : IsOpen U ↔
    (∀ n, IsOpen (node n ⁻¹' U)) ∧ ∀ a, tip a ∈ U → ∃ k, tail G a k ⊆ U :=
  Iff.rfl

theorem node_cont (n : ℕ) : Continuous (node (G := G) n) :=
  continuous_def.2 fun _ h ↦ (isOpen_iff.1 h).1 n

theorem node_inj (n : ℕ) : Function.Injective (node (G := G) n) := by
  intro x y h
  cases h
  rfl

theorem node_open (n : ℕ) : IsOpenMap (node (G := G) n) := by
  intro U hU
  refine isOpen_iff.2 ⟨fun m ↦ ?_, ?_⟩
  · by_cases h : n = m
    · subst m
      rwa [preimage_image_eq _ (node_inj n)]
    · have he : node (G := G) m ⁻¹' (node n '' U) = ∅ := by
        apply eq_empty_of_forall_notMem
        rintro x ⟨y, -, hy⟩
        exact h (node.inj hy).1
      rw [he]
      exact isOpen_empty
  · rintro a ⟨y, -, hy⟩
    cases hy

theorem tail_open (a : A) (k : ℕ) : IsOpen (tail G a k) := by
  refine isOpen_iff.2 ⟨fun n ↦ ?_, fun b hb ↦ ?_⟩
  · by_cases h : k ≤ n ∧ n ∈ G.X a
    · have he : node n ⁻¹' tail G a k = (G.L n).cone (G.word a n) := by
        ext x
        simp [node_mem, h.1, h.2]
      rw [he]
      exact ((G.L n).clopen _).isOpen
    · have he : node n ⁻¹' tail G a k = ∅ :=
        eq_empty_of_forall_notMem fun _ hx ↦ h ⟨hx.1, hx.2.1⟩
      rw [he]
      exact isOpen_empty
  · rw [(tip_mem _ _ _).1 hb]
    exact ⟨k, Subset.rfl⟩

theorem level_open (n : ℕ) : IsOpen (range (node (G := G) n)) :=
  (node_open n).isOpen_range

theorem level_compact (n : ℕ) : IsCompact (range (node (G := G) n)) :=
  isCompact_range (node_cont n)

theorem disjoint_tails {a b : A} (h : a ≠ b) :
    ∃ k, Disjoint (tail G a k) (tail G b k) := by
  obtain ⟨u, hu⟩ := G.split {a}
  obtain ⟨i, hi⟩ := hu a
  obtain ⟨j, hj⟩ := hu b
  refine ⟨max i j, disjoint_left.2 ?_⟩
  rintro (c | ⟨n, x⟩) h₁ h₂
  · exact h (((tip_mem _ _ _).1 h₁).symm.trans ((tip_mem _ _ _).1 h₂))
  · have hn := (hi n ((le_max_left _ _).trans h₁.1) h₁.2.1).2 rfl
    exact h.symm ((hj n ((le_max_right _ _).trans h₂.1) h₂.2.1).1 hn)

theorem sep_tip_node (a : A) (n : ℕ) (x : (G.L n).Pt) :
    SeparatedNhds ({tip a} : Set (Space G)) {node n x} := by
  refine ⟨_, _, tail_open a (n + 1), level_open n, singleton_subset_iff.2 rfl,
    singleton_subset_iff.2 (mem_range_self _), disjoint_left.2 ?_⟩
  rintro _ hy ⟨y, rfl⟩
  exact Nat.not_succ_le_self _ hy.1

instance : T2Space (Space G) := by
  refine (t2Space_iff _).2 ?_
  rintro (a | ⟨n, x⟩) (b | ⟨m, y⟩) h
  · obtain ⟨k, hk⟩ := disjoint_tails (G := G) (a := a) (b := b) (fun e ↦ h (e ▸ rfl))
    exact ⟨_, _, tail_open a k, tail_open b k, rfl, rfl, hk⟩
  · simpa [SeparatedNhds] using sep_tip_node (G := G) a m y
  · simpa [SeparatedNhds] using (sep_tip_node (G := G) b n x).symm
  · by_cases he : n = m
    · subst m
      obtain ⟨U, V, hU, hV, hx, hy, hd⟩ := t2_separation (fun e : x = y ↦ h (e ▸ rfl))
      exact ⟨_, _, node_open n U hU, node_open n V hV, mem_image_of_mem _ hx,
        mem_image_of_mem _ hy, disjoint_image_of_injective (node_inj _) hd⟩
    · refine ⟨_, _, level_open n, level_open m, mem_range_self _, mem_range_self _,
        disjoint_left.2 ?_⟩
      rintro _ ⟨z, rfl⟩ ⟨w, hw⟩
      exact he (node.inj hw.symm).1

/-- Any open set containing the tip covers all but finitely many cones of the tail. -/
theorem tail_compact (a : A) (k : ℕ) : IsCompact (tail G a k) := by
  classical
  refine isCompact_iff_finite_subcover.2 fun U ho hu ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hu (show tip a ∈ tail G a k from rfl))
  obtain ⟨l, hl⟩ := (isOpen_iff.1 (ho i)).2 _ hi
  let S := {n | n < l ∧ k ≤ n ∧ n ∈ G.X a}
  let C := fun n ↦ node (G := G) n '' (G.L n).cone (G.word a n)
  have hf : S.Finite := (finite_lt_nat l).subset fun _ hn ↦ hn.1
  have hC : IsCompact (⋃ n ∈ S, C n) :=
    hf.isCompact_biUnion fun n _ ↦
      ((G.L n).clopen _).isClosed.isCompact.image (node_cont n)
  have hc : (⋃ n ∈ S, C n) ⊆ tail G a k := by
    intro z hz
    obtain ⟨n, hn, x, hx, rfl⟩ := mem_iUnion₂.1 hz
    exact ⟨hn.2.1, hn.2.2, hx⟩
  obtain ⟨t, ht⟩ := hC.elim_finite_subcover U ho (hc.trans hu)
  refine ⟨insert i t, ?_⟩
  rintro (b | ⟨n, x⟩) hx
  · exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_self _ _, hl hx⟩
  · rcases lt_or_ge n l with hn | hn
    · obtain ⟨j, hj, hz⟩ := mem_iUnion₂.1 (ht (mem_iUnion₂.2
        ⟨n, ⟨hn, hx.1, hx.2.1⟩, x, hx.2.2, rfl⟩))
      exact mem_iUnion₂.2 ⟨j, Finset.mem_insert_of_mem hj, hz⟩
    · exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_self _ _, hl ⟨hn, hx.2⟩⟩

instance : WeaklyLocallyCompactSpace (Space G) where
  exists_compact_mem_nhds
    | tip a => ⟨_, tail_compact a 0, (tail_open a 0).mem_nhds rfl⟩
    | node n x => ⟨_, level_compact n, (level_open n).mem_nhds (mem_range_self x)⟩

theorem tips_closed : IsClosed (range (tip (G := G))) := by
  rw [← isOpen_compl_iff]
  refine isOpen_iff.2 ⟨fun n ↦ ?_, fun a ha ↦ (ha (mem_range_self a)).elim⟩
  have he : node n ⁻¹' (range (tip (G := G)))ᶜ = univ := by
    refine eq_univ_iff_forall.2 ?_
    rintro x ⟨a, h⟩
    cases h
  rw [he]
  exact isOpen_univ

/-- Local finiteness forces a family meeting the levels to be countable, so the
uncountably many tips cannot have a locally finite expansion. -/
theorem not_paracompact [Uncountable A] : ¬ ParacompactSpace (Space G) := by
  intro hp
  obtain ⟨V, ho, hc, hf, hs⟩ := precise_refinement_set (tips_closed (G := G))
    (fun a ↦ tail G a 0) (fun a ↦ tail_open _ _) (by
      rintro _ ⟨a, rfl⟩
      exact mem_iUnion.2 ⟨a, rfl⟩)
  have hcnt := countable_iUnion fun n ↦
    (hf.finite_nonempty_inter_compact (level_compact n)).countable
  refine not_countable (α := A) ?_
  refine countable_univ_iff.1 (hcnt.mono ?_)
  intro a _
  obtain ⟨b, hb⟩ := mem_iUnion.1 (hc (mem_range_self a))
  have he := (tip_mem _ _ _).1 (hs b hb)
  subst b
  obtain ⟨k, hk⟩ := (isOpen_iff.1 (ho a)).2 a hb
  obtain ⟨n, hn, hnX⟩ := G.unbounded a k
  obtain ⟨x, hx⟩ := G.nonempty a n hnX
  exact mem_iUnion.2 ⟨n, node n x, hk ⟨hn, hnX, hx⟩, mem_range_self _⟩

end Space

end TopologyByExample.GruenhageKoszmider

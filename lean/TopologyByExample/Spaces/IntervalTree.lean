/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LadderTree
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.TinyBundle015
import all TopologyByExample.Theorems.CoverGames
public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace

/-!
# A tree of countable ordinals with limits of the immediate successors

The points are the finite sequences `t` of countable ordinals, a point `stop t l` for each such
`t` and each countable ordinal `l`, and all infinite sequences. The immediate successors of `t`
converge to `t` along the countable ordinals, and those below `l` converge to `stop t l` when `l`
is a limit ordinal. The infinite sequences are isolated. The space is Hausdorff and compactly
generated.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Order

namespace TopologyByExample

open LadderTree (I)

/-- Finite sequences of countable ordinals, limits of their immediate successors, and infinite
sequences. -/
inductive IntervalTree
  /-- A finite sequence. -/
  | node (t : List I)
  /-- The limit of the immediate successors of `t` with last term below `l`. -/
  | stop (t : List I) (l : I)
  /-- An infinite sequence. -/
  | branch (c : ℕ → I)

namespace IntervalTree

/-- The countable ordinals have a least element. -/
local instance : OrderBot I := WellFoundedLT.toOrderBot I

/-- The term of a point at a given position, if there is one. -/
def entry : IntervalTree → ℕ → Option I
  | node t, n => t[n]?
  | stop t _, n => t[n]?
  | branch c, n => some (c n)

/-- The points extending a finite sequence. -/
def cone (t : List I) : Set IntervalTree := {x | ∀ i (h : i < t.length), entry x i = some t[i]}

theorem node_mem_cone {s t : List I} : node s ∈ cone t ↔ t <+: s := by
  rw [List.prefix_iff_getElem?]
  rfl

theorem stop_mem_cone {s t : List I} {l : I} : stop s l ∈ cone t ↔ t <+: s := by
  rw [List.prefix_iff_getElem?]
  rfl

theorem cone_mono {s t : List I} (h : t <+: s) : cone s ⊆ cone t := by
  intro x hx i hi
  rw [hx i (hi.trans_le h.length_le), h.getElem hi]

theorem mem_cone_append {t : List I} {a : I} {x : IntervalTree} :
    x ∈ cone (t ++ [a]) ↔ x ∈ cone t ∧ entry x t.length = some a := by
  constructor
  · intro h
    refine ⟨cone_mono (List.prefix_append _ _) h, ?_⟩
    simpa using h t.length (by simp)
  · rintro ⟨h, ha⟩ i hi
    rcases Nat.lt_succ_iff_lt_or_eq.mp (by simpa using hi) with hi | rfl
    · rw [List.getElem_append_left hi]
      exact h i hi
    · simpa using ha

theorem mem_cone_cases {t : List I} {x : IntervalTree} (h : x ∈ cone t) :
    x = node t ∨ (∃ l, x = stop t l) ∨ ∃ a, x ∈ cone (t ++ [a]) := by
  cases he : entry x t.length with
  | some a => exact Or.inr (Or.inr ⟨a, mem_cone_append.mpr ⟨h, he⟩⟩)
  | none =>
    cases x with
    | branch d => simp [entry] at he
    | node s =>
      left
      rw [(node_mem_cone.mp h).eq_of_length_le (by simpa [entry] using he)]
    | stop s l =>
      right; left
      exact ⟨l, by rw [(stop_mem_cone.mp h).eq_of_length_le (by simpa [entry] using he)]⟩

theorem eq_of_mem_cone_append {t : List I} {a b : I} {x : IntervalTree}
    (ha : x ∈ cone (t ++ [a])) (hb : x ∈ cone (t ++ [b])) : a = b :=
  Option.some.inj ((mem_cone_append.mp ha).2.symm.trans (mem_cone_append.mp hb).2)

theorem node_notMem_cone_append (t : List I) (a : I) : node t ∉ cone (t ++ [a]) := fun h ↦ by
  simpa using (node_mem_cone.mp h).length_le

theorem stop_notMem_cone_append (t : List I) (l a : I) : stop t l ∉ cone (t ++ [a]) := fun h ↦ by
  simpa using (stop_mem_cone.mp h).length_le

/-- The limits over `t` with index in `Q`, and the points beyond `t` whose next term is
in `P`. -/
def block (t : List I) (P Q : Set I) : Set IntervalTree :=
  {x | (∃ l ∈ Q, x = stop t l) ∨ ∃ a ∈ P, x ∈ cone (t ++ [a])}

/-- The basic neighbourhood of a finite sequence. -/
def up (t : List I) (b : I) : Set IntervalTree := insert (node t) (block t (Ioi b) (Ioi b))

/-- The basic neighbourhood of a limit. -/
def mid (t : List I) (b l : I) : Set IntervalTree := block t (Ioo b l) (Ioc b l)

theorem block_mono {t : List I} {P Q P' Q' : Set I} (hP : P ⊆ P') (hQ : Q ⊆ Q') :
    block t P Q ⊆ block t P' Q' := by
  rintro x (⟨l, hl, h⟩ | ⟨a, ha, h⟩)
  · exact Or.inl ⟨l, hQ hl, h⟩
  · exact Or.inr ⟨a, hP ha, h⟩

theorem block_subset_cone (t : List I) (P Q : Set I) : block t P Q ⊆ cone t := by
  rintro x (⟨l, -, rfl⟩ | ⟨a, -, h⟩)
  · exact stop_mem_cone.mpr List.prefix_rfl
  · exact cone_mono (List.prefix_append _ _) h

theorem node_notMem_block (t : List I) (P Q : Set I) : node t ∉ block t P Q := by
  rintro (⟨l, -, h⟩ | ⟨a, -, h⟩)
  · cases h
  · exact node_notMem_cone_append t a h

theorem stop_mem_block {t : List I} {P Q : Set I} {l : I} : stop t l ∈ block t P Q ↔ l ∈ Q := by
  refine ⟨?_, fun h ↦ Or.inl ⟨l, h, rfl⟩⟩
  rintro (⟨m, hm, h⟩ | ⟨a, -, h⟩)
  · rwa [(stop.inj h).2]
  · exact (stop_notMem_cone_append t l a h).elim

theorem mem_block_of_cone {t : List I} {P Q : Set I} {a : I} {x : IntervalTree}
    (hx : x ∈ cone (t ++ [a])) : x ∈ block t P Q ↔ a ∈ P := by
  refine ⟨?_, fun h ↦ Or.inr ⟨a, h, hx⟩⟩
  rintro (⟨l, -, rfl⟩ | ⟨b, hb, h⟩)
  · exact (stop_notMem_cone_append t l a hx).elim
  · rwa [eq_of_mem_cone_append hx h]

/-- A point of a cone lies in the block of a larger cone together with that cone. -/
theorem cone_subset_block {s t : List I} {P Q : Set I} {x : IntervalTree} (hx : x ∈ cone s)
    (h : s <+: t → t <+: s → False) (hst : t <+: s) (hb : x ∈ block t P Q) :
    cone s ⊆ block t P Q := by
  obtain ⟨r, rfl⟩ := hst
  cases r with
  | nil => exact (h (by simp) (by simp)).elim
  | cons a r =>
    have hsub : cone (t ++ a :: r) ⊆ cone (t ++ [a]) := cone_mono ⟨r, by simp⟩
    have ha := (mem_block_of_cone (hsub hx)).mp hb
    exact fun y hy ↦ Or.inr ⟨a, ha, hsub hy⟩

instance : TopologicalSpace IntervalTree where
  IsOpen U := (∀ t, node t ∈ U → ∃ b, up t b ⊆ U) ∧
    ∀ t l, stop t l ∈ U → (∃ b, b < l) → ∃ b < l, mid t b l ⊆ U
  isOpen_univ := ⟨fun _ _ ↦ ⟨⊥, subset_univ _⟩, fun _ _ _ ⟨b, hb⟩ ↦ ⟨b, hb, subset_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun t ht ↦ ?_, fun t l h hl ↦ ?_⟩
    · obtain ⟨a, ha⟩ := hU.1 t ht.1
      obtain ⟨b, hb⟩ := hV.1 t ht.2
      refine ⟨max a b, subset_inter (.trans ?_ ha) (.trans ?_ hb)⟩
      · exact insert_subset_insert (block_mono (Ioi_subset_Ioi (le_max_left _ _))
          (Ioi_subset_Ioi (le_max_left _ _)))
      · exact insert_subset_insert (block_mono (Ioi_subset_Ioi (le_max_right _ _))
          (Ioi_subset_Ioi (le_max_right _ _)))
    · obtain ⟨a, hal, ha⟩ := hU.2 t l h.1 hl
      obtain ⟨b, hbl, hb⟩ := hV.2 t l h.2 hl
      refine ⟨max a b, max_lt hal hbl, subset_inter (.trans ?_ ha) (.trans ?_ hb)⟩
      · exact block_mono (Ioo_subset_Ioo_left (le_max_left _ _))
          (Ioc_subset_Ioc_left (le_max_left _ _))
      · exact block_mono (Ioo_subset_Ioo_left (le_max_right _ _))
          (Ioc_subset_Ioc_left (le_max_right _ _))
  isOpen_sUnion 𝒰 h := by
    refine ⟨fun t ⟨U, hU, ht⟩ ↦ ?_, fun t l ⟨U, hU, ht⟩ hl ↦ ?_⟩
    · obtain ⟨b, hb⟩ := (h U hU).1 t ht
      exact ⟨b, hb.trans (subset_sUnion_of_mem hU)⟩
    · obtain ⟨b, hbl, hb⟩ := (h U hU).2 t l ht hl
      exact ⟨b, hbl, hb.trans (subset_sUnion_of_mem hU)⟩

theorem isOpen_iff {U : Set IntervalTree} : IsOpen U ↔ (∀ t, node t ∈ U → ∃ b, up t b ⊆ U) ∧
    ∀ t l, stop t l ∈ U → (∃ b, b < l) → ∃ b < l, mid t b l ⊆ U := Iff.rfl

theorem isOpen_branch (c : ℕ → I) : IsOpen ({branch c} : Set IntervalTree) :=
  ⟨fun _ h ↦ (nomatch h), fun _ _ h ↦ (nomatch h)⟩

theorem isOpen_cone (t : List I) : IsOpen (cone t) := by
  refine ⟨fun s hs ↦ ⟨⊥, ?_⟩, fun s l hs ⟨b, hb⟩ ↦ ⟨b, hb, ?_⟩⟩
  · exact insert_subset hs ((block_subset_cone _ _ _).trans (cone_mono (node_mem_cone.mp hs)))
  · exact (block_subset_cone _ _ _).trans (cone_mono (stop_mem_cone.mp hs))

/-- Two finite sequences whose cones meet are comparable. -/
theorem prefix_total {s t : List I} {x : IntervalTree} (hs : x ∈ cone s) (ht : x ∈ cone t) :
    s <+: t ∨ t <+: s := by
  rcases le_total s.length t.length with h | h
  · refine Or.inl (List.prefix_iff_getElem?.mpr fun i hi ↦ ?_)
    rw [← hs i hi, ht i (hi.trans_le h), List.getElem?_eq_getElem]
  · refine Or.inr (List.prefix_iff_getElem?.mpr fun i hi ↦ ?_)
    rw [← ht i hi, hs i (hi.trans_le h), List.getElem?_eq_getElem]

theorem eq_append_of_prefix {s t : List I} (h : s <+: t) (hne : s ≠ t) :
    ∃ a, s ++ [a] <+: t := by
  obtain ⟨r, rfl⟩ := h
  cases r with
  | nil => simp at hne
  | cons a r => exact ⟨a, r, by simp⟩

theorem isClosed_cone (t : List I) : IsClosed (cone t) := by
  refine isOpen_compl_iff.mp (isOpen_iff.mpr ⟨fun s hs ↦ ?_, fun s l hs ⟨b, hb⟩ ↦ ?_⟩)
  · by_cases h : s <+: t
    · obtain ⟨a, ha⟩ := eq_append_of_prefix h fun h ↦ hs (node_mem_cone.mpr (h ▸ List.prefix_rfl))
      refine ⟨a, ?_⟩
      rintro x (rfl | hx) hxt
      · exact hs hxt
      · exact lt_irrefl a ((mem_block_of_cone (cone_mono ha hxt)).mp hx)
    · refine ⟨⊥, fun x hx hxt ↦ ?_⟩
      have hxs : x ∈ cone s := by
        rcases hx with rfl | hx
        · exact node_mem_cone.mpr List.prefix_rfl
        · exact block_subset_cone _ _ _ hx
      exact (prefix_total hxs hxt).elim h fun h ↦ hs (node_mem_cone.mpr h)
  · by_cases h : s <+: t
    · obtain ⟨a, ha⟩ := eq_append_of_prefix h fun h ↦ hs (stop_mem_cone.mpr (h ▸ List.prefix_rfl))
      by_cases hal : a < l
      · exact ⟨a, hal, fun x hx hxt ↦
          lt_irrefl a ((mem_block_of_cone (cone_mono ha hxt)).mp hx).1⟩
      · exact ⟨b, hb, fun x hx hxt ↦
          hal ((mem_block_of_cone (cone_mono ha hxt)).mp hx).2⟩
    · exact ⟨b, hb, fun x hx hxt ↦ (prefix_total (block_subset_cone _ _ _ hx) hxt).elim h
        fun h ↦ hs (stop_mem_cone.mpr h)⟩

theorem isClopen_cone (t : List I) : IsClopen (cone t) := ⟨isClosed_cone t, isOpen_cone t⟩

/-- A block is open if its limits have neighbourhoods inside it. -/
theorem isOpen_block {t : List I} {P Q : Set I}
    (h : ∀ l ∈ Q, (∃ b, b < l) → ∃ b < l, Ioo b l ⊆ P ∧ Ioc b l ⊆ Q) :
    IsOpen (block t P Q) := by
  have key {s : List I} {x : IntervalTree} (hs : t <+: s) (hne : t ≠ s) (hx : x ∈ cone s)
      (hb : x ∈ block t P Q) : cone s ⊆ block t P Q :=
    cone_subset_block hx (fun h h' ↦ hne (h'.eq_of_length_le h.length_le)) hs hb
  refine ⟨fun s hs ↦ ⟨⊥, ?_⟩, fun s l hs hl ↦ ?_⟩
  · refine .trans ?_ (key (node_mem_cone.mp (block_subset_cone _ _ _ hs)) (fun h ↦
      node_notMem_block t P Q (h ▸ hs)) (node_mem_cone.mpr List.prefix_rfl) hs)
    exact insert_subset (node_mem_cone.mpr List.prefix_rfl) (block_subset_cone _ _ _)
  · by_cases hst : t = s
    · subst hst
      obtain ⟨b, hb, hP, hQ⟩ := h l (stop_mem_block.mp hs) hl
      exact ⟨b, hb, block_mono hP hQ⟩
    · obtain ⟨b, hb⟩ := hl
      exact ⟨b, hb, (block_subset_cone _ _ _).trans (key (stop_mem_cone.mp
        (block_subset_cone _ _ _ hs)) hst (stop_mem_cone.mpr List.prefix_rfl) hs)⟩

theorem cone_diff_up (t : List I) (b : I) : cone t \ up t b = block t (Iic b) (Iic b) := by
  ext x
  constructor
  · rintro ⟨h, hx⟩
    rcases mem_cone_cases h with rfl | ⟨l, rfl⟩ | ⟨a, ha⟩
    · exact (hx (mem_insert _ _)).elim
    · exact stop_mem_block.mpr
        (mem_Iic.mpr (not_lt.mp fun h ↦ hx (Or.inr (stop_mem_block.mpr h))))
    · exact (mem_block_of_cone ha).mpr
        (mem_Iic.mpr (not_lt.mp fun h ↦ hx (Or.inr ((mem_block_of_cone ha).mpr h))))
  · refine fun h ↦ ⟨block_subset_cone _ _ _ h, ?_⟩
    rintro (rfl | hx)
    · exact node_notMem_block _ _ _ h
    rcases h with ⟨l, hl, rfl⟩ | ⟨a, ha, h⟩
    · exact (mem_Ioi.mp (stop_mem_block.mp hx)).not_ge (mem_Iic.mp hl)
    · exact (mem_Ioi.mp ((mem_block_of_cone h).mp hx)).not_ge (mem_Iic.mp ha)

theorem isOpen_up (t : List I) (b : I) : IsOpen (up t b) := by
  have h : IsOpen (block t (Ioi b) (Ioi b)) := isOpen_block fun l hl _ ↦
    ⟨b, hl, fun a ha ↦ ha.1, fun a ha ↦ ha.1⟩
  refine ⟨fun s hs ↦ ?_, fun s l hs hl ↦ ?_⟩
  · rcases hs with hs | hs
    · obtain rfl := node.inj hs
      exact ⟨b, Subset.rfl⟩
    · obtain ⟨c, hc⟩ := h.1 s hs
      exact ⟨c, hc.trans (subset_insert _ _)⟩
  · rcases hs with hs | hs
    · cases hs
    · obtain ⟨c, hcl, hc⟩ := h.2 s l hs hl
      exact ⟨c, hcl, hc.trans (subset_insert _ _)⟩

/-- The points of the cone over `t` at positions up to `b` form a clopen set. -/
theorem isClopen_low (t : List I) (b : I) : IsClopen (block t (Iic b) (Iic b)) := by
  refine ⟨?_, isOpen_block fun l hl ⟨c, hc⟩ ↦ ⟨c, hc, fun a ha ↦ (ha.2.trans_le hl).le,
    fun a ha ↦ ha.2.trans hl⟩⟩
  rw [← cone_diff_up]
  exact (isClosed_cone t).sdiff (isOpen_up t b)

theorem isClopen_up (t : List I) (b : I) : IsClopen (up t b) := by
  have h : up t b = cone t \ block t (Iic b) (Iic b) := by
    rw [← cone_diff_up, sdiff_sdiff_right_self]
    refine (inter_eq_right.mpr ?_).symm
    exact insert_subset (node_mem_cone.mpr List.prefix_rfl) (block_subset_cone _ _ _)
  rw [h]
  exact (isClopen_cone t).diff (isClopen_low t b)

theorem isClopen_mid {t : List I} {b l : I} : IsClopen (mid t b l) := by
  have h : mid t b l = block t (Iic l) (Iic l) \ (block t (Iic b) (Iic b) ∪ cone (t ++ [l])) := by
    ext x
    by_cases hx : x ∈ cone t
    · rcases mem_cone_cases hx with rfl | ⟨m, rfl⟩ | ⟨a, ha⟩
      · simp [mid, node_notMem_block]
      · simp [mid, stop_mem_block, stop_notMem_cone_append, and_comm]
      · have : x ∈ cone (t ++ [l]) ↔ a = l :=
          ⟨eq_of_mem_cone_append ha, fun h ↦ h ▸ ha⟩
        simp only [mid, Set.mem_sdiff, mem_union, mem_block_of_cone ha, this, mem_Ioo, mem_Iic,
          not_or, not_le, lt_iff_le_and_ne (b := l)]
        tauto
    · exact iff_of_false (fun h ↦ hx (block_subset_cone _ _ _ h))
        fun h ↦ hx (block_subset_cone _ _ _ h.1)
  rw [h]
  exact (isClopen_low t l).diff ((isClopen_low t b).union (isClopen_cone _))

theorem stop_mem_mid {t : List I} {b l : I} (h : b < l) : stop t l ∈ mid t b l :=
  stop_mem_block.mpr ⟨h, le_rfl⟩

private theorem eq_or_exists {x y : IntervalTree} (h : ∀ t, x ∈ cone t ↔ y ∈ cone t) :
    x = y ∨ ∃ t, (x = node t ∨ ∃ l, x = stop t l) ∧ (y = node t ∨ ∃ l, y = stop t l) := by
  have fin {x y : IntervalTree} (h : ∀ t, x ∈ cone t ↔ y ∈ cone t) {t : List I}
      (hx : x = node t ∨ ∃ l, x = stop t l) : y = node t ∨ ∃ l, y = stop t l := by
    have hxt : x ∈ cone t := by
      rcases hx with rfl | ⟨l, rfl⟩
      · exact node_mem_cone.mpr List.prefix_rfl
      · exact stop_mem_cone.mpr List.prefix_rfl
    rcases mem_cone_cases ((h t).mp hxt) with rfl | h' | ⟨a, ha⟩
    · exact Or.inl rfl
    · exact Or.inr h'
    · have := (h _).mpr ha
      rcases hx with rfl | ⟨l, rfl⟩
      · exact (node_notMem_cone_append t a this).elim
      · exact (stop_notMem_cone_append t l a this).elim
  cases x with
  | node t => exact Or.inr ⟨t, Or.inl rfl, fin h (Or.inl rfl)⟩
  | stop t l => exact Or.inr ⟨t, Or.inr ⟨l, rfl⟩, fin h (Or.inr ⟨l, rfl⟩)⟩
  | branch c =>
    cases y with
    | node t => exact Or.inr ⟨t, fin (fun t ↦ (h t).symm) (Or.inl rfl), Or.inl rfl⟩
    | stop t l => exact Or.inr ⟨t, fin (fun t ↦ (h t).symm) (Or.inr ⟨l, rfl⟩), Or.inr ⟨l, rfl⟩⟩
    | branch d =>
      left
      congr 1
      funext n
      have hc : branch c ∈ cone ((List.range (n + 1)).map c) := fun i hi ↦ by simp [entry]
      have := (h _).mp hc n (by simp)
      simpa [entry] using this.symm

instance instT2Space : T2Space IntervalTree := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have sep {A : Set IntervalTree} (hA : IsClopen A) (hx : x ∈ A) (hy : y ∉ A) :
      ∃ u v, IsOpen u ∧ IsOpen v ∧ x ∈ u ∧ y ∈ v ∧ Disjoint u v :=
    ⟨A, Aᶜ, hA.isOpen, hA.compl.isOpen, hx, hy, disjoint_compl_right⟩
  have sep' {A : Set IntervalTree} (hA : IsClopen A) (hx : x ∉ A) (hy : y ∈ A) :
      ∃ u v, IsOpen u ∧ IsOpen v ∧ x ∈ u ∧ y ∈ v ∧ Disjoint u v :=
    ⟨Aᶜ, A, hA.compl.isOpen, hA.isOpen, hx, hy, disjoint_compl_left⟩
  by_cases h : ∀ t, x ∈ cone t ↔ y ∈ cone t
  · obtain ⟨t, hx, hy⟩ := (eq_or_exists h).resolve_left hxy
    rcases hx with rfl | ⟨l, rfl⟩ <;> rcases hy with rfl | ⟨m, rfl⟩
    · exact (hxy rfl).elim
    · exact sep' (isClopen_low t m) (node_notMem_block _ _ _)
        (stop_mem_block.mpr (mem_Iic.mpr le_rfl))
    · exact sep (isClopen_low t l) (stop_mem_block.mpr (mem_Iic.mpr le_rfl))
        (node_notMem_block _ _ _)
    · rcases lt_trichotomy l m with h | rfl | h
      · exact sep (isClopen_low t l) (stop_mem_block.mpr (mem_Iic.mpr le_rfl))
          fun h' ↦ h.not_ge (stop_mem_block.mp h')
      · exact (hxy rfl).elim
      · exact sep' (isClopen_low t m) (fun h' ↦ h.not_ge (stop_mem_block.mp h'))
          (stop_mem_block.mpr (mem_Iic.mpr le_rfl))
  · push Not at h
    obtain ⟨t, h | h⟩ := h
    · exact sep (isClopen_cone t) h.1 h.2
    · exact sep' (isClopen_cone t) h.1 h.2

/-! ### Compact sets -/

/-- The points agreeing with an infinite sequence in the first `n` places. -/
def tube (c : ℕ → I) (n : ℕ) : Set IntervalTree := cone ((List.range n).map c)

theorem tube_anti (c : ℕ → I) {m n : ℕ} (h : m ≤ n) : tube c n ⊆ tube c m :=
  fun x hx i hi ↦ by
    have := hx i (by simp at hi ⊢; omega)
    simpa using this

theorem branch_mem_tube (c : ℕ → I) (n : ℕ) : branch c ∈ tube c n := fun i hi ↦ by simp [entry]

theorem tube_succ (c : ℕ → I) (n : ℕ) :
    tube c (n + 1) = cone ((List.range n).map c ++ [c n]) := by
  rw [tube, List.range_succ, List.map_append, List.map_singleton]

theorem eq_branch {c : ℕ → I} {x : IntervalTree} (h : ∀ n, x ∈ tube c n) : x = branch c := by
  have he (n : ℕ) : entry x n = some (c n) := by
    simpa using h (n + 1) n (by simp)
  cases x with
  | node t => simpa [entry] using he t.length
  | stop t l => simpa [entry] using he t.length
  | branch d => exact congrArg branch (funext fun n ↦ Option.some.inj (he n))

/-- Induction over the tree. A property of sets is inherited by subsets and unions, and it may
be checked after removing a neighbourhood of a finite sequence or of a limit. If it holds for
some initial cone of each infinite sequence, it holds for the whole space. -/
theorem tree_induction (J : Set IntervalTree → Prop) (hmono : ∀ {A B}, A ⊆ B → J B → J A)
    (hunion : ∀ {A B}, J A → J B → J (A ∪ B))
    (hnode : ∀ t D, (∀ V, IsOpen V → node t ∈ V → J (D \ V)) → J D)
    (hstop : ∀ t l D, (∀ V, IsOpen V → stop t l ∈ V → J (D \ V)) → J D)
    (hpath : ∀ c, ∃ n, J (tube c n)) : J univ := by
  have low (t : List I) (h : ∀ a, J (cone (t ++ [a]))) (l : I) : J (block t (Iic l) (Iic l)) := by
    induction l using WellFoundedLT.induction with
    | ind l ih =>
      refine hstop t l _ fun V hV hl ↦ ?_
      by_cases hb : ∃ b, b < l
      · obtain ⟨b, hbl, hb⟩ := hV.2 t l hl hb
        refine hmono ?_ (hunion (ih b hbl) (h l))
        rintro x ⟨⟨m, hm, rfl⟩ | ⟨a, ha, hx⟩, hxV⟩
        · refine Or.inl (stop_mem_block.mpr (mem_Iic.mpr (not_lt.mp fun h ↦ hxV (hb ?_))))
          exact stop_mem_block.mpr ⟨h, hm⟩
        · rcases lt_or_eq_of_le (show a ≤ l from ha) with hal | rfl
          · refine Or.inl (Or.inr ⟨a, mem_Iic.mpr (not_lt.mp fun h ↦ hxV (hb ?_)), hx⟩)
            exact Or.inr ⟨a, ⟨h, hal⟩, hx⟩
          · exact Or.inr hx
      · refine hmono ?_ (h l)
        push Not at hb
        rintro x ⟨⟨m, hm, rfl⟩ | ⟨a, ha, hx⟩, hxV⟩
        · exact (hxV (le_antisymm (show m ≤ l from hm) (hb m) ▸ hl)).elim
        · exact le_antisymm (show a ≤ l from ha) (hb a) ▸ hx
  have step (t : List I) (h : ∀ a, J (cone (t ++ [a]))) : J (cone t) := by
    refine hnode t _ fun V hV ht ↦ ?_
    obtain ⟨b, hb⟩ := hV.1 t ht
    refine hmono ?_ (low t h b)
    rw [← cone_diff_up]
    exact sdiff_subset_sdiff_right hb
  by_contra hn
  have hroot : ¬J (cone []) := fun h ↦
    hn (hmono (B := cone []) (fun x _ i hi ↦ (Nat.not_lt_zero _ hi).elim) h)
  have next (t : {t : List I // ¬J (cone t)}) : ∃ a, ¬J (cone (t.val ++ [a])) := by
    by_contra! h
    exact t.property (step _ h)
  choose f hf using next
  let s (n : ℕ) : {t : List I // ¬J (cone t)} :=
    Nat.rec ⟨[], hroot⟩ (fun _ t ↦ ⟨t.val ++ [f t], hf t⟩) n
  have hs (n : ℕ) : (s n).val = (List.range n).map fun i ↦ f (s i) := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [List.range_succ, List.map_append, ← ih]
      rfl
  obtain ⟨n, h⟩ := hpath fun i ↦ f (s i)
  rw [tube, ← hs n] at h
  exact (s n).property h

/-- A compact set contains at most the infinite sequence itself beyond some initial part. -/
theorem exists_tube_inter_subset {K : Set IntervalTree} (hK : IsCompact K) (c : ℕ → I) :
    ∃ n, K ∩ tube c n ⊆ {branch c} := by
  obtain ⟨n, hn⟩ := hK.elim_directed_cover (fun n ↦ {branch c} ∪ (tube c n)ᶜ)
    (fun n ↦ (isOpen_branch c).union (isClosed_cone _).isOpen_compl) (fun x _ ↦ by
      by_cases h : ∀ n, x ∈ tube c n
      · exact mem_iUnion.mpr ⟨0, Or.inl (eq_branch h)⟩
      · push Not at h
        obtain ⟨n, hn⟩ := h
        exact mem_iUnion.mpr ⟨n, Or.inr hn⟩)
    (directed_of_isDirected_le fun a b hab ↦ union_subset_union_right _
      (compl_subset_compl.mpr (tube_anti c hab)))
  exact ⟨n, fun x hx ↦ (hn hx.1).resolve_right fun h ↦ h hx.2⟩

/-- The failure of compactness of a closed set is seen along an infinite sequence. -/
theorem isCompact_of_tubes {A : Set IntervalTree} (hA : IsClosed A)
    (h : ∀ c, ∃ n, A ∩ tube c n ⊆ {branch c}) : IsCompact A := by
  refine isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_
  let J (D : Set IntervalTree) : Prop := ∃ F : Finset ι, A ∩ D ⊆ ⋃ i ∈ F, U i
  have hpt (x : IntervalTree) (D : Set IntervalTree)
      (hx : ∀ V, IsOpen V → x ∈ V → J (D \ V)) : J D := by
    classical
    by_cases hxA : x ∈ A
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hxA)
      obtain ⟨F, hF⟩ := hx _ (hU i) hi
      refine ⟨insert i F, fun y hy ↦ ?_⟩
      by_cases hyi : y ∈ U i
      · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hyi⟩
      · obtain ⟨k, hk, hyk⟩ := mem_iUnion₂.mp (hF ⟨hy.1, hy.2, hyi⟩)
        exact mem_iUnion₂.mpr ⟨k, Finset.mem_insert_of_mem hk, hyk⟩
    · obtain ⟨F, hF⟩ := hx _ hA.isOpen_compl hxA
      exact ⟨F, fun y hy ↦ hF ⟨hy.1, hy.2, fun h ↦ h hy.1⟩⟩
  obtain ⟨F, hF⟩ : J univ := by
    classical
    refine tree_induction J (fun hAB ⟨F, hF⟩ ↦ ⟨F, (inter_subset_inter_right _ hAB).trans hF⟩)
      (fun ⟨F, hF⟩ ⟨G, hG⟩ ↦ ⟨F ∪ G, ?_⟩) (fun t ↦ hpt _) (fun t l ↦ hpt _) fun c ↦ ?_
    · rw [inter_union_distrib_left, Finset.set_biUnion_union]
      exact union_subset_union hF hG
    · obtain ⟨n, hn⟩ := h c
      refine ⟨n, ?_⟩
      by_cases hc : branch c ∈ A
      · obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hc)
        exact ⟨{i}, fun x hx ↦ by simpa [show x = branch c from hn hx] using hi⟩
      · exact ⟨∅, fun x hx ↦ (hc ((show x = branch c from hn hx) ▸ hx.1)).elim⟩
  exact ⟨F, by simpa using hF⟩

/-- A closed set is compact if and only if it contains, beyond some initial part of each infinite
sequence, at most the sequence itself. -/
theorem isCompact_iff {A : Set IntervalTree} (hA : IsClosed A) :
    IsCompact A ↔ ∀ c, ∃ n, A ∩ tube c n ⊆ {branch c} :=
  ⟨exists_tube_inter_subset, isCompact_of_tubes hA⟩

/-- Points beyond longer and longer initial parts of an infinite sequence, other than the
sequence itself, converge to the added point of the one-point compactification. -/
theorem tendsto_infty {c : ℕ → I} {x : ℕ → IntervalTree} (hx : ∀ n, x n ∈ tube c n)
    (hc : ∀ n, x n ≠ branch c) :
    Tendsto (fun n ↦ (x n : OnePoint IntervalTree)) atTop (𝓝 OnePoint.infty) := by
  refine tendsto_atTop_nhds.mpr fun V hV hVo ↦ ?_
  obtain ⟨n, hn⟩ := exists_tube_inter_subset (OnePoint.isOpen_def.mp hVo |>.1 hV) c
  exact ⟨n, fun m hm ↦ not_not.mp fun h ↦ hc m (hn ⟨h, tube_anti c hm (hx m)⟩)⟩

/-! ### Compact generation -/

/-- A compact set consisting of a finite sequence, its limits, and at most one point beyond each
immediate successor. -/
private theorem isCompact_transversal (t : List I) (P : Set I) (c : I → IntervalTree)
    (hc : ∀ a, c a ∈ cone (t ++ [a])) :
    IsCompact (insert (node t) (range (stop t) ∪ c '' P)) := by
  have hsub {a : I} {x : IntervalTree} (hx : x ∈ insert (node t) (range (stop t) ∪ c '' P))
      (ha : x ∈ cone (t ++ [a])) : x = c a := by
    rcases hx with rfl | ⟨l, rfl⟩ | ⟨b, -, rfl⟩
    · exact (node_notMem_cone_append t a ha).elim
    · exact (stop_notMem_cone_append t l a ha).elim
    · rw [eq_of_mem_cone_append (hc b) ha]
  have hcone : insert (node t) (range (stop t) ∪ c '' P) ⊆ cone t := by
    rintro x (rfl | ⟨l, rfl⟩ | ⟨b, -, rfl⟩)
    · exact node_mem_cone.mpr List.prefix_rfl
    · exact stop_mem_cone.mpr List.prefix_rfl
    · exact cone_mono (List.prefix_append _ _) (hc b)
  refine isCompact_of_tubes (isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_))
    fun d ↦ ?_
  · by_cases hxt : x ∈ cone t
    · rcases mem_cone_cases hxt with rfl | ⟨l, rfl⟩ | ⟨a, ha⟩
      · exact (hx (mem_insert _ _)).elim
      · exact (hx (Or.inr (Or.inl (mem_range_self l)))).elim
      · by_cases hac : x = c a
        · by_cases haP : a ∈ P
          · exact (hx (Or.inr (Or.inr ⟨a, haP, hac.symm⟩))).elim
          · filter_upwards [(isOpen_cone (t ++ [a])).mem_nhds ha] with y hy hyK
            rcases hyK with rfl | ⟨l, rfl⟩ | ⟨b, hb, rfl⟩
            · exact node_notMem_cone_append t a hy
            · exact stop_notMem_cone_append t l a hy
            · exact haP (eq_of_mem_cone_append hy (hc b) ▸ hb)
        · filter_upwards [(isOpen_cone (t ++ [a])).mem_nhds ha,
            isOpen_compl_singleton.mem_nhds hac] with y hy hyc hyK
          exact hyc (hsub hyK hy)
    · filter_upwards [(isClosed_cone t).isOpen_compl.mem_nhds hxt] with y hy hyK
      exact hy (hcone hyK)
  · by_cases ht : branch d ∈ cone t
    · have hda : branch d ∈ cone (t ++ [d t.length]) := mem_cone_append.mpr ⟨ht, rfl⟩
      have hle : tube d (t.length + 1) ⊆ cone (t ++ [d t.length]) := by
        refine fun x hx i hi ↦ ?_
        have h1 := hx i (by simpa using hi)
        have h2 := hda i hi
        simp only [List.getElem_map, List.getElem_range] at h1
        exact h1.trans h2
      by_cases hd : c (d t.length) = branch d
      · exact ⟨_, fun x hx ↦ (hsub hx.1 (hle hx.2)).trans hd⟩
      · obtain ⟨n, hn⟩ : ∃ n, c (d t.length) ∉ tube d n := by
          by_contra! h
          exact hd (eq_branch h)
        refine ⟨max n (t.length + 1), fun x hx ↦ (hn ?_).elim⟩
        rw [← hsub hx.1 (hle (tube_anti d (le_max_right _ _) hx.2))]
        exact tube_anti d (le_max_left _ _) hx.2
    · refine ⟨t.length, fun x hx ↦ (ht fun i hi ↦ ?_).elim⟩
      have h1 := hx.2 i (by simpa using hi)
      simp only [List.getElem_map, List.getElem_range] at h1
      exact h1.symm.trans (hcone hx.1 i hi)

instance instCompactlyGeneratedSpace : CompactlyGeneratedSpace IntervalTree := by
  classical
  refine compactlyGeneratedSpace_of_isClosed fun A hA ↦ isOpen_compl_iff.mp ?_
  have hK {K : Set IntervalTree} (hK : IsCompact K) : IsClosed (A ∩ K) := by
    have := isCompact_iff_compactSpace.mp hK
    have h := hA K Subtype.val continuous_subtypeVal
    rw [inter_comm, ← Subtype.image_preimage_coe]
    exact hK.isClosed.isClosedMap_subtypeVal _ h
  let c (t : List I) (a : I) : IntervalTree :=
    if h : (A ∩ cone (t ++ [a])).Nonempty then h.some else node (t ++ [a])
  let P (t : List I) : Set I := {a | (A ∩ cone (t ++ [a])).Nonempty}
  have hc (t : List I) (a : I) : c t a ∈ cone (t ++ [a]) := by
    by_cases h : (A ∩ cone (t ++ [a])).Nonempty
    · simpa only [c, dite_eq_left h] using h.some_mem.2
    · simpa only [c, dite_eq_right h] using node_mem_cone.mpr List.prefix_rfl
  have hcA {t : List I} {a : I} (h : a ∈ P t) : c t a ∈ A := by
    simpa only [c, dite_eq_left (show (A ∩ cone (t ++ [a])).Nonempty from h)] using h.some_mem.1
  let K (t : List I) := insert (node t) (range (stop t) ∪ c t '' P t)
  have hopen (t : List I) : IsOpen (A ∩ K t)ᶜ :=
    (hK (isCompact_transversal t (P t) (c t) (hc t))).isOpen_compl
  have key {t : List I} {R Q : Set I} (h : block t R Q ⊆ (A ∩ K t)ᶜ) : block t R Q ⊆ Aᶜ := by
    rintro x (⟨l, hl, rfl⟩ | ⟨a, ha, hx⟩) hxA
    · exact h (stop_mem_block.mpr hl) ⟨hxA, Or.inr (Or.inl (mem_range_self l))⟩
    · have haP : a ∈ P t := ⟨x, hxA, hx⟩
      exact h (Or.inr ⟨a, ha, hc t a⟩) ⟨hcA haP, Or.inr (Or.inr (mem_image_of_mem _ haP))⟩
  refine isOpen_iff.mpr ⟨fun t ht ↦ ?_, fun t l hl hb ↦ ?_⟩
  · obtain ⟨b, hb⟩ := (hopen t).1 t fun h ↦ ht h.1
    exact ⟨b, insert_subset ht (key ((subset_insert _ _).trans hb))⟩
  · obtain ⟨b, hbl, hb⟩ := (hopen t).2 t l (fun h ↦ hl h.1) hb
    exact ⟨b, hbl, key hb⟩

instance : KCSpace IntervalTree := ⟨fun _ h ↦ h.isClosed⟩

/-- The one-point compactification has closed compact sets. -/
instance : KCSpace (OnePoint IntervalTree) := kcSpace_onePoint_of_compactlyGeneratedSpace

instance : CompactlyGeneratedSpace (OnePoint IntervalTree) := by
  refine compactlyGeneratedSpace_of_isClosed fun A hA ↦ ?_
  have hB : IsClosed ((↑) ⁻¹' A : Set IntervalTree) :=
    CompactlyGeneratedSpace.isClosed' fun K _ _ _ f hf ↦
      hA K _ (OnePoint.continuous_coe.comp hf)
  by_cases h : OnePoint.infty ∈ A
  · exact (OnePoint.isClosed_iff_of_mem h).mpr hB
  refine (OnePoint.isClosed_iff_of_notMem h).mpr ⟨hB, isCompact_of_tubes hB fun c ↦ ?_⟩
  by_contra! hn
  choose x hx hxc using fun n ↦ not_subset.mp (hn n)
  have ht := tendsto_infty (fun n ↦ (hx n).2) hxc
  have hcl := hA (OnePoint ℕ) _ (OnePoint.continuousMapMkNat _ _ ht).continuous
  refine h ?_
  change OnePoint.infty ∈ OnePoint.continuousMapMkNat _ _ ht ⁻¹' A
  rw [← hcl.closure_eq, mem_closure_iff_frequently]
  have ht' : Tendsto (fun n : ℕ ↦ (n : OnePoint ℕ)) atTop (𝓝 OnePoint.infty) := by
    rw [← Nat.cofinite_eq_atTop, ← cocompact_eq_cofinite, ← coclosedCompact_eq_cocompact]
    exact OnePoint.tendsto_coe_infty
  exact ht'.frequently (Eventually.of_forall fun n ↦ (hx n).1).frequently

/-- The one-point compactification is not Hausdorff. -/
theorem not_t2Space_onePoint : ¬T2Space (OnePoint IntervalTree) := fun _ ↦ by
  obtain ⟨U, V, hU, hV, hi, hn, hd⟩ := t2_separation (OnePoint.infty_ne_coe (node []))
  obtain ⟨b, hb⟩ := (hV.preimage OnePoint.continuous_coe).1 [] hn
  obtain ⟨a, ha⟩ := exists_gt b
  obtain ⟨n, h⟩ := exists_tube_inter_subset ((OnePoint.isOpen_def.mp hU).1 hi) fun _ ↦ a
  let x := node ((List.range (n + 1)).map fun _ ↦ a)
  have hx : x ∈ tube (fun _ ↦ a) (n + 1) := node_mem_cone.mpr List.prefix_rfl
  have hxV : x ∈ up [] b := by
    refine Or.inr (Or.inr ⟨a, ha, ?_⟩)
    have := tube_anti (fun _ ↦ a) (Nat.le_add_left 1 n) hx
    simpa [tube] using this
  exact IntervalTree.noConfusion (mem_singleton_iff.mp
    (h ⟨fun hxU ↦ disjoint_left.mp hd hxU (hb hxV), tube_anti _ n.le_succ hx⟩))

/-! ### Games on the compactification -/

/-- The one-point compactification is Rothberger. -/
theorem rothberger_onePoint : CoverGames.Wins .point .one .sequence (OnePoint IntervalTree) := by
  classical
  have key (U : ℕ → Set (Set (OnePoint IntervalTree)))
      (hU : ∀ n, CoverGames.Legal .point (U n)) : ∃ g : ℕ → Set (OnePoint IntervalTree),
      (∀ n, g n ∈ U n) ∧ ∀ x, ∃ n, x ∈ g n := by
    have pick (n : ℕ) (x : OnePoint IntervalTree) : ∃ u ∈ U n, x ∈ u := by
      obtain ⟨u, hu, hx⟩ := (hU n).2.2.2 {x} ⟨x, rfl⟩
      exact ⟨u, hu, hx rfl⟩
    choose p hp hxp using pick
    let C : Set IntervalTree := ((↑) ⁻¹' p 0 OnePoint.infty)ᶜ
    have hC : IsCompact C := (OnePoint.isOpen_def.mp ((hU 0).2.1 _ (hp 0 _))).1 (hxp 0 _)
    let J (D : Set IntervalTree) : Prop := ∀ N, ∃ M ≥ N, ∃ g : ℕ → Set (OnePoint IntervalTree),
      (∀ n, g n ∈ U n) ∧ ∀ x ∈ C ∩ D, ∃ n, N ≤ n ∧ n < M ∧ ↑x ∈ g n
    have hpt (x : IntervalTree) (D : Set IntervalTree)
        (hx : ∀ V, IsOpen V → x ∈ V → J (D \ V)) : J D := fun N ↦ by
      obtain ⟨M, hM, g, hg, h⟩ := hx _ (((hU N).2.1 _ (hp N x)).preimage OnePoint.continuous_coe)
        (hxp N x) (N + 1)
      refine ⟨M, by omega, fun n ↦ if n = N then p n x else g n, fun n ↦ ?_, fun y hy ↦ ?_⟩
      · dsimp only
        split_ifs
        exacts [hp n x, hg n]
      by_cases hyx : (y : OnePoint IntervalTree) ∈ p N x
      · exact ⟨N, le_rfl, by omega, by simpa using hyx⟩
      · obtain ⟨n, hn, hnM, hyn⟩ := h y ⟨hy.1, hy.2, hyx⟩
        exact ⟨n, by omega, hnM, by simpa only [show n ≠ N by omega, ite_false] using hyn⟩
    have hJ : J univ := by
      refine tree_induction J (fun hAB h N ↦ ?_) (fun hA hB N ↦ ?_) (fun t ↦ hpt _)
        (fun t l ↦ hpt _) fun c ↦ ?_
      · obtain ⟨M, hM, g, hg, h⟩ := h N
        exact ⟨M, hM, g, hg, fun x hx ↦ h x ⟨hx.1, hAB hx.2⟩⟩
      · obtain ⟨M, hM, g, hg, h⟩ := hA N
        obtain ⟨M', hM', g', hg', h'⟩ := hB M
        refine ⟨M', hM.trans hM', fun n ↦ if n < M then g n else g' n, fun n ↦ ?_, ?_⟩
        · dsimp only
          split_ifs
          exacts [hg n, hg' n]
        rintro x ⟨hxC, hx | hx⟩
        · obtain ⟨n, hn, hnM, hxn⟩ := h x ⟨hxC, hx⟩
          exact ⟨n, hn, by omega, by simpa only [hnM, ite_true] using hxn⟩
        · obtain ⟨n, hn, hnM, hxn⟩ := h' x ⟨hxC, hx⟩
          exact ⟨n, by omega, hnM, by simpa only [show ¬n < M by omega, ite_false] using hxn⟩
      · obtain ⟨n, hn⟩ := exists_tube_inter_subset hC c
        exact ⟨n, fun N ↦ ⟨N + 1, N.le_succ, fun n ↦ p n (branch c), fun n ↦ hp n _, fun x hx ↦
          ⟨N, le_rfl, N.lt_succ_self, (show x = branch c from hn hx) ▸ hxp N _⟩⟩⟩
    obtain ⟨M, -, g, hg, h⟩ := hJ 1
    refine ⟨fun n ↦ if n = 0 then p n OnePoint.infty else g n, fun n ↦ ?_, fun x ↦ ?_⟩
    · dsimp only
      split_ifs
      exacts [hp n _, hg n]
    by_cases hx : x ∈ p 0 OnePoint.infty
    · exact ⟨0, by simpa using hx⟩
    induction x with
    | infty => exact (hx (hxp 0 _)).elim
    | coe y =>
      obtain ⟨n, hn, -, hyn⟩ := h y ⟨hx, trivial⟩
      exact ⟨n, by simpa only [show n ≠ 0 by omega, ite_false] using hyn⟩
  choose! g hg hcov using key
  refine ⟨fun U n ↦ {g U n}, fun U V _ he ↦ ?_, fun U hU ↦
    ⟨fun n ↦ ⟨singleton_subset_iff.mpr (hg U hU n), _, rfl⟩, ?_⟩⟩
  · rw [show U = V from funext fun i ↦ he i trivial]
  rintro _ ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := hcov U hU x
  exact ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, singleton_subset_iff.mpr hn⟩

/-- Replies in the strong Choquet game on the tree. -/
def Good : IntervalTree → Set IntervalTree → Prop
  | node t, D => D ⊆ cone t ∧ ∀ a, ∀ x ∈ D, x ∈ cone (t ++ [a]) → cone (t ++ [a]) ⊆ D
  | stop t l, D => D ⊆ block t univ (Iic l) ∧
      ∀ a, ∀ x ∈ D, x ∈ cone (t ++ [a]) → cone (t ++ [a]) ⊆ D
  | branch c, D => D = {branch c}

theorem exists_good {x : IntervalTree} {U : Set IntervalTree} (hU : IsOpen U) (hx : x ∈ U) :
    ∃ D, IsOpen D ∧ x ∈ D ∧ D ⊆ U ∧ Good x D := by
  cases x with
  | node t =>
    obtain ⟨b, hb⟩ := hU.1 t hx
    refine ⟨up t b, isOpen_up t b, mem_insert _ _, hb, ?_, fun a x hx hxa ↦ ?_⟩
    · exact insert_subset (node_mem_cone.mpr List.prefix_rfl) (block_subset_cone _ _ _)
    · rcases hx with rfl | hx
      · exact (node_notMem_cone_append t a hxa).elim
      · exact fun y hy ↦ Or.inr (Or.inr ⟨a, (mem_block_of_cone hxa).mp hx, hy⟩)
  | stop t l =>
    by_cases hl : ∃ b, b < l
    · obtain ⟨b, hbl, hb⟩ := hU.2 t l hx hl
      refine ⟨mid t b l, isClopen_mid.isOpen, stop_mem_mid hbl, hb,
        block_mono (subset_univ _) fun a ha ↦ ha.2, fun a x hx hxa y hy ↦ ?_⟩
      exact Or.inr ⟨a, (mem_block_of_cone hxa).mp hx, hy⟩
    · refine ⟨{stop t l}, ⟨fun _ h ↦ (nomatch h), ?_⟩, rfl, singleton_subset_iff.mpr hx,
        singleton_subset_iff.mpr (stop_mem_block.mpr (mem_Iic.mpr le_rfl)), ?_⟩
      · intro s m h hm
        obtain ⟨-, rfl⟩ := stop.inj h
        exact (hl hm).elim
      · rintro a _ rfl h
        exact (stop_notMem_cone_append t l a h).elim
  | branch c => exact ⟨{branch c}, isOpen_branch c, rfl, singleton_subset_iff.mpr hx, rfl⟩

/-- The finite sequence underlying a point. -/
def base : IntervalTree → List I
  | node t => t
  | stop t _ => t
  | branch _ => []

/-- The position of a finite sequence or limit over its underlying sequence. -/
def height : IntervalTree → WithTop I
  | stop _ l => l
  | _ => ⊤

/-- Every play answered by good replies has a common point. -/
theorem exists_common {y : ℕ → IntervalTree} {U : ℕ → Set IntervalTree} (hy : ∀ n, y n ∈ U n)
    (hanti : Antitone U) (hD : ∀ n, ∃ D ⊆ U n, Good (y n) D ∧ U (n + 1) ⊆ D) :
    ∃ x, ∀ n, x ∈ U n := by
  classical
  by_cases hconst : ∃ N, ∀ n ≥ N, y n = y N
  · obtain ⟨N, hN⟩ := hconst
    exact ⟨y N, fun n ↦ hanti (le_max_left n N) (hN _ (le_max_right n N) ▸ hy _)⟩
  choose D hDU hg hUD using hD
  have hlater {m n : ℕ} (h : m < n) : y n ∈ D m := hUD m (hanti h (hy n))
  have hnb (n : ℕ) (c : ℕ → I) : y n ≠ branch c := fun h ↦ hconst ⟨n, fun m hm ↦ by
    rcases hm.eq_or_lt with rfl | hm
    · rfl
    have := hlater hm
    have hg' := hg n
    rw [h] at hg' ⊢
    rw [show D n = {branch c} from hg'] at this
    exact this⟩
  have hmem (n : ℕ) : y n ∈ cone (base (y n)) := by
    cases h : y n with
    | node t => exact node_mem_cone.mpr List.prefix_rfl
    | stop t l => exact stop_mem_cone.mpr List.prefix_rfl
    | branch c => exact (hnb n c h).elim
  have hDc {n : ℕ} : D n ⊆ cone (base (y n)) := by
    have hg' := hg n
    cases h : y n with
    | node t => rw [h] at hg'; exact hg'.1
    | stop t l => rw [h] at hg'; exact hg'.1.trans (block_subset_cone _ _ _)
    | branch c => exact (hnb n c h).elim
  have hwhole {n : ℕ} {a : I} {x : IntervalTree} (hx : x ∈ D n)
      (ha : x ∈ cone (base (y n) ++ [a])) : cone (base (y n) ++ [a]) ⊆ D n := by
    have hg' := hg n
    cases h : y n with
    | node t => rw [h] at hg' ha; exact hg'.2 a x hx ha
    | stop t l => rw [h] at hg' ha; exact hg'.2 a x hx ha
    | branch c => exact (hnb n c h).elim
  have hbase {n : ℕ} {t : List I} (hn : y n ∈ cone t) (h : ∀ a, y n ∉ cone (t ++ [a])) :
      base (y n) = t := by
    rcases mem_cone_cases hn with h' | ⟨l, h'⟩ | ⟨a, ha⟩
    · rw [h']; rfl
    · rw [h']; rfl
    · exact (h a ha).elim
  have hex (i : ℕ) : ∃ m > i, ∃ a, y m ∈ cone (base (y i) ++ [a]) := by
    by_contra! hn
    have hb (m : ℕ) (hm : i ≤ m) : base (y m) = base (y i) := by
      rcases hm.eq_or_lt with rfl | hm
      · rfl
      · exact hbase (hDc (hlater hm)) (hn m hm)
    have hstep (m : ℕ) (hm : i ≤ m) {n : ℕ} (hmn : m < n) : height (y n) ≤ height (y m) := by
      have hl := hlater hmn
      have hg' := hg m
      have hbm := hb m hm
      cases h : y m with
      | node t => exact le_top
      | branch c => exact (hnb m c h).elim
      | stop t l =>
        rw [h] at hg' hbm
        rcases hg'.1 hl with ⟨k, hk, he⟩ | ⟨a, -, ha⟩
        · rw [he]
          exact WithTop.coe_le_coe.mpr hk
        · exact (hn n (hm.trans_lt hmn) a (hbm ▸ ha)).elim
    obtain ⟨_, ⟨k, hk, rfl⟩, hmin⟩ := (wellFounded_lt (α := WithTop I)).has_min
      ((fun m ↦ height (y m)) '' Ici i) ⟨_, i, mem_Ici.mpr le_rfl, rfl⟩
    refine hconst ⟨k, fun n hkn ↦ ?_⟩
    rcases hkn.eq_or_lt with rfl | hkn
    · rfl
    have he : height (y n) = height (y k) := le_antisymm (hstep k hk hkn)
      (not_lt.mp (hmin _ ⟨n, (mem_Ici.mp hk).trans hkn.le, rfl⟩))
    have hbn := (hb n ((mem_Ici.mp hk).trans hkn.le)).trans (hb k hk).symm
    cases h : y n with
    | branch c => exact (hnb n c h).elim
    | node t =>
      cases h' : y k with
      | branch c => exact (hnb k c h').elim
      | node s => rw [h, h'] at hbn; exact congrArg node hbn
      | stop s l => rw [h, h'] at he; exact (WithTop.top_ne_coe he).elim
    | stop t l =>
      cases h' : y k with
      | branch c => exact (hnb k c h').elim
      | node s => rw [h, h'] at he; exact (WithTop.coe_ne_top he).elim
      | stop s m =>
        rw [h, h'] at he hbn
        exact congrArg₂ stop hbn (WithTop.coe_injective he)
  have hnext (i : ℕ) : ∃ m > i, ∃ a, y m ∈ cone (base (y i) ++ [a]) ∧
      cone (base (y i) ++ [a]) ⊆ U i := by
    let m := Nat.find (hex i)
    obtain ⟨hm, a, ha⟩ := Nat.find_spec (hex i)
    refine ⟨m, hm, a, ha, ?_⟩
    obtain ⟨p, hp⟩ : ∃ p, m = p + 1 := Nat.exists_eq_succ_of_ne_zero (by omega)
    have hip : i ≤ p := by omega
    have hbp : base (y p) = base (y i) := by
      rcases hip.eq_or_lt with rfl | hip
      · rfl
      · refine hbase (hDc (hlater hip)) fun b hb ↦ ?_
        exact Nat.find_min (hex i) (show p < Nat.find (hex i) by omega) ⟨hip, b, hb⟩
    have h := hwhole (n := p) (a := a) (hlater (show p < m by omega)) (by rw [hbp]; exact ha)
    rw [hbp] at h
    exact h.trans ((hDU p).trans (hanti hip))
  choose f hf a ha haU using hnext
  let i (n : ℕ) : ℕ := f^[n] 0
  have hi (n : ℕ) : i (n + 1) = f (i n) := Function.iterate_succ_apply' f n 0
  have him : StrictMono i := strictMono_nat_of_lt_succ fun n ↦ hi n ▸ hf (i n)
  let s (n : ℕ) : List I := base (y (i n))
  have hs (n : ℕ) : s n ++ [a (i n)] <+: s (n + 1) := by
    have h := ha (i n)
    rw [← hi] at h
    cases h' : y (i (n + 1)) with
    | branch c => exact (hnb _ c h').elim
    | node t => simp only [s, h', base]; rw [h'] at h; exact node_mem_cone.mp h
    | stop t l => simp only [s, h', base]; rw [h'] at h; exact stop_mem_cone.mp h
  have hsm {m n : ℕ} (h : m ≤ n) : s m <+: s n := by
    induction n, h using Nat.le_induction with
    | base => exact List.prefix_rfl
    | succ n _ ih => exact ih.trans ((List.prefix_append _ _).trans (hs n))
  have hlen (n : ℕ) : n ≤ (s n).length := by
    induction n with
    | zero => exact Nat.zero_le _
    | succ n ih =>
      have := (hs n).length_le
      simp only [List.length_append, List.length_singleton] at this
      omega
  let c (n : ℕ) : I := (s (n + 1))[n]'(hlen (n + 1))
  have hc (n : ℕ) : branch c ∈ cone (s n) := fun k hk ↦ by
    refine congrArg some ?_
    rcases le_total n (k + 1) with h | h
    · exact ((hsm h).getElem hk).symm
    · exact (hsm h).getElem (hlen (k + 1))
  refine ⟨branch c, fun n ↦ hanti (him.id_le n) (haU (i n) (cone_mono (hs n) (hc (n + 1))))⟩

/-- Replies in the strong Choquet game on the one-point compactification. -/
def Reply (x : OnePoint IntervalTree) (_ V : Set (OnePoint IntervalTree)) : Prop :=
  ∀ y : IntervalTree, x = y → ∃ D, V = (↑) '' D ∧ Good y D

theorem reply_step (x : OnePoint IntervalTree) (U : Set (OnePoint IntervalTree)) (hU : U ∈ 𝓝 x) :
    ∃ V ∈ 𝓝 x, V ⊆ U ∧ Reply x U V := by
  induction x with
  | infty => exact ⟨U, hU, Subset.rfl, fun y h ↦ (OnePoint.infty_ne_coe y h).elim⟩
  | coe y =>
    obtain ⟨W, hWU, hW, hy⟩ := mem_nhds_iff.mp hU
    obtain ⟨D, hD, hyD, hDW, hg⟩ := exists_good (hW.preimage OnePoint.continuous_coe) hy
    refine ⟨(↑) '' D, (OnePoint.isOpen_image_coe.mpr hD).mem_nhds (mem_image_of_mem _ hyD),
      (image_subset_iff.mpr hDW).trans hWU, fun z hz ↦ ?_⟩
    obtain rfl := OnePoint.coe_injective hz
    exact ⟨D, rfl, hg⟩

theorem reply_win (x : ℕ → OnePoint IntervalTree) (U : ℕ → Set (OnePoint IntervalTree))
    (hU : ∀ n, U n ∈ 𝓝 (x n)) (hanti : Antitone U)
    (h : ∀ n, ∃ V ∈ 𝓝 (x n), V ⊆ U n ∧ Reply (x n) (U n) V ∧ U (n + 1) ⊆ V) :
    ∃ y, ∀ n, y ∈ U n := by
  by_cases hx : ∀ n, x n = OnePoint.infty
  · exact ⟨OnePoint.infty, fun n ↦ hx n ▸ mem_of_mem_nhds (hU n)⟩
  push Not at hx
  obtain ⟨k, hk⟩ := hx
  have hsub : U (k + 1) ⊆ range ((↑) : IntervalTree → OnePoint IntervalTree) := by
    obtain ⟨y, hy⟩ := OnePoint.ne_infty_iff_exists.mp hk
    obtain ⟨V, -, -, hR, hV⟩ := h k
    obtain ⟨D, rfl, -⟩ := hR y hy.symm
    exact hV.trans (image_subset_range _ _)
  have hx (i : ℕ) : ∃ y : IntervalTree, ↑y = x (k + i) := by
    cases i with
    | zero => exact OnePoint.ne_infty_iff_exists.mp hk
    | succ i => exact hsub (hanti (by omega : k + 1 ≤ k + (i + 1)) (mem_of_mem_nhds (hU _)))
  choose y hy using hx
  obtain ⟨z, hz⟩ := exists_common (y := y) (U := fun i ↦ (↑) ⁻¹' U (k + i))
    (fun i ↦ by
      change (y i : OnePoint IntervalTree) ∈ U (k + i)
      rw [hy]
      exact mem_of_mem_nhds (hU _))
    (fun a b hab ↦ preimage_mono (hanti (by omega))) fun i ↦ by
      obtain ⟨V, -, hVU, hR, hV⟩ := h (k + i)
      obtain ⟨D, rfl, hg⟩ := hR (y i) (hy i).symm
      exact ⟨D, image_subset_iff.mp hVU, hg, fun w hw ↦
        OnePoint.coe_injective.mem_set_image.mp (hV hw)⟩
  exact ⟨z, fun n ↦ hanti (by omega : n ≤ k + n) (hz n)⟩

/-! ### P-points -/

/-- Countably many neighbourhoods of a finite sequence have a common neighbourhood. -/
theorem countableInterFilter_node (t : List I) : CountableInterFilter (𝓝 (node t)) := by
  refine ⟨fun S hS h ↦ ?_⟩
  have hb (s : S) : ∃ b, up t b ⊆ s.val := by
    obtain ⟨W, hW, hWo, ht⟩ := mem_nhds_iff.mp (h s s.property)
    obtain ⟨b, hb⟩ := hWo.1 t ht
    exact ⟨b, hb.trans hW⟩
  choose b hb using hb
  have := hS.to_subtype
  obtain ⟨d, hd⟩ := OrdinalCombinatorics.exists_bound_of_countable (countable_range b)
  refine mem_of_superset ((isOpen_up t d).mem_nhds (mem_insert _ _)) fun x hx s hs ↦
    hb ⟨s, hs⟩ (insert_subset_insert (block_mono ?_ ?_) hx) <;>
  exact Ioi_subset_Ioi (mem_Iio.mp (hd (mem_range_self _))).le

theorem countableInterFilter_branch (c : ℕ → I) : CountableInterFilter (𝓝 (branch c)) := by
  rw [isOpen_singleton_iff_nhds_eq_pure _ |>.mp (isOpen_branch c), ← principal_singleton]
  infer_instance

end IntervalTree

end TopologyByExample

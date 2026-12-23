/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Pieces
import Mathlib.Tactic.Common

/-!
# Families of perfect trees and predense sets of tuples

We consider sets of perfect trees of finite binary sequences which are closed under restriction to
the nodes comparable with a given node. The tuples of members of such a set, almost all of whose
entries are the full tree, are ordered by inclusion of the entries. A sequence of tuples is predense
if each tuple is compatible with one of its rows. A point determines sections of such sequences.

The construction follows notes in this repository by Codex (OpenAI's AI model) under the direction
of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.EightModels

open PartitionTight

variable {T R : Set Str} {s t u : Str} {𝒥 : Set (Set Str)}

/-! ### Finite sequences -/

/-- One of the two sequences is an initial segment of the other. -/
def Comparable (s t : Str) : Prop := s <+: t ∨ t <+: s

theorem Comparable.symm (h : Comparable s t) : Comparable t s := Or.symm h

theorem Comparable.of_prefix (h : Comparable s t) (hu : u <+: s) : Comparable u t :=
  h.elim (fun h ↦ .inl (hu.trans h)) fun h ↦ List.prefix_or_prefix_of_prefix hu h

theorem Comparable.prefix_of_length (h : Comparable s t) (hl : s.length ≤ t.length) : s <+: t :=
  h.elim id fun h ↦ (h.eq_of_length_le hl) ▸ List.prefix_rfl

theorem comparable_of_prefix (hs : s <+: u) (ht : t <+: u) : Comparable s t :=
  List.prefix_or_prefix_of_prefix hs ht

/-- A sequence which is comparable with both extensions of `s` is an initial segment of `s`. -/
theorem prefix_of_comparable_append (h : Comparable t (s ++ [false]))
    (h' : Comparable t (s ++ [true])) : t <+: s := by
  have hs (b : Bool) : s <+: s ++ [b] := List.prefix_append _ _
  rcases Nat.lt_or_ge s.length t.length with hl | hl
  · have h₁ := h.symm.prefix_of_length (by simpa [Nat.succ_le_iff] using hl)
    have h₂ := h'.symm.prefix_of_length (by simpa [Nat.succ_le_iff] using hl)
    have := (List.prefix_of_prefix_length_le h₁ h₂ (by simp)).eq_of_length (by simp)
    simp at this
  · exact (h.symm.of_prefix (hs _)).symm.prefix_of_length hl

theorem not_comparable_mono {s' t' : Str} (h : ¬ Comparable s t) (hs : s <+: s') (ht : t <+: t') :
    ¬ Comparable s' t' := fun h' ↦ h ((h'.of_prefix hs).symm.of_prefix ht).symm

/-- Two incomparable sequences branch after their longest common initial segment. -/
theorem exists_branching (hc : ¬ Comparable t s) :
    ∃ (c : Str) (a b : Bool), a ≠ b ∧ c ++ [a] <+: t ∧ c ++ [b] <+: s := by
  induction t generalizing s with
  | nil => exact (hc (.inl List.nil_prefix)).elim
  | cons a t ih =>
    cases s with
    | nil => exact (hc (.inr List.nil_prefix)).elim
    | cons b s =>
      by_cases hab : a = b
      · subst hab
        obtain ⟨c, a', b', h, h₁, h₂⟩ := ih (s := s) fun h ↦ hc (h.imp
          (fun h ↦ (List.prefix_cons_inj a).mpr h) fun h ↦ (List.prefix_cons_inj a).mpr h)
        exact ⟨a :: c, a', b', h, (List.prefix_cons_inj a).mpr h₁,
          (List.prefix_cons_inj a).mpr h₂⟩
      · exact ⟨[], a, b, hab, by simp, by simp⟩

/-- Above a common initial segment of incomparable elements there is a splitting node. -/
theorem exists_split_of_not_comparable {S : Set Str} (hS : ∀ t ∈ S, ∀ s, s <+: t → s ∈ S)
    (hs : s ∈ S) (ht : t ∈ S) (hc : ¬ Comparable t s) (hus : u <+: s) (hut : u <+: t) :
    ∃ c, u <+: c ∧ c ++ [false] ∈ S ∧ c ++ [true] ∈ S := by
  obtain ⟨c, a, b, hab, hct, hcs⟩ := exists_branching hc
  have ha := hS _ ht _ hct
  have hb := hS _ hs _ hcs
  have h₁ := comparable_of_prefix hut hct
  have h₂ := comparable_of_prefix hus hcs
  cases a <;> cases b <;> simp only [ne_eq, not_true_eq_false] at hab
  · exact ⟨c, prefix_of_comparable_append h₁ h₂, ha, hb⟩
  · exact ⟨c, prefix_of_comparable_append h₂ h₁, hb, ha⟩

/-! ### Perfect trees -/

/-- A nonempty set of finite binary sequences which is closed under initial segments and has two
incomparable elements above each of its elements. -/
structure IsPerfect (T : Set Str) : Prop where
  nil : [] ∈ T
  closed : ∀ t ∈ T, ∀ s, s <+: t → s ∈ T
  split : ∀ t ∈ T, ∃ s, t <+: s ∧ s ++ [false] ∈ T ∧ s ++ [true] ∈ T

/-- The elements of `T` which are comparable with `s`. -/
def below (T : Set Str) (s : Str) : Set Str := {t | t ∈ T ∧ Comparable t s}

/-- The least splitting node of `T`. -/
def IsStem (T : Set Str) (s : Str) : Prop :=
  s ++ [false] ∈ T ∧ s ++ [true] ∈ T ∧ ∀ t ∈ T, Comparable t s

theorem isPerfect_univ : IsPerfect Set.univ :=
  ⟨trivial, fun _ _ _ _ ↦ trivial, fun t _ ↦ ⟨t, List.prefix_rfl, trivial, trivial⟩⟩

theorem below_subset : below T s ⊆ T := fun _ h ↦ h.1

theorem below_mono (h : R ⊆ T) : below R s ⊆ below T s := fun _ ht ↦ ⟨h ht.1, ht.2⟩

theorem below_nil : below T [] = T :=
  Set.ext fun _ ↦ ⟨And.left, fun h ↦ ⟨h, .inr List.nil_prefix⟩⟩

theorem below_below (h : s <+: t) : below (below T s) t = below T t := by
  ext u
  refine ⟨fun hu ↦ ⟨hu.1.1, hu.2⟩, fun hu ↦ ⟨⟨hu.1, ?_⟩, hu.2⟩⟩
  exact (hu.2.symm.of_prefix h).symm

theorem below_below_of_prefix (h : t <+: s) : below (below T s) t = below T s := by
  ext u
  exact ⟨And.left, fun hu ↦ ⟨hu, (hu.2.symm.of_prefix h).symm⟩⟩

namespace IsPerfect

theorem below (h : IsPerfect T) (hs : s ∈ T) : IsPerfect (below T s) := by
  refine ⟨⟨h.nil, .inl List.nil_prefix⟩, fun t ht u hu ↦ ⟨h.closed t ht.1 u hu,
    ht.2.of_prefix hu⟩, fun t ht ↦ ?_⟩
  obtain ⟨v, hv, h₀, h₁⟩ : ∃ v, (t <+: v ∧ s <+: v) ∧ v ++ [false] ∈ T ∧ v ++ [true] ∈ T := by
    rcases ht.2 with hts | hst
    · obtain ⟨v, hv, h⟩ := h.split s hs
      exact ⟨v, ⟨hts.trans hv, hv⟩, h⟩
    · obtain ⟨v, hv, h⟩ := h.split t ht.1
      exact ⟨v, ⟨hv, hst.trans hv⟩, h⟩
  exact ⟨v, hv.1, ⟨h₀, .inr (hv.2.trans (List.prefix_append _ _))⟩,
    ⟨h₁, .inr (hv.2.trans (List.prefix_append _ _))⟩⟩

/-- Every node has extensions of every length. -/
theorem exists_length (h : IsPerfect T) (hs : s ∈ T) (n : ℕ) :
    ∃ t ∈ T, s <+: t ∧ n ≤ t.length := by
  induction n with
  | zero => exact ⟨s, hs, List.prefix_rfl, Nat.zero_le _⟩
  | succ n ih =>
    obtain ⟨t, ht, hst, hn⟩ := ih
    obtain ⟨v, hv, h₀, -⟩ := h.split t ht
    refine ⟨_, h₀, hst.trans (hv.trans (List.prefix_append _ _)), ?_⟩
    have := hv.length_le
    simp only [List.length_append, List.length_singleton]
    omega

/-- Every perfect tree has a stem. -/
theorem exists_isStem (h : IsPerfect T) : ∃ s, IsStem T s := by
  classical
  have hex : ∃ n, ∃ s : Str, s.length = n ∧ s ++ [false] ∈ T ∧ s ++ [true] ∈ T := by
    obtain ⟨s, -, h⟩ := h.split [] h.nil
    exact ⟨_, s, rfl, h⟩
  obtain ⟨s, hs, h₀, h₁⟩ := Nat.find_spec hex
  refine ⟨s, h₀, h₁, fun t ht ↦ ?_⟩
  -- the longest common initial segment splits
  by_contra hc
  obtain ⟨c, a, b, hab, hct, hcs⟩ := exists_branching hc
  have hs' : s ∈ T := h.closed _ h₀ _ (List.prefix_append _ _)
  have ha := h.closed _ ht _ hct
  have hb := h.closed _ hs' _ hcs
  have hlt : c.length < Nat.find hex := by
    rw [← hs]
    have := hcs.length_le
    simp only [List.length_append, List.length_singleton] at this
    omega
  refine Nat.find_min hex hlt ⟨c, rfl, ?_⟩
  cases a <;> cases b <;> simp_all

end IsPerfect

namespace IsStem

theorem mem (hT : IsPerfect T) (h : IsStem T s) : s ∈ T :=
  hT.closed _ h.1 _ (List.prefix_append _ _)

/-- A perfect subtree contains the stem. -/
theorem mem_of_subset (h : IsStem T s) (hR : IsPerfect R) (hRT : R ⊆ T) : s ∈ R := by
  obtain ⟨t, ht, -, hl⟩ := hR.exists_length hR.nil s.length
  exact hR.closed t ht s ((h.2.2 t (hRT ht)).symm.prefix_of_length hl)

/-- Stems of subtrees are longer. -/
theorem le (h : IsStem T s) (h' : IsStem R t) (hRT : R ⊆ T) : s <+: t := by
  have h₀ := h.2.2 _ (hRT h'.1)
  have h₁ := h.2.2 _ (hRT h'.2.1)
  exact prefix_of_comparable_append h₀.symm h₁.symm

theorem unique (h : IsStem T s) (h' : IsStem T t) : s = t :=
  (h.le h' subset_rfl).eq_of_length_le (h'.le h subset_rfl).length_le

/-- Nodes which are not longer than the stem are initial segments of it. -/
theorem prefix_of_length (h : IsStem T s) (ht : t ∈ T) (hl : t.length ≤ s.length) : t <+: s :=
  (h.2.2 t ht).prefix_of_length hl

end IsStem

/-- The stem of the restriction to the nodes comparable with `s` extends `s`. -/
theorem IsStem.prefix_of_below (h : IsStem (below T s) t) : s <+: t :=
  prefix_of_comparable_append h.1.2.symm h.2.1.2.symm

/-! ### Admissible families -/

/-- A family of perfect trees which contains the full tree and is closed under restrictions. -/
structure IsAdmissible (𝒥 : Set (Set Str)) : Prop where
  perfect : ∀ T ∈ 𝒥, IsPerfect T
  full : Set.univ ∈ 𝒥
  below : ∀ T ∈ 𝒥, ∀ s ∈ T, below T s ∈ 𝒥

/-- Two trees have a common subtree in the family. -/
def Compat (𝒥 : Set (Set Str)) (S T : Set Str) : Prop := ∃ R ∈ 𝒥, R ⊆ S ∧ R ⊆ T

theorem Compat.mono {𝒥' : Set (Set Str)} {S S' T' : Set Str} (h : Compat 𝒥 S T) (h𝒥 : 𝒥 ⊆ 𝒥')
    (hS : S ⊆ S') (hT : T ⊆ T') : Compat 𝒥' S' T' :=
  let ⟨R, hR, h₁, h₂⟩ := h
  ⟨R, h𝒥 hR, h₁.trans hS, h₂.trans hT⟩

/-- Almost all entries are the full tree. -/
def Finitary (p : ℕ → Set Str) : Prop := ∃ l, ∀ i, l ≤ i → p i = Set.univ

/-- A sequence of tuples of sets of finite sequences. -/
abbrev Family := ℕ → ℕ → Set Str

/-- Every tuple of members of `𝒥` is compatible with a row of `A`. -/
def Predense (𝒥 : Set (Set Str)) (A : Family) : Prop :=
  ∀ p : ℕ → Set Str, (∀ i, p i ∈ 𝒥) → Finitary p → ∃ k, ∀ i, Compat 𝒥 (p i) (A k i)

open Classical in
/-- The section of `A` at the coordinate `i` given by the point `x`. The entry `i` of a row becomes
the full tree if `x` is a branch of it, and otherwise the row is deleted by making the entry
empty. -/
noncomputable def sect (A : Family) (i : ℕ) (x : ℕ → Bool) : Family := fun k j ↦
  if j = i then {_t | InBody (A k i) x} else A k j

theorem mem_sect {A : Family} {i k j : ℕ} {x : ℕ → Bool} :
    t ∈ sect A i x k j ↔ (j = i ∧ InBody (A k i) x) ∨ (j ≠ i ∧ t ∈ A k j) := by
  unfold sect
  split_ifs with h <;> simp [h]

/-! ### Points -/

theorem seg_mem {S : Set Str} {x : ℕ → Bool} {n : ℕ} (h : InBody S x) (hs : s <+: seg x n) :
    s ∈ S := by
  rw [eq_seg hs]
  exact h _

/-- A point through stems of trees of unbounded length. -/
theorem exists_point {σ : ℕ → Str} (h : ∀ n, σ n <+: σ (n + 1)) (hl : ∀ n, n < (σ n).length) :
    ∃ x : ℕ → Bool, ∀ n, seg x (σ n).length = σ n := by
  have hm {m n : ℕ} (hmn : m ≤ n) : σ m <+: σ n := by
    induction n, hmn using Nat.le_induction with
    | base => exact List.prefix_rfl
    | succ n _ ih => exact ih.trans (h n)
  refine ⟨fun n ↦ (σ n)[n]'(hl n), fun n ↦ List.ext_getElem (by simp) fun i h₁ h₂ ↦ ?_⟩
  simp only [seg, List.getElem_map, List.getElem_range]
  rcases le_total i n with hin | hin
  · exact (hm hin).getElem (hl i)
  · exact ((hm hin).getElem h₂).symm

end TopologyByExample.Forcing.EightModels

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Computability.Primrec.List

/-!
# Closed sets which avoid countably many closed sets

Closed subsets of the Cantor space are given by sets of finite binary sequences: the body of such a
set consists of the points all of whose initial segments belong to it. Given countably many closed
sets and a sequence of bounds, we construct countably many pairwise disjoint closed sets which are
disjoint from the given ones. They contain every point outside the given sets for which, with
finitely many exceptions, an initial segment with code within the bound witnesses that the point
does not belong to the corresponding set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.PartitionTight

open Encodable

/-- Finite binary sequences. -/
abbrev Str := List Bool

/-- The initial segment of a point of the Cantor space. -/
def seg (x : ℕ → Bool) (k : ℕ) : Str := (List.range k).map x

/-- All initial segments of the point belong to the set. -/
def InBody (T : Set Str) (x : ℕ → Bool) : Prop := ∀ k, seg x k ∈ T

/-- The initial segment with index `k` has length `k`. -/
@[simp] theorem length_seg (x : ℕ → Bool) (k : ℕ) : (seg x k).length = k := by simp [seg]

/-- Initial segments of a point are increasing. -/
theorem seg_prefix (x : ℕ → Bool) {k l : ℕ} (h : k ≤ l) : seg x k <+: seg x l := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le h
  exact ⟨_, by rw [seg, seg, List.range_add, List.map_append]⟩

/-- An initial segment of an initial segment of a point is an initial segment. -/
theorem eq_seg {x : ℕ → Bool} {k : ℕ} {s : Str} (h : s <+: seg x k) : s = seg x s.length := by
  have hl : s.length ≤ k := by simpa using h.length_le
  exact (List.prefix_of_prefix_length_le h (seg_prefix x hl) (by simp)).eq_of_length (by simp)

/-- A binary sequence is not longer than its code. -/
theorem length_le_encode (s : Str) : s.length ≤ encode s := by
  induction s with
  | nil => exact Nat.zero_le _
  | cons a s ih =>
    rw [encode_list_cons, List.length_cons]
    exact Nat.succ_le_succ (ih.trans (Nat.right_le_pair _ _))

variable {c : ℕ → Set Str} {β : ℕ → ℕ → Prop} {B : ℕ → ℕ} {x : ℕ → Bool} {m n n' : ℕ}
  {s t σ σ' : Str}

/-- An initial segment of `s` with code within the bound is outside the set `m`. Here `β` is the
graph of the sequence of bounds. -/
def Early (c : ℕ → Set Str) (β : ℕ → ℕ → Prop) (m : ℕ) (s : Str) : Prop :=
  ∃ t b, β m b ∧ t <+: s ∧ encode t ≤ b ∧ t ∉ c m

/-- Every point above `σ` avoids the first `n` sets, but the last one not within the bound. -/
def Valid (c : ℕ → Set Str) (β : ℕ → ℕ → Prop) (n : ℕ) (σ : Str) : Prop :=
  (∀ m, m < n → ∃ t, t <+: σ ∧ t ∉ c m) ∧
    ∀ m, n = m + 1 → ∃ b, β m b ∧ b ≤ σ.length ∧ ¬ Early c β m σ

/-- The sequence `σ` is minimal with this property. -/
def Start (c : ℕ → Set Str) (β : ℕ → ℕ → Prop) (n : ℕ) (σ : Str) : Prop :=
  Valid c β n σ ∧ ∀ τ : Str, τ <+: σ → Valid c β n τ → τ = σ

/-- The closed set of the points above `σ` which avoid all sets from `n` on within the bounds. -/
def Piece (c : ℕ → Set Str) (β : ℕ → ℕ → Prop) (n : ℕ) (σ : Str) : Set Str :=
  {s | Start c β n σ ∧ (s <+: σ ∨ σ <+: s) ∧
    ∀ m b, n ≤ m → β m b → b ≤ s.length → Early c β m s}

/-- The point avoids the set `m` within the bound. -/
def EarlyAt (c : ℕ → Set Str) (B : ℕ → ℕ) (m : ℕ) (x : ℕ → Bool) : Prop :=
  ∃ k, encode (seg x k) ≤ B m ∧ seg x k ∉ c m

/-- Avoiding a set within the bound is decided by a long initial segment. -/
theorem early_seg (hβ : ∀ m b, β m b ↔ b = B m) {k : ℕ} (hk : B m ≤ k) :
    Early c β m (seg x k) ↔ EarlyAt c B m x := by
  constructor
  · rintro ⟨t, b, hb, ht, he, hc⟩
    obtain rfl := (hβ m b).mp hb
    rw [eq_seg ht] at he hc
    exact ⟨_, he, hc⟩
  · rintro ⟨l, he, hc⟩
    have hl : l ≤ B m := by simpa using (length_le_encode (seg x l)).trans he
    exact ⟨_, _, (hβ m _).mpr rfl, seg_prefix x (hl.trans hk), he, hc⟩

/-- The points in a piece. -/
theorem inBody_piece (hβ : ∀ m b, β m b ↔ b = B m) : InBody (Piece c β n σ) x ↔
    Start c β n σ ∧ σ = seg x σ.length ∧ ∀ m, n ≤ m → EarlyAt c B m x := by
  constructor
  · intro h
    refine ⟨(h 0).1, ?_, fun m hm ↦ ?_⟩
    · rcases (h σ.length).2.1 with h | h
      · exact (h.eq_of_length (by simp)).symm
      · exact h.eq_of_length (by simp)
    · exact (early_seg hβ le_rfl).mp ((h (B m)).2.2 m _ hm ((hβ m _).mpr rfl) (by simp))
  · rintro ⟨h, hσ, hx⟩ k
    refine ⟨h, ?_, fun m b hm hb hk ↦ ?_⟩
    · rw [hσ]
      exact (le_total k σ.length).imp (seg_prefix x) (seg_prefix x)
    · obtain rfl := (hβ m b).mp hb
      exact (early_seg hβ (by simpa using hk)).mpr (hx m hm)

/-- The pieces avoid the given sets. -/
theorem InBody.avoid (hβ : ∀ m b, β m b ↔ b = B m) (h : InBody (Piece c β n σ) x) (m : ℕ) :
    ¬ InBody (c m) x := by
  obtain ⟨h, hσ, hx⟩ := (inBody_piece hβ).mp h
  intro hc
  rcases Nat.lt_or_ge m n with hm | hm
  · obtain ⟨t, ht, htc⟩ := h.1.1 m hm
    rw [hσ] at ht
    exact htc (eq_seg ht ▸ hc _)
  · obtain ⟨k, -, hk⟩ := hx m hm
    exact hk (hc k)

/-- Different pieces are disjoint. -/
theorem InBody.unique (hβ : ∀ m b, β m b ↔ b = B m) (h : InBody (Piece c β n σ) x)
    (h' : InBody (Piece c β n' σ') x) : n = n' ∧ σ = σ' := by
  have key {n n' σ σ'} (h : InBody (Piece c β n σ) x) (h' : InBody (Piece c β n' σ') x) :
      n' ≤ n := by
    by_contra! hlt
    obtain ⟨m, rfl⟩ : ∃ m, n' = m + 1 := ⟨n' - 1, by omega⟩
    obtain ⟨-, -, hx⟩ := (inBody_piece hβ).mp h
    obtain ⟨h', hσ, -⟩ := (inBody_piece hβ).mp h'
    obtain ⟨b, hb, hl, hn⟩ := h'.1.2 m rfl
    obtain rfl := (hβ m b).mp hb
    rw [hσ] at hn
    exact hn ((early_seg hβ hl).mpr (hx m (by omega)))
  obtain rfl := le_antisymm (key h' h) (key h h')
  obtain ⟨h, hσ, -⟩ := (inBody_piece hβ).mp h
  obtain ⟨h', hσ', -⟩ := (inBody_piece hβ).mp h'
  refine ⟨rfl, ?_⟩
  rcases le_total σ.length σ'.length with hl | hl
  · exact h'.2 _ (hσ ▸ hσ' ▸ by simpa using seg_prefix x hl) h.1
  · exact (h.2 _ (hσ ▸ hσ' ▸ by simpa using seg_prefix x hl) h'.1).symm

/-- A point outside the given sets, which avoids almost all of them within the bounds, belongs to a
piece. -/
theorem exists_inBody (hβ : ∀ m b, β m b ↔ b = B m) (hc : ∀ m, ¬ InBody (c m) x) {n₀ : ℕ}
    (hx : ∀ m, n₀ ≤ m → EarlyAt c B m x) : ∃ n σ, InBody (Piece c β n σ) x := by
  classical
  have hex : ∃ n, ∀ m, n ≤ m → EarlyAt c B m x := ⟨n₀, hx⟩
  let n := Nat.find hex
  have hn : ∀ m, n ≤ m → EarlyAt c B m x := Nat.find_spec hex
  have hlast (m : ℕ) (hm : n = m + 1) : ¬ EarlyAt c B m x := fun h ↦
    Nat.find_min hex (show m < n by omega) fun l hl ↦ by
      rcases Nat.eq_or_lt_of_le hl with rfl | hl
      · exact h
      · exact hn l (by omega)
  have hc' (m : ℕ) : ∃ k, seg x k ∉ c m := not_forall.mp (hc m)
  choose g hg using hc'
  have hval : ∃ k, Valid c β n (seg x k) := by
    refine ⟨(Finset.range n).sup g + B (n - 1), fun m hm ↦ ⟨_, seg_prefix x ?_, hg m⟩,
      fun m hm ↦ ⟨_, (hβ m _).mpr rfl, ?_, fun h ↦ ?_⟩⟩
    · exact (Finset.le_sup (f := g) (Finset.mem_range.mpr hm)).trans (Nat.le_add_right _ _)
    · simp [hm]
    · exact hlast m hm ((early_seg hβ (by simp [hm])).mp h)
  refine ⟨n, seg x (Nat.find hval), (inBody_piece hβ).mpr
    ⟨⟨Nat.find_spec hval, fun τ hτ h ↦ ?_⟩, by simp, hn⟩⟩
  have hl := hτ.length_le
  rw [eq_seg hτ] at h ⊢
  rw [le_antisymm (by simpa using hl) (Nat.find_min' hval h)]

/-- The pieces are closed under initial segments. -/
theorem Piece.prefix (hβ : ∀ m b, β m b ↔ b = B m) (h : s ∈ Piece c β n σ) (ht : t <+: s) :
    t ∈ Piece c β n σ := by
  obtain ⟨h₁, h₂, h₃⟩ := h
  refine ⟨h₁, ?_, fun m b hm hb hbt ↦ ?_⟩
  · rcases h₂ with h | h
    · exact .inl (ht.trans h)
    · exact List.prefix_or_prefix_of_prefix ht h
  · obtain ⟨u, b', hb', hu, he, hc⟩ := h₃ m b hm hb (hbt.trans ht.length_le)
    obtain rfl := (hβ m b).mp hb
    obtain rfl := (hβ m b').mp hb'
    exact ⟨u, _, hb, List.prefix_of_prefix_length_le hu ht
      ((length_le_encode u).trans (he.trans hbt)), he, hc⟩

/-! ### Eventually vanishing points -/

/-- The initial segments of the point which extends `σ` by zeros. -/
def PointTree (σ : Str) : Set Str := 
  {s | ∀ (j : ℕ) (b : Bool), s[j]? = some b → b = (σ[j]?).getD false}

/-- The point which extends `σ` by zeros. -/
def point (σ : Str) (j : ℕ) : Bool := (σ[j]?).getD false

/-- The tree of a point consists of its initial segments. -/
theorem mem_pointTree : s ∈ PointTree σ ↔ s = seg (point σ) s.length := by
  constructor
  · intro h
    refine List.ext_getElem? fun j ↦ ?_
    by_cases hj : j < s.length
    · rw [List.getElem?_eq_getElem hj, h j _ (List.getElem?_eq_getElem hj)]
      simp [seg, hj, point]
    · rw [List.getElem?_eq_none (by omega), List.getElem?_eq_none (by simpa using hj)]
  · intro h j b hb
    have hj := (List.getElem?_eq_some_iff.mp hb).1
    rw [h] at hb
    simpa [seg, hj, point, eq_comm] using hb

/-- The tree of a point is closed under initial segments. -/
theorem PointTree.prefix (h : s ∈ PointTree σ) (ht : t <+: s) : t ∈ PointTree σ := by
  rw [mem_pointTree] at h ⊢
  rw [h] at ht
  exact eq_seg ht

/-- The tree of a point has only this point in its body. -/
theorem inBody_pointTree : InBody (PointTree σ) x ↔ x = point σ := by
  constructor
  · intro h
    funext j
    have := h (j + 1) j (x j) (by simp [seg])
    exact this
  · rintro rfl k
    exact mem_pointTree.mpr (by simp)

/-- The point which extends `σ` by zeros lies above `σ`. -/
theorem seg_point (σ : Str) : seg (point σ) σ.length = σ :=
  (mem_pointTree.mp fun j b h ↦ by simp [h]).symm

end TopologyByExample.Forcing.PartitionTight

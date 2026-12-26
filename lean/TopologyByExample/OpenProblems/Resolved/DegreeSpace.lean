/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeTools

/-!
# A zero-dimensional space on a tree with a base consisting of few discrete families

Let `Ω` and `J` be sets. The space `Pt Ω J` consists of

* the points `pt s d`, where `s` is a finite sequence in `J` and `d` consists of a point `d.x` of
  `Ω` and functions `d.a : J → ℕ` and `d.b, d.n : Ω → ℕ`;
* the isolated points `ed s j d d'`, which one may see as edges from `pt s d` to
  `pt (s ⌢ j) d'`;
* the infinite sequences `en e` in `J`.

A neighbourhood of `pt s d` contains the edges starting there on which `d.a` and `d.b` are large,
and the edges ending there on which `d.n` is large. A neighbourhood of `en e` contains everything
beyond an initial segment of `e`. The space is Tychonoff, and it has a base which is the union of
at most `max ℵ₀ #Ω` discrete families.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.DegreeSpace

open TreeTools

/-- The coordinates of a point at a node. -/
structure Data (Ω J : Type) where
  /-- The position. -/
  x : Ω
  /-- The weights of the directions. -/
  a : J → ℕ
  /-- The weights of the positions of the successors. -/
  b : Ω → ℕ
  /-- The weights of the positions of the predecessors. -/
  n : Ω → ℕ

/-- The points of the space. Finite sequences have their last term in front. -/
inductive Pt (Ω J : Type) : Type
  /-- The points at the node `s`. -/
  | pt (s : List J) (d : Data Ω J)
  /-- The isolated points between the nodes `s` and `s ⌢ j`. -/
  | ed (s : List J) (j : J) (d d' : Data Ω J)
  /-- The infinite sequences. -/
  | en (e : ℕ → J)

open Pt

variable {Ω J : Type}

/-- The basic neighbourhoods of the points at the nodes. -/
@[expose] def N (k : ℕ) (s : List J) (d : Data Ω J) : Set (Pt Ω J) := {z | match z with
  | pt t d' => t = s ∧ d' = d
  | ed t j d₁ d₂ => (t = s ∧ d₁ = d ∧ k ≤ d.a j ∧ k ≤ d.b d₂.x) ∨
      (j :: t = s ∧ d₂ = d ∧ k ≤ d.n d₁.x)
  | en _ => False}

/-- The basic neighbourhoods of the infinite sequences. -/
@[expose] def V (s : List J) : Set (Pt Ω J) := {z | match z with
  | pt t _ => s <:+ t ∧ t ≠ s
  | ed t _ _ _ => s <:+ t
  | en e => PiNat.res e s.length = s}

section mem

variable {k : ℕ} {s t : List J} {d d' d₁ d₂ : Data Ω J} {j : J} {e : ℕ → J}

@[simp] theorem pt_mem_N : pt t d' ∈ N k s d ↔ t = s ∧ d' = d := Iff.rfl

@[simp] theorem ed_mem_N : ed t j d₁ d₂ ∈ N k s d ↔
    (t = s ∧ d₁ = d ∧ k ≤ d.a j ∧ k ≤ d.b d₂.x) ∨ (j :: t = s ∧ d₂ = d ∧ k ≤ d.n d₁.x) := Iff.rfl

@[simp] theorem en_notMem_N : en e ∉ N k s d := id

@[simp] theorem pt_mem_V : pt t d ∈ V s ↔ s <:+ t ∧ t ≠ s := Iff.rfl

@[simp] theorem ed_mem_V : ed t j d₁ d₂ ∈ V s ↔ s <:+ t := Iff.rfl

@[simp] theorem en_mem_V : (en e : Pt Ω J) ∈ V s ↔ PiNat.res e s.length = s := Iff.rfl

end mem

theorem N_anti {k l : ℕ} (h : k ≤ l) (s : List J) (d : Data Ω J) : N l s d ⊆ N k s d := by
  rintro (⟨t, d'⟩ | ⟨t, j, d₁, d₂⟩ | e) hz
  · exact hz
  · rcases hz with ⟨h1, h2, h3, h4⟩ | ⟨h1, h2, h3⟩
    · exact Or.inl ⟨h1, h2, h.trans h3, h.trans h4⟩
    · exact Or.inr ⟨h1, h2, h.trans h3⟩
  · exact hz

theorem V_anti {s t : List J} (h : s <:+ t) : (V t : Set (Pt Ω J)) ⊆ V s := by
  rintro (⟨u, d'⟩ | ⟨u, j, d₁, d₂⟩ | e) hz
  · refine ⟨h.trans hz.1, ?_⟩
    rintro rfl
    exact hz.2 (hz.1.eq_of_length_le h.length_le).symm
  · exact h.trans hz
  · have h1 : s <:+ PiNat.res e t.length := by rw [en_mem_V.1 hz]; exact h
    exact (eq_res_of_suffix h1).symm

theorem en_mem_V_res (e : ℕ → J) (m : ℕ) : (en e : Pt Ω J) ∈ V (PiNat.res e m) := by
  rw [en_mem_V, PiNat.res_length]

theorem N_subset_V {s t : List J} {d : Data Ω J} (h : pt t d ∈ (V s : Set (Pt Ω J))) :
    N 0 t d ⊆ V s := by
  obtain ⟨h1, h2⟩ := h
  rintro (⟨u, d'⟩ | ⟨u, j, d₁, d₂⟩ | e) hz
  · obtain ⟨rfl, rfl⟩ := hz
    exact ⟨h1, h2⟩
  · rcases hz with ⟨rfl, -⟩ | ⟨rfl, -⟩
    · exact h1
    · exact (suffix_cons_iff.1 h1).resolve_left (Ne.symm h2)
  · exact absurd hz id

instance : TopologicalSpace (Pt Ω J) where
  IsOpen U := (∀ s d, pt s d ∈ U → ∃ k, N k s d ⊆ U) ∧
    ∀ e, en e ∈ U → ∃ m, V (PiNat.res e m) ⊆ U
  isOpen_univ := ⟨fun _ _ _ => ⟨0, subset_univ _⟩, fun _ _ => ⟨0, subset_univ _⟩⟩
  isOpen_inter U W hU hW := by
    refine ⟨fun s d h => ?_, fun e h => ?_⟩
    · obtain ⟨k, hk⟩ := hU.1 s d h.1
      obtain ⟨l, hl⟩ := hW.1 s d h.2
      exact ⟨max k l, subset_inter ((N_anti (le_max_left _ _) _ _).trans hk)
        ((N_anti (le_max_right _ _) _ _).trans hl)⟩
    · obtain ⟨k, hk⟩ := hU.2 e h.1
      obtain ⟨l, hl⟩ := hW.2 e h.2
      exact ⟨max k l, subset_inter ((V_anti (res_suffix e (le_max_left _ _))).trans hk)
        ((V_anti (res_suffix e (le_max_right _ _))).trans hl)⟩
  isOpen_sUnion S hS := by
    refine ⟨fun s d ⟨U, hU, h⟩ => ?_, fun e ⟨U, hU, h⟩ => ?_⟩
    · obtain ⟨k, hk⟩ := (hS U hU).1 s d h
      exact ⟨k, hk.trans (subset_sUnion_of_mem hU)⟩
    · obtain ⟨k, hk⟩ := (hS U hU).2 e h
      exact ⟨k, hk.trans (subset_sUnion_of_mem hU)⟩

theorem isOpen_iff {U : Set (Pt Ω J)} : IsOpen U ↔ (∀ s d, pt s d ∈ U → ∃ k, N k s d ⊆ U) ∧
    ∀ e, en e ∈ U → ∃ m, V (PiNat.res e m) ⊆ U := Iff.rfl

theorem isOpen_N (k : ℕ) (s : List J) (d : Data Ω J) : IsOpen (N k s d) := by
  refine isOpen_iff.2 ⟨fun t d' h => ?_, fun e h => absurd h id⟩
  obtain ⟨rfl, rfl⟩ := h
  exact ⟨k, Subset.rfl⟩

theorem isOpen_V (s : List J) : IsOpen (V s : Set (Pt Ω J)) := by
  refine isOpen_iff.2 ⟨fun t d h => ⟨0, N_subset_V h⟩, fun e h => ⟨s.length, ?_⟩⟩
  rw [en_mem_V.1 h]

theorem isOpen_ed (s : List J) (j : J) (d d' : Data Ω J) : IsOpen {ed s j d d'} :=
  isOpen_iff.2 ⟨fun _ _ h => absurd h (by simp), fun _ h => absurd h (by simp)⟩

theorem mem_N_self (k : ℕ) (s : List J) (d : Data Ω J) : pt s d ∈ N k s d := ⟨rfl, rfl⟩

/-- Neighbourhoods of points at nodes miss the neighbourhoods beyond longer sequences. -/
theorem N_inter_V {k : ℕ} {s t : List J} (d : Data Ω J) (h : s.length < t.length) :
    N k s d ∩ V t = ∅ := by
  refine eq_empty_of_forall_notMem ?_
  rintro (⟨u, d'⟩ | ⟨u, j, d₁, d₂⟩ | e) ⟨h1, h2⟩
  · obtain ⟨rfl, rfl⟩ := h1
    exact h.not_ge h2.1.length_le
  · have h3 : t.length ≤ u.length := (ed_mem_V.1 h2).length_le
    rcases h1 with ⟨rfl, -⟩ | ⟨rfl, -⟩
    · omega
    · rw [List.length_cons] at h
      omega
  · exact h1

theorem V_inter_V {s t : List J} (h : ((V s : Set (Pt Ω J)) ∩ V t).Nonempty)
    (hl : s.length ≤ t.length) : s <:+ t := by
  obtain ⟨⟨u, d'⟩ | ⟨u, j, d₁, d₂⟩ | e, h1, h2⟩ := h
  · exact List.suffix_of_suffix_length_le h1.1 h2.1 hl
  · exact List.suffix_of_suffix_length_le (ed_mem_V.1 h1) (ed_mem_V.1 h2) hl
  · rw [← en_mem_V.1 h1, ← en_mem_V.1 h2]
    exact res_suffix e hl

/-- Distinct points at nodes are separated. -/
theorem exists_N_inter_N {s t : List J} {d d' : Data Ω J} (h : ¬ (t = s ∧ d' = d)) :
    ∃ k, N k t d' ∩ N 0 s d = ∅ := by
  refine ⟨d'.n d.x + d'.b d.x + 1, eq_empty_of_forall_notMem ?_⟩
  rintro (⟨u, d'⟩ | ⟨u, j, d₁, d₂⟩ | e) ⟨h1, h2⟩
  · obtain ⟨rfl, rfl⟩ := h1
    exact h h2
  · rcases h1 with ⟨rfl, rfl, -, h1⟩ | ⟨rfl, rfl, h1⟩
    · rcases h2 with ⟨rfl, rfl, -⟩ | ⟨rfl, rfl, -⟩
      · exact h ⟨rfl, rfl⟩
      · omega
    · rcases h2 with ⟨rfl, rfl, -⟩ | ⟨rfl, rfl, -⟩
      · omega
      · exact h ⟨rfl, rfl⟩
  · exact h1

theorem isClopen_N (k : ℕ) (s : List J) (d : Data Ω J) : IsClopen (N k s d) := by
  refine ⟨⟨isOpen_iff.2 ⟨fun t d' h => ?_, fun e _ => ⟨s.length + 1, ?_⟩⟩⟩, isOpen_N k s d⟩
  · obtain ⟨l, hl⟩ := exists_N_inter_N (s := s) (t := t) (d := d) (d' := d') h
    refine ⟨l, fun z hz hz' => ?_⟩
    exact hl.le ⟨hz, N_anti (Nat.zero_le k) _ _ hz'⟩
  · intro z hz hz'
    exact (N_inter_V (k := k) (s := s) d (by rw [PiNat.res_length]; omega)).le ⟨hz', hz⟩

instance : T1Space (Pt Ω J) := by
  refine t1Space_iff_exists_open.2 fun x y hxy => ?_
  rcases x with ⟨s, d⟩ | ⟨s, j, d, d'⟩ | e
  · rcases y with ⟨t, d'⟩ | ⟨t, j, d₁, d₂⟩ | e
    · exact ⟨N 0 s d, isOpen_N _ _ _, mem_N_self _ _ _, fun h => hxy (by rw [h.1, h.2])⟩
    · refine ⟨N (d.b d₂.x + d.n d₁.x + 1) s d, isOpen_N _ _ _, mem_N_self _ _ _, fun h => ?_⟩
      rcases h with ⟨-, -, -, h⟩ | ⟨-, -, h⟩ <;> omega
    · exact ⟨N 0 s d, isOpen_N _ _ _, mem_N_self _ _ _, id⟩
  · exact ⟨_, isOpen_ed _ _ _ _, rfl, fun h => hxy h.symm⟩
  · have key : ∀ s : List J, ∀ d : Data Ω J, ∀ k, ∀ y ∈ N k s d,
        ∃ U, IsOpen U ∧ (en e : Pt Ω J) ∈ U ∧ y ∉ U := fun s d k y hy =>
      ⟨_, isOpen_V _, en_mem_V_res e (s.length + 1), fun h =>
        (N_inter_V (k := k) (s := s) d (by rw [PiNat.res_length]; omega)).le ⟨hy, h⟩⟩
    rcases y with ⟨t, d'⟩ | ⟨t, j, d₁, d₂⟩ | e'
    · exact key t d' 0 _ (mem_N_self _ _ _)
    · exact key t d₁ 0 _ (Or.inl ⟨rfl, rfl, Nat.zero_le _, Nat.zero_le _⟩)
    · have : e ≠ e' := fun h => hxy (by rw [h])
      obtain ⟨m, hm⟩ : ∃ m, PiNat.res e m ≠ PiNat.res e' m := by
        by_contra hne
        push Not at hne
        exact this (PiNat.res_injective (funext hne))
      refine ⟨_, isOpen_V _, en_mem_V_res e m, fun h => hm ?_⟩
      rw [en_mem_V, PiNat.res_length] at h
      exact h.symm

/-- Between consecutive basic neighbourhoods of an infinite sequence there is a clopen set. -/
theorem exists_clopen_between (u : List J) (j : J) :
    ∃ C : Set (Pt Ω J), IsClopen C ∧ V (j :: u) ⊆ C ∧ C ⊆ V u := by
  refine ⟨V (j :: u) ∪ ⋃ d, N 0 (j :: u) d, ⟨⟨isOpen_iff.2 ⟨fun s d' h => ?_, fun e h => ?_⟩⟩,
    (isOpen_V _).union (isOpen_iUnion fun d => isOpen_N _ _ _)⟩, subset_union_left, ?_⟩
  · have hs : ¬ (j :: u) <:+ s := fun hs => h (by
      by_cases h1 : s = j :: u
      · subst h1
        exact Or.inr (mem_iUnion.2 ⟨d', mem_N_self _ _ _⟩)
      · exact Or.inl ⟨hs, h1⟩)
    refine ⟨d'.a j + 1, ?_⟩
    rintro (⟨w, d₁⟩ | ⟨w, i, d₁, d₂⟩ | e) hz hz'
    · obtain ⟨rfl, rfl⟩ := hz
      exact h hz'
    · have h1 : ¬ (j :: u) <:+ w := by
        rcases hz with ⟨rfl, -⟩ | ⟨rfl, -⟩
        · exact hs
        · exact fun h => hs (h.trans (List.suffix_cons _ _))
      rcases hz' with hz' | hz'
      · exact h1 hz'
      · obtain ⟨d, hd⟩ := mem_iUnion.1 hz'
        rcases hd with ⟨rfl, -⟩ | ⟨h2, -⟩
        · exact h1 List.suffix_rfl
        · rcases hz with ⟨rfl, rfl, hz, -⟩ | ⟨h3, -⟩
          · rw [List.cons.injEq] at h2
            rw [h2.1] at hz
            omega
          · exact hs (by rw [← h2, h3])
    · exact hz
  · refine ⟨u.length + 2, fun z hz hz' => ?_⟩
    rcases hz' with hz' | hz'
    · have h1 := V_inter_V ⟨z, hz', hz⟩ (by simp)
      exact h (Or.inl (eq_res_of_suffix h1).symm)
    · obtain ⟨d, hd⟩ := mem_iUnion.1 hz'
      exact (N_inter_V (k := 0) d (by simp)).le ⟨hd, hz⟩
  · refine union_subset (V_anti (List.suffix_cons _ _)) (iUnion_subset fun d => N_subset_V ?_)
    exact ⟨List.suffix_cons _ _, List.cons_ne_self _ _⟩

instance : T35Space (Pt Ω J) := t35Space_of_clopen fun x U hU hx => by
  rcases x with ⟨s, d⟩ | ⟨s, j, d, d'⟩ | e
  · obtain ⟨k, hk⟩ := (isOpen_iff.1 hU).1 s d hx
    exact ⟨_, isClopen_N k s d, mem_N_self _ _ _, hk⟩
  · exact ⟨_, ⟨isClosed_singleton, isOpen_ed _ _ _ _⟩, rfl, singleton_subset_iff.2 hx⟩
  · obtain ⟨m, hm⟩ := (isOpen_iff.1 hU).2 e hx
    obtain ⟨C, hC, h1, h2⟩ := exists_clopen_between (Ω := Ω) (PiNat.res e m) (e m)
    exact ⟨C, hC, h1 (en_mem_V_res e (m + 1)), h2.trans hm⟩

end TopologyByExample.OpenProblems.Resolved.DegreeSpace

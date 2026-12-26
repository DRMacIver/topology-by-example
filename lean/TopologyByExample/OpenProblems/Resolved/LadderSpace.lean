/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.DiamondLadders
public import TopologyByExample.OpenProblems.Resolved.TreeTools

/-!
# A zero-dimensional space on the tree of finite sequences of countable limit ordinals

The vertices of the space are of three kinds: the points `pt s d` and `yp s γ m` at a finite
sequence `s` of countable limit ordinals, and the points `ap l`, `l ∈ ℕ`. Certain ordered pairs of
vertices are edges, and carry one weight at each of their ends. The space consists of the vertices,
of the pairs of vertices, which are isolated, and of the infinite sequences of countable limit
ordinals. A neighbourhood of a vertex contains all edges at this vertex whose weight there is large.
A neighbourhood of an infinite sequence contains everything beyond an initial segment.

We show that the space is Tychonoff and has a point-countable base, and that the points `ap l` form
a closed set.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Cardinal TopologicalSpace
open TopologyByExample.OrdinalCombinatorics (LimitStage Ladder exists_ladder)

namespace TopologyByExample.OpenProblems.Resolved.LadderSpace

open TreeTools

/-- The countable ordinals. -/
abbrev Ord1 : Type := OrdinalCombinatorics.OmegaOne

/-- The countable limit ordinals. -/
abbrev Lim : Type := LimitStage

/-- A ladder at each limit ordinal. -/
noncomputable def lad (j : Lim) : Ladder j.val := (exists_ladder j).some

/-- Countably many countable ordinals. -/
noncomputable def ct : ℕ ↪ Ord1 := Infinite.natEmbedding Ord1

theorem finite_ladder {j : Lim} {β : Ord1} (h : β < j.val) :
    {γ ∈ range (lad j).point | γ ≤ β}.Finite := by
  obtain ⟨n, hn⟩ := (lad j).cofinal β h
  refine ((finite_Iio n).image (lad j).point).subset ?_
  rintro _ ⟨⟨k, rfl⟩, hk⟩
  exact ⟨k, (lad j).strictMono.lt_iff_lt.1 (hk.trans_lt hn), rfl⟩

/-- The coordinates of a point at a node. -/
structure Data where
  /-- The position. -/
  x : Ord1
  /-- The weights of the directions. -/
  m : Lim → ℕ
  /-- The weights of the predecessors of the first kind. -/
  u : Ord1 → ℕ
  /-- The weights of the predecessors of the second kind. -/
  v : Ord1 → ℕ

/-- The vertices. Finite sequences have their last term in front. -/
inductive Vert : Type
  /-- The points of the first kind at the node `s`. -/
  | pt (s : List Lim) (d : Data)
  /-- The points of the second kind at the node `s`. -/
  | yp (s : List Lim) (γ : Ord1) (m : Ord1 → ℕ)
  /-- The points before the empty sequence. -/
  | ap (l : ℕ)

open Vert

/-- The ordered pairs of vertices which are edges. -/
@[expose] def Adj : Vert → Vert → Prop
  | pt s d, pt (j :: t) _ => t = s ∧ d.x < j.val
  | yp s γ _, pt (j :: t) _ => t = s ∧ γ ∈ range (lad j).point
  | ap _, pt [] _ => True
  | _, _ => False

/-- The weight of a pair of vertices at its first end. -/
@[expose] noncomputable def ws : Vert → Vert → ℕ
  | pt _ d, pt (j :: _) _ => d.m j
  | yp _ _ m, pt _ d => m d.x
  | ap l, pt _ d => d.u (ct l)
  | _, _ => 0

/-- The weight of a pair of vertices at its second end. -/
@[expose] noncomputable def wt : Vert → Vert → ℕ
  | pt _ d, pt _ d' => d'.u d.x
  | yp _ γ _, pt _ d => d.v γ
  | ap l, pt _ d => d.v (ct l)
  | _, _ => 0

/-- The vertices beyond the node `s`. -/
@[expose] def Bey (s : List Lim) : Vert → Prop
  | pt t _ => s <:+ t ∧ t ≠ s
  | yp t _ _ => s <:+ t
  | ap _ => False

/-- The vertices at a node which extends `s`. -/
@[expose] def Ext (s : List Lim) : Vert → Prop
  | pt t _ => s <:+ t
  | yp t _ _ => s <:+ t
  | ap _ => False

theorem Bey.ext {s : List Lim} : ∀ {p}, Bey s p → Ext s p
  | pt _ _, h => h.1
  | yp _ _ _, h => h

theorem Ext.mono {s t : List Lim} (h : s <:+ t) : ∀ {p}, Ext t p → Ext s p
  | pt _ _, h' => h.trans h'
  | yp _ _ _, h' => h.trans h'

theorem Bey.mono {s t : List Lim} (h : s <:+ t) : ∀ {p}, Bey t p → Bey s p
  | pt u _, h' => ⟨h.trans h'.1, by
      rintro rfl
      exact h'.2 (h'.1.eq_of_length_le h.length_le).symm⟩
  | yp _ _ _, h' => h.trans h'

theorem Ext.suffix {s t : List Lim} : ∀ {p}, Ext s p → Ext t p → s.length ≤ t.length → s <:+ t
  | pt _ _, h, h', hl => List.suffix_of_suffix_length_le h h' hl
  | yp _ _ _, h, h', hl => List.suffix_of_suffix_length_le h h' hl

/-- An edge ends at a point of the first kind, beyond the node of its beginning. -/
theorem Adj.bey {p q : Vert} (h : Adj p q) {s : List Lim} (hp : Ext s p) : Bey s q := by
  rcases p with ⟨t, d⟩ | ⟨t, γ, m⟩ | l
  · rcases q with ⟨_ | ⟨j, t'⟩, d'⟩ | _ | _ <;> try exact h.elim
    obtain ⟨rfl, -⟩ := h
    exact ⟨hp.trans (List.suffix_cons _ _), fun h => by
      have := (show s <:+ _ from hp).length_le
      rw [← h, List.length_cons] at this
      omega⟩
  · rcases q with ⟨_ | ⟨j, t'⟩, d'⟩ | _ | _ <;> try exact h.elim
    obtain ⟨rfl, -⟩ := h
    exact ⟨hp.trans (List.suffix_cons _ _), fun h => by
      have := (show s <:+ _ from hp).length_le
      rw [← h, List.length_cons] at this
      omega⟩
  · exact hp.elim

/-- If an edge ends beyond a node, then it begins at this node or beyond it. -/
theorem Adj.ext {p q : Vert} (h : Adj p q) {s : List Lim} (hq : Bey s q) : Ext s p := by
  rcases p with ⟨t, d⟩ | ⟨t, γ, m⟩ | l
  · rcases q with ⟨_ | ⟨j, t'⟩, d'⟩ | _ | _ <;> try exact h.elim
    obtain ⟨rfl, -⟩ := h
    exact (suffix_cons_iff.1 hq.1).resolve_left (Ne.symm hq.2)
  · rcases q with ⟨_ | ⟨j, t'⟩, d'⟩ | _ | _ <;> try exact h.elim
    obtain ⟨rfl, -⟩ := h
    exact (suffix_cons_iff.1 hq.1).resolve_left (Ne.symm hq.2)
  · rcases q with ⟨_ | ⟨j, t'⟩, d'⟩ | _ | _ <;> try exact h.elim
    exact hq.2 (List.suffix_nil.1 hq.1).symm

/-- The points of the space. -/
inductive Pt : Type
  /-- The vertices. -/
  | ve (p : Vert)
  /-- The pairs of vertices. -/
  | ed (p q : Vert)
  /-- The infinite sequences. -/
  | en (e : ℕ → Lim)

open Pt

/-- The basic neighbourhoods of the vertices. -/
@[expose] def N (k : ℕ) (p : Vert) : Set Pt := {z | match z with
  | ve q => q = p
  | ed q r => Adj q r ∧ ((q = p ∧ k ≤ ws q r) ∨ (r = p ∧ k ≤ wt q r))
  | en _ => False}

/-- The basic neighbourhoods of the infinite sequences. -/
@[expose] def V (s : List Lim) : Set Pt := {z | match z with
  | ve p => Bey s p
  | ed p _ => Ext s p
  | en e => PiNat.res e s.length = s}

theorem N_anti {k l : ℕ} (h : k ≤ l) (p : Vert) : N l p ⊆ N k p := by
  rintro (q | ⟨q, r⟩ | e) hz
  · exact hz
  · exact ⟨hz.1, hz.2.imp (fun h' => ⟨h'.1, h.trans h'.2⟩) fun h' => ⟨h'.1, h.trans h'.2⟩⟩
  · exact hz

theorem V_anti {s t : List Lim} (h : s <:+ t) : V t ⊆ V s := by
  rintro (q | ⟨q, r⟩ | e) hz
  · exact Bey.mono h hz
  · exact Ext.mono h hz
  · have h1 : s <:+ PiNat.res e t.length := by rw [show PiNat.res e t.length = t from hz]; exact h
    exact (eq_res_of_suffix h1).symm

theorem en_mem_V_res (e : ℕ → Lim) (m : ℕ) : en e ∈ V (PiNat.res e m) := by
  change PiNat.res e (PiNat.res e m).length = _
  rw [PiNat.res_length]

theorem N_subset_V {s : List Lim} {p : Vert} (h : Bey s p) : N 0 p ⊆ V s := by
  rintro (q | ⟨q, r⟩ | e) hz
  · obtain rfl : q = p := hz
    exact h
  · obtain ⟨ha, ⟨rfl, -⟩ | ⟨rfl, -⟩⟩ := hz
    · exact h.ext
    · exact ha.ext h
  · exact absurd hz id

instance : TopologicalSpace Pt where
  IsOpen U := (∀ p, ve p ∈ U → ∃ k, N k p ⊆ U) ∧
    ∀ e, en e ∈ U → ∃ m, V (PiNat.res e m) ⊆ U
  isOpen_univ := ⟨fun _ _ => ⟨0, subset_univ _⟩, fun _ _ => ⟨0, subset_univ _⟩⟩
  isOpen_inter U W hU hW := by
    refine ⟨fun p h => ?_, fun e h => ?_⟩
    · obtain ⟨k, hk⟩ := hU.1 p h.1
      obtain ⟨l, hl⟩ := hW.1 p h.2
      exact ⟨max k l, subset_inter ((N_anti (le_max_left _ _) _).trans hk)
        ((N_anti (le_max_right _ _) _).trans hl)⟩
    · obtain ⟨k, hk⟩ := hU.2 e h.1
      obtain ⟨l, hl⟩ := hW.2 e h.2
      exact ⟨max k l, subset_inter ((V_anti (res_suffix e (le_max_left _ _))).trans hk)
        ((V_anti (res_suffix e (le_max_right _ _))).trans hl)⟩
  isOpen_sUnion S hS := by
    refine ⟨fun p ⟨U, hU, h⟩ => ?_, fun e ⟨U, hU, h⟩ => ?_⟩
    · obtain ⟨k, hk⟩ := (hS U hU).1 p h
      exact ⟨k, hk.trans (subset_sUnion_of_mem hU)⟩
    · obtain ⟨k, hk⟩ := (hS U hU).2 e h
      exact ⟨k, hk.trans (subset_sUnion_of_mem hU)⟩

theorem isOpen_iff {U : Set Pt} : IsOpen U ↔ (∀ p, ve p ∈ U → ∃ k, N k p ⊆ U) ∧
    ∀ e, en e ∈ U → ∃ m, V (PiNat.res e m) ⊆ U := Iff.rfl

theorem mem_N_self (k : ℕ) (p : Vert) : ve p ∈ N k p := rfl

theorem isOpen_N (k : ℕ) (p : Vert) : IsOpen (N k p) := by
  refine isOpen_iff.2 ⟨fun q h => ?_, fun e h => absurd h id⟩
  obtain rfl : q = p := h
  exact ⟨k, Subset.rfl⟩

theorem isOpen_V (s : List Lim) : IsOpen (V s) := by
  refine isOpen_iff.2 ⟨fun p h => ⟨0, N_subset_V h⟩, fun e h => ⟨s.length, ?_⟩⟩
  rw [show PiNat.res e s.length = s from h]

theorem isOpen_ed (p q : Vert) : IsOpen {ed p q} :=
  isOpen_iff.2 ⟨fun _ h => absurd h (by simp), fun _ h => absurd h (by simp)⟩

/-- Neighbourhoods of vertices miss the neighbourhoods beyond longer sequences. -/
theorem N_inter_V {k : ℕ} {t : List Lim} {p : Vert} (h : ¬ Ext t p) : N k p ∩ V t = ∅ := by
  refine eq_empty_of_forall_notMem ?_
  rintro (q | ⟨q, r⟩ | e) ⟨h1, h2⟩
  · obtain rfl : q = p := h1
    exact h (Bey.ext h2)
  · obtain ⟨ha, ⟨rfl, -⟩ | ⟨rfl, -⟩⟩ := h1
    · exact h h2
    · exact h (ha.bey h2).ext
  · exact h1

theorem exists_not_ext (p : Vert) : ∃ n, ∀ t : List Lim, n ≤ t.length → ¬ Ext t p := by
  rcases p with ⟨s, d⟩ | ⟨s, γ, m⟩ | l
  · exact ⟨s.length + 1, fun t h h' => by have := (show t <:+ s from h').length_le; omega⟩
  · exact ⟨s.length + 1, fun t h h' => by have := (show t <:+ s from h').length_le; omega⟩
  · exact ⟨0, fun _ _ => id⟩

theorem V_inter_V {s t : List Lim} (h : (V s ∩ V t).Nonempty) (hl : s.length ≤ t.length) :
    s <:+ t := by
  obtain ⟨q | ⟨q, r⟩ | e, h1, h2⟩ := h
  · exact Ext.suffix (Bey.ext h1) (Bey.ext h2) hl
  · exact Ext.suffix h1 h2 hl
  · rw [← show PiNat.res e s.length = s from h1, ← show PiNat.res e t.length = t from h2]
    exact res_suffix e hl

/-- Distinct vertices are separated. -/
theorem exists_N_inter_N {p q : Vert} (h : p ≠ q) : ∃ k, N k p ∩ N 0 q = ∅ := by
  refine ⟨ws p q + wt q p + 1, eq_empty_of_forall_notMem ?_⟩
  rintro (r | ⟨r, r'⟩ | e) ⟨h1, h2⟩
  · exact h ((show r = p from h1).symm.trans h2)
  · obtain ⟨-, ⟨rfl, h1⟩ | ⟨rfl, h1⟩⟩ := h1
    · obtain ⟨-, ⟨rfl, -⟩ | ⟨rfl, -⟩⟩ := h2
      · exact h rfl
      · omega
    · obtain ⟨-, ⟨rfl, -⟩ | ⟨rfl, -⟩⟩ := h2
      · omega
      · exact h rfl
  · exact h1

theorem isClopen_N (k : ℕ) (p : Vert) : IsClopen (N k p) := by
  refine ⟨⟨isOpen_iff.2 ⟨fun q h => ?_, fun e _ => ?_⟩⟩, isOpen_N k p⟩
  · obtain ⟨l, hl⟩ := exists_N_inter_N (p := q) (q := p) h
    exact ⟨l, fun z hz hz' => hl.le ⟨hz, N_anti (Nat.zero_le k) _ hz'⟩⟩
  · obtain ⟨n, hn⟩ := exists_not_ext p
    exact ⟨n, fun z hz hz' =>
      (N_inter_V (k := k) (hn (PiNat.res e n) (PiNat.res_length e n).ge)).le ⟨hz', hz⟩⟩

instance : T1Space Pt := by
  refine t1Space_iff_exists_open.2 fun x y hxy => ?_
  rcases x with p | ⟨p, q⟩ | e
  · rcases y with q | ⟨q, r⟩ | e
    · exact ⟨N 0 p, isOpen_N _ _, mem_N_self _ _, fun h => hxy (congrArg ve (Eq.symm h))⟩
    · refine ⟨N (ws q r + wt q r + 1) p, isOpen_N _ _, mem_N_self _ _, fun h => ?_⟩
      rcases h.2 with ⟨-, h⟩ | ⟨-, h⟩ <;> omega
    · exact ⟨N 0 p, isOpen_N _ _, mem_N_self _ _, id⟩
  · exact ⟨_, isOpen_ed _ _, rfl, fun h => hxy h.symm⟩
  · rcases y with q | ⟨q, r⟩ | e'
    · obtain ⟨n, hn⟩ := exists_not_ext q
      exact ⟨_, isOpen_V _, en_mem_V_res e n, fun h => hn _ (PiNat.res_length e n).ge (Bey.ext h)⟩
    · obtain ⟨n, hn⟩ := exists_not_ext q
      exact ⟨_, isOpen_V _, en_mem_V_res e n, hn _ (PiNat.res_length e n).ge⟩
    · have : e ≠ e' := fun h => hxy (by rw [h])
      obtain ⟨m, hm⟩ : ∃ m, PiNat.res e m ≠ PiNat.res e' m := by
        by_contra hne
        push Not at hne
        exact this (PiNat.res_injective (funext hne))
      refine ⟨_, isOpen_V _, en_mem_V_res e m, fun h => hm ?_⟩
      have h : PiNat.res e' (PiNat.res e m).length = _ := h
      rw [PiNat.res_length] at h
      exact h.symm

/-- The points `ap l` form a closed set. -/
theorem isClosed_ap : IsClosed (range fun l => ve (ap l)) := by
  refine ⟨isOpen_iff.2 ⟨fun p h => ⟨0, ?_⟩, fun e _ => ⟨0, ?_⟩⟩⟩
  · rintro _ hz ⟨l, rfl⟩
    exact h ⟨l, congrArg ve (show ap l = p from hz)⟩
  · rintro _ hz ⟨l, rfl⟩
    exact hz

theorem hasPointCountableBase : HasPointCountableBase Pt := by
  let B : Set (Set Pt) := (range fun e : Vert × Vert => {ed e.1 e.2}) ∪
    ((range fun e : ℕ × Vert => N e.1 e.2) ∪ range V)
  have hE : ∀ x : Pt,
      {U | U ∈ range (fun e : Vert × Vert => ({ed e.1 e.2} : Set Pt)) ∧ x ∈ U}.Countable := by
    intro x
    refine (countable_singleton ({x} : Set Pt)).mono ?_
    rintro _ ⟨⟨e, rfl⟩, h⟩
    rw [mem_singleton_iff, show x = ed e.1 e.2 from h]
  have hV : ∀ x : Pt, {U ∈ range V | x ∈ U}.Countable := fun x => by
    have h1 : ∀ s t : List Lim, s <:+ t → V s ∈ range fun n => V (t.drop n) := fun s t h =>
      ⟨t.length - s.length, by beta_reduce; rw [← List.suffix_iff_eq_drop.1 h]⟩
    have h2 : ∀ p : Vert, {U | ∃ s, Ext s p ∧ U = V s}.Countable := fun p => by
      rcases p with ⟨t, d⟩ | ⟨t, γ, m⟩ | l
      · refine (countable_range fun n => V (t.drop n)).mono ?_
        rintro _ ⟨s, hs, rfl⟩
        exact h1 s t hs
      · refine (countable_range fun n => V (t.drop n)).mono ?_
        rintro _ ⟨s, hs, rfl⟩
        exact h1 s t hs
      · refine countable_empty.mono ?_
        rintro _ ⟨s, hs, rfl⟩
        exact hs
    rcases x with p | ⟨p, q⟩ | e
    · refine (h2 p).mono ?_
      rintro _ ⟨⟨s, rfl⟩, h⟩
      exact ⟨s, Bey.ext h, rfl⟩
    · refine (h2 p).mono ?_
      rintro _ ⟨⟨s, rfl⟩, h⟩
      exact ⟨s, h, rfl⟩
    · refine (countable_range fun n => V (PiNat.res e n)).mono ?_
      rintro _ ⟨⟨s, rfl⟩, h⟩
      exact ⟨s.length, congrArg V h⟩
  have hN : ∀ x : Pt, {U ∈ range fun e : ℕ × Vert => N e.1 e.2 | x ∈ U}.Countable := fun x => by
    rcases x with p | ⟨p, q⟩ | e
    · refine (countable_range fun n => N n p).mono ?_
      rintro _ ⟨⟨⟨n, q⟩, rfl⟩, h⟩
      exact ⟨n, by rw [show p = q from h]⟩
    · refine ((countable_range fun n => N n p).union (countable_range fun n => N n q)).mono ?_
      rintro _ ⟨⟨⟨n, r⟩, rfl⟩, h⟩
      rcases h.2 with ⟨h, -⟩ | ⟨h, -⟩
      · exact Or.inl ⟨n, by rw [show p = r from h]⟩
      · exact Or.inr ⟨n, by rw [show q = r from h]⟩
    · refine countable_empty.mono ?_
      rintro _ ⟨⟨⟨n, r⟩, rfl⟩, h⟩
      exact h
  refine ⟨B, isTopologicalBasis_of_isOpen_of_nhds ?_ fun x U hx hU => ?_, fun x => ?_⟩
  · rintro _ (⟨e, rfl⟩ | ⟨e, rfl⟩ | ⟨s, rfl⟩)
    · exact isOpen_ed _ _
    · exact isOpen_N _ _
    · exact isOpen_V _
  · rcases x with p | ⟨p, q⟩ | e
    · obtain ⟨k, hk⟩ := (isOpen_iff.1 hU).1 p hx
      exact ⟨_, Or.inr (Or.inl ⟨(k, p), rfl⟩), mem_N_self _ _, hk⟩
    · exact ⟨_, Or.inl ⟨(p, q), rfl⟩, rfl, singleton_subset_iff.2 hx⟩
    · obtain ⟨m, hm⟩ := (isOpen_iff.1 hU).2 e hx
      exact ⟨_, Or.inr (Or.inr ⟨_, rfl⟩), en_mem_V_res e m, hm⟩
  · refine ((hE x).union ((hN x).union (hV x))).mono ?_
    rintro U ⟨h | h | h, hx⟩
    · exact Or.inl ⟨h, hx⟩
    · exact Or.inr (Or.inl ⟨h, hx⟩)
    · exact Or.inr (Or.inr ⟨h, hx⟩)

end TopologyByExample.OpenProblems.Resolved.LadderSpace

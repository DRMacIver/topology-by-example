/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Finset.Max
public import Mathlib.Topology.Order.UpperLowerSetTopology
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.FenceContraction
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.WeaklyLindelof

/-!
# Trees of finite decreasing sequences

The finite subsets of a well-ordered set form a tree: the parent of a nonempty set is obtained by
removing its least element. We make each set and each edge a point of an ordered space, an edge
lying above its two ends, and put one further point above each nonempty set. The open sets are the
upper sets.

The empty set is the only vertex without a point of its own above it. The children of a vertex
with least element `b` have the elements below `b` as their least elements, so a transfinite
induction shows that every homeomorphism is the identity.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set Topology
open scoped Cardinal

namespace TopologyByExample

/-- The points of the tree of finite subsets: the sets, a private point above each nonempty
set, and the edge from each nonempty set to its parent. -/
inductive DescendingTree (A : Type) [LinearOrder A] where
  /-- A finite set, as a vertex. -/
  | vertex (s : Finset A)
  /-- The point which lies above one nonempty set only. -/
  | pendant (s : Finset A) (h : s.Nonempty)
  /-- The edge between a nonempty set and its parent. -/
  | edge (s : Finset A) (h : s.Nonempty)

namespace DescendingTree

variable {A : Type} [LinearOrder A]

/-- Remove the least element, if there is one. -/
def parent (s : Finset A) : Finset A := if h : s.Nonempty then s.erase (s.min' h) else ∅

theorem parent_of_nonempty {s : Finset A} (h : s.Nonempty) : parent s = s.erase (s.min' h) :=
  dite_eq_left h

theorem card_parent (s : Finset A) : (parent s).card = s.card - 1 := by
  unfold parent
  split_ifs with h
  · exact Finset.card_erase_of_mem (s.min'_mem h)
  · simp [Finset.not_nonempty_iff_eq_empty.1 h]

theorem parent_ne {s : Finset A} (h : s.Nonempty) : parent s ≠ s := by
  intro he
  have := card_parent s
  rw [he] at this
  have := h.card_pos
  omega

/-- The vertices below an edge or a private point. -/
def feet : DescendingTree A → Set (Finset A)
  | vertex _ => ∅
  | pendant s _ => {s}
  | edge s _ => {s, parent s}

/-- A vertex is below the tops of which it is a foot. -/
instance : PartialOrder (DescendingTree A) where
  le x y := x = y ∨ ∃ s, x = vertex s ∧ s ∈ feet y
  le_refl _ := Or.inl rfl
  le_trans := by
    rintro x y z (rfl | ⟨s, rfl, hs⟩) (rfl | ⟨t, rfl, ht⟩)
    exacts [Or.inl rfl, Or.inr ⟨t, rfl, ht⟩, Or.inr ⟨s, rfl, hs⟩, hs.elim]
  le_antisymm := by
    rintro x y (rfl | ⟨s, rfl, hs⟩) (h | ⟨t, rfl, ht⟩)
    exacts [rfl, rfl, h.symm, hs.elim]

theorem le_def {x y : DescendingTree A} : x ≤ y ↔ x = y ∨ ∃ s, x = vertex s ∧ s ∈ feet y := Iff.rfl

theorem le_vertex {x : DescendingTree A} {s : Finset A} : x ≤ vertex s ↔ x = vertex s := by
  simp [le_def, feet]

theorem vertex_le_pendant {s t : Finset A} {h : t.Nonempty} :
    vertex s ≤ pendant t h ↔ s = t := by
  simp [le_def, feet]

theorem vertex_le_edge {s t : Finset A} {h : t.Nonempty} :
    vertex s ≤ edge t h ↔ s = t ∨ s = parent t := by
  simp [le_def, feet]

/-- A point which is not a vertex is maximal. -/
theorem eq_of_le {x y : DescendingTree A} (hx : ∀ s, x ≠ vertex s) (h : x ≤ y) : x = y :=
  h.elim id fun ⟨s, hs, _⟩ ↦ absurd hs (hx s)

instance : TopologicalSpace (DescendingTree A) := Topology.upperSet _
instance : Topology.IsUpperSet (DescendingTree A) := ⟨rfl⟩

/-- The topology is an Alexandrov topology. -/
instance alexandrov : AlexandrovDiscrete (DescendingTree A) := inferInstance

/-- The empty set is a vertex. -/
instance nonempty : Nonempty (DescendingTree A) := ⟨vertex ∅⟩

theorem isOpen_Ici (x : DescendingTree A) : IsOpen (Ici x) :=
  Topology.IsUpperSet.isOpen_iff_isUpperSet.2 (IsUpperSet.Ici x)

theorem mem_of_le {U : Set (DescendingTree A)} (hU : IsOpen U) {x y : DescendingTree A}
    (h : x ≤ y) (hx : x ∈ U) : y ∈ U :=
  Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hU h hx

/-- The topology of a partial order is T₀. -/
theorem t0Space : T0Space (DescendingTree A) :=
  ⟨fun _ _ h ↦ le_antisymm (Topology.IsUpperSet.specializes_iff_le.1 h.specializes')
    (Topology.IsUpperSet.specializes_iff_le.1 h.specializes)⟩

/-! ### Rigidity -/

section Rigid

variable (e : DescendingTree A ≃ₜ DescendingTree A)

private theorem le_iff {x y : DescendingTree A} : e x ≤ e y ↔ x ≤ y := by
  rw [← Topology.IsUpperSet.specializes_iff_le, ← Topology.IsUpperSet.specializes_iff_le]
  exact e.isInducing.specializes_iff

private theorem exists_vertex (s : Finset A) : ∃ t, e (vertex s) = vertex t := by
  by_contra! h
  obtain ⟨t, ht⟩ : ∃ t, vertex t ≤ e (vertex s) := by
    cases he : e (vertex s) with
    | vertex t => exact ⟨t, le_rfl⟩
    | pendant t ht => exact ⟨t, vertex_le_pendant.2 rfl⟩
    | edge t ht => exact ⟨t, vertex_le_edge.2 (Or.inl rfl)⟩
  have h' : e.symm (vertex t) ≤ vertex s := by rwa [← le_iff e, e.apply_symm_apply]
  rw [le_vertex] at h'
  exact h t (by rw [← h', e.apply_symm_apply])

/-- The induced map of the vertices. -/
private noncomputable def onVertex (s : Finset A) : Finset A := (exists_vertex e s).choose

private theorem apply_vertex (s : Finset A) : e (vertex s) = vertex (onVertex e s) :=
  (exists_vertex e s).choose_spec

private theorem onVertex_symm (s : Finset A) : onVertex e (onVertex e.symm s) = s := by
  have := e.apply_symm_apply (vertex s)
  rw [apply_vertex, apply_vertex] at this
  exact vertex.inj this

private theorem onVertex_injective : Injective (onVertex e) := by
  intro s t h
  exact vertex.inj (e.injective (by rw [apply_vertex, apply_vertex, h]))

private theorem onVertex_empty : onVertex e ∅ = ∅ := by
  by_contra h
  have h := Finset.ne_empty_iff_nonempty.1 h
  -- The private point above the image comes from a point above the empty set only.
  have key (s : Finset A) : vertex s ≤ e.symm (pendant _ h) ↔ s = ∅ := by
    rw [← le_iff e, e.apply_symm_apply, apply_vertex, vertex_le_pendant]
    exact (onVertex_injective e).eq_iff
  cases hz : e.symm (pendant _ h) with
  | vertex s =>
    have := e.apply_symm_apply (pendant _ h)
    rw [hz, apply_vertex] at this
    cases this
  | pendant s hs => exact hs.ne_empty ((key s).1 (hz ▸ vertex_le_pendant.2 rfl))
  | edge s hs => exact hs.ne_empty ((key s).1 (hz ▸ vertex_le_edge.2 (Or.inl rfl)))

private theorem onVertex_nonempty {s : Finset A} (hs : s.Nonempty) : (onVertex e s).Nonempty :=
  Finset.ne_empty_iff_nonempty.1 fun h ↦ hs.ne_empty
    (onVertex_injective e (h.trans (onVertex_empty e).symm))

private theorem onVertex_adjacent {s : Finset A} (hs : s.Nonempty) :
    onVertex e (parent s) = parent (onVertex e s) ∨
      onVertex e s = parent (onVertex e (parent s)) := by
  have h₁ : vertex (onVertex e s) ≤ e (edge s hs) := by
    rw [← apply_vertex, le_iff]
    exact vertex_le_edge.2 (Or.inl rfl)
  have h₂ : vertex (onVertex e (parent s)) ≤ e (edge s hs) := by
    rw [← apply_vertex, le_iff]
    exact vertex_le_edge.2 (Or.inr rfl)
  have hne : onVertex e (parent s) ≠ onVertex e s := fun h ↦ parent_ne hs (onVertex_injective e h)
  cases hz : e (edge s hs) with
  | vertex t =>
    rw [hz, le_vertex] at h₁ h₂
    exact absurd (vertex.inj (h₂.trans h₁.symm)) hne
  | pendant t ht =>
    rw [hz, vertex_le_pendant] at h₁ h₂
    exact absurd (h₂.trans h₁.symm) hne
  | edge t ht =>
    rw [hz, vertex_le_edge] at h₁ h₂
    rcases h₁ with h₁ | h₁ <;> rcases h₂ with h₂ | h₂
    · exact absurd (h₂.trans h₁.symm) hne
    · exact Or.inl (h₁ ▸ h₂)
    · exact Or.inr (h₂ ▸ h₁)
    · exact absurd (h₂.trans h₁.symm) hne

private theorem onVertex_parent (n : ℕ) : ∀ s : Finset A, s.card = n → s.Nonempty →
    onVertex e (parent s) = parent (onVertex e s) := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro s hn hs
    refine (onVertex_adjacent e hs).resolve_right fun h ↦ ?_
    have hp : (parent s).Nonempty := by
      by_contra hp
      rw [Finset.not_nonempty_iff_eq_empty.1 hp, onVertex_empty] at h
      exact (onVertex_nonempty e hs).ne_empty (h.trans (by simp [parent]))
    have hc := card_parent s
    have hpos := hs.card_pos
    rw [← ih _ (by omega) _ rfl hp] at h
    have := congrArg Finset.card (onVertex_injective e h)
    rw [card_parent, hc] at this
    omega

private theorem parent_insert {s : Finset A} {b : A} (h : ∀ a ∈ s, b < a) :
    ∃ hb : (insert b s).Nonempty, (insert b s).min' hb = b ∧ parent (insert b s) = s := by
  have hb := Finset.insert_nonempty b s
  have hm : (insert b s).min' hb = b := by
    refine le_antisymm (Finset.min'_le _ _ (Finset.mem_insert_self b s))
      (Finset.le_min' _ _ _ fun a ha ↦ ?_)
    rcases Finset.mem_insert.1 ha with rfl | ha
    exacts [le_rfl, (h a ha).le]
  refine ⟨hb, hm, ?_⟩
  rw [parent_of_nonempty hb, hm, Finset.erase_insert fun hbs ↦ (h b hbs).false]

private theorem min_lt_min_parent {s : Finset A} (hs : s.Nonempty) (hp : (parent s).Nonempty) :
    s.min' hs < (parent s).min' hp := by
  have h : (parent s).min' hp ∈ s.erase (s.min' hs) :=
    parent_of_nonempty hs ▸ (parent s).min'_mem hp
  exact Finset.min'_lt_of_mem_erase_min' s hs h

private theorem onVertex_min [WellFoundedLT A] (b : A) : ∀ (s : Finset A) (hs : s.Nonempty),
    s.min' hs = b → (onVertex e s).min' (onVertex_nonempty e hs) = b := by
  induction b using WellFoundedLT.induction with
  | _ b ih =>
    intro s hs hb
    refine le_antisymm (le_of_not_gt fun hlt ↦ ?_) (le_of_not_gt fun hlt ↦ ?_)
    · -- The image has a child with least element `b`, which comes from a child of `s`.
      obtain ⟨hu, hmin, hpar⟩ := parent_insert (s := onVertex e s) (b := b)
        fun a ha ↦ hlt.trans_le (Finset.min'_le _ _ ha)
      set u := insert b (onVertex e s)
      let v := onVertex e.symm u
      have hv : onVertex e v = u := onVertex_symm e u
      have hvn : v.Nonempty := onVertex_nonempty e.symm hu
      have hvp : parent v = s := onVertex_injective e (by
        rw [onVertex_parent e _ v rfl hvn, hv, hpar])
      have hvb : v.min' hvn < b := by
        have := min_lt_min_parent hvn (hvp ▸ hs)
        simp only [hvp] at this
        exact this.trans_eq hb
      have := ih _ hvb v hvn rfl
      simp only [hv] at this
      exact hvb.ne (this.symm.trans hmin)
    · -- The child of `s` with the smaller least element has nowhere to go.
      set c := (onVertex e s).min' (onVertex_nonempty e hs)
      obtain ⟨hu, hmin, hpar⟩ := parent_insert (s := s) (b := c)
        fun a ha ↦ (hlt.trans_eq hb.symm).trans_le (Finset.min'_le _ _ ha)
      have h := onVertex_parent e _ _ rfl hu
      rw [hpar] at h
      have hlt' := min_lt_min_parent (onVertex_nonempty e hu) (h ▸ onVertex_nonempty e hs)
      simp only [← h] at hlt'
      exact hlt'.ne (ih _ hlt _ hu hmin)

private theorem onVertex_eq [WellFoundedLT A] (n : ℕ) : ∀ s : Finset A, s.card = n →
    onVertex e s = s := by
  induction n with
  | zero =>
    intro s hs
    rw [Finset.card_eq_zero.1 hs, onVertex_empty]
  | succ n ih =>
    intro s hs
    have hn : s.Nonempty := Finset.card_pos.1 (by omega)
    have hp := onVertex_parent e _ s rfl hn
    rw [ih _ (by rw [card_parent, hs]; rfl), parent_of_nonempty hn,
      parent_of_nonempty (onVertex_nonempty e hn), onVertex_min e _ s hn rfl] at hp
    have h₁ := Finset.insert_erase (s.min'_mem hn)
    have h₂ := Finset.insert_erase ((onVertex e s).min'_mem (onVertex_nonempty e hn))
    rw [onVertex_min e _ s hn rfl] at h₂
    rw [← h₂, ← hp, h₁]

/-- The identity is the only homeomorphism. -/
instance rigid [WellFoundedLT A] : RigidSpace (DescendingTree A) where
  out e := by
    have hv (s : Finset A) : e (vertex s) = vertex s := by
      rw [apply_vertex, onVertex_eq e _ s rfl]
    have hle (s : Finset A) (x : DescendingTree A) : vertex s ≤ e x ↔ vertex s ≤ x := by
      conv_lhs => rw [← hv s, le_iff]
    ext x
    change e x = x
    -- A point which is not a vertex is determined by the vertices below it.
    cases x with
    | vertex s => exact hv s
    | pendant s hs =>
      have h := fun t ↦ hle t (pendant s hs)
      cases hz : e (pendant s hs) with
      | vertex t => cases e.injective (hz.trans (hv t).symm)
      | pendant t ht =>
        simp only [hz, vertex_le_pendant] at h
        obtain rfl := (h t).1 rfl
        rfl
      | edge t ht =>
        simp only [hz, vertex_le_pendant, vertex_le_edge] at h
        exact absurd (((h _).1 (Or.inr rfl)).trans ((h _).1 (Or.inl rfl)).symm) (parent_ne ht)
    | edge s hs =>
      have h := fun t ↦ hle t (edge s hs)
      cases hz : e (edge s hs) with
      | vertex t => cases e.injective (hz.trans (hv t).symm)
      | pendant t ht =>
        simp only [hz, vertex_le_pendant, vertex_le_edge] at h
        exact absurd (((h _).2 (Or.inr rfl)).trans ((h _).2 (Or.inl rfl)).symm) (parent_ne hs)
      | edge t ht =>
        simp only [hz, vertex_le_edge] at h
        obtain rfl : t = s := by
          refine ((h t).1 (Or.inl rfl)).resolve_right fun h₁ ↦ ?_
          rcases (h s).2 (Or.inl rfl) with h₂ | h₂
          · exact parent_ne hs (h₁.symm.trans h₂.symm)
          · have c₁ := congrArg Finset.card h₁
            have c₂ := congrArg Finset.card h₂
            rw [card_parent] at c₁ c₂
            have := hs.card_pos
            omega
        rfl

end Rigid

/-! ### Contractibility -/

/-- The set of a point: the vertex itself, or the first end of an edge. -/
def label : DescendingTree A → Finset A
  | vertex s => s
  | pendant s _ => s
  | edge s _ => s

/-- The greatest `n` elements of a finite set. -/
def trunc (n : ℕ) (s : Finset A) : Finset A := parent^[s.card - n] s

private theorem card_iterate (k : ℕ) (s : Finset A) : (parent^[k] s).card = s.card - k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [iterate_succ_apply', card_parent, ih]
    omega

theorem trunc_of_card_le {n : ℕ} {s : Finset A} (h : s.card ≤ n) : trunc n s = s := by
  simp [trunc, Nat.sub_eq_zero_of_le h]

theorem trunc_parent {n : ℕ} {s : Finset A} (h : n < s.card) : trunc n (parent s) = trunc n s := by
  unfold trunc
  rw [← iterate_succ_apply, card_parent]
  congr 2
  omega

theorem trunc_succ_nonempty {n : ℕ} {s : Finset A} (h : n < s.card) :
    (trunc (n + 1) s).Nonempty := by
  rw [← Finset.card_pos, trunc, card_iterate]
  omega

theorem parent_trunc_succ {n : ℕ} {s : Finset A} (h : n < s.card) :
    parent (trunc (n + 1) s) = trunc n s := by
  unfold trunc
  rw [← iterate_succ_apply' parent]
  congr 2
  omega

/-- Keep the vertices with at most `n` elements and the edges between them, and move every other
point to the vertex given by its greatest `n` elements. -/
def low (n : ℕ) : DescendingTree A → DescendingTree A
  | vertex s => vertex (trunc n s)
  | pendant s h => if s.card < n then pendant s h else vertex (trunc n s)
  | edge s h => if s.card ≤ n then edge s h else vertex (trunc n s)

/-- Keep the points belonging to sets with at most `n` elements, and move every other point to
the edge which leaves this part of the tree in its direction. -/
def high (n : ℕ) (x : DescendingTree A) : DescendingTree A :=
  if h : n < (label x).card then edge (trunc (n + 1) (label x)) (trunc_succ_nonempty h) else x

private theorem low_monotone (n : ℕ) : Monotone (low (A := A) n) := by
  rintro x y (rfl | ⟨s, rfl, hs⟩)
  · exact le_rfl
  cases y with
  | vertex t => exact hs.elim
  | pendant t ht =>
    obtain rfl : s = t := hs
    by_cases h : s.card < n
    · simp [low, h, trunc_of_card_le h.le, vertex_le_pendant]
    · simp [low, h]
  | edge t ht =>
    by_cases h : t.card ≤ n
    · have hp : (parent t).card ≤ n := (card_parent t).trans_le (by omega)
      rcases hs with rfl | hs
      · simp [low, h, trunc_of_card_le h, vertex_le_edge]
      · obtain rfl : s = parent t := hs
        simp [low, h, trunc_of_card_le hp, vertex_le_edge]
    · rcases hs with rfl | hs
      · simp [low, h]
      · obtain rfl : s = parent t := hs
        simp [low, h, trunc_parent (not_le.1 h)]

private theorem high_monotone (n : ℕ) : Monotone (high (A := A) n) := by
  rintro x y (rfl | ⟨s, rfl, hs⟩)
  · exact le_rfl
  cases y with
  | vertex t => exact hs.elim
  | pendant t ht =>
    obtain rfl : s = t := hs
    by_cases h : n < s.card
    · simp [high, label, h]
    · simp [high, label, h, vertex_le_pendant]
  | edge t ht =>
    by_cases h : n < t.card
    · rcases hs with rfl | hs
      · simp [high, label, h]
      · obtain rfl : s = parent t := hs
        by_cases hp : n < (parent t).card
        · have h1 : n + 1 < t.card := by rw [card_parent] at hp; omega
          simp [high, label, h, hp, trunc_parent h1]
        · have : t.card = n + 1 := by rw [card_parent] at hp; omega
          simp [high, label, h, hp, vertex_le_edge, trunc_of_card_le this.le]
    · have hp : ¬n < (parent t).card := by rw [card_parent]; omega
      rcases hs with rfl | hs
      · simp [high, label, h, vertex_le_edge]
      · obtain rfl : s = parent t := hs
        simp [high, label, h, hp, vertex_le_edge]

private theorem low_le_high (n : ℕ) (x : DescendingTree A) : low n x ≤ high n x := by
  by_cases h : n < (label x).card
  · have hv : low n x = vertex (trunc n (label x)) := by
      cases x with
      | vertex s => rfl
      | pendant s hs => simp [low, label, show ¬s.card < n from (not_lt.2 (le_of_lt h))]
      | edge s hs => simp [low, label, show ¬s.card ≤ n from not_le.2 h]
    rw [hv, high, dite_eq_left h, vertex_le_edge]
    exact Or.inr (parent_trunc_succ h).symm
  · rw [high, dite_eq_right h]
    cases x with
    | vertex s => exact (congrArg vertex (trunc_of_card_le (not_lt.1 h))).le
    | pendant s hs =>
      by_cases h' : s.card < n
      · simp [low, h']
      · simp [low, h', vertex_le_pendant, trunc_of_card_le (show s.card ≤ n from not_lt.1 h)]
    | edge s hs => simp [low, show s.card ≤ n from not_lt.1 h]

private theorem low_succ_le_high (n : ℕ) (x : DescendingTree A) : low (n + 1) x ≤ high n x := by
  by_cases h : n < (label x).card
  · rw [high, dite_eq_left h]
    cases x with
    | vertex s => exact vertex_le_edge.2 (Or.inl rfl)
    | pendant s hs =>
      have h' : ¬s.card < n + 1 := not_lt.2 (Nat.succ_le_of_lt h)
      simp [low, h', vertex_le_edge, label]
    | edge s hs =>
      by_cases h' : s.card ≤ n + 1
      · simp [low, h', label, trunc_of_card_le h']
      · simp [low, h', vertex_le_edge, label]
  · rw [high, dite_eq_right h]
    have h := not_lt.1 h
    cases x with
    | vertex s => exact (congrArg vertex (trunc_of_card_le (Nat.le_succ_of_le h))).le
    | pendant s hs => simp [low, Nat.lt_succ_of_le (show s.card ≤ n from h)]
    | edge s hs => simp [low, Nat.le_succ_of_le (show s.card ≤ n from h)]

private theorem card_label_le {x y : DescendingTree A} (h : x ≤ y) :
    (label y).card ≤ (label x).card + 1 := by
  rcases h with rfl | ⟨s, rfl, hs⟩
  · omega
  cases y with
  | vertex t => exact hs.elim
  | pendant t ht =>
    obtain rfl : s = t := hs
    exact Nat.le_succ _
  | edge t ht =>
    rcases hs with rfl | hs
    · exact Nat.le_succ _
    · obtain rfl : s = parent t := hs
      have := card_parent t
      simp only [label]
      omega

/-- Move each point along its path to the empty set. -/
instance contractible : ContractibleSpace (DescendingTree A) := by
  let f (n : ℕ) : DescendingTree A → DescendingTree A :=
    if Even n then low (n / 2) else high (n / 2)
  have hf0 (n : ℕ) : f (2 * n) = low n := by simp [f]
  have hf1 (n : ℕ) : f (2 * n + 1) = high n := by
    simp only [f, show ¬Even (2 * n + 1) by simp, ite_false]
    congr 1
    omega
  have hf (n : ℕ) : ∃ m, m = n / 2 ∧ (f n = low m ∨ f n = high m) := by
    refine ⟨_, rfl, ?_⟩
    unfold f
    split_ifs <;> simp
  refine FenceContraction.contractible f (fun n ↦ ?_) (vertex ∅) (fun x ↦ ?_) (fun n x ↦ ?_)
    (fun n x ↦ ?_) fun x ↦ ⟨2 * (label x).card + 4, fun n hn y hy ↦ ?_⟩
  · obtain ⟨m, -, h | h⟩ := hf n <;> rw [h]
    exacts [low_monotone m, high_monotone m]
  · rw [show 0 = 2 * 0 from rfl, hf0]
    have h0 (s : Finset A) : trunc 0 s = ∅ := by
      rw [← Finset.card_eq_zero, trunc, card_iterate]
      omega
    cases x with
    | vertex s => simp [low, h0]
    | pendant s hs => simp [low, h0]
    | edge s hs => simp [low, h0, hs.ne_empty]
  · rw [hf0, hf1]
    exact low_le_high n x
  · rw [show 2 * n + 2 = 2 * (n + 1) by ring, hf0, hf1]
    exact low_succ_le_high n x
  · have hc := card_label_le hy
    obtain ⟨m, hm, h | h⟩ := hf n <;> rw [h]
    · have : (label y).card < m := by omega
      cases y with
      | vertex s => exact congrArg vertex (trunc_of_card_le (le_of_lt this))
      | pendant s hs => exact ite_eq_left this
      | edge s hs => exact ite_eq_left (le_of_lt this)
    · exact dite_eq_right (by omega)

/-! ### Covers -/

/-- Each point lies above a vertex. -/
theorem vertex_label_le (x : DescendingTree A) : vertex (label x) ≤ x := by
  cases x with
  | vertex s => exact le_rfl
  | pendant s h => exact vertex_le_pendant.2 rfl
  | edge s h => exact vertex_le_edge.2 (Or.inl rfl)

/-- The private points are missed by countably many least neighbourhoods. -/
theorem not_weaklyLindelof [Uncountable A] : ¬WeaklyLindelofSpace (DescendingTree A) := by
  intro h
  obtain ⟨V, hVU, hV, hd⟩ := h.out (range fun s : Finset A ↦ Ici (vertex s))
    (by rintro _ ⟨s, rfl⟩; exact isOpen_Ici _)
    (eq_univ_of_forall fun x ↦ ⟨_, ⟨label x, rfl⟩, vertex_label_le x⟩)
  have hinj : Injective fun a : A ↦ Ici (vertex ({a} : Finset A)) := fun a b hab ↦ by
    simpa using vertex.inj (Ici_injective hab)
  refine not_countable_univ ((hV.preimage_of_injOn hinj.injOn).mono fun a _ ↦ ?_)
  obtain ⟨x, hx, W, hW, hxW⟩ := hd.inter_open_nonempty _
    (isOpen_Ici (pendant {a} (Finset.singleton_nonempty a))) ⟨_, self_mem_Ici⟩
  obtain rfl := eq_of_le (by simp) hx
  obtain ⟨s, rfl⟩ := hVU hW
  rwa [vertex_le_pendant.1 hxW] at hW

/-- Assign to each vertex a member of a cover containing its least neighbourhood. The unions of
the least neighbourhoods with the same assignment shrink the cover, and each point belongs to at
most two of them. -/
private theorem shrink {ι : Type*} (U : ι → Set (DescendingTree A)) (hU : ∀ i, IsOpen (U i))
    (hc : ⋃ i, U i = univ) : ∃ V : ι → Set (DescendingTree A), (∀ i, IsOpen (V i)) ∧
      (∀ i, V i ⊆ U i) ∧ ⋃ i, V i = univ ∧ ∀ x, ∃ a b, {i | x ∈ V i} ⊆ {a, b} := by
  choose c hc using fun s : Finset A ↦ mem_iUnion.1 (hc ▸ mem_univ (vertex s))
  refine ⟨fun i ↦ ⋃ s ∈ c ⁻¹' {i}, Ici (vertex s), fun i ↦ isOpen_biUnion fun _ _ ↦ isOpen_Ici _,
    fun i ↦ ?_, eq_univ_of_forall fun x ↦ ?_, fun x ↦ ⟨c (label x), c (parent (label x)), ?_⟩⟩
  · refine iUnion₂_subset fun s hs x hx ↦ mem_of_le (hU i) hx ?_
    exact (show c s = i from hs) ▸ hc s
  · exact mem_iUnion.2 ⟨c (label x), mem_iUnion₂.2 ⟨label x, rfl, vertex_label_le x⟩⟩
  · intro i hi
    obtain ⟨s, rfl, hs⟩ := mem_iUnion₂.1 hi
    cases x with
    | vertex t => exact Or.inl (congrArg c (vertex.inj (le_vertex.1 hs)))
    | pendant t ht => exact Or.inl (congrArg c (vertex_le_pendant.1 hs))
    | edge t ht => exact (vertex_le_edge.1 hs).imp (congrArg c) (congrArg c)

/-- The covering dimension is at most one. -/
theorem finiteDimensional : FiniteDimensionalSpace (DescendingTree A) := by
  refine ⟨1, fun n U hU hc ↦ ?_⟩
  obtain ⟨V, hV, hVU, hVc, h⟩ := shrink U hU hc
  refine ⟨V, hV, hVU, hVc, fun x ↦ ?_⟩
  obtain ⟨a, b, hab⟩ := h x
  exact (ncard_le_ncard hab (toFinite _)).trans ((ncard_insert_le a {b}).trans (by simp))

/-- Every open cover has an open refinement with at most two members at each point. -/
theorem metacompact : MetacompactSpace (DescendingTree A) := by
  refine ⟨fun U hU hc ↦ ?_⟩
  obtain ⟨V, hV, hVU, hVc, h⟩ := shrink (fun u : U ↦ u.val) (fun u ↦ hU u u.property)
    (by rw [← sUnion_eq_iUnion, hc])
  refine ⟨range V, ?_, by rw [sUnion_range, hVc], fun x ↦ ?_, ?_⟩
  · rintro _ ⟨u, rfl⟩
    exact hV u
  · obtain ⟨a, b, hab⟩ := h x
    refine Set.Finite.to_subtype ?_
    have hfin := ((toFinite {a, b}).subset hab).image V
    refine (hfin.preimage Subtype.val_injective.injOn).subset ?_
    rintro ⟨_, u, rfl⟩ hu
    exact ⟨u, hu, rfl⟩
  · rintro _ ⟨u, rfl⟩
    exact ⟨u, u.property, hVU u⟩

/-- The space is quasi-sober because every nonempty set has a maximal point. -/
theorem quasiSober : QuasiSober (DescendingTree A) := by
  refine ⟨fun {S} hS hc ↦ ?_⟩
  obtain ⟨x, hx, hmax⟩ : ∃ x ∈ S, ∀ y ∈ S, x ≤ y → y = x := by
    by_cases h : ∃ x ∈ S, ∀ s, x ≠ vertex s
    · obtain ⟨x, hx, hv⟩ := h
      exact ⟨x, hx, fun y _ hy ↦ (eq_of_le hv hy).symm⟩
    · push Not at h
      obtain ⟨x, hx⟩ := hS.nonempty
      refine ⟨x, hx, fun y hy hxy ↦ ?_⟩
      obtain ⟨s, rfl⟩ := h y hy
      exact (le_vertex.1 hxy).symm
  refine ⟨x, ?_⟩
  refine subset_antisymm (closure_minimal (singleton_subset_iff.2 hx) hc) fun y hy ↦ ?_
  obtain ⟨z, hz, hxz, hyz⟩ := hS.isPreirreducible _ _ (isOpen_Ici x) (isOpen_Ici y)
    ⟨x, hx, self_mem_Ici⟩ ⟨y, hy, self_mem_Ici⟩
  obtain rfl := hmax z hz hxz
  exact specializes_iff_mem_closure.1 (Topology.IsUpperSet.specializes_iff_le.2 hyz)

/-- Least neighbourhoods are compact. -/
private theorem isCompact_least (x : DescendingTree A) : IsCompact (Ici x) := by
  refine isCompact_of_finite_subcover fun {ι} V hV hx ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hx self_mem_Ici)
  exact ⟨{i}, fun y hy ↦ mem_iUnion₂.2 ⟨i, by simp,
    Topology.IsUpperSet.isOpen_iff_isUpperSet.1 (hV i) hy hi⟩⟩

/-- Two different points have at most two common points above them, unless they are
comparable. -/
private theorem isCompact_inter_least (x y : DescendingTree A) : IsCompact (Ici x ∩ Ici y) := by
  by_cases hxy : x ≤ y
  · rw [inter_eq_right.2 (Ici_subset_Ici.2 hxy)]
    exact isCompact_least y
  by_cases hyx : y ≤ x
  · rw [inter_eq_left.2 (Ici_subset_Ici.2 hyx)]
    exact isCompact_least x
  refine Set.Finite.isCompact ?_
  by_cases hx : ∀ s, x ≠ vertex s
  · exact (finite_singleton x).subset fun z hz ↦ (eq_of_le hx hz.1).symm
  by_cases hy : ∀ s, y ≠ vertex s
  · exact (finite_singleton y).subset fun z hz ↦ (eq_of_le hy hz.2).symm
  push Not at hx hy
  obtain ⟨s, rfl⟩ := hx
  obtain ⟨t, rfl⟩ := hy
  -- A common point above two vertices is the edge at one of them.
  have hinj : (label ⁻¹' {s, t} : Set (DescendingTree A)).Finite := by
    have hf (u : Finset A) : (label ⁻¹' {u}).Finite := by
      by_cases hu : u.Nonempty
      · refine (toFinite {vertex u, pendant u hu, edge u hu}).subset ?_
        rintro (v | ⟨v, hv⟩ | ⟨v, hv⟩) (rfl : v = u) <;> simp
      · refine (finite_singleton (vertex u)).subset ?_
        rintro (v | ⟨v, hv⟩ | ⟨v, hv⟩) (rfl : v = u)
        exacts [rfl, absurd hv hu, absurd hv hu]
    exact ((hf s).union (hf t)).subset fun x hx ↦ hx
  refine hinj.subset fun z ⟨hsz, htz⟩ ↦ ?_
  cases z with
  | vertex u => exact Or.inl (vertex.inj (le_vertex.1 hsz)).symm
  | pendant u hu => exact Or.inl (vertex_le_pendant.1 hsz).symm
  | edge u hu =>
    rcases vertex_le_edge.1 hsz with h | h
    · exact Or.inl h.symm
    rcases vertex_le_edge.1 htz with h' | h'
    · exact Or.inr h'.symm
    · exact absurd (h.trans h'.symm ▸ le_rfl) hxy

/-- A compact upper set is a finite union of least neighbourhoods. -/
instance coherent : CoherentSpace (DescendingTree A) where
  isCompact_inter K L hK hK' hL hL' := by
    have key {M : Set (DescendingTree A)} (hM : IsCompact M) :
        ∃ t : Finset (DescendingTree A), ↑t ⊆ M ∧ M ⊆ ⋃ x ∈ t, Ici x := by
      obtain ⟨t, ht, h⟩ := hM.elim_nhds_subcover Ici fun x _ ↦
        (Topology.IsUpperSet.isOpen_iff_isUpperSet.2 (IsUpperSet.Ici x)).mem_nhds self_mem_Ici
      exact ⟨t, ht, h⟩
    have up {M : Set (DescendingTree A)} (hM : IsSaturated M) {x} (hx : x ∈ M) :
        Ici x ⊆ M := by
      intro y hy
      exact isSaturated_iff_forall_specLE.1 hM x hx y
        (specLE_iff_specializes.2 (Topology.IsUpperSet.specializes_iff_le.2 hy))
    obtain ⟨s, hs, hKs⟩ := key hK
    obtain ⟨t, ht, hLt⟩ := key hL
    have h : K ∩ L = ⋃ x ∈ s, ⋃ y ∈ t, Ici x ∩ Ici y := by
      ext z
      simp only [mem_inter_iff, mem_iUnion, exists_prop]
      constructor
      · rintro ⟨h₁, h₂⟩
        obtain ⟨x, hx, hxz⟩ := mem_iUnion₂.1 (hKs h₁)
        obtain ⟨y, hy, hyz⟩ := mem_iUnion₂.1 (hLt h₂)
        exact ⟨x, hx, y, hy, hxz, hyz⟩
      · rintro ⟨x, hx, y, hy, hxz, hyz⟩
        exact ⟨up hK' (hs hx) hxz, up hL' (ht hy) hyz⟩
    rw [h]
    exact s.isCompact_biUnion fun x _ ↦ t.isCompact_biUnion fun y _ ↦ isCompact_inter_least x y

/-- A vertex is not in the interior of the closure of another least neighbourhood, as it has a
private point or many edges. -/
theorem semiregular [Infinite A] : SemiregularSpace (DescendingTree A) := by
  have hcl {U : Set (DescendingTree A)} {x : DescendingTree A} (h : x ∈ closure U) :
      ∃ y ∈ U, x ≤ y := by
    obtain ⟨y, hxy, hy⟩ := mem_closure_iff.1 h _ (isOpen_Ici x) self_mem_Ici
    exact ⟨y, hy, hxy⟩
  have hreg (x : DescendingTree A) : IsRegularOpen (Ici x) := by
    refine subset_antisymm (fun y hy ↦ ?_) (interior_maximal subset_closure (isOpen_Ici x))
    have hup {z : DescendingTree A} (hz : ∀ s, z ≠ vertex s) (h : y ≤ z) : x ≤ z := by
      obtain ⟨w, hw, hzw⟩ := hcl (interior_subset (mem_of_le isOpen_interior h hy))
      exact eq_of_le hz hzw ▸ hw
    by_cases hv : ∀ s, y ≠ vertex s
    · exact hup hv le_rfl
    push Not at hv
    obtain ⟨s, rfl⟩ := hv
    rcases s.eq_empty_or_nonempty with rfl | hs
    · obtain ⟨a, b, hab⟩ := exists_pair_ne A
      have h (c : A) : x ≤ edge {c} (Finset.singleton_nonempty c) :=
        hup (by simp) (vertex_le_edge.2 (Or.inr (by simp [parent])))
      cases x with
      | vertex t =>
        have ha := vertex_le_edge.1 (h a)
        have hb := vertex_le_edge.1 (h b)
        simp only [parent, Finset.singleton_nonempty, dite_true, Finset.min'_singleton,
          Finset.erase_singleton] at ha hb
        rcases ha with rfl | rfl
        · simp [hab] at hb
        · exact self_mem_Ici
      | pendant t ht => cases eq_of_le (by simp) (h a)
      | edge t ht =>
        have := (eq_of_le (by simp) (h a)).symm.trans (eq_of_le (by simp) (h b))
        simp [hab] at this
    · have h₁ : x ≤ pendant s hs := hup (by simp) (vertex_le_pendant.2 rfl)
      have h₂ : x ≤ edge s hs := hup (by simp) (vertex_le_edge.2 (Or.inl rfl))
      rcases h₁ with rfl | ⟨t, rfl, ht⟩
      · cases eq_of_le (x := pendant s hs) (by simp) h₂
      · exact (congrArg vertex ht).le
  rw [semiregularSpace_iff_isRegularOpen]
  exact TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds
    (fun _ hs ↦ IsRegularOpen.isOpen hs) fun x U hx hU ↦
    ⟨Ici x, hreg x, self_mem_Ici, fun y hy ↦ mem_of_le hU hy hx⟩

/-! ### Two sizes -/

/-- An infinite index set has as many points as the tree over it. -/
theorem cardinality [Infinite A] : #(DescendingTree A) = #A := by
  have hω := Cardinal.aleph0_le_mk A
  refine le_antisymm ?_ (Cardinal.mk_le_of_injective (f := fun a ↦ vertex {a}) fun a b h ↦
    Finset.singleton_injective (vertex.inj h))
  let f : DescendingTree A → Finset A × Fin 3
    | vertex s => (s, 0)
    | pendant s _ => (s, 1)
    | edge s _ => (s, 2)
  have hf : Injective f := by
    rintro (s | ⟨s, hs⟩ | ⟨s, hs⟩) (t | ⟨t, ht⟩ | ⟨t, ht⟩) h <;> simp_all [f]
  refine (Cardinal.mk_le_of_injective hf).trans ?_
  rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_finset_of_infinite]
  exact (Cardinal.mul_eq_left hω ((Cardinal.lt_aleph0_of_finite _).le.trans hω) (by simp)).le

/-- A dense set contains every private point. -/
theorem density_lt {κ : Cardinal} (h : κ < #A) : ¬Cardinals.density (DescendingTree A) ≤ κ := by
  rw [not_le]
  obtain ⟨D, hD, hc⟩ := Cardinals.exists_dense_mk_le_density (DescendingTree A)
  refine h.trans_le (le_trans ?_ hc)
  have hmem (a : A) : pendant {a} (Finset.singleton_nonempty a) ∈ D := by
    obtain ⟨p, hp, hpD⟩ := hD.inter_open_nonempty _
      (isOpen_Ici (pendant {a} (Finset.singleton_nonempty a))) ⟨_, self_mem_Ici⟩
    exact (eq_of_le (by simp) hp) ▸ hpD
  exact Cardinal.mk_le_of_injective (f := fun a ↦ (⟨_, hmem a⟩ : D)) fun a b h ↦ by
    exact Finset.singleton_injective (congrArg (fun p : D ↦ label p.val) h)

/-- The first uncountable ordinal. -/
abbrev OmegaOne : Type := (ℵ₁ : Cardinal.{0}).ord.ToType

/-- An ordinal with more than `2 ^ 𝔠` elements. -/
abbrev Large : Type := (Order.succ (2 ^ 𝔠 : Cardinal.{0})).ord.ToType

instance : Uncountable OmegaOne := by
  rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_ord_toType]
  exact Cardinal.aleph0_lt_aleph_one

/-- The large index set has more than `2 ^ 𝔠` elements. -/
theorem lt_mk_large : (2 ^ 𝔠 : Cardinal.{0}) < #Large := by
  rw [Cardinal.mk_ord_toType]
  exact Order.lt_succ _

/-- The large index set has more than continuum many elements. -/
theorem continuum_lt_mk_large : 𝔠 < #Large := (Cardinal.cantor 𝔠).trans lt_mk_large

instance : Uncountable Large :=
  Cardinal.aleph0_lt_mk_iff.mp (Cardinal.aleph0_lt_continuum.trans continuum_lt_mk_large)

/-- The tree over the first uncountable ordinal has `ℵ₁` points. -/
theorem omegaOne_cardinality : #(DescendingTree OmegaOne) = ℵ₁ :=
  cardinality.trans (Cardinal.mk_ord_toType _)

/-- The large tree has more than `2 ^ 𝔠` points. -/
theorem large_cardinality : ¬#(DescendingTree Large) ≤ 2 ^ 𝔠 := by
  rw [cardinality, not_le]
  exact lt_mk_large

/-- The large tree has no dense set of size at most `𝔠`. -/
theorem large_density : ¬Cardinals.density (DescendingTree Large) ≤ 𝔠 :=
  density_lt continuum_lt_mk_large

end DescendingTree

end TopologyByExample

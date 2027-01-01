/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottDenseLower

/-!
# Closed restrictions of compact sets in the specialization order

Fix an open set `W` exhausted by compact sets. A piece is a compact
subset of the principal ideal of a point `b ∈ W`, with upper closure
covering the part of this ideal in `W`. One can restrict the piece to
a relatively closed subset and decrease `b`.

Call a point of the piece an anchor if every neighbourhood of the
point contains such a restriction. The anchors themselves form a
piece with the original bound. Relative closedness will allow taking
intersections along infinite decreasing sequences.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

public section

open Set TopologyByExample.ScottDenseLower

namespace TopologyByExample.FirstCountableScott

/-- An open set with a compact exhaustion. -/
structure Window (X : Type*) [TopologicalSpace X] where
  /-- The open set in which we choose common lower bounds. -/
  region : Set X
  isOpen : IsOpen region
  /-- The compact sets exhausting the open set. -/
  level : ℕ → Set X
  compact : ∀ n, IsCompact (level n)
  inside : ∀ n, level n ⊆ interior (level (n + 1))
  sub : ∀ n, level n ⊆ region
  exhausts : ∀ x ∈ region, ∃ n, x ∈ level n

variable {X : Type*} [TopologicalSpace X]

/-- Being a relatively closed subset, recorded by an ambient closed set. -/
@[expose] def Restricts (A B : Set X) : Prop :=
  ∃ C : Set X, IsClosed C ∧ A = B ∩ C

namespace Restricts

variable {A B D : Set X}

/-- A relative restriction is a subset. -/
theorem subset (h : Restricts A B) : A ⊆ B := by
  obtain ⟨_, _, rfl⟩ := h
  exact inter_subset_left

/-- The whole set is allowed. -/
theorem refl (A : Set X) : Restricts A A := ⟨univ, isClosed_univ, (inter_univ A).symm⟩

/-- Relative restrictions compose. -/
theorem trans (h : Restricts A B) (h' : Restricts B D) : Restricts A D := by
  obtain ⟨C, hc, rfl⟩ := h
  obtain ⟨E, he, rfl⟩ := h'
  exact ⟨E ∩ C, he.inter hc, inter_assoc _ _ _⟩

/-- It is enough that the initial set be compact and the successive
restrictions be nonempty. -/
theorem intersection (S : ℕ → Set X) (hk : IsCompact (S 0)) (hne : ∀ i, (S i).Nonempty)
    (hs : ∀ i, Restricts (S (i + 1)) (S i)) : ∃ x, ∀ i, x ∈ S i := by
  have hm : Antitone S := antitone_nat_of_succ_le fun i ↦ (hs i).subset
  have h (i) : Restricts (S i) (S 0) := by
    induction i with
    | zero => exact refl _
    | succ i ih => exact (hs i).trans ih
  unfold Restricts at h
  choose C hc he using h
  have hfin (F : Finset ℕ) : (S 0 ∩ ⋂ i ∈ F, C i).Nonempty := by
    obtain ⟨x, hx⟩ := hne (F.sup id)
    refine ⟨x, hm (Nat.zero_le _) hx, mem_iInter₂.mpr fun i hi ↦ ?_⟩
    have hxi : x ∈ S i := hm (Finset.le_sup (f := id) hi) hx
    rw [he i] at hxi
    exact hxi.2
  obtain ⟨x, hx, hx'⟩ := hk.inter_iInter_nonempty C hc hfin
  exact ⟨x, fun i ↦ by rw [he i]; exact ⟨hx, mem_iInter.mp hx' i⟩⟩

end Restricts

/-- A compact set below a bound whose upper closure covers all
predecessors of that bound within the specified open set. -/
structure Piece (W : Window X) where
  /-- The compact set retained at this stage. -/
  carrier : Set X
  compact : IsCompact carrier
  /-- The point whose predecessors in the window must be covered. -/
  bound : X
  mem : bound ∈ W.region
  below : ∀ x ∈ carrier, SpecLE x bound
  covers : Covers W.region bound carrier

namespace Piece

variable {W : Window X} {p q r : Piece W}

/-- A refinement decreases the bound and restricts to a relatively closed set. -/
structure Refines (q p : Piece W) : Prop where
  closed : Restricts q.carrier p.carrier
  le : SpecLE q.bound p.bound

/-- Every piece refines itself. -/
theorem Refines.refl (p : Piece W) : p.Refines p :=
  ⟨Restricts.refl _, specLE_refl _⟩

/-- Refinements compose. -/
theorem Refines.trans (h : r.Refines q) (h' : q.Refines p) : r.Refines p :=
  ⟨h.closed.trans h'.closed, h.le.trans h'.le⟩

/-- A refinement is contained in the original piece. -/
theorem Refines.subset (h : q.Refines p) : q.carrier ⊆ p.carrier :=
  h.closed.subset

/-- A piece contains a predecessor of its bound. -/
theorem nonempty (p : Piece W) : p.carrier.Nonempty := by
  obtain ⟨x, hx, _⟩ := p.covers p.bound p.mem (specLE_refl _)
  exact ⟨x, hx⟩

/-- Decreasing the bound in the open set gives a refinement. -/
theorem restrict_bound (p : Piece W) {z : X} (hz : z ∈ W.region) (hle : SpecLE z p.bound) :
    ∃ q : Piece W, q.Refines p ∧ q.bound = z := by
  have h : Covers W.region z (p.carrier ∩ closure {z}) := by
    intro w hw hwz
    obtain ⟨a, ha, haw⟩ := p.covers w hw (hwz.trans hle)
    exact ⟨a, ⟨ha, haw.trans hwz⟩, haw⟩
  exact ⟨⟨_, p.compact.inter_right isClosed_closure, z, hz, fun _ hx ↦ hx.2, h⟩,
    ⟨⟨_, isClosed_closure, rfl⟩, hle⟩, rfl⟩

/-- At an anchor, a neighbourhood restriction is possible for every open
neighbourhood. The point need not belong to the smaller piece. -/
@[expose] def Anchor (p : Piece W) (x : X) : Prop :=
  x ∈ p.carrier ∧ ∀ U : Set X, IsOpen U → x ∈ U →
    ∃ q : Piece W, q.Refines p ∧ q.carrier ⊆ U

/-- An anchor for a refinement works for the original piece. -/
theorem Anchor.mono {x : X} (h : q.Anchor x) (hle : q.Refines p) : p.Anchor x := by
  refine ⟨hle.subset h.1, fun U hu hx ↦ ?_⟩
  obtain ⟨r, hr, hs⟩ := h.2 U hu hx
  exact ⟨r, hr.trans hle, hs⟩

/-- Compactness gives an anchor. -/
theorem exists_anchor (p : Piece W) : ∃ x, p.Anchor x := by
  obtain ⟨x, hx, h⟩ := compact_choice p.mem p.compact p.covers
  refine ⟨x, hx, fun U hu hxu ↦ ?_⟩
  obtain ⟨C, hc, hs, z, hz, hle, hcov⟩ := h U hu hxu
  let D := C ∩ closure {z}
  have hd : IsClosed D := hc.inter isClosed_closure
  have hcov' : Covers W.region z (p.carrier ∩ D) := by
    intro w hw hwz
    obtain ⟨a, ha, haw⟩ := hcov w hw hwz
    exact ⟨a, ⟨ha.1, ha.2, haw.trans hwz⟩, haw⟩
  exact ⟨⟨_, p.compact.inter_right hd, z, hz, fun _ ha ↦ ha.2.2, hcov'⟩,
    ⟨⟨D, hd, rfl⟩, hle⟩, fun _ ha ↦ hs ⟨ha.1, ha.2.1⟩⟩

/-- All the anchors together form a refinement. For coverage, decrease
the bound first and choose an anchor for the resulting piece. -/
theorem refine_to_anchors (p : Piece W) :
    ∃ q : Piece W, q.Refines p ∧ ∀ x ∈ q.carrier, p.Anchor x := by
  let C := {x | ∀ U : Set X, IsOpen U → x ∈ U →
    ∃ q : Piece W, q.Refines p ∧ q.carrier ⊆ U}
  have hc : IsClosed C := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro x hx
    change ¬ ∀ U : Set X, IsOpen U → x ∈ U →
      ∃ q : Piece W, q.Refines p ∧ q.carrier ⊆ U at hx
    obtain ⟨U, h⟩ := not_forall.mp hx
    obtain ⟨hu, h⟩ := not_imp.mp h
    obtain ⟨hx, h⟩ := not_imp.mp h
    exact ⟨U, fun y hy hy' ↦ h (hy' U hu hy), hu, hx⟩
  have hcov : Covers W.region p.bound (p.carrier ∩ C) := by
    intro z hz hle
    obtain ⟨q, hq, he⟩ := p.restrict_bound hz hle
    obtain ⟨x, hx⟩ := q.exists_anchor
    exact ⟨x, hx.mono hq, he ▸ q.below _ hx.1⟩
  exact ⟨⟨_, p.compact.inter_right hc, p.bound, p.mem, fun _ ha ↦ p.below _ ha.1, hcov⟩,
    ⟨⟨C, hc, rfl⟩, specLE_refl _⟩, fun _ hx ↦ hx⟩

end Piece

end TopologyByExample.FirstCountableScott

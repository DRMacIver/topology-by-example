/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Cocycle
public import Mathlib.Data.Set.Card
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Finite towers of double covers of nerves

Prescribe a spanning set of edges with vanishing first cohomology.
A cocycle on a larger graph has a potential on those prescribed edges.
The potential selects a lift of each vertex to the double cover, so the
induced graph on the lifts retains the prescribed edges. A non-exact
cocycle forces the loss of at least one other edge.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Nerve

variable {ι : Type*} {A B C : Nerve ι}

/-- Among vertices of each clique of the larger nerve, retained edges
form an equivalence relation. -/
def Sheets (B C : Nerve ι) : Prop :=
  C ≤ B ∧ ∀ ⦃i j k⦄, C.edge i j → C.edge j k → B.edge i k → C.edge i k

theorem sheets_self (B : Nerve ι) : B.Sheets B :=
  ⟨le_rfl, fun _ _ _ _ _ h ↦ h⟩

theorem Sheets.trans {D : Nerve ι} (h : B.Sheets C) (k : C.Sheets D) :
    B.Sheets D :=
  ⟨k.1.trans h.1, fun _ _ _ e f g ↦ k.2 e f (h.2 (k.1 e) (k.1 f) g)⟩

variable {c : ι → ι → Bit}

/-- The two-sheeted nerve determined by a cocycle. -/
def double (h : C.Cycle c) : Nerve (ι × Bit) where
  edge i j := C.edge i.1 j.1 ∧ c i.1 j.1 = i.2 + j.2
  refl i := ⟨C.refl _, by rw [h.diag, bit_double]⟩
  symm e := ⟨C.symm e.1, by rw [← h.symm e.1, e.2, add_comm]⟩

/-- Graph induced in the double cover by one lift of each vertex. -/
def retain (h : C.Cycle c) (p : ι → Bit) : Nerve ι where
  edge i j := (double h).edge (i, p i) (j, p j)
  refl i := (double h).refl (i, p i)
  symm := (double h).symm

theorem retain_edge (h : C.Cycle c) (p : ι → Bit) (i j : ι) :
    (retain h p).edge i j ↔ C.edge i j ∧ c i j = p i + p j :=
  Iff.rfl

theorem retain_sheets (h : C.Cycle c) (p : ι → Bit) : C.Sheets (retain h p) := by
  refine ⟨fun _ _ e ↦ e.1, ?_⟩
  intro i j k e f g
  refine (retain_edge h p _ _).mpr ⟨g, ?_⟩
  rw [← h e.1 f.1 g, (retain_edge .. |>.mp e).2, (retain_edge .. |>.mp f).2,
    add_assoc, ← add_assoc (p j), bit_double, zero_add]

theorem retain_lt (h : C.Cycle c) (p : ι → Bit) (hn : ¬C.Exact c) :
    retain h p < C := by
  refine ⟨(retain_sheets h p).1, fun hr ↦ hn ⟨p, fun i j e ↦ ?_⟩⟩
  exact ((retain_edge h p _ _).mp (hr e)).2

variable [Finite ι]

private def edges (A : Nerve ι) : Set (ι × ι) := {p | A.edge p.1 p.2}

private theorem size_lt (h : C < B) : (edges C).ncard < (edges B).ncard := by
  apply Set.ncard_lt_ncard _ (Set.toFinite _)
  refine ⟨fun _ e ↦ h.le e, fun h' ↦ h.not_ge (fun i j he ↦ ?_)⟩
  exact h' (show (i, j) ∈ edges B from he)

/-- Induct down from a nerve with split cocycles, descending at each
stage from a subgraph of the double cover. -/
theorem descent (hs : A.Splits) (hab : A ≤ B) {P : Nerve ι → Prop}
    (atTop : ∀ C, B.Sheets C → A ≤ C → C.Splits → P C)
    (down : ∀ C, B.Sheets C → A ≤ C → ∀ c (h : C.Cycle c) p,
      A ≤ retain h p → P (retain h p) → P C) : P B := by
  suffices ∀ C, B.Sheets C → A ≤ C → P C from this B (sheets_self B) hab
  intro C
  induction C using WellFounded.induction (measure (fun D ↦ (edges D).ncard)).wf with
  | h C ih =>
    intro hb ha
    by_cases h : C.Splits
    · exact atTop C hb ha h
    unfold Splits at h
    push Not at h
    obtain ⟨c, hc, hn⟩ := h
    obtain ⟨p, hp⟩ := hs c (hc.mono ha)
    have hr : A ≤ retain hc p := fun _ _ e ↦ ⟨ha e, hp e⟩
    exact down C hb ha c hc p hr
      (ih _ (size_lt (retain_lt hc p hn)) (hb.trans (retain_sheets hc p)) hr)

assert_standard_axioms descent

end TopologyByExample.FixedPointIndex.Cubical.Nerve

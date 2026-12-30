/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Countable
public import Mathlib.Order.Monotone.Basic

/-!
# Prescriptions and their realizations by Boolean coordinates

The initial coordinates are always available. Additional coordinates
are activated a stage at a time. We use sets of signed coordinates
so that limits of increasing sequences are unions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ColourGraph

variable {I J X : Type}

/-- Requirements on original coordinates indexed by I and added ones
indexed by J. -/
abbrev Pattern (I J : Type) := Set ((I ⊕ J) × Bool)

/-- Coordinates in the initial and active families. -/
def active (L : Set J) : Set (I ⊕ J) := {k | Sum.elim (fun _ : I ↦ True) (· ∈ L) k}

/-- All added coordinates mentioned in the prescription belong to L. -/
def Uses (P : Pattern I J) (L : Set J) : Prop := ∀ q ∈ P, q.1 ∈ active L

/-- The part of the prescription on a given family of coordinates. -/
def restrictTo (P : Pattern I J) (L : Set J) : Pattern I J :=
  {q ∈ P | q.1 ∈ active L}

/-- A prescription cannot require both answers on the same coordinate. -/
def Consistent (P : Pattern I J) : Prop :=
  ∀ k b c, (k,b) ∈ P → (k,c) ∈ P → b = c

/-- Set of added coordinates tested by a prescription. -/
def sites (P : Pattern I J) : Set J := Sum.inr ⁻¹' (Prod.fst '' P)

/-- Points with all the required answers. -/
def box (a : I → X → Bool) (f : J → X → Bool) (P : Pattern I J) : Set X :=
  {x | ∀ q ∈ P, Sum.elim a f q.1 x = q.2}

variable {a : I → X → Bool} {f : J → X → Bool} {x : X}
  {P Q : Pattern I J} {L M : Set J}

/-- Increasing the active set retains all active coordinates. -/
theorem active_mono (h : L ⊆ M) : active (I := I) L ⊆ active M := by
  rintro (i | j) hx
  · exact True.intro
  exact h hx

/-- Increasing the active set retains all available prescriptions. -/
theorem Uses.mono (h : Uses P L) (hl : L ⊆ M) : Uses P M :=
  fun q hq ↦ active_mono hl (h q hq)

/-- Subsets mention only coordinates of the larger prescription. -/
theorem Uses.subset (h : Uses P L) (hp : Q ⊆ P) : Uses Q L := fun q hq ↦ h q (hp hq)

/-- Restrictions use only available coordinates. -/
theorem restrict_uses (P : Pattern I J) (L : Set J) : Uses (restrictTo P L) L :=
  fun _ h ↦ h.2

/-- All coordinates mentioned by a countable prescription form a countable set. -/
theorem sites_countable (h : P.Countable) : (sites P).Countable :=
  (h.image Prod.fst).preimage Sum.inr_injective

/-- Each site of an available prescription is active. -/
theorem Uses.sites (h : Uses P L) : sites P ⊆ L := by
  rintro j ⟨q,hq,he⟩
  have hx := h q hq
  rw [he] at hx
  exact hx

/-- A prescription using the named sites has no restrictions on initial coordinates. -/
theorem uses_of_sites (h : sites P ⊆ L) : Uses P L := by
  rintro ⟨i | j,b⟩ hq
  · exact True.intro
  exact h (show j ∈ sites P from ⟨_,hq,rfl⟩)

/-- Realizations restrict along inclusion of prescriptions. -/
theorem box_anti (h : P ⊆ Q) : box a f Q ⊆ box a f P := fun _ hx q hq ↦ hx q (h hq)

/-- A realized prescription is consistent. -/
theorem consistent_of_mem (hx : x ∈ box a f P) : Consistent P :=
  fun k b c hb hc ↦ (hx (k,b) hb).symm.trans (hx (k,c) hc)

/-- Any consistent prescription extends to a total choice of answers. -/
theorem Consistent.total (h : Consistent P) :
    ∃ b : I ⊕ J → Bool, ∀ q ∈ P, b q.1 = q.2 := by
  classical
  refine ⟨fun k ↦ decide ((k,true) ∈ P), ?_⟩
  rintro ⟨k,_ | _⟩ hk
  · have hn : (k,true) ∉ P := fun hm ↦ Bool.false_ne_true (h k _ _ hk hm)
    simp [hn]
  simp [hk]

/-- Two consistent prescriptions can be joined when every shared
coordinate of the first is already present in the second. -/
theorem consistent_union (hp : Consistent P) (hq : Consistent Q)
    (hl : Uses Q L) (hs : restrictTo P L ⊆ Q) : Consistent (P ∪ Q) := by
  intro k b c hb hc
  rcases hb with hb | hb <;> rcases hc with hc | hc
  · exact hp k b c hb hc
  · exact hq k b c (hs ⟨hb,hl (k,c) hc⟩) hc
  · exact hq k b c hb (hs ⟨hc,hl (k,b) hb⟩)
  exact hq k b c hb hc

end TopologyByExample.ColourGraph

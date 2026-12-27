/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DowkerBounded.Diagonal

/-!
# Reindexing trace systems on ordinal tails

Enumerate the tail by a normal increasing map. Its club of fixed points preserves club
and stationary witnesses. Restricting the original coherent sequence in both arguments
retains the finite-to-one and agreement properties.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order

namespace TopologyByExample.DowkerBounded

open OpenProblems.Solutions.MooreLSpace

attribute [local instance] regular

/-- Increasing enumeration of the ordinals at or above the cutoff. -/
def up (r : Ω) : Ω → Ω := Subtype.val ∘ Order.enum (Ici r) (isClub_Ici r).isCofinal

/-- Inverse to `up r` on its range, clamped to the first point below the cutoff. -/
def down (r a : Ω) : Ω :=
  (Order.enum (Ici r) (isClub_Ici r).isCofinal).symm ⟨max r a, mem_Ici.mpr (le_max_left _ _)⟩

variable {r a b : Ω}

theorem up_normal (r : Ω) : IsNormal (up r) := (isClub_Ici r).isNormal_enum

theorem up_mono (r : Ω) : StrictMono (up r) := (up_normal r).strictMono

theorem le_up (r a : Ω) : r ≤ up r a :=
  (Order.enum (Ici r) (isClub_Ici r).isCofinal a).property

theorem up_down (r a : Ω) : up r (down r a) = max r a := by
  simp only [up, down, Function.comp_apply, OrderIso.apply_symm_apply]

theorem up_down_eq (ha : r ≤ a) : up r (down r a) = a :=
  (up_down r a).trans (max_eq_right ha)

theorem down_up (r a : Ω) : down r (up r a) = a :=
  (up_mono r).injective (up_down_eq (le_up r a))

theorem down_lt (hb : ⊥ < b) (ha : a < up r b) : down r a < b := by
  apply (up_mono r).lt_iff_lt.mp
  rw [up_down]
  exact max_lt ((le_up r ⊥).trans_lt (up_mono r hb)) ha

theorem up_fixed_club (r : Ω) : IsClub {a | up r a = a} :=
  (up_normal r).isClub_fixedPoints cof_ne

theorem unbounded_preimage {U : Set Ω} (hu : ¬BddAbove U) (r : Ω) :
    ¬BddAbove (up r ⁻¹' U) := by
  rw [not_bddAbove_iff]
  intro a
  obtain ⟨b, hb, ha⟩ := not_bddAbove_iff.mp hu (up r a)
  have he := up_down_eq ((le_up _ _).trans ha.le)
  exact ⟨down r b, show up r (down r b) ∈ U from he.symm ▸ hb,
    (up_mono r).lt_iff_lt.mp (ha.trans_eq he.symm)⟩

theorem unbounded_image {U : Set Ω} (hu : ¬BddAbove U) (r : Ω) :
    ¬BddAbove (up r '' U) := by
  rw [not_bddAbove_iff]
  intro a
  obtain ⟨b, hb, ha⟩ := not_bddAbove_iff.mp hu a
  exact ⟨up r b, mem_image_of_mem _ hb, ha.trans_le ((up_mono r).id_le _)⟩

/-- Restrict a coherent sequence without changing any surviving value. -/
def restrict (e : Ω → Ω → ℕ) (r : Ω) (a b : Ω) : ℕ := e (up r a) (up r b)

theorem restrict_coherent {e : Ω → Ω → ℕ} (he : CoherentFTO e) (r : Ω) :
    CoherentFTO (restrict e r) := by
  constructor
  · intro a n
    refine ((he.finite_le (up r a) n).preimage (up_mono r).injective.injOn).subset ?_
    exact fun _ h ↦ ⟨up_mono r h.1, h.2⟩
  intro a b hab
  refine ((he.finite_ne _ _ (up_mono r hab)).preimage (up_mono r).injective.injOn).subset ?_
  exact fun _ h ↦ ⟨up_mono r h.1, h.2⟩

/-- Push a family of traces to the tail, using empty traces below it. -/
def push (r : Ω) (A : Ω → Set Ω) (b : Ω) : Set Ω :=
  {a | r ≤ b ∧ a ∈ up r '' A (down r b)}

theorem push_up (r : Ω) (A : Ω → Set Ω) (b : Ω) :
    push r A (up r b) = up r '' A b := by
  ext a
  simp only [push, mem_ofPred_eq, le_up, down_up, true_and]

theorem push_below {A : Ω → Set Ω} (h : ∀ b, A b ⊆ Iio b) (r b : Ω) :
    push r A b ⊆ Iio b := by
  rintro _ ⟨hb, a, ha, rfl⟩
  exact (up_mono r (h _ ha)).trans_eq (up_down_eq hb)

end TopologyByExample.DowkerBounded

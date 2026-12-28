/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorColouring.Powers
public import Mathlib.SetTheory.Cardinal.Cofinality.Club

/-!
# An approachability hypothesis for countable sets

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CantorColouring

open Set Cardinal Order

variable {L : Type} [LinearOrder L]

/-- The indices in S are below the cut a and cofinal below it. -/
def Ladder (a : L) (S : Set L) : Prop :=
  S ⊆ Iio a ∧ ∀ i < a, ∃ j ∈ S, i ≤ j

/-- A cofinal set whose countable parts are each covered by a small set assigned
a value below the cut. We allow a countable cofinal set instead. -/
def Approached (μ : Cardinal) (F : Set L → L) (a : L) : Prop :=
  ∃ S, Ladder a S ∧ (S.Countable ∨
    ∀ T ⊆ S, T.Countable → ∃ V, T ⊆ V ∧ #V < μ ∧ F V < a)

/-- A weak approachability assumption at the successor of μ. Only cuts of
uncountable cofinality need the approximation property. -/
def WeakApproach (μ : Cardinal.{0}) : Prop :=
  ∀ F : Set (Idx (succ μ)) → Idx (succ μ),
    ∃ C, IsClub C ∧ ∀ a ∈ C, Approached μ F a

theorem countable_ladder {a : L} (h : cof (Iio a) ≤ ℵ₀) :
    ∃ S, Ladder a S ∧ S.Countable := by
  obtain ⟨s, hs, he⟩ := exists_cof_eq (Iio a)
  refine ⟨Subtype.val '' s, ⟨?_, ?_⟩,
    (le_aleph0_iff_set_countable.mp (he.le.trans h)).image _⟩
  · rintro _ ⟨i, _, rfl⟩
    exact i.property
  · intro i hi
    obtain ⟨j, hj, hle⟩ := hs ⟨i, hi⟩
    exact ⟨_, mem_image_of_mem _ hj, hle⟩

theorem initial_approach {μ : Cardinal} {a : L} {F : Set L → L}
    (h : ℵ₀ < cof (Iio a)) {S : Set L} (hs : Ladder a S) (hm : #S < μ)
    (hf : ∀ i < a, F (S ∩ Iio i) < a) : Approached μ F a := by
  refine ⟨S, hs, Or.inr fun T ht hc ↦ ?_⟩
  obtain ⟨i, hi⟩ := above ((le_aleph0_iff_set_countable.mpr hc).trans_lt h)
    (fun t : T ↦ (⟨t.val, hs.1 (ht t.property)⟩ : Iio a))
  exact ⟨S ∩ Iio i.val, fun x hx ↦ ⟨ht hx, hi ⟨x, hx⟩⟩,
    (mk_le_mk_of_subset inter_subset_left).trans_lt hm, hf _ i.property⟩

variable {μ : Cardinal.{0}}

theorem cof_next (h : ℵ₀ ≤ μ) : cof (Idx (succ μ)) = succ μ :=
  (Ordinal.cof_toType _).trans (isRegular_succ h).cof_ord

theorem club_closed (h : ℵ₀ ≤ μ) (f : Idx (succ μ) → Idx (succ μ)) :
    IsClub {a | ∀ b < a, f b < a} := by
  have : IsRegularCardinalOrder (Idx (succ μ)) :=
    ⟨by rw [cof_next h]; exact (Ordinal.type_toType _).le⟩
  have : NoMaxOrder (Idx (succ μ)) := Cardinal.noMaxOrder (h.trans (le_succ _))
  exact IsClub.diag (f := fun i ↦ Ioi (f i)) ((h.trans_lt (lt_succ _)).trans_eq
    (cof_next h).symm).ne' (fun _ ↦ isClub_Ioi _)

end TopologyByExample.CantorColouring

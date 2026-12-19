/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OmegaSelectionPowers
import TopologyByExample.Theorems.FreeSelectionWords
import TopologyByExample.Theorems.LeafBundle006
import TopologyByExample.Theorems.LeafBundle027

/-!
# Menger productivity and countable additivity of finite ω-selection

Under the hypothesis that Menger separable metrizable spaces have Menger
products, every Menger space in this class has Menger finite powers.
Combining the finite-power criterion with selection on countable unions
gives countable additivity of ω-Menger in metrizable spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.CoverGames

/-- Productivity of the Menger property among separable metrizable spaces. -/
@[expose] def MengerProductive : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [MetrizableSpace X]
    [MetrizableSpace Y] [SeparableSpace X] [SeparableSpace Y],
      Wins .point .fin .sequence X → Wins .point .fin .sequence Y →
        Wins .point .fin .sequence (X × Y)

namespace MengerProductive

variable {X Y : Type} [TopologicalSpace X] [MetrizableSpace X]
  [TopologicalSpace Y] [MetrizableSpace Y]

/-- The separability hypotheses on the factors can be dropped, since
metrizable Menger spaces are Lindelöf and hence separable. -/
theorem product (hp : MengerProductive) (hx : Wins .point .fin .sequence X)
    (hy : Wins .point .fin .sequence Y) : Wins .point .fin .sequence (X × Y) := by
  have := menger_lindelof hx
  have := menger_lindelof hy
  exact hp _ _ hx hy

/-- Under productivity, Menger selection passes to all finite powers of
a metrizable space. -/
theorem powers (hp : MengerProductive) (h : Wins .point .fin .sequence X) (n : ℕ) :
    Wins .point .fin .sequence (Fin n → X) := by
  induction n with
  | zero => exact SatX3.wins_of_countable
  | succ n ih =>
    refine SatX3.wins_of_surjective
      (f := fun p : X × (Fin n → X) ↦ Fin.cons p.1 p.2) ?_ ?_ (hp.product h ih)
    · exact Continuous.finCons (A := fun _ : Fin (n + 1) ↦ X) continuous_fst continuous_snd
    exact fun v ↦ ⟨(v 0, Fin.tail v), Fin.cons_self_tail v⟩

/-- Under productivity, Menger and ω-Menger selection coincide for
metrizable spaces. -/
theorem omega_iff (hp : MengerProductive) :
    Wins .omega .fin .sequence X ↔ Wins .point .fin .sequence X :=
  ⟨menger_of_omega, fun h ↦ omega_selection_of_fin (hp.powers h)⟩

/-- Under productivity, countable unions of Menger subspaces in a
metrizable space are ω-Menger. -/
theorem omega_iUnion (hp : MengerProductive) {I : Type*} [Countable I] (A : I → Set X)
    (h : ∀ i, Wins .point .fin .sequence (A i)) :
    Wins .omega .fin .sequence (↥(⋃ i, A i)) := by
  apply hp.omega_iff.mpr
  cases isEmpty_or_nonempty I with
  | inl hi =>
    rw [iUnion_of_empty]
    exact SatX3.wins_of_countable
  | inr hi =>
    let f (i : I) := Set.inclusion (subset_iUnion A i)
    refine point_selection_of_iUnion_range f (fun _ ↦ continuous_inclusion _) ?_ h
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨i, hx⟩ := mem_iUnion.mp x.property
    exact mem_iUnion.mpr ⟨i, ⟨x.val, hx⟩, rfl⟩

/-- Under productivity the union of two ω-Menger subspaces of a
metrizable space is ω-Menger. -/
theorem omega_union (hp : MengerProductive) {A B : Set X}
    (hA : Wins .omega .fin .sequence A) (hB : Wins .omega .fin .sequence B) :
    Wins .omega .fin .sequence (↥(A ∪ B)) := by
  let C (i : Bool) := if i then A else B
  have h : ∀ i, Wins .point .fin .sequence (C i) := by
    rintro (_ | _)
    · exact menger_of_omega hB
    exact menger_of_omega hA
  have he : ⋃ i, C i = A ∪ B := by
    apply Subset.antisymm
    · refine iUnion_subset ?_
      rintro (_ | _)
      · exact subset_union_right
      exact subset_union_left
    exact union_subset (subset_iUnion C true) (subset_iUnion C false)
  rw [← he]
  exact hp.omega_iUnion C h

end MengerProductive

end TopologyByExample.CoverGames

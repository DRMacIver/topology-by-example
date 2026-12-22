/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedMotionTerminal
public import TopologyByExample.Theorems.ArtinianForkTests

/-!
# A pair of marked terminal arms

Pairing the tips creates two marked closed points with a common
generisation. The number of links still determines the cut points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.Moving

open InfiniteBase

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {P : X → Prop} {A B H D C : Prop}


open ChainAttachment

variable {ι : Type u} {a : ι → X} {m : Fin 3} [Finite ι] [ArtinianSpace X] [T0Space X]

/-- Mark both arms exactly when the original attachment point is marked. -/
@[expose] def forkMarks (P : X → Prop) : ForkArms.Space a m → Prop :=
  armMarks (armMarks P)

open ForkArms (Space First second)

/-- A pair of marked tips sharing a generisation prevents collectionwise
Hausdorffness after inflating all unmarked points. -/
theorem fork_marks (hn : ¬HasClosedPoint X) (hc : ¬HasCutPoint X) (hm : m < ⊤)
    (ha : ∀ i j, a i ⤳ a j → i = j)
    (hp : ∀ f : X ≃ₜ X, ∃ s : Equiv.Perm ι, ∀ i, f (a i) = a (s i))
    (f : Marks P A B H D C) (hi : ∃ i, P (a i)) :
    let Q := forkMarks (a := a) (m := m) P
    Marks Q True True False (∀ i, P (a i)) (PreconnectedSpace X ∧ m = 0) ∧
      Extension P Q ∧ Conflict Q := by
  obtain ⟨h, he, -⟩ := terminal_marks (m := (1 : Fin 4)) hn hc (by decide) ha hp f hi
  obtain ⟨ht, hw⟩ := attached (ForkArms.preserves_second hn hm)
    ForkArms.antichain (ForkArms.permuted hn ha hp) h
  obtain ⟨i, hi⟩ := hi
  obtain ⟨x, hx⟩ := f.omitted
  have h₁ : IsClosed ({old (arm i 3)} : Set (Space a m)) :=
    (ForkArms.closed_iff hn hm _).mpr (Or.inl ⟨i, rfl⟩)
  have h₂ : IsClosed ({arm i 2} : Set (Space a m)) :=
    (ForkArms.closed_iff hn hm _).mpr (Or.inr ⟨i, rfl⟩)
  refine ⟨⟨⟨old (old x), hx⟩, hw, ⟨arm i 0, (first_arm i).1, (first_arm i).2, fun _ ↦ hi⟩,
    fun _ _ _ ↦ trivial, iff_of_true ⟨arm i 2, h₂, hi⟩ trivial, ?_, ?_, ?_⟩,
    ⟨ht.controlled ∘ he.controlled, ht.nonperiodic ∘ he.nonperiodic,
      ht.finite ∘ he.finite, ht.infinite ∘ he.infinite⟩, arm_conflict i hm hi⟩
  · refine ⟨fun h' ↦ ?_, False.elim⟩
    have hx := h' _ _ _ (ForkArms.common i).1 (ForkArms.common i).2 h₁ hi h₂ hi
    contradiction
  · refine ⟨fun h' j ↦ h' (arm j 2) (arm_isClosed.mpr ⟨rfl, hm⟩), ?_⟩
    intro h' z hz
    rcases (ForkArms.closed_iff hn hm _).mp hz with (⟨j, rfl⟩ | ⟨j, rfl⟩) <;> exact h' j
  constructor
  · rintro ⟨hp', z, hz, _⟩
    have : PreconnectedSpace (First a) := (properties (a := second a) (m := m)).2.2.2.2.1.mp hp'
    have hp'' : PreconnectedSpace X :=
      (properties (a := a) (m := (1 : Fin 4))).2.2.2.2.1.mp this
    exact ⟨hp'', ((ForkArms.cut_iff hn hc z).mp hz).1⟩
  rintro ⟨_, h'⟩
  have : PreconnectedSpace (First a) := preconnected
  exact ⟨preconnected, arm i 0, (ForkArms.cut_iff hn hc _).mpr ⟨h', i, rfl⟩, hi⟩

end TopologyByExample.MarkedFibres.Moving

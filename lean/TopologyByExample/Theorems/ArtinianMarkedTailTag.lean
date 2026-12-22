/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedTailActions
public import TopologyByExample.Theorems.ArtinianNormalEnds
import TopologyByExample.Theorems.ArtinianEndSplit
import TopologyByExample.Theorems.ArtinianGenericRoot

/-!
# Distinguishing a tail by a split at its start

Prepend a two-point chain and an incomparable singleton to a chain.
The result is still rigid. Its incomparable points distinguish the tail
from a proper upper cone in that tail.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology
open Cardinal hiding univ

namespace TopologyByExample.UpperTails

open ArtinianEnds End

universe u

/-- A two-point chain. -/
abbrev Pair := End PUnit.{u + 1} PUnit.{u + 1}

/-- Two incomparable summands of different sizes. -/
abbrev Prefix := Pair.{u} ⊕ PUnit.{u + 1}

/-- Insert the finite prefix below the tail. -/
abbrev Tagged (T : Type u) := End Prefix.{u} T

private theorem prefix_data :
    Finite Prefix.{u} ∧ Nontrivial Prefix.{u} ∧ RigidSpace Prefix.{u} ∧
      ∃ s t : Prefix.{u}, ¬s ⤳ t ∧ ¬t ⤳ s := by
  have : Finite Pair.{u} := Finite.of_equiv _ End.equivSum.symm
  have : PreconnectedSpace Pair.{u} := GenericRoot.preconnected
  have : Nontrivial Pair.{u} := ⟨low PUnit.unit, high PUnit.unit, by simp⟩
  have : ArtinianSpace PUnit.{u + 1} := inferInstanceAs (WellFoundedLT (TopologicalSpace.Opens _))
  have : RigidSpace PUnit.{u + 1} := ⟨fun _ ↦ Homeomorph.ext fun _ ↦ Subsingleton.elim _ _⟩
  have : RigidSpace Pair.{u} := End.rigid
  let x : Prefix.{u} := Sum.inl (low PUnit.unit)
  let y : Prefix.{u} := Sum.inr PUnit.unit
  refine ⟨inferInstance, ⟨x, y, by simp [x, y]⟩, HomeoGroups.sum_rigid_of_nontrivial, x, y, ?_, ?_⟩
  · intro h
    obtain ⟨_, he⟩ := h.mem_open isOpen_range_inr (mem_range_self _)
    contradiction
  intro h
  obtain ⟨_, he⟩ := h.mem_open isOpen_range_inl (mem_range_self _)
  contradiction

private theorem prefix_cone (s t v : Prefix.{u}) (ht : s ⤳ t) (hv : s ⤳ v) :
    t ⤳ v ∨ v ⤳ t := by
  cases s with
  | inl x =>
    obtain ⟨y, rfl⟩ := ht.mem_closed isClopen_range_inl.isClosed (mem_range_self _)
    obtain ⟨z, rfl⟩ := hv.mem_closed isClopen_range_inl.isClosed (mem_range_self _)
    have hyz : y ⤳ z ∨ z ⤳ y := by
      rcases y with (_ | _) <;> rcases z with (_ | _) <;>
        first | exact Or.inl (End.across _ _) | exact Or.inr (End.across _ _) |
          exact Or.inl specializes_rfl
    exact hyz.imp (fun h ↦ h.map continuous_inl) (fun h ↦ h.map continuous_inl)
  | inr x =>
    obtain ⟨y, rfl⟩ := ht.mem_closed isClopen_range_inr.isClosed (mem_range_self _)
    obtain ⟨z, rfl⟩ := hv.mem_closed isClopen_range_inr.isClosed (mem_range_self _)
    exact Or.inl specializes_rfl

variable {T : Type u} [TopologicalSpace T] [Infinite T] [ArtinianSpace T] [T0Space T]
  [HereditarilyConnectedSpace T]

/-- The finite tag changes none of the size or covering tests. -/
theorem tagged (hn : ¬HasClosedPoint T) :
    Shape (Tagged T) ∧ ArtinianSpace (Tagged T) ∧ T0Space (Tagged T) ∧
    UltraconnectedSpace (Tagged T) ∧ RigidSpace (Tagged T) ∧ #(Tagged T) = #T ∧
    (LocallyFiniteSpace (Tagged T) ↔ LocallyFiniteSpace T) ∧
    (LocallyCountableSpace (Tagged T) ↔ LocallyCountableSpace T) ∧
    (CompactSpace (Tagged T) ↔ CompactSpace T) ∧
    (CountablyCompactSpace (Tagged T) ↔ CountablyCompactSpace T) ∧
    (LindelofSpace (Tagged T) ↔ LindelofSpace T) ∧
    (CoherentSpace (Tagged T) ↔ CoherentSpace T) ∧
    ((∀ S : Set (Tagged T), IsClosed S → S.Nonempty → ¬S.Countable) ↔
      ∀ S : Set T, IsClosed S → S.Nonempty → ¬S.Countable) := by
  obtain ⟨_, _, _, s, t, hs, ht⟩ := prefix_data.{u}
  have : ArtinianSpace Prefix.{u} := inferInstanceAs (WellFoundedLT (TopologicalSpace.Opens _))
  have : RigidSpace T := ArtinianSpace.rigid
  obtain ⟨ha, he, hc, hu, -, -, -, hf, hl, hk, hcc, hd, ho, hn', -⟩ :=
    finite_chain (F := Prefix.{u}) (Y := T)
  refine ⟨⟨hn'.not.mpr hn, ⟨low s, low t, low_spec.not.mpr hs, low_spec.not.mpr ht⟩, ?_⟩,
    ha, he, hu, End.rigid, hc, hf, hl, hk, hcc, hd, ho, uncountableClosed_iff⟩
  rintro (x | x) (y | y) (z | z) hy hz
  · exact (prefix_cone _ _ _ (low_spec.mp hy) (low_spec.mp hz)).imp low_spec.mpr low_spec.mpr
  · exact Or.inl (End.across _ _)
  · exact Or.inr (End.across _ _)
  · exact (HereditarilyConnectedSpace.specializes_or_specializes y z).imp
      high_spec.mpr high_spec.mpr
  · exact (no_reverse y x hy).elim
  · exact (no_reverse y x hy).elim
  · exact (no_reverse z x hz).elim
  exact (HereditarilyConnectedSpace.specializes_or_specializes y z).imp high_spec.mpr high_spec.mpr

end TopologyByExample.UpperTails

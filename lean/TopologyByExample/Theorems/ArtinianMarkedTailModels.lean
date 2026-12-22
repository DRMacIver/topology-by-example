/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedTailSites
public import TopologyByExample.Theorems.ArtinianMarkedTailTag
public import TopologyByExample.Theorems.ArtinianMarkedTailDimension
public import TopologyByExample.Theorems.ArtinianMarkedTailCovers

/-!
# Upper tail models for moving marked points

A finite space supplies the motion and all homotopy data. An infinite
chain supplies the covering tests, while a finite tag on each copy of
the chain ensures that every symmetry preserves the original points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology Function
open Cardinal hiding univ

namespace TopologyByExample.UpperTails

open MarkedFibres Moving

universe u

/-- The upper-tail space before the finitely many omitted points are doubled. -/
abbrev Model {X : Type u} (S : Set X) (T : Type u) := Space S (Tagged T)

/-- The simultaneous conclusions for a finite base with marked points. -/
structure Tests (X T E : Type u) [TopologicalSpace X] [TopologicalSpace T]
    [TopologicalSpace E] (A B D : Prop) : Prop where
  /-- Descending chain condition. -/
  artinian : ArtinianSpace E
  /-- Distinguishable points. -/
  t0 : T0Space E
  /-- The size comes from the tail. -/
  size : #E = #T
  /-- Local finiteness. -/
  locallyFinite : LocallyFiniteSpace E ↔ LocallyFiniteSpace T
  /-- Local countability. -/
  locallyCountable : LocallyCountableSpace E ↔ LocallyCountableSpace T
  /-- Coherence of the extension. -/
  coherent : CoherentSpace E
  /-- Compactness. -/
  compact : CompactSpace E ↔ CompactSpace T
  /-- Countable compactness. -/
  countablyCompact : CountablyCompactSpace E ↔ CountablyCompactSpace T
  /-- Lindelöfness. -/
  lindelof : LindelofSpace E ↔ LindelofSpace T
  /-- Preservation of the homotopy invariants. -/
  algebraic : AlgebraicAgreement E X
  /-- Preservation of a homotopy unit. -/
  unit : AdmitsHSpaceStructure E ↔ AdmitsHSpaceStructure X
  /-- Preservation of covering dimension at most one. -/
  dimension : DimAtMostOneSpace E ↔ DimAtMostOneSpace X
  /-- Normality reflects. -/
  normal : NormalSpace E → NormalSpace X
  /-- Extremal disconnectedness reflects. -/
  extremal : ExtremallyDisconnected E → ExtremallyDisconnected X
  /-- Only finitely many symmetries. -/
  finite : FiniteHomeomorphismGroup E
  /-- All omitted points have been confined to the finite base. -/
  motion : ∃ Q : E → Prop, Marks Q A B (¬B) D False ∧ Controlled Q ∧ {z | ¬Q z}.Finite

variable {X T : Type u} [TopologicalSpace X] [TopologicalSpace T]
  [Finite X] [T0Space X] [Infinite T] [ArtinianSpace T] [T0Space T]
  [HereditarilyConnectedSpace T] [CoherentSpace T]
  {P : X → Prop} {A B C D H : Prop} {S : Set X}

/-- Put tagged chains above the selected marked points of a disconnected base.
The last two conclusions test pseudonormality. -/
theorem extend (hn : ¬PreconnectedSpace X) (ht : ¬HasClosedPoint T)
    (hm : Motion P A True H D C) (hp : Controlled P)
    (hs : S.Nonempty) (h : Sites P S B) :
    Tests X T (Model S T) A B D ∧
    ((∀ x, IsClosed ({x} : Set X) → x ∈ S) →
      (∀ K : Set T, IsClosed K → K.Nonempty → ¬K.Countable) → PseudonormalSpace (Model S T)) ∧
    (∀ x y z : X, x ⤳ y → x ⤳ z → IsClosed ({y} : Set X) → IsClosed ({z} : Set X) →
      y ≠ z → y ∉ S → ¬PseudonormalSpace (Model S T)) := by
  obtain ⟨hw, _, _, _, _, hsize, hf, hl, hc, hcc, hd, ho, hb⟩ := tagged ht
  have : ArtinianSpace X := inferInstanceAs (WellFoundedLT (TopologicalSpace.Opens X))
  have : Nonempty S := hs.to_subtype
  have : Infinite (Tagged T) := infinite_iff.mpr (hsize.symm ▸ aleph0_le_mk T)
  have : CoherentSpace (Tagged T) := ho.mpr inferInstance
  let a := (Subtype.val : S → X)
  have hm' := homotopy (a := a) (T := Tagged T)
  have hd' := dimension_iff (T := Tagged T) (a := a) Subtype.val_injective
    (fun i ↦ h.closed _ i.property) (d := 1)
  have ht' := cover_tests (T := Tagged T) (a := a)
  refine ⟨⟨inferInstance, inferInstance, cardinality.trans hsize, local_tests.1.trans hf,
    local_tests.2.trans hl, coherent, ht'.1.trans hc, ht'.2.1.trans hcc, ht'.2.2.trans hd,
    hm'.1, hm'.2, ⟨fun q ↦ ⟨hd'.mp q.out⟩, fun q ↦ ⟨hd'.mpr q.out⟩⟩,
    fun _ ↦ normal (a := a) (T := Tagged T), fun _ ↦ extremal (a := a) (T := Tagged T),
    finite_actions hw h.antichain,
    marked S (Tagged T) P, marks h hw hm (hm'.1.connected.not.mpr hn), controlled h hw hp,
    finite_omissions h⟩, ?_, ?_⟩
  · intro ha ht
    exact pseudo (fun x hx ↦ ⟨⟨x, ha x hx⟩, rfl⟩) (hb.mpr ht)
  intro x y z hy hz hcy hcz hne hy'
  exact not_pseudo hy hz hcy hcz hne (by rintro ⟨i, rfl⟩; exact hy' i.property)

end TopologyByExample.UpperTails

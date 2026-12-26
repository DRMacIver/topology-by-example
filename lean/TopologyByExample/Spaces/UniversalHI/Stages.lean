/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Spaces.UniversalHI.Lift
public import TopologyByExample.Spaces.UniversalHI.Tests
public import Mathlib.Data.Nat.Pairing

/-!
# Folding compact connected subsets of the Hilbert cube

Prepending the new height realizes every stage in the same Hilbert cube. The bonding
map is always the shift. To treat every test on every earlier stage we schedule the
test numbered `j` on stage `n` at the step indexed by their pairing function.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.UniversalHI

/-- The Hilbert cube, containing every compact metrizable space. -/
abbrev Q := ℕ → unitInterval

/-- Forget the most recently prepended coordinate. -/
def shift (x : Q) (k : ℕ) : unitInterval := x (k + 1)

@[fun_prop] theorem continuous_shift : Continuous shift :=
  continuous_pi fun k ↦ continuous_apply (k + 1)

/-- A compact connected stage of the system. -/
structure Stage where
  /-- The closed subset of the Hilbert cube at this stage. -/
  carrier : Set Q
  compact : IsCompact carrier
  connected : IsConnected carrier

/-- The space of points of a stage. -/
abbrev Stage.Space (s : Stage) := ↥s.carrier

instance (s : Stage) : CompactSpace s.Space := isCompact_iff_compactSpace.mp s.compact
instance (s : Stage) : ConnectedSpace s.Space := isConnected_iff_connectedSpace.mp s.connected

/-- A refinement with a prescribed test, preserving the ability to lift every map
from a hereditarily indecomposable continuum. -/
structure Refines (f : C(Q, ℝ)) (s t : Stage) : Prop where
  maps : ∀ z : t.Space, shift z.val ∈ s.carrier
  allowed : ∀ z : t.Space, Allowed (f (shift z.val)) (z.val 0)
  onto : ∀ y : s.Space, ∃ z : t.Space, shift z.val = y.val
  lifts : ∀ (X : Type) [TopologicalSpace X] [CompactSpace X] [ConnectedSpace X] [T2Space X],
    HasNestedSubcontinua X → ∀ p : X → s.Space, Continuous p →
      ∃ q : X → t.Space, Continuous q ∧ ∀ x, shift (q x).val = (p x).val

theorem exists_refinement (s : Stage) (f : C(Q, ℝ)) : ∃ t, Refines f s t := by
  let g (y : s.Space) := f y.val
  have hg : Continuous g := f.continuous.comp continuous_subtypeVal
  obtain ⟨D, hd, hD, hc, hs, hl⟩ := exists_extension hg
  let put (p : s.Space × unitInterval) : Q
    | 0 => p.2
    | k + 1 => p.1.val k
  have hp : Continuous put := by
    apply continuous_pi
    rintro (_ | k)
    · exact continuous_snd
    · exact (continuous_apply k).comp (continuous_subtypeVal.comp continuous_fst)
  let t : Stage := ⟨put '' D, hD.image hp, hc.image _ hp.continuousOn⟩
  refine ⟨t, ?_, ?_, ?_, ?_⟩
  · rintro ⟨_, p, _, rfl⟩
    exact p.1.property
  · rintro ⟨_, p, h, rfl⟩
    exact hd h
  · intro y
    obtain ⟨r, hr⟩ := hs y
    exact ⟨⟨put (y, r), mem_image_of_mem _ hr⟩, rfl⟩
  · intro X _ _ _ _ hn p h
    obtain ⟨r, hr, hr'⟩ := hl X hn p h
    exact ⟨fun x ↦ ⟨put (p x, r x), mem_image_of_mem _ (hr' x)⟩,
      (hp.comp (h.prodMk hr)).subtype_mk _, fun _ ↦ rfl⟩

/-- Pull the test back from the assigned earlier stage by the required number of shifts. -/
def task (m : ℕ) : C(Q, ℝ) where
  toFun x := test Q m.unpair.2 (shift^[m - m.unpair.1] x)
  continuous_toFun := (test Q m.unpair.2).continuous.comp (continuous_shift.iterate _)

theorem task_pair (n j : ℕ) (x : Q) :
    task (Nat.pair n j) x = test Q j (shift^[Nat.pair n j - n] x) := by
  simp [task]

/-- The successive refinements of the whole Hilbert cube. -/
def stage : ℕ → Stage
  | 0 => ⟨univ, isCompact_univ, isConnected_univ⟩
  | n + 1 => (exists_refinement (stage n) (task n)).choose

theorem refines (n : ℕ) : Refines (task n) (stage n) (stage (n + 1)) :=
  (exists_refinement (stage n) (task n)).choose_spec

/-- A space at a given natural-number index. -/
abbrev Level (n : ℕ) := (stage n).Space

/-- All bonds are restrictions of the shift. -/
def bond (n : ℕ) : C(Level (n + 1), Level n) where
  toFun z := ⟨shift z.val, (refines n).maps z⟩
  continuous_toFun := (continuous_shift.comp continuous_subtypeVal).subtype_mk _

theorem surjective_bond (n : ℕ) : Surjective (bond n) := by
  intro x
  obtain ⟨z, hz⟩ := (refines n).onto x
  exact ⟨z, Subtype.ext hz⟩

theorem lift_bond {X : Type} [TopologicalSpace X] [CompactSpace X] [ConnectedSpace X]
    [T2Space X] (hn : HasNestedSubcontinua X) (n : ℕ) (p : C(X, Level n)) :
    ∃ q : C(X, Level (n + 1)), ∀ x, bond n (q x) = p x := by
  obtain ⟨q, hq, hq'⟩ := (refines n).lifts X hn p p.continuous
  exact ⟨⟨q, hq⟩, fun x ↦ Subtype.ext (hq' x)⟩

end TopologyByExample.UniversalHI

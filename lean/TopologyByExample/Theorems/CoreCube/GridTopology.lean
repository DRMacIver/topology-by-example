/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.RowPattern
public import TopologyByExample.Theorems.CoreCube.Pieces
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.CoreBase.TimeBranching
import Mathlib.Tactic.NormNum

/-!
# Dense base and time coordinate of a marked grid

The dense base controls separability and prevents isolated points. Pulling time
back along the projection gives a nonconstant real function on every attachment.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CoreCube

open CoreBase

variable {F : Type} [TopologicalSpace F] {v : F × Grid} {P C Q : Bool}
  {S T : Type} [TopologicalSpace S] [TopologicalSpace T]

/-- A second countable vertex space gives a second countable time grid. -/
theorem _root_.TopologyByExample.CoreBase.Space.second_of_secondCountable
    [SecondCountableTopology F] : SecondCountableTopology (CoreBase.Space v P C Q) :=
  secondCountableTopology_induced (CoreBase.Space v P C Q) _ Subtype.val

/-- The base remains dense even in the presence of active rows. -/
theorem Space.separableSpace {A : Design} [SeparableSpace A.B] :
    SeparableSpace (Space A S T) :=
  Space.dense_base.separableSpace Space.continuous_base

namespace Space

/-- An isolated point would lie in the base and be isolated there. -/
theorem not_hasIsolatedPoint {A : Design} (h : ∀ b : A.B, ¬IsOpen ({b} : Set A.B)) :
    ¬HasIsolatedPoint (Space A S T) := by
  rintro ⟨x, ho⟩
  have he : base (foot x) = x := (foot_specializes x).mem_open ho rfl
  have hu := (open_iff.mp ho).trace
  have hs : base ⁻¹' ({x} : Set (Space A S T)) = {foot x} := by
    ext y
    exact ⟨fun h ↦ base.inj (Eq.trans h he.symm), fun h ↦ (congrArg base h).trans he⟩
  rw [hs] at hu
  exact h _ hu

end Space

namespace GridMarks

open CoreBase.Space Space

variable {M : GridMarks v P C Q} {u : Bool}

/-- Every open set meeting the base contains two distinct base points. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint (Space (M.design u) S T) := by
  apply Space.not_hasIsolatedPoint
  intro b hU
  by_cases ht : b.tag
  · have h0 := (b.extra ht).2
    let c : CoreBase.Space v P C Q :=
      ⟨(b.time, (b.vertex.1, Grid.cap b.vertex.2 b.vertex.2), b.tag), b.allowed,
        fun _ h ↦ False.elim (by rw [h0] at h; norm_num at h), b.extra⟩
    have hs : c ⤳ b := spec.mpr ⟨rfl, specializes_rfl.prod (Grid.cap_spec _ _), id⟩
    have h : c = b := hs.mem_open hU rfl
    exact Grid.cap_ne _ _ (congrArg (fun z : CoreBase.Space v P C Q ↦ z.vertex.2) h)
  · obtain ⟨y, hy, hn, _⟩ := nearby hU (mem_singleton b) (dense_compl_singleton b.time)
      fun h ↦ (ht h).elim
    exact hn (congrArg time (show y = b from hy))

/-- Time distinguishes the two endpoints of the initial unit interval. -/
theorem not_stronglyConnected : ¬StronglyConnectedSpace (Space (M.design u) S T) := by
  intro h
  let a := CoreBase.Space.axis v C Q 0 (P := P) zero_allowed
  let b := CoreBase.Space.axis v C Q 1 (P := P) ⟨zero_le_one, fun _ ↦ by norm_num⟩
  exact zero_ne_one (α := ℝ) (h.apply_eq_apply
    ⟨fun x ↦ time (foot x), continuous_time.comp continuous_foot⟩ (base a) (base b))

end GridMarks

namespace TimeMarks

open CoreBase.Space Space

variable {Z : Type} [TopologicalSpace Z] {E : TimeExtension Z}
  {M : GridMarks v P C Q} {N : TimeMarks E M} {u : Bool}

theorem not_hasIsolatedPoint : ¬HasIsolatedPoint (Space (N.design u) S T) :=
  Space.not_hasIsolatedPoint E.not_isOpen_singleton

/-- Projection onto the original time coordinate remains nonconstant. -/
theorem not_stronglyConnected : ¬StronglyConnectedSpace (Space (N.design u) S T) := by
  intro h
  let a := CoreBase.Space.axis v C Q 0 (P := P) zero_allowed
  let b := CoreBase.Space.axis v C Q 1 (P := P) ⟨zero_le_one, fun _ ↦ by norm_num⟩
  have hc := continuous_time.comp (E.continuous_proj (v := v) (P := P) (C := C) (Q := Q))
  exact zero_ne_one (α := ℝ) (h.apply_eq_apply
    ⟨fun x ↦ time (foot x).val.1, hc.comp continuous_foot⟩ (base (E.incl a)) (base (E.incl b)))

end TimeMarks

end TopologyByExample.CoreCube

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMinSuppression
public import TopologyByExample.Theorems.ArtinianMarkedMotionExtension
import TopologyByExample.Theorems.LeafBundle025

/-!
# Removing isolated cuts while retaining a motion

Adjoin one predecessor to each isolated point. Marks pull back under the
retraction and the new marks contain no cut points if they contain no closed points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.Moving

universe u

open ChainAttachment

variable {X : Type u} [TopologicalSpace X] [ArtinianSpace X] [T0Space X]
  [PreconnectedSpace X] {P : X → Prop} {A C : Prop}

/-- Pull a marking without closed points back to the space obtained by adding
one predecessor at every minimum. No marked cut remains. -/
theorem suppress (h : Marks P A False True False C) :
    ∃ Q : MinChains.Extension X 0 → Prop, Marks Q A False True False False ∧ Extension P Q := by
  have : Finite (MinChains.Marks X) := MinChains.finite_marks
  let E := MinChains.Extension X 0
  have : PreconnectedSpace E := preconnected
  have : ArtinianSpace E := inferInstanceAs (ArtinianSpace (MinChains.Extension X 0))
  have : AlexandrovDiscrete E := ArtinianSpace.alexandrov
  let Q := P ∘ (project : E → X)
  obtain ⟨he, hm⟩ := attached (MinChains.preserves (k := 0)) MinChains.incomparable
    MinChains.permuted h
  have ho (x : X) : ¬IsOpen ({old x} : Set E) := by
    intro h
    obtain ⟨i, hi⟩ := MinChains.below_old (k := 0) x
    have eq : (arm i 0 : E) = old x := (hi 0).mem_open h (mem_singleton _)
    contradiction
  have hc (z : E) (hz : IsClosed ({z} : Set E)) (hq : Q z) : False := by
    cases z with
    | old x => exact h.closed.mp ⟨x, old_isClosed.mp hz, hq⟩
    | arm i j => exact (lt_irrefl _) (arm_isClosed.mp hz).2
  obtain ⟨x, hx⟩ := h.omitted
  obtain ⟨y, hy, -, hpy⟩ := h.high
  let i : MinChains.Marks X := ⟨y, hy⟩
  have hi : IsOpen ({arm i 0} : Set E) := by
    rw [show ({arm i 0} : Set E) = range (arm i) by
      ext z
      exact ⟨fun h ↦ ⟨0, Eq.symm h⟩, fun ⟨j, hj⟩ ↦ hj.symm.trans
        (congrArg (arm i) (show j = 0 by omega))⟩]
    exact open_arm _
  obtain ⟨w, hw⟩ := h.kernel.not.mpr id |> not_forall.mp
  obtain ⟨hw, hp⟩ := not_imp.mp hw
  refine ⟨Q, ⟨⟨old x, hx⟩, hm, ⟨arm i 0, hi, ?_, hpy⟩, ?_, ?_,
    iff_of_true (fun _ _ _ _ _ hz hq ↦ (hc _ hz hq).elim) trivial,
    iff_of_false (fun hh ↦ hp (hh (old w) (old_isClosed.mpr hw))) id, ?_⟩, he⟩
  · exact fun h ↦ (lt_irrefl _) (arm_isClosed.mp h).2
  · rintro (z | ⟨l, t⟩) hz hq
    · exact (ho _ hz).elim
    exact h.opens l.val l.property hq
  · exact iff_of_false (fun ⟨z, hz, hq⟩ ↦ hc _ hz hq) id
  refine iff_of_false ?_ id
  rintro ⟨_, (z | ⟨l, t⟩), hz, hq⟩
  · exact hc _ ((isClosed_or_isOpen_of_cut hz).resolve_right (ho z)) hq
  refine hz (preconnected_of_links ?_
    (isPreconnected_univ.image _ old_closed.continuous.continuousOn) ?_)
  · rintro _ ⟨z, _, rfl⟩
    simp
  exact fun z h ↦ ⟨_, h, _, mem_image_of_mem _ (mem_univ (project z)),
    specializes_rfl, spec_project rfl z⟩

end TopologyByExample.MarkedFibres.Moving

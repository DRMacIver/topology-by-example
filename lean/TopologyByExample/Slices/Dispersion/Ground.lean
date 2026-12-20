/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Mix
public import TopologyByExample.Slices.Dispersion.Arm
public import TopologyByExample.Theorems.Consolidated.CWFirstHomology

/-!
# Marked spaces with a single possible cut

Before the final replacement keep a Gδ point at which all the pieces meet.
Elsewhere deletion of a point leaves the space connected. The extra pointed
contraction is needed only for joining pieces, so it is recorded separately.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.Pilot

open WedgeAt PilotBridge

variable {X : Type} [TopologicalSpace X]

/-- All the signs except the cut sign, with dispersion negative. -/
structure Ground (x : X) (a b z p g l m s c t h w A F : Prop) : Prop where
  /-- A connected space with closed attachment point and the indicated signs. -/
  part : Part X a b z p g False m s c t h w F
  /-- All singletons are closed. -/
  t1 : T1Space X
  /-- The chosen point admits a countable open presentation. -/
  site : IsGδ ({x} : Set X)
  /-- No other point separates the space. -/
  away : ∀ y, y ≠ x → IsPreconnected ({y}ᶜ : Set X)
  /-- The local arc sign. -/
  localArcs : LocallyArcConnectedSpace X ↔ l
  /-- The global arc sign. -/
  arcs : ArcConnectedSpace X ↔ A

/-- A neighbourhood in which the attachment point is a strong deformation retract. -/
def Pointed (x : X) : Prop :=
  ∃ U : Set X, IsOpen U ∧ ∃ hx : x ∈ U, Nonempty (PointedContraction (⟨x, hx⟩ : U))

/-- A choice of marked space for use in a closed-point wedge. -/
def Ready (a b z p g l m s c t h w A F : Prop) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (x : X),
    Ground x a b z p g l m s c t h w A F ∧ Pointed x

/-- A choice after removing the last possible cut. -/
def Whole (a b z p g l m s c t h w A F : Prop) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (x : X),
    Ground x a b z p g l m s c t h w A F ∧ ¬HasCutPoint X

variable {a b z p g l m s c t h w A F : Prop} {x : X}

/-- The negative dispersion sign implies infinitude. -/
theorem Ground.infinite (u : Ground x a b z p g l m s c t h w A F) : Infinite X := by
  obtain ⟨-, -, -, -, -, -, -, hd, _⟩ := u.part
  exact ⟨fun _ ↦ uncountable_of_no_dispersion hd.mp inferInstance⟩

/-- A non-cut in a connected space has connected complement. -/
theorem puncture [PreconnectedSpace X] (h : ¬HasCutPoint X) (x : X) :
    IsPreconnected ({x}ᶜ : Set X) :=
  by_contra fun hn ↦ h { toPreconnectedSpace := inferInstance, exists_point := ⟨x, hn⟩ }

/-- Record all signs once the absence of cuts is known. -/
theorem Ground.matches {r : Signs} (u : Ground x r.a r.b r.z r.p r.g r.l r.m r.s r.c
    r.t r.h r.w r.A r.F) (hd : r.D = false) (hk : r.C = false) (hn : ¬HasCutPoint X) :
    r.Matches X := by
  obtain ⟨-, -, ha, hb, hz, hp, hg, hD, hm, hs, hc, ht, hh, hw, hf⟩ := u.part
  simp only [Signs.Matches, hd, hk, Bool.false_eq_true, iff_false]
  exact ⟨alphaOne_iff.symm.trans ha, hb, hz, hp, hg, hD.mp, u.localArcs, hm, hs, hc, ht, hh,
    hw, u.arcs, hf, hn⟩

/-- A final interval creates a cut without changing any of the other signs. -/
theorem Ground.cut {r : Signs} (u : Ground x r.a r.b r.z r.p r.g r.l r.m r.s r.c
    r.t r.h r.w r.A r.F) (hd : r.D = false) (hk : r.C = true) :
    r.Matches (Space x ()) := by
  have := u.t1
  have hx : IsClosed ({x} : Set X) := isClosed_singleton
  have hy : IsClosed ({()} : Set Unit) := isClosed_singleton
  have hu : Part (Space x ()) r.a r.b r.z r.p r.g False r.m r.s r.c r.t r.h r.w r.F := by
    simpa only [and_true] using u.part.join pointBlock.factor.part hx hy
  obtain ⟨-, -, ha, hb, hz, hp, hg, hD, hm, hs, hc, ht, hh, hw, hf⟩ := hu
  simp only [Signs.Matches, hd, hk, Bool.false_eq_true, iff_false, iff_true]
  exact ⟨alphaOne_iff.symm.trans ha, hb, hz, hp, hg, hD.mp,
    (local_iff hx hy).trans ((and_iff_left (inferInstance : LocallyArcConnectedSpace Unit)).trans
      u.localArcs), hm, hs, hc,
    ht, hh, hw, (arc_iff hx hy).trans ((and_iff_left (inferInstance : ArcConnectedSpace Unit)).trans
      u.arcs), hf,
    (hasCutPoint_iff hx hy).mpr ⟨u.part.1, inferInstance⟩⟩

/-- The optional interval supplies the last bit. -/
theorem Whole.realize {r : Signs} (u : Whole r.a r.b r.z r.p r.g r.l r.m r.s r.c
    r.t r.h r.w r.A r.F) (hd : r.D = false) :
    ∃ (X : Type) (_ : TopologicalSpace X), r.Matches X := by
  obtain ⟨X, top, x, hu, hn⟩ := u
  cases hk : r.C
  · exact ⟨X, top, hu.matches hd hk hn⟩
  · exact ⟨Space x (), inferInstance, hu.cut hd hk⟩

end TopologyByExample.Pilot

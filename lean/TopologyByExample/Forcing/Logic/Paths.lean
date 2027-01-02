/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.SelectorsOnSets
public import TopologyByExample.Forcing.Logic.Recursion

/-!
# Dependent choice and coded paths

These paths have a prescribed first vertex. Translating them to
graphs makes the successor equation available directly in proofs.
If Choice holds, iterate a selector using bounded recursion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


/-- A path in a relation P, recorded by its graph f. -/
def Walk (M : MembershipModel.{u}) (w A x f : M.Domain)
    (P : M.Domain → M.Domain → Prop) : Prop :=
  M.Maps w A f ∧ (∀ i, M.IsZero i → M.Edge f i x) ∧
    ∀ i ∈ w, ∀ j, M.Next i j → ∀ y z, M.Edge f i y → M.Edge f j z → P y z

variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]

variable {w A x f : M.Domain} {P : M.Domain → M.Domain → Prop}

omit [M.Has .union] [M.Has .powerset] [M.Has .separation] in
theorem Walk.path (h : M.Walk w A x f P) (hw : M.Naturals w) : M.Path w A P x (M.Edge f) := by
  refine ⟨h.1.functionOn, fun _ _ _ e => h.1.target e, ?_, ?_⟩
  · obtain ⟨i, hi, hz⟩ := hw.zero
    exact ⟨i, hi, hz, h.2.1 _ hz⟩
  · intro i hi
    obtain ⟨j, hj, hs⟩ := hw.step _ hi
    obtain ⟨y, hy, he⟩ := h.1.total hi
    obtain ⟨z, hz, ht⟩ := h.1.total hj
    exact ⟨j, hj, hs, y, hy, z, hz, he, ht, h.2.2 i hi j hs y z he ht⟩

theorem Path.graph {F : M.Domain → M.Domain → Prop} (h : M.Path w A P x F) :
    ∃ f, M.Walk w A x f P := by
  obtain ⟨f, hf, ef⟩ := h.func.graph h.target
  have hm := maps_iff.mpr hf
  refine ⟨f, hm, ?_, ?_⟩
  · intro i hi
    obtain ⟨o, ho, hz, he⟩ := h.start
    obtain rfl := hz.unique hi
    exact edge_iff.mpr ((ef _ ho _).mpr he)
  · intro i hi j hj y z hy hz
    obtain ⟨k, hk, hs, a, _, b, _, ha, hb, ht⟩ := h.step _ hi
    obtain rfl := hs.unique hj
    have ey := hm.unique hy (edge_iff.mpr ((ef _ hi _).mpr ha))
    have ez := hm.unique hz (edge_iff.mpr ((ef _ hk _).mpr hb))
    exact ey.symm ▸ ez.symm ▸ ht

theorem Paths.walk (h : M.Paths w) (hx : x ∈ A)
    (ht : ∀ y ∈ A, ∃ z ∈ A, P y z) (hd : M.RelDef P := by set_definable) :
    ∃ f, M.Walk w A x f P := by
  obtain ⟨_, hf⟩ := h A P hd ht x hx
  exact hf.graph

theorem Naturals.dependent_of_choice (hw : M.Naturals w) (h : M.profile .choice) :
    M.profile .dependentChoice := by
  apply hw.profile_paths.mpr
  intro B R hd ht b hb
  obtain ⟨g, hg, he⟩ := ((selects_of_choice h).on B B).graph ht hd
  obtain ⟨f, hf, h0, hs⟩ := hw.recursion hb (fun _ => M.Edge g)
    (fun _ _ _ hx => hg.total hx) (fun _ _ _ _ _ _ _ _ => hg.unique)
  have hp : M.Walk w B b f R :=
    ⟨hf, h0, fun i hi j hj y z hy hz => he y (hf.target hy) z (hs i hi j hj y z hy hz)⟩
  exact ⟨M.Edge f, hp.path hw⟩

end TopologyByExample.Forcing.MembershipModel

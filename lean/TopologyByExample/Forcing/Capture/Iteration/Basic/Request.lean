/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Mix
public import TopologyByExample.Forcing.Capture.Iteration.Basic.TreeTest
public import TopologyByExample.Forcing.Definability.Operations

/-!
# Fulfilling the requirement at one stage

The value scheduled at a stage is a name for the prefix order.
If a suitable family of ultrafilters exists in every extension of that order,
the maximum principle supplies a single name valid everywhere.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}}
variable {P : ForcingPoset M.carrier} {R : Requirement.{u}}
variable {Z d j U : ZFSet.{u}} {G : Set ZFSet.{u}}

namespace Requirement

/-- Add the node filter requirements to the supplied test. -/
def withUltra (R : Requirement.{u}) : Requirement.{u} where
  test V _ U Z j W := IsFamily V U ∧ R.test V U Z j W
  uniform := family_uniform.and R.uniform

/-- Internal criterion for a proposed family name at a scheduled stage. -/
def Allowed (R : Requirement.{u}) (V : Set ZFSet.{u}) (Z d A l j U : ZFSet.{u}) : Prop :=
  IsName A U ∧ R.withUltra.Forced V A l ∅ U (check ∅ Z) (check ∅ j) (apply d j)

/-- Definability in the order, stage and proposed name. -/
theorem allowed_def (R : Requirement.{u}) (hZ : Z ∈ V) (hd : d ∈ V) :
    Def4 V (R.Allowed V Z d) := by
  unfold Def4 Allowed
  refine (DefinablePred.isName 0 3).and (R.withUltra.forced_term (.var 0) (.var 1)
    (.const (empty_mem _)) (.var 3) (.const (check_mem (empty_mem _) hZ)) (check_term (.var 2)) ?_)
  exact .apply (.const hd) (.var 2)

/-- The name gives node ultrafilters satisfying the request in every extension. -/
structure Serves (P : ForcingPoset M.carrier) (R : Requirement.{u}) (Z d j U : ZFSet.{u}) :
    Prop extends FanName P U where
  test : ∀ G, ∀ hG : IsGeneric P G,
    R.test (M.extend _ hG).carrier (val G U) Z j (val G (apply d j))

/-- The internal criterion and the semantic criterion coincide. -/
theorem allowed_iff (ho : P.one = ∅) (hZ : Z ∈ M.carrier) (hj : j ∈ M.carrier)
    (hd : Name P (apply d j)) (hU : U ∈ M.carrier) :
    R.Allowed M.carrier Z d P.P P.le j U ↔ R.Serves P Z d j U := by
  have h (ha : Name P U) : R.withUltra.Forced M.carrier P.P P.le ∅ U (check ∅ Z) (check ∅ j)
      (apply d j) ↔ ∀ G, ∀ hG : IsGeneric P G, IsFamily (M.extend _ hG).carrier (val G U) ∧
        R.test (M.extend _ hG).carrier (val G U) Z j (val G (apply d j)) := by
    rw [R.withUltra.forced_iff ha (check_name ho hZ) (check_name ho hj) hd (ho ▸ P.one_mem_P)]
    refine forall₂_congr fun G hG ↦ ?_
    have h0 : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
    rw [val_check h0, val_check h0]
    exact ⟨fun h ↦ h h0, fun h _ ↦ h⟩
  constructor
  · rintro ⟨hn, hf⟩
    have ha : Name P U := ⟨hU, hn⟩
    have ht := (h ha).mp hf
    exact ⟨⟨ha, fun G hG ↦ (ht G hG).1⟩, fun G hG ↦ (ht G hG).2⟩
  intro hs
  exact ⟨hs.isName, (h hs.toFanName.toName).mpr fun G hG ↦ ⟨hs.filters G hG, hs.test G hG⟩⟩

/-- If the requirement can be met in every extension, it can be met by a single name. -/
theorem exists_serves (ho : P.one = ∅) (hZ : Z ∈ M.carrier) (hj : j ∈ M.carrier)
    (hd : Name P (apply d j))
    (h : ∀ G, ∀ hG : IsGeneric P G, ∃ U ∈ (M.extend _ hG).carrier,
      IsFamily (M.extend _ hG).carrier U ∧
        R.test (M.extend _ hG).carrier U Z j (val G (apply d j))) :
    ∃ U, R.Serves P Z d j U := by
  obtain ⟨U, hU, ht⟩ := R.withUltra.maximum (check_name ho hZ) (check_name ho hj) hd
    (fun G hG ↦ by
      have h0 : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
      rw [val_check h0, val_check h0]
      exact h G hG)
  have he (G) (hG : IsGeneric P G) : IsFamily (M.extend _ hG).carrier (val G U) ∧
      R.test (M.extend _ hG).carrier (val G U) Z j (val G (apply d j)) := by
    have h0 : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
    have hf := ht G hG
    rw [val_check h0, val_check h0] at hf
    exact hf
  exact ⟨U, ⟨hU, fun G hG ↦ (he G hG).1⟩, fun G hG ↦ (he G hG).2⟩

end Requirement

end TopologyByExample.Forcing.CaptureIteration

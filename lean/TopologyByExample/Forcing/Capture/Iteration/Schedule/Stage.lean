/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Schedule.Calendar
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Successor

/-!
# Reading the generic extension one coordinate at a time

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {M : CTM.{u}} {C : Plan M.carrier} {R : Requirement.{u}}
variable {i j k f p q r A B T E X Y F Z d e w y z t a b : ZFSet.{u}}

open CapturePatterns CaptureEvents
open TreePoset (ctbl ctbl_mem mem_ctbl)

variable {G H : Set ZFSet.{u}}

/-- Extension before the given coordinate of the iteration. -/
abbrev Iter.before (I : C.Iter f i) (hG : IsGeneric I.poset G) (hj : j ∈ i) : CTM.{u} :=
  M.extend _ (I.project_generic (I.stage j hj) (I.ord.isTransitive j hj) hG)

/-- The ground is contained in each intermediate extension. -/
theorem Iter.ground_before (I : C.Iter f i) (hG : IsGeneric I.poset G) (hj : j ∈ i) :
    M.carrier ⊆ (I.before hG hj).carrier :=
  subset_genericExtension _ (I.project_generic (I.stage j hj) (I.ord.isTransitive j hj) hG).one_mem

/-- Each intermediate extension is contained in the final extension. -/
theorem Iter.before_subset (I : C.Iter f i) (hG : IsGeneric I.poset G) (hj : j ∈ i) :
    (I.before hG hj).carrier ⊆ (M.extend _ hG).carrier :=
  I.project_subset (I.stage j hj) (I.ord.isTransitive j hj)

/-- The extension at a coordinate can be obtained by forcing over the extension
before it with the tree order determined by a family satisfying the request. -/
theorem Built.at_fan (B : C.Built R Z d f i) (hG : IsGeneric B.iter.poset G) (hj : j ∈ i) :
    let N := B.iter.before hG hj
    ∃ U, ∃ hU : U ∈ N.carrier, ∃ hf : IsFamily N.carrier U,
      R.test N.carrier U Z j (val (C.project j G) (apply d j)) ∧
        ∃ K, ∃ hK : IsGeneric (familySystem hU hf).poset K,
          (N.extend _ hK).carrier ⊆ (M.extend _ hG).carrier := by
  let J := (B.through j hj).iter
  have h : insert j j ⊆ i := fun _ hx ↦ (ZFSet.mem_insert_iff.mp hx).elim
    (fun he ↦ he ▸ hj) (fun hx ↦ B.iter.ord.isTransitive _ hj hx)
  have hH := B.iter.project_generic J h hG
  suffices ∀ H, ∀ h' : IsGeneric (B.iter.stage j hj).poset H,
      H = C.project j (C.project (insert j j) G) →
      let N := M.extend _ h'
      ∃ U, ∃ hU : U ∈ N.carrier, ∃ hf : IsFamily N.carrier U,
        R.test N.carrier U Z j (val H (apply d j)) ∧
          ∃ K, ∃ hK : IsGeneric (familySystem hU hf).poset K,
            (N.extend _ hK).carrier ⊆ (M.extend _ hG).carrier from
    this _ (B.iter.project_generic (B.iter.stage j hj) (B.iter.ord.isTransitive j hj) hG)
      (C.project_project (sub_succ j)).symm
  intro H h' he
  subst H
  obtain ⟨m, U, X, hU, L⟩ := (B.through j hj).link
  have hs := B.iter.project_subset J (G := G) h
  change (M.extend _ hH).carrier ⊆ (M.extend _ hG).carrier at hs
  rw [L.extension hH] at hs
  exact ⟨_, hU.toName.value h', hU.filters _ h', hU.test _ h', _, L.generic hH, hs⟩

end Plan

end TopologyByExample.Forcing.CaptureIteration

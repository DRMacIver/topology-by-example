/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.ChartAnswers
public import TopologyByExample.Forcing.Capture.Iteration.Projection.SeededCompletion
public import TopologyByExample.Forcing.Capture.Iteration.Projection.Bounded

/-!
# Initial events for a graph on configurations

The initial event at a cut says that some label is purely true.
For a fixed assignment and a graph which is total in every generic,
choose cuts covering the support of an ordinary reading. Whatever
the final generic, one of these cuts gives a pure answer.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureProjection

open TransitiveModel ForcingPoset CaptureVertices CaptureTraces CaptureEvents CapturePatterns
open CaptureIteration CaptureIteration.Plan CaptureLocate CaptureRecurrence CaptureFrame CaptureWide

variable {M : CTM.{u}} {C : Plan M.carrier true} {G : Set ZFSet.{u}}
  {i j δ f X m n x s y S T E F U b : ZFSet.{u}} {K : C.Iter f δ}
  {v : ZFSet.{u} → K.augmented.ElementName T}

/-- The answer to the existence question for every argument of the chart. -/
def answerSeed (_K : C.Iter f δ) (S U b E j : ZFSet.{u}) :=
  answersAt S U b (C.augmentedP j) (C.rho f j δ S E)

theorem answerSeed_mem (K : C.Iter f δ) (hs : S ∈ M.carrier) (hu : U ∈ M.carrier)
    (hb : b ∈ M.carrier) (he : E ∈ M.carrier) :
    ∀ j ∈ M.carrier, answerSeed K S U b E j ∈ M.carrier :=
  fun _ hj ↦ answersAt_mem hs hu hb _ (C.augmentedP_internal _ hj) _
    (C.rho_mem K.book hj K.mem hs he)

theorem def_answerSeed (K : C.Iter f δ) (hs : S ∈ M.carrier) (hu : U ∈ M.carrier)
    (hb : b ∈ M.carrier) (he : E ∈ M.carrier) :
    Definable2 M.carrier fun A j ↦ A = answerSeed K S U b E j := by
  have hδ := K.mem
  have hr : Definable2 M.carrier fun A j ↦ A = C.rho f j δ S E := by
    unfold Definable2
    refine Def5.app (C.rho_def K.book) (.var 0) (.var 1) ?_ ?_ ?_ <;> zfdef
  have hm : ∀ j ∈ M.carrier, C.rho f j δ S E ∈ M.carrier :=
    fun _ hj ↦ C.rho_mem K.book hj hδ hs he
  unfold answerSeed
  zfdef [def_answersAt hs hu hb, answersAt_mem hs hu hb, C.augmentedP_def,
    C.augmentedP_internal, hr, hm]

/-- Run the recurrence with precisely these initial events. -/
theorem answer_step (K : C.Iter f δ) (c : Cuts M.carrier i δ x)
    (hs : S ∈ M.carrier) (hu : U ∈ M.carrier) (hb : b ∈ M.carrier) (he : E ∈ M.carrier) :
    ∃ R, Seeded K c U R (fun n ↦ answerSeed K S U b E (apply x n)) := by
  have hx := c.mem
  have hm n (hn : n ∈ M.carrier) := answerSeed_mem K hs hu hb he _ (apply_mem hx hn)
  have hd : Definable2 M.carrier fun A n ↦ A = answerSeed K S U b E (apply x n) := by
    zfdef [def_answerSeed K hs hu hb he, def_app, app_mem]
  exact ⟨seededStep K c hu _ hm hd, fun _ _ ↦ rfl⟩

/-- An ordinary reading retains totality at every ordinary generic point. -/
theorem reading_total (h : Base M.carrier X S) (ht : T ⊆ S)
    (he : VariableCode S v E) (hf : Code K.poset S F)
    (hy : y ∈ (C.sys.tail K.mem).P) (hr : Reads K.poset (C.sys.tail K.mem) S E F y)
    (hg : IsGeneric K.poset G) (t) (hu : t ∈ S) :
    ∃ z ∈ S, Happens F G (ZFSet.pair t z) := by
  let Q : ForcingPoset (M.extend _ hg).carrier :=
    (C.sys.tail K.mem).lift (subset_genericExtension _ hg.one_mem)
  obtain ⟨H, hh, hyh⟩ := exists_generic _ Q (show y ∈ Q.P from hy)
  have hH := IsGeneric.of_lift hh
  have hj := joint_generic hg hh
  let x : K.augmented.Generics := ⟨_, hj⟩
  have hz := ht ((v t).mem x)
  have hw := h.domain.pair hu hz
  exact ⟨_, hz, (hr.seen hy (System.total_function hH) (System.sub_total hH hyh)
    hg h.mem_S hw hf).mp ((K.seen_generic hH hj (trans h.mem_S hw) he.toCode).mpr
      ((he.pair h.domain x hu hz).mpr rfl))⟩

end TopologyByExample.Forcing.CaptureProjection

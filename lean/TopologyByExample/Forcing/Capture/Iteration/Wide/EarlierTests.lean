/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Wide.PreparationFamily
public import TopologyByExample.Forcing.Capture.Iteration.Wide.ReadTest
public import TopologyByExample.Forcing.Capture.Frame.Traces.Compression
public import TopologyByExample.Forcing.Capture.Iteration.Basic.GroundRecursion
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Coherent interpretation of all preceding rows

Read a table through any cut of a prepared domain. Its values at
earlier indices pass their tests in the smaller extensions where they
were chosen. This needs no absoluteness assertion about the tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePatterns

open TransitiveModel CaptureTraces CaptureIteration

variable {M : CTM.{u}} {D E T Z B f U : ZFSet.{u}} {G : Set ZFSet.{u}}
  {wide : Bool} {α : Requirement.{u}} {hd : D ∈ M.carrier} {ho : D.IsOrdinal}
  {he : E ∈ M.carrier}

/-- Each earlier sequence belongs to the appropriate preparation and the row
at that cut passes its test in the same model. -/
def EarlierTests (hg : IsGeneric (prep he wide) G) (heo : E.IsOrdinal)
    (α : Requirement.{u}) (Z f : ZFSet.{u}) : Prop :=
  ∀ i, ∀ hi : i ∈ E,
    let hg' := prep_project_generic hg (trans he hi) (heo.isTransitive _ hi)
    restrict f i ∈ (M.extend _ hg').carrier ∧ apply f i ∈ (M.extend _ hg').carrier ∧
      α.test (M.extend _ hg').carrier (apply f i) Z (restrict f i)
        (genericSet (prep (trans he hi) wide) (prep_project (trans he hi) G wide))

/-- A correct ground table through a cut gives the required assertions about
the actual readings through that cut. -/
theorem earlierTests_of_through (hg : IsGeneric (prep he wide) G) (heo : E.IsOrdinal)
    (hs : E ⊆ D) (ht : T ∈ M.carrier) (hz : Z ∈ M.carrier) (hb : B ∈ M.carrier)
    (hbf : ZFSet.IsFunc E U B)
    (h : (prepFamily hd ho wide).Through (readTest α) T (ZFSet.pair T Z) B E)
    (hf : ZFSet.IsFunc E (powersetIn (M.extend _ hg).carrier T) f)
    (hr : ∀ i, ∀ hi : i ∈ E, apply f i =
      (prep (trans he hi) wide).readRelation (prep_project (trans he hi) G wide) T (apply B i)) :
    EarlierTests hg heo α Z f := by
  intro i hi
  have hi' := trans he hi
  have his := heo.isTransitive _ hi
  have hg' := prep_project_generic hg hi' his
  obtain ⟨g, hgm, hgf, hgr⟩ := exists_readings hg' ht (restrict_mem hb hi')
  have e : restrict f i = g := by
    refine eq_of_apply_eq (isFunc_restrict_of_subset hf his) hgf ?_
    intro j hj
    rw [read_restrict hf his hj, hr _ (his hj), hgr _ hj, read_restrict hbf his hj,
      prep_project_twice hi' (trans hi' hj) ((heo.mem hi).isTransitive _ hj)]
  subst g
  have hv : M.carrier ⊆ (M.extend _ hg').carrier := subset_genericExtension _ hg'.one_mem
  have hα := h i (hs hi) hi _ hg'
  refine ⟨hgm, ?_, ?_⟩
  · rw [hr _ hi]
    exact ForcingPoset.readRelation_mem hg' ht (apply_mem hb hi')
  rw [hr _ hi]
  exact (readTest_iff α (hv hi') (hv ht) (hv hz) hgm (interprets hg' ht hgf hgr)).mp hα

end TopologyByExample.Forcing.CapturePatterns

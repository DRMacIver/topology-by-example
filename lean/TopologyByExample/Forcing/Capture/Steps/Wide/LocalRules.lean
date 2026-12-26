/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Wide.LocalizedSequence

/-!
# A ground recursion with local preservation hypotheses

To choose a row in a restricted preparation one may use all the
preservation and localization conclusions for the previous rows. The
two obligations are existence of an accepted row and verification of
every accepted row. Induction on the preparation domain justifies
the extra hypotheses without needing a formula for the inductive
conclusions in the forcing language.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel CapturePatterns CaptureTraces CaptureIteration

variable {M : CTM.{u}} {D T Z X E f : ZFSet.{u}} {α : Requirement.{u}}
  {hd : D ∈ M.carrier} {ho : D.IsOrdinal} {G : Set ZFSet.{u}}

/-- The local obligations, both over the preparation through the current
index and conditional on the conclusions up to that index. -/
structure LocalRules (hd : D ∈ M.carrier) (ho : D.IsOrdinal) (α : Requirement.{u})
    (T Z X : ZFSet.{u}) : Prop where
  /-- An accepted row can be chosen. -/
  exists_row : ∀ i, ∀ hi : i ∈ D, ∀ G, ∀ hg : IsGeneric (prep (trans hd hi) true) G, ∀ f,
    LocalizedSequence hg (ho.mem hi) α T Z X f →
    ∃ y ∈ (M.extend _ hg).carrier, y ⊆ T ∧
      α.test (M.extend _ hg).carrier y Z f (genericSet (prep (trans hd hi) true) G)
  /-- Each accepted row has the required comparison law and preservation theorem. -/
  verify : ∀ i, ∀ hi : i ∈ D, ∀ G, ∀ hg : IsGeneric (prep (trans hd hi) true) G, ∀ f,
    ∀ s : LocalizedSequence hg (ho.mem hi) α T Z X f,
    ∀ y ∈ (M.extend _ hg).carrier, y ⊆ T →
      α.test (M.extend _ hg).carrier y Z f (genericSet (prep (trans hd hi) true) G) →
      VerifiedRow s.iter X y

namespace LocalRules

variable (r : LocalRules hd ho α T Z X) (ht : T ∈ M.carrier) (hx : X ∈ M.carrier)
  (hf : Full M.carrier X) (hl : Localizes M.carrier M.carrier X)
include r ht hx hf hl

/-- Every sequence passing the local tests in its restricted preparations
already has the full inductive conclusions. -/
theorem localize (hs : E ⊆ D) {he : E ∈ M.carrier} {heo : E.IsOrdinal}
    {hg : IsGeneric (prep he true) G} (s : PreparedSequence hg heo α T Z f) :
    LocalizedSequence hg heo α T Z X f := by
  induction E using ZFSet.inductionOn generalizing G f with
  | h E ih =>
    refine LocalizedSequence.of_rows s ht hx hf hl ?_
    intro i hi G hg f t I y hy hsub he
    have hi' := hs hi
    have p := ih i hi (ho.isTransitive _ hi') t
    exact r.verify _ hi' _ _ _ p _ hy hsub he

/-- The semantic local obligations discharge the syntactic recursion test. -/
theorem ready : CapturePatterns.Ready hd ho true α T Z :=
  fun i hi _ _ _ s ↦ r.exists_row i hi _ _ _ (r.localize ht hx hf hl (ho.isTransitive _ hi) s)

/-- One ground table works for all preparations and supplies the full
prefix conclusions in each of them. -/
theorem construct (hz : Z ∈ M.carrier) :
    ∃ B ∈ M.carrier, ∀ G, ∀ hg : IsGeneric (prep hd true) G, ∃ f,
      LocalizedSequence hg ho α T Z X f ∧ ∀ i, ∀ hi : i ∈ D,
        apply f i = (prep (trans hd hi) true).readRelation
          (prep_project (trans hd hi) G true) T (apply B i) := by
  obtain ⟨B, hb, hB⟩ := (r.ready ht hx hf hl).construct ht hz
  refine ⟨_, hb, fun G hg ↦ ?_⟩
  obtain ⟨f, s, hs⟩ := hB G hg
  exact ⟨_, r.localize ht hx hf hl (fun _ h ↦ h) s, hs⟩

/-- The iteration in one given preparation. -/
theorem sequence (hz : Z ∈ M.carrier) (hg : IsGeneric (prep hd true) G) :
    ∃ f, LocalizedSequence hg ho α T Z X f := by
  obtain ⟨_, _, h⟩ := r.construct ht hx hf hl hz
  obtain ⟨f, s, _⟩ := h G hg
  exact ⟨_, s⟩

end LocalRules

end TopologyByExample.Forcing.CaptureWide

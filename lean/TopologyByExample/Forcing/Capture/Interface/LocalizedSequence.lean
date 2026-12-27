/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Wide.PreparedBook
public import TopologyByExample.Forcing.Capture.Iteration.Wide.PreparedPresentation
public import TopologyByExample.Forcing.Capture.Interface.VerifiedRow

/-!
# From individual rows to a localized iteration

For each coordinate, assume a certificate in the preparation restricted
to the preceding coordinates. The comparison laws transfer first, so
the whole book is an iteration. Induction on the cuts of this iteration
then gives the ccc hypothesis needed to compare each prefix to the one
where its next row was chosen.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel CapturePatterns CaptureTraces CaptureIteration CaptureIteration.Plan

variable {M : CTM.{u}} {G : Set ZFSet.{u}} {D T Z f X : ZFSet.{u}}
  {α : Requirement.{u}} {hd : D ∈ M.carrier} {ho : D.IsOrdinal}
  {hg : IsGeneric (prep hd true) G}

/-- A prepared sequence defining an iteration with the full preservation
and localization conclusions at every cut. -/
structure LocalizedSequence (hg : IsGeneric (prep hd true) G) (ho : D.IsOrdinal)
    (α : Requirement.{u}) (T Z X f : ZFSet.{u}) : Prop extends PreparedSequence hg ho α T Z f where
  /-- The iteration in this preparation. -/
  iter : (widePlan hg ho).Iter f D
  /-- The inductive conclusions at and below this cut. -/
  localizing : Localizing iter X

/-- Compare each prefix with its earlier presentation once the prefix
induction supplies the chain condition. -/
theorem LocalizedSequence.of_rows (s : PreparedSequence hg ho α T Z f)
    (ht : T ∈ M.carrier) (hx : X ∈ M.carrier)
    (hf : Full M.carrier X) (hl : Localizes M.carrier M.carrier X)
    (h : ∀ i, ∀ hi : i ∈ D, ∀ G, ∀ hg : IsGeneric (prep (trans hd hi) true) G, ∀ f,
      PreparedSequence hg (ho.mem hi) α T Z f → ∀ I : (widePlan hg (ho.mem hi)).Iter f i,
      ∀ y ∈ (M.extend _ hg).carrier, y ⊆ T →
        α.test (M.extend _ hg).carrier y Z f (genericSet (prep (trans hd hi) true) G) →
        VerifiedRow I X y) :
    LocalizedSequence hg ho α T Z X f := by
  have I := s.iteration ht fun _ hi _ _ _ p K _ hy hs he ↦ (h _ hi _ _ _ p K _ hy hs he).law
  refine ⟨s, I, s.earlierRows.localizing ho hx hf hl ?_ D I I.sub⟩
  intro i J hs p l
  have hi := hs (ZFSet.mem_insert _ _)
  have t := s.stage ht hi
  have d := Division.cut hd (trans hd hi) (ho.isTransitive _ hi)
  have K := d.earlierIter hg ho (ho.mem hi) J.prev t.mem
  have c : Comparison K.poset J.prev.poset :=
    ⟨d.over hg, d.poset_eq_lift hg ho (ho.mem hi) J.prev t.mem, l.here.ccc⟩
  obtain ⟨hy, he⟩ := (s.earlier i hi).2
  have hT : T ∈ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem ht
  have hsub := ((mem_powersetIn hT).mp (apply_mem_codomain s.fn hi)).2
  have hr := h _ hi _ _ _ t K _ hy hsub he
  exact hr.step J c rfl p l

end TopologyByExample.Forcing.CaptureWide

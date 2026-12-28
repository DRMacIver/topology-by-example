/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Wide.PreparedCuts
public import TopologyByExample.Forcing.Capture.Iteration.Wide.EarlierIteration
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Comparison books from tests in the earlier preparations

The local law at index i can be proved over the preparation through i.
Only the previous rows and this one row are required for that law.
Combining the transferred laws gives an iteration on the full domain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CapturePatterns CaptureTraces CaptureIteration CaptureIteration.Plan
open CaptureWide

variable {M : CTM.{u}} {G : Set ZFSet.{u}} {D T Z f : ZFSet.{u}}
  {α : Requirement.{u}} {hd : D ∈ M.carrier} {ho : D.IsOrdinal}
  {hg : IsGeneric (prep hd true) G}

/-- The local test guarantees the comparison law at a new coordinate.
All hypotheses live over the preparation through this coordinate. -/
def CaptureWide.LocalLaws (hd : D ∈ M.carrier) (ho : D.IsOrdinal) (α : Requirement.{u})
    (T Z : ZFSet.{u}) : Prop :=
  ∀ i, ∀ hi : i ∈ D, ∀ G, ∀ hg : IsGeneric (prep (trans hd hi) true) G, ∀ f,
    PreparedSequence hg (ho.mem hi) α T Z f → (widePlan hg (ho.mem hi)).Iter f i →
    ∀ y ∈ (M.extend _ hg).carrier, y ⊆ T →
      α.test (M.extend _ hg).carrier y Z f (genericSet (prep (trans hd hi) true) G) →
      (widePlan hg (ho.mem hi)).Law (CaptureTraces.append i f y) i

namespace CapturePatterns.PreparedSequence

/-- Legality over the full preparation follows from the local laws.
At each index transfer the shorter iteration to its own preparation,
apply the local rule and transfer the resulting single law back. -/
theorem iteration (h : PreparedSequence hg ho α T Z f) (ht : T ∈ M.carrier)
    (hl : LocalLaws hd ho α T Z) : (widePlan hg ho).Iter f D := by
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  suffices ∀ i, i ∈ M.carrier → i.IsOrdinal → i ⊆ D → (widePlan hg ho).Iter f i from
    this _ hd ho (fun _ h ↦ h)
  intro i
  induction i using ZFSet.inductionOn with
  | h i ih =>
    intro hi hio his
    refine ⟨hv hi, hio, his, h.mem, isFunction_of_isFunc h.fn,
      (dom_eq_of_isFunc h.fn).symm ▸ his, ?_⟩
    intro j hj
    have hj' := his hj
    have hjv := trans hd hj'
    have hjs := ho.isTransitive _ hj'
    have I := ih j hj hjv (ho.mem hj') hjs
    have d := Division.cut hd hjv hjs
    have hs := h.stage ht hj'
    have J := d.earlierIter hg ho (ho.mem hj') I hs.mem
    have hy := apply_mem_codomain h.fn hj'
    have htest := (h.earlier j hj').2
    have L := hl _ hj' _ (d.first hg) _ hs J _ htest.1
      ((mem_powersetIn (hv ht)).mp hy).2 htest.2
    have he := d.pool_eq hg ho (ho.mem hj') (show j ⊆ j from fun _ h ↦ h)
    have L' := L.transfer (d.over hg).fixed.aleph1.symm he.symm
    have hr := isFunc_restrict_of_subset h.fn hjs
    exact L'.congr (last_append hr hy) fun _ hk ↦
      (old_append hr hy hk).trans (read_restrict h.fn hjs hk)

end CapturePatterns.PreparedSequence

end TopologyByExample.Forcing

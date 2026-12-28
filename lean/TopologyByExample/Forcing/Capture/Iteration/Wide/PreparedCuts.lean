/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Wide.PreparedRecursion
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Restricting a sequence of prepared rows

Projection of the preparation filter in two steps is the same as
direct projection. The rows therefore satisfy precisely the same tests
when the sequence is restricted to an earlier cut.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePatterns

open TransitiveModel CaptureIteration CaptureTraces

variable {M : CTM.{u}} {D i T Z f : ZFSet.{u}} {G : Set ZFSet.{u}}
  {wide : Bool} {α : Requirement.{u}} {hd : D ∈ M.carrier} {ho : D.IsOrdinal}
  {hg : IsGeneric (prep hd wide) G}

theorem prep_project_self (hg : IsGeneric (prep hd wide) G) :
    prep_project hd G wide = G := by
  ext p
  exact ⟨And.right, fun h ↦ ⟨hg.subset h, h⟩⟩

private theorem transfer_test {P : ForcingPoset M.carrier} {H : Set ZFSet.{u}}
    {hg : IsGeneric P G} {hh : IsGeneric P H} {x : ZFSet.{u}} (e : G = H) :
    (f ∈ (M.extend _ hg).carrier ∧ x ∈ (M.extend _ hg).carrier ∧
      α.test (M.extend _ hg).carrier x Z f (genericSet P G)) →
    (f ∈ (M.extend _ hh).carrier ∧ x ∈ (M.extend _ hh).carrier ∧
      α.test (M.extend _ hh).carrier x Z f (genericSet P H)) := by
  subst H
  exact id

/-- Every initial sequence is an accepted sequence in the corresponding preparation. -/
theorem PreparedSequence.stage (h : PreparedSequence hg ho α T Z f)
    (ht : T ∈ M.carrier) (hi : i ∈ D) :
    PreparedSequence (prep_project_generic hg (trans hd hi) (ho.isTransitive _ hi))
      (ho.mem hi) α T Z (restrict f i) := by
  have hs := ho.isTransitive _ hi
  have hg' := prep_project_generic hg (trans hd hi) hs
  have hf := (h.earlier i hi).1
  have hr := isFunc_restrict_of_subset h.fn hs
  refine ⟨hf, ⟨?_, hr.2⟩, ?_⟩
  · intro z hz
    obtain ⟨j, hj, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hr.1 hz)
    have hm : x ∈ (M.extend _ hg').carrier := trans (ran_mem hf) (mem_ran.mpr ⟨_, hz⟩)
    have ht' : T ∈ (M.extend _ hg').carrier := subset_genericExtension _ hg'.one_mem ht
    have ht'' : T ∈ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem ht
    exact ZFSet.pair_mem_prod.mpr ⟨hj, (mem_powersetIn ht').mpr
      ⟨hm, ((mem_powersetIn ht'').mp hx).2⟩⟩
  intro j hj
  have hji := (ho.mem hi).isTransitive _ hj
  rw [restrict_restrict_of_subset hji, read_restrict h.fn hs hj]
  exact transfer_test (hg := prep_project_generic hg (trans hd (hs hj)) (ho.isTransitive _ (hs hj)))
    (prep_project_twice (trans hd hi) (trans hd (hs hj)) hji).symm (h.earlier j (hs hj))

end TopologyByExample.Forcing.CapturePatterns

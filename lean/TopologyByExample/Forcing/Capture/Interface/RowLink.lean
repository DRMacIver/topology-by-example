/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Interface.ServiceRules

/-!
# Using the chosen row in a larger preparation

Pull the current generic back to the preparation where the row was
chosen. Its family is the value of a name in both models. Properties
of that family stable under the comparison can thus be used at the
larger cut.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel


open CapturePatterns CaptureIteration CaptureStart CaptureTraces CaptureFrame

open CaptureIteration.Plan

variable {M : CTM.{u}} {A : Requirement.{u}} {R : Task.{u}}
  {X S Z d i j f : ZFSet.{u}} {G : Set ZFSet.{u}}
  {hj : j ∈ aleph2In M.carrier} {hg : IsGeneric (prep (trans aleph2In_mem hj) true) G}

/-- Read a guide link and the original successful test for its value. -/
theorem Service.linkAt (s : Service M X S Z A R) (x : Setup M.carrier X)
    (hf : FreshSections M.carrier X) (hd : d ∈ M.carrier)
    (t : LocalizedSequence hg (isOrdinal_aleph2In.mem hj) (step A) (rows M)
      (parameters (domain M.carrier) d Z) X f)
    (hi : i ∈ j) (J : (widePlan hg (isOrdinal_aleph2In.mem hj)).Iter f (insert i i)) :
    ∃ W : J.prev.poset.Name, ∃ D, GuideLink J W D ∧
      ∀ L, ∀ hh : IsGeneric J.prev.poset L, ∃ V : CTM.{u},
        Accurate V.carrier ((M.extend _ hg).extend _ hh).carrier ∧ Prefix M V X S ∧
        W.eval hh ∈ V.carrier ∧ ∃ Y ∈ V.carrier, A.test V.carrier (W.eval hh) Z i Y := by
  have h := isOrdinal_aleph2In.mem hj
  have hs := h.isTransitive _ hi
  have hi' := isOrdinal_aleph2In.isTransitive _ hj hi
  have hb := comparisonSpace_mem (aleph2In_mem (M := M.carrier)) true
  have r := (s.rules x.ch hd).toLocalRules
  have u := t.toPreparedSequence.stage hb hi
  have p := r.localize hb x.mem (Full.initial x hf) x.localizes
    (isOrdinal_aleph2In.isTransitive _ hi') u
  let b := Division.cut (trans aleph2In_mem hj) (trans aleph2In_mem hi') hs
  have k : Comparison p.iter.poset J.prev.poset :=
    ⟨b.over hg, b.poset_eq_lift hg h (h.mem hi) J.prev u.mem,
      (t.localizing.preserved i J.prev hs).ccc⟩
  obtain ⟨hr, he⟩ := s.slot_test hd (hi := hi') p
  have hp := (he _).mp (t.earlier i hi).2.2
  have h₀ := b.earlier_fixed hg
  obtain ⟨W, D, hw, ht, hu, hy⟩ :=
    hp.guides (s.covers h₀ x.ch hi' p.localizing hr)
  obtain ⟨hm, hq⟩ := k.guide_row ht hu hy
  refine ⟨k.name W, D, ⟨hm, hq⟩, fun L hh ↦ ?_⟩
  let hl := k.ground hh
  rw [k.eval_name]
  exact ⟨_, k.accurate hh, s.atPrefix h₀ x.ch hi' p.localizing hl,
    W.mem_extend hl, _, hr.value hl, hw L hl⟩


end TopologyByExample.Forcing.CaptureWide

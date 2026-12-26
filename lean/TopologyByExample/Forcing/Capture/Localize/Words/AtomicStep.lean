/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Discrete
public import TopologyByExample.Forcing.Capture.Localize.Words.Wide
public import TopologyByExample.Forcing.Capture.Iteration.Locate.Projects

/-!
# Borel projection and localization at an atomic step

The generic through a matching cone realizes exactly the positive
pure answers. Evaluating in that generic gives the projected Borel
test without enlarging the prefix model. It also shows that the
discrepancy list at this step can be empty.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan

open TransitiveModel CaptureTraces CaptureEvents CaptureWords CapturePatterns

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {X i j f m : ZFSet.{u}} {K : C.Iter f (insert j j)}

/-- At an atomic step no exceptional letters need to be listed. -/
theorem AtomicGuides.estimate (h : AtomicGuides K.prev K) (hx : X ∈ M.carrier) :
    CaptureStep.LocalEstimate K X := by
  intro G hg m hm c _ Y H _ E he s hs
  refine ⟨_, slim_empty, fun t ht D _ _ F hf ↦ ?_⟩
  obtain ⟨p, hp⟩ := h _ hs
  refine ⟨p, ⟨hp.mem, by rw [hp.cut]; exact hg.one_mem, hp.letters⟩,
    fun a ha _ q _ hqp hat ↦ ?_⟩
  obtain ⟨r, hr, hrq, hrs⟩ := hp.restore _ hqp
  refine (CaptureEvents.forces_iff (hf.names.borel _ ha).toCode
    (trans (tuples_mem _ hx _ (trans omega_mem hm)) ht)).mpr fun H hH hq ↦ ?_
  exact (hf.iff H hH t ht a ha).mpr
    ⟨r, ⟨hr.mem_left, hrq.symm ▸ hq, hrs⟩, (he.borel _ ha).toCode.forces
      ((he.borel _ ha).down hr hat)⟩

variable {C : Plan M.carrier true} {I : C.Iter f i} {J : C.Iter f j}

/-- The projected test is the original test evaluated at the corresponding atom. -/
theorem AtomicGuides.projects (h : AtomicGuides I J) (hi : i ⊆ j)
    (hsafe : CaptureWide.Safe J) (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega) :
    CaptureLocate.Projects I J X m := by
  refine CaptureLocate.of_witness hi hx hm fun E he G hg s hs ↦ ?_
  obtain ⟨y, hy, hys, F, hf, hread⟩ := CaptureLocate.read_pattern hsafe hx hm he
    (hs.tail I.mem J.mem hi)
  obtain ⟨p, hp⟩ := h _ hs
  obtain ⟨K, hk, hpk⟩ := exists_generic (M.extend _ hg) _ (hp.remaining hg)
  have hgen := J.from_quotient I hi hg hk
  have ht := (hf.happens hx hm hgen).up (hp.extension hi hs hg hk hpk).subset
    (subset_genericExtension _ hgen.one_mem hx) hm
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  refine ht.of_iff fun t ht' ↦ ?_
  rw [tuples_ext hv hx hm] at ht'
  rw [hread.witness hy hs.fn hys ht']
  refine ⟨hp.hit hi hg hk hpk hf.toCode, ?_⟩
  rintro ⟨q, hq, hqg, hqs, hforce⟩
  exact hforce.truth hf.mem (trans (tuples_mem _ hx _ (trans omega_mem hm)) ht') hgen
    (hp.accepts hi hs hg hk hpk hq hqg hqs)

/-- A discrete ground forcing supplies the full one-step localization data. -/
theorem Seed.Discrete.wideStep {K : C.Iter f (insert j j)} {P : ForcingPoset M.carrier}
    {S : Seed P true} (h : S.Discrete) (hf : apply f j = S.row C j)
    (hx : X ∈ M.carrier) : WideStep K X :=
  ⟨S.mixes hf, (h.atomic hf).answers (sub_succ _), (h.atomic hf).estimate hx⟩

end TopologyByExample.Forcing.CaptureIteration.Plan

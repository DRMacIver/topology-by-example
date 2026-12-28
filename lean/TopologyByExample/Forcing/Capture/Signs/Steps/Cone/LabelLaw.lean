/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Steps.Cone.LabelFormula
public import TopologyByExample.Forcing.Capture.Iteration.Basic.LabelLaw

/-!
# The successor labelling law on positive cones

Evaluating a station certificate gives the abstract labelling law for a
guide. The output alphabet needs only to retain the input variables and
admit the variables with the current fresh tag.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PositiveCone

open TransitiveModel CaptureTraces CaptureFrame CaptureSmall CaptureSmall.Germ
open CaptureSmall.Program CaptureIteration

variable {M : CTM.{u}} {X n S T T' U k w q J σ Z i : ZFSet.{u}}
  {C : PositiveCone M.carrier X n} {g : C.Guide U} {N : Device.{u}}

/-- The local label computation gives a map of germs at the guide. -/
theorem SignedStation.labelLaw (a : SignedStation g N S w q J σ)
    (hk : k ∈ S) (h : Base M.carrier X S) (hσ : σ ∈ M.carrier)
    (hs : Sections M.carrier X) (hc : TraceCCC M.carrier X) (hCH : CHIn M.carrier)
    (ht : T ∈ M.carrier) (hsub : T ⊆ S) (hclear : ∀ t ∈ T, ¬ HasTag k t)
    (hold : T ⊆ T') (hnew : ∀ t ∈ S, HasTag k t → t ∈ T')
    (hz : ∀ F ∈ M.carrier, F ⊆ ZFSet.prod C.poset.P T → ∀ y ∈ T', LabelAt Z i F y ↔
      Labelled M.carrier C.poset.P S (tests M.carrier X S) T σ w k F y) :
    LabelLaw C.poset T T' U Z i := by
  have label (b : C.poset.ElementName T) F (hb : b.Realizes F) y (hy : y ∈ T')
      (hl : LabelAt Z i F y) : PureLabel (a.station.retag hk) b.eval y :=
    a.pureLabel hk h ht hb.code hb.iff ((hz F hb.code.mem hb.code.sub y hy).mp hl)
  constructor
  · intro b F hb
    obtain ⟨y, hy, hl⟩ := a.labelled hk h hσ hs hc hCH ht hsub hb.code hb.iff
    have hm : y ∈ T' := by
      rcases (a.pureLabel hk h ht hb.code hb.iff hl).range h g with ⟨x, rfl⟩ | hh
      · exact hold (b.mem x)
      exact hnew y hy hh
    exact ⟨y, hm, (hz F hb.code.mem hb.code.sub y hm).mpr hl⟩
  · intro b c F H hb hc y hy hl z hz hl'
    exact PureLabel.eq_iff h g (label b F hb y hy hl) (label c H hc z hz hl')
      (fun x ↦ hclear _ (b.mem x)) (fun x ↦ hclear _ (c.mem x))
  intro b F hb y hy hl t hconst
  obtain ⟨G, hg, -⟩ := exists_generic M C.poset C.poset.one_mem_P
  have hm : t ∈ T := hconst ⟨G, hg⟩ ▸ b.mem ⟨G, hg⟩
  exact PureLabel.principal h g (label b F hb y hy hl) (hsub hm)
    ⟨_, g.filter.one_mem, fun x _ ↦ hconst x⟩

end TopologyByExample.Forcing.PositiveCone

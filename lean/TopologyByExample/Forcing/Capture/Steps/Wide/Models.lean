/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Wide.Rectangle
public import TopologyByExample.Forcing.Capture.Steps.Wide.PairModel

/-!
# Models with the same preparation

Passing to an extension preserving countable subsets of old sets does
not change the preparation on an old domain. Consequently the second
projection at a cut of the preparation is again an instance of the same
forcing over the first extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel

open CapturePatterns

variable {M : CTM.{u}} {G H H' : Set ZFSet.{u}}
variable {D E F X Y B a b c s t r p q j i f : ZFSet.{u}}

open CaptureStart
variable {N W : CTM.{u}}

/-- Equality of the underlying sets gives equality of the models. -/
theorem model_eq (h : M.carrier = N.carrier) : M = N := by
  cases M
  cases N
  cases h
  rfl

/-- Equality of the three sets gives equality of the posets. -/
theorem poset_eq {V : Set ZFSet.{u}} [TransitiveModel V] {P Q : ForcingPoset V}
    (hP : P.P = Q.P) (hl : P.le = Q.le) (ho : P.one = Q.one) : P = Q := by
  cases P
  cases Q
  cases hP
  cases hl
  cases ho
  rfl

/-- Extensions and genericity are independent of how the base model and
the order were presented. -/
theorem transfer {P : ForcingPoset M.carrier} {Q : ForcingPoset N.carrier}
    (hMN : M.carrier = N.carrier) (hP : P.P = Q.P) (hl : P.le = Q.le) (ho : P.one = Q.one)
    (hG : IsGeneric P G) : ∃ h : IsGeneric Q G, M.extend P hG = N.extend Q h := by
  obtain rfl := model_eq hMN
  obtain rfl := poset_eq hP hl ho
  exact ⟨hG, rfl⟩

/-- A model obtained by forcing with an order closed under countable chains. -/
def ClosedOver (M N : CTM.{u}) : Prop :=
  ∃ P : ForcingPoset M.carrier, Closed P P.P ∧ ∃ G, ∃ hG : IsGeneric P G, N = M.extend P hG

/-- Such a pair of models agree on countable subsets of old sets. -/
theorem ClosedOver.fixed (h : ClosedOver M N) : FixedCounts M.carrier N.carrier := by
  obtain ⟨P, hc, _, hG, rfl⟩ := h
  exact fixed_closed hc hG

/-- Old ccc posets are still ccc in the larger model. -/
theorem ClosedOver.ccc (h : ClosedOver M N) {P : ForcingPoset M.carrier}
    (hp : HasCCC M.carrier P) : HasCCC N.carrier (P.lift h.fixed.sub) := by
  obtain ⟨Q, hc, _, hG, rfl⟩ := h
  exact ccc_closed hc hG hp

/-- The preparation is absolute between models with the same countable sets. -/
theorem same_assignments (h : FixedCounts M.carrier N.carrier) (hD : D ∈ M.carrier) :
    assignments N.carrier D true = assignments M.carrier D true := by
  ext s
  have he : letters N.carrier true = letters M.carrier true := h.aleph1
  rw [mem_assignments (h.sub hD), mem_assignments hD, he]
  constructor
  · rintro ⟨hm, hp, hf, hc⟩
    have hc' := assignment_countable (h.sub hD) (wide := true) (s := s)
      ((mem_assignments (h.sub hD)).mpr ⟨hm, he.symm ▸ hp, hf, hc⟩)
    have hv := h.old _ (prod_mem hD (aleph1In_mem (M := M.carrier))) s hm hp hc'
    exact ⟨hv, hp, hf, h.down (dom_mem hv) hc⟩
  · exact fun ⟨hm, hp, hf, hc⟩ ↦ ⟨h.sub hm, hp, hf, h.up hc⟩

/-- The induced preparation in the larger model is the lifted old poset. -/
theorem same_prep (h : FixedCounts M.carrier N.carrier) (hD : D ∈ M.carrier) :
    prep (h.sub hD) true = (prep hD true).lift h.sub := by
  have hp : (prep (h.sub hD) true).P = (prep hD true).P := by
    ext a
    rw [mem_prep, mem_prep, same_assignments h hD]
    constructor
    · rintro ⟨hm, hs, hc, hv⟩
      have ha := h.old _ (assignments_mem hD) a hm hs hc
      exact ⟨ha, hs, h.down ha hc, hv⟩
    exact fun ⟨hm, hs, hc, hv⟩ ↦ ⟨h.sub hm, hs, h.up hc, hv⟩
  refine poset_eq hp ?_ rfl
  change ZFSet.pairSep (fun x y ↦ y ⊆ x) (prep (h.sub hD) true).P (prep (h.sub hD) true).P =
    ZFSet.pairSep (fun x y ↦ y ⊆ x) (prep hD true).P (prep hD true).P
  rw [hp]

namespace Division

variable (d : Division M.carrier D E F) (hG : IsGeneric (prep d.whole true) G)
include d hG

/-- The projection model. -/
abbrev earlier := M.extend _ (d.first hG)

/-- The projection is a submodel with the same countable subsets as the ground. -/
theorem earlier_fixed : FixedCounts M.carrier (d.earlier hG).carrier :=
  fixed_closed (chain_prep d.left) (d.first hG)

/-- The projection on the second factor computed in the first extension. -/
theorem quotient :
    IsGeneric (prep ((d.earlier_fixed hG).sub d.right) true) (prep_project d.right G true) := by
  rw [same_prep (d.earlier_fixed hG) d.right]
  exact d.second hG

/-- The original preparation model is obtained from the first factor by
forcing with the preparation on the remaining coordinates. -/
theorem extension : M.extend _ hG = (d.earlier hG).extend _ (d.quotient hG) := by
  have he := congrArg ForcingPoset.P (same_prep (d.earlier_fixed hG) d.right)
  refine model_eq ((d.rectangle hG).trans ?_)
  change genericExtension (d.earlier hG).carrier (prep d.right true).P
    (prep_project d.right G true) =
      genericExtension (d.earlier hG).carrier (prep ((d.earlier_fixed hG).sub d.right) true).P
        (prep_project d.right G true)
  rw [he]
  rfl

/-- The original preparation model is a closed extension of each factor. -/
theorem over : ClosedOver (d.earlier hG) (M.extend _ hG) :=
  ⟨_, chain_prep _, _, d.quotient hG, d.extension hG⟩

end Division

end TopologyByExample.Forcing.CaptureWide

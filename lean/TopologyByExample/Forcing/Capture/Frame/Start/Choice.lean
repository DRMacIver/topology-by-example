/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Reading.ProdCCC
public import TopologyByExample.Forcing.Capture.Frame.Start.Positive
public import TopologyByExample.Forcing.CoherentTree.ProductChain

/-!
# Choosing between a tree forcing and a positive Borel cone

If a ccc forcing adds no countable subsets and destroys the chain
condition on traces, a cone of one of the positive orders forces that
the original forcing has an uncountable antichain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureStart

open TransitiveModel CaptureVertices CaptureTraces

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {X : ZFSet.{u}}

/-- Either the given forcing preserves the trace chain condition, or a positive
Borel condition in some finite power forces failure of ccc of the given forcing. -/
theorem traceCCC_or_cone (hp : HasCCC M.carrier P) (hx : X ∈ M.carrier)
    (hc : TraceCCC M.carrier X)
    (hf : ∀ G, ∀ hG : IsGeneric P G, FixedCounts M.carrier (M.extend _ hG).carrier) :
    (∀ G, ∀ hG : IsGeneric P G, TraceCCC (M.extend _ hG).carrier X) ∨
      ∃ m, ∃ hm : m ∈ ZFSet.omega, ∃ hpos : Positive M.carrier X m (tuples M.carrier X m),
      ∃ B ∈ positives M.carrier X m,
        ∀ H, ∀ hH : IsGeneric (positiveOrder hx (trans omega_mem hm) hpos) H, B ∈ H →
          ¬ HasCCC (M.extend _ hH).carrier (P.lift (subset_genericExtension _ hH.one_mem)) := by
  apply or_iff_not_imp_left.mpr
  intro h
  unfold TraceCCC at h
  push Not at h
  obtain ⟨G, hG, m, hm, A, hA, hs, ha, hd, hn⟩ := h
  have h := hf _ hG
  have hm' := trans (omega_mem (M := M.carrier)) hm
  rw [h.borel_eq hx hm] at hs
  have hs' : A ⊆ positives M.carrier X m := fun _ hh ↦ mem_positives.mpr
    ⟨hs hh, (h.positive_iff hx hm).mp (ha _ hh)⟩
  rcases ZFSet.eq_empty_or_nonempty A with rfl | ⟨B, hB⟩
  · exact (hn isCountableIn_empty).elim
  have hpos := positive_mono (mem_positives.mp (hs' hB)).2 (borel_sub hx hm' (hs hB))
  refine ⟨m, hm, hpos, Boolean.Reading.exists_cond_forcing_not_ccc
    (positiveOrder_ccc hx hm hpos hc) (Q := P) ?_⟩
  intro hprod
  refine hn (thinIn_of_prod_hasCCC hp hprod hG _ hA hs' ?_)
  intro B hB D hD hne hcomp
  exact hd _ hB _ hD hne ((h.positive_iff hx hm).mpr
    ((positiveOrder_compat (hs' hB) (hs' hD)).mp hcomp))

end TopologyByExample.Forcing.CaptureStart

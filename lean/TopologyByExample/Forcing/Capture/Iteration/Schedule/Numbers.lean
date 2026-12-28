/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Schedule.Early
public import TopologyByExample.Forcing.Capture.Iteration.Schedule.Jobs
public import TopologyByExample.Forcing.Cardinals.SmallSets
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
import TopologyByExample.Forcing.PowerCollapse.Sequences

/-!
# The bounding and splitting numbers are large

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {M : CTM.{u}} {C : Plan M.carrier} {R : Requirement.{u}}
variable {i j f A B Y Z d : ZFSet.{u}}

open CapturePatterns CaptureEvents
open TreePoset (ctbl ctbl_mem mem_ctbl)

variable {G : Set ZFSet.{u}} {L : CaptureFormula.Auxiliary.{u}}

/-- Every stage adds a dominating function over its prefix, even with
different ultrafilters at different nodes. -/
theorem Built.dominates (B : C.Built R Z d f i)
    (hG : IsGeneric B.iter.poset G) (hj : j ∈ i) :
    ∃ g ∈ omegaFunsIn (M.extend _ hG).carrier,
      ∀ x ∈ omegaFunsIn (B.iter.before hG hj).carrier, EventuallyLe x g := by
  obtain ⟨U, hU, hf, -, K, hK, hs⟩ := B.at_fan hG hj
  obtain ⟨g, hg, hh⟩ := CaptureFan.System.addsDominating (familySystem hU hf) K hK
  obtain ⟨hm, hv⟩ := mem_omegaFunsIn.mp hg
  exact ⟨_, mem_omegaFunsIn.mpr ⟨hs hm, hv⟩, hh⟩

/-- Families of at most the first uncountable size are bounded by a later generic. -/
theorem Built.not_bounding (B : C.Built R Z d f C.κ)
    (hκ : C.κ = aleph2In M.carrier) (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (hG : IsGeneric B.iter.poset G) :
    ¬ BoundingNumberEqAleph1In (M.extend _ hG).carrier := by
  rintro ⟨A, hA, ha, hsub, hu⟩
  have hs : ∀ x ∈ A, x ⊆ natPairs := fun _ h ↦ (mem_omegaFunsIn.mp (hsub h)).2.1
  obtain ⟨j, hj, hh⟩ := B.iter.appears_family hκ (B.iter.ccc hc) hG natPairs_mem
    (smallIn_of_isCountableIn natPairs_mem isCountableIn_natPairs) hA hs ha
  obtain ⟨g, hg, hd⟩ := B.dominates hG hj
  obtain ⟨x, hx, hn⟩ := hu _ hg
  exact hn (hd x (mem_omegaFunsIn.mpr ⟨hh x hx, (mem_omegaFunsIn.mp (hsub hx)).2⟩))

/-- Constant-ultrafilter stages supply infinite sets unsplit by any earlier set. -/
theorem Built.unsplit (B : C.Built (jobs L) Z d f i)
    (hG : IsGeneric B.iter.poset G) (hj : j ∈ i) :
    ∃ Y ∈ (M.extend _ hG).carrier, IsInfiniteSubOmega Y ∧
      ∀ S ∈ (B.iter.before hG hj).carrier,
        ¬ (IsInfiniteSubOmega (Y ∩ S) ∧ IsInfiniteSubOmega (Y \ S)) := by
  obtain ⟨U, hU, hu, -, K, hK, hs⟩ := B.at_constant hG hj
  obtain ⟨Y, hy, hi, hh⟩ := CaptureFan.addsUnsplit hU hu K hK
  exact ⟨_, hs hy, hi, hh⟩

/-- Families of at most the first uncountable size fail to split a later generic set. -/
theorem Built.not_splitting (B : C.Built (jobs L) Z d f C.κ)
    (hκ : C.κ = aleph2In M.carrier) (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (hG : IsGeneric B.iter.poset G) :
    ¬ SplittingNumberEqAleph1In (M.extend _ hG).carrier := by
  rintro ⟨A, hA, hs, ha, hu⟩
  obtain ⟨j, hj, hh⟩ := B.iter.appears_family hκ (B.iter.ccc hc) hG omega_mem
    (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In) hA (fun _ h ↦ (hs _ h).1) ha
  obtain ⟨Y, hy, hi, hn⟩ := B.unsplit hG hj
  obtain ⟨x, hx, h⟩ := hu Y ((mem_powersetIn omega_mem).mpr ⟨hy, hi.1⟩) hi
  exact hn x (hh _ hx) h

end Plan

end TopologyByExample.Forcing.CaptureIteration

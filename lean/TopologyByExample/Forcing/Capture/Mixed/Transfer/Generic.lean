/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Transfer.Quotient
public import TopologyByExample.Forcing.Examples.SuslinNSVModel

/-!
# Genericity and elementary parameters for a quotient

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel PPointLimit TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P : ForcingPoset V} {Q : ForcingPoset V} {Φ : Recipe.{u}} {G J H' : Set ZFSet.{u}}
  {A B C D E F H I K L N S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}

variable {P Q : ForcingPoset M.carrier}

/-- The full generic is generic over the intermediate universe for
the induced order on conditions with a surviving reduction. -/
theorem quotient_generic (c : Cut P Q) (hg : IsGeneric Q G) :
    IsGeneric (quotient c (c.generic hg)) G := by
  have hj := c.generic hg
  have h := quotient_filter c hg
  refine ⟨h, ?_⟩
  intro D hd hd'
  obtain ⟨τ, hτ, hn, rfl⟩ := hd
  let R (p : ZFSet.{u}) := ∃ q ∈ Q.P, ∃ u ∈ P.P, Q.Le p q ∧ Q.Le p u ∧
    ForcesMem P u (check P.one q) τ
  have hf (q) (hq : q ∈ Q.P) :
      q ∈ val (part P G) τ ↔ ∃ u ∈ part P G, ForcesMem P u (check P.one q) τ := by
    have ht := truth_mem hj (check_mem P.one_mem (trans Q.P_mem hq)) hτ
      (isName_check P.one_mem_P q) hn
    rwa [val_check hj.one_mem] at ht
  have hP := P.P_mem
  have hQ := Q.P_mem
  have hr : Definable1 M.carrier R := by
    unfold R
    zfdef [definable_le Q, CapturePatterns.forces_check_def P hτ]
  have hh (p) (hp : p ∈ G) : ∃ r, Q.Le r p ∧ R r := by
    obtain ⟨q, hq, hqp⟩ := hd' _ (h.subset hp)
    obtain ⟨hq', -, hl⟩ := (quotient_le c hj).mp hqp
    obtain ⟨u, hu, hfu⟩ := (hf q hl.mem_left).mp hq
    obtain ⟨v, hv, hvq⟩ := ((mem_residual hj).mp hq').2
    obtain ⟨s, hs, hsu, hsv⟩ := hj.directed hu hv
    obtain ⟨r, -, hrs, hrq⟩ := (mem_shadow.mp hvq).2 s (hj.subset hs) hsv
    exact ⟨_, hrq.trans hl, _, hl.mem_left, _, hj.subset hu, hrq, hrs.trans (c.mono hsu), hfu⟩
  obtain ⟨p, hp, q, hq, u, hu, hpq, hpu, hf'⟩ := generic_hit hg hr hh
  exact ⟨_, hg.upward hp hq hpq, (hf _ hq).mpr
    ⟨_, mem_part.mpr ⟨hu, hg.upward hp (c.sub hu) hpu⟩, hf'⟩⟩

/-- The quotient and the original forcing give literally the same
extension. -/
theorem quotient_world (c : Cut P Q) (hg : IsGeneric Q G) :
    ((M.extend _ (c.generic hg)).extend _ (quotient_generic c hg)).carrier =
      (M.extend Q hg).carrier := by
  have h := quotient_generic c hg
  have he : genericSet Q G = genericSet (quotient c (c.generic hg)) G := by
    ext p
    rw [mem_genericSet hg.subset, mem_genericSet h.subset]
  apply Set.Subset.antisymm
  · refine genericExtension_subset_of_mem _ h.subset (c.extension G) ?_
    rw [← he]
    exact genericSet_mem_genericExtension _ hg.toIsFilter
  · have hw : M.carrier ⊆ ((M.extend _ (c.generic hg)).extend _ h).carrier :=
      Set.Subset.trans (subset_genericExtension _ (c.generic hg).one_mem)
        (subset_genericExtension (quotient c (c.generic hg)) h.one_mem)
    refine genericExtension_subset_of_mem _ hg.subset hw ?_
    rw [he]
    exact genericSet_mem_genericExtension _ h.toIsFilter

end TopologyByExample.Forcing.CaptureMixed

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Wide.LocalCovering
public import TopologyByExample.Forcing.Capture.Models.Present
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b

/-!
# Parameters available in the earlier prefix extension

A proper prefix is small in its own preparation. The size estimate
uses only agreement on the first uncountable ordinal and CH there.
Hence CH persists in the extension by this prefix. Both localization
properties apply to the original ground, giving the hypotheses for
the choice of the next guide.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureStart CaptureIteration CaptureFrame

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {i : ZFSet.{u}}

/-- A proper prefix stays small even when the preparation is made
over a larger model with the same countable data. -/
theorem CaptureStart.FixedCounts.prefix_size (h : FixedCounts V W)
    {wide : Bool} (C : Plan W wide) (hCH : CHIn V) (hi : i ∈ aleph2In V) :
    HasInjectionIn W (C.pool i) (aleph1In W) := by
  obtain ⟨f, hf, hfi⟩ := hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hi
  refine C.size_pool 0 (h.ch hCH) (h.sub (trans aleph2In_mem hi)) ?_
  change HasInjectionIn W i (aleph1In W)
  rw [h.aleph1]
  exact ⟨_, h.sub hf, hfi⟩

namespace CaptureWide.Localizing

variable {M N : CTM.{u}} {C : Plan N.carrier true} {f X S : ZFSet.{u}} {I : C.Iter f i}
  {G : Set ZFSet.{u}}

/-- CH remains true after forcing up to a proper cut. -/
theorem prefix_ch (h : Localizing I X) (hv : FixedCounts V N.carrier) (hCH : CHIn V)
    (hi : i ∈ aleph2In V) (hg : IsGeneric I.poset G) : CHIn (N.extend _ hg).carrier := by
  have hc := h.here.ccc
  have hb := b3_ch_ccc_powerset_omega_bound N _ hc aleph1In_mem omega_subset_aleph1In
    (b3_hasInjectionIn_funsIn_omega_aleph1_of_ch (hv.ch hCH)) (hv.prefix_size C hCH hi) hg
  unfold CHIn
  rwa [ccc_aleph1In_eq _ _ hc hg]

/-- The usual data for constructing a guide, with parameters from
the original model and tests in the current prefix extension. -/
theorem present (h : Localizing I X) (hv : FixedCounts M.carrier N.carrier)
    (hCH : CHIn M.carrier) (hi : i ∈ aleph2In M.carrier)
    (hb : Base M.carrier X S) (hg : IsGeneric I.poset G) :
    CaptureModels.Present M.carrier (N.extend _ hg).carrier X S := by
  have hw : M.carrier ⊆ (N.extend _ hg).carrier :=
    hv.sub.trans (subset_genericExtension _ hg.one_mem)
  have b := hb.lift hw
  have hs := (h.here.full _ hg).sections
  exact ⟨hw, (ccc_aleph1In_eq _ _ h.here.ccc hg).trans hv.aleph1, h.prefix_ch hv hCH hi hg,
    b, CaptureModels.generated hb hw hs, hs, hv.localizesIn (h.prefixLocalizes G hg),
    b.localizes hw ((h.localizes hg).restrict hv.sub)⟩

end CaptureWide.Localizing

end TopologyByExample.Forcing

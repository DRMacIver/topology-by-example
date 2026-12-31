/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCwhTypeSupport

/-!
# Selection at infinity in collectionwise Hausdorff D-spaces of pointwise countable type

A sequence may be selected in any countable trace at infinity. If
the compactification has the fourth α-property, these traces have
countable bases, so all five α-properties transfer.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.OnePointTests

open Alpha

variable {X : Type*} [TopologicalSpace X] [CollectionwiseHausdorffSpace X]

/-- Under countable tightness, first pass to a countable witness in
the compactification and then use the closed separable support. -/
theorem escape_type_dSpace [CountablyTightSpace X] (hd : VanDouwenDSpace X)
    (hp : PointwiseCountableType X) (A : Set (OnePoint X)) (ha : ∞ ∈ closure A) :
    ∞ ∈ seqClosure A := by
  have := (transfers_d hd).tight inferInstance
  obtain ⟨S, hs, hc, hh⟩ := CountablyTightSpace.out A ∞ ha
  obtain ⟨u, hu, ht⟩ := (support_dSpace hd hp S hc).1 hh
  exact ⟨u, fun n ↦ hs (hu n), ht⟩

/-- Transfer the Fréchet property. -/
theorem frechet_type_dSpace [FrechetUrysohnSpace X] (hd : VanDouwenDSpace X)
    (hp : PointwiseCountableType X) : FrechetUrysohnSpace (OnePoint X) := by
  have := CompactHausdorff.sequential_countablyTight (X := X)
  exact frechet_onePoint_of_escape (escape_type_dSpace hd hp)

/-- Countable tightness together with the fourth α-property forces
weak local compactness on the original space. -/
theorem local_type_dSpace [CountablyTightSpace X] [Space .four (OnePoint X)]
    (hd : VanDouwenDSpace X) (hp : PointwiseCountableType X) : WeaklyLocallyCompactSpace X :=
  local_of_escape
    (fun _ ↦ (CollectionwiseHausdorffSpace.ClosureCriteria.dSpace hd).compactClosure_of_compact)
    (escape_type_dSpace hd hp) hp

/-- Each α-property transfers under the fourth property on the
compactification, without a tightness assumption. -/
theorem alpha_type_dSpace [Space .four (OnePoint X)] (hd : VanDouwenDSpace X)
    (hp : PointwiseCountableType X) {k : Kind} (ha : Space k X) :
    Space k (OnePoint X) :=
  alpha_of_traces (fun S hs ↦ (support_dSpace hd hp S hs).2 inferInstance) ha

end TopologyByExample.OnePointTests

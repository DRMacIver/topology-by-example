/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Start.Prepared
import TopologyByExample.Forcing.Examples.SuslinNSVModel

/-!
# An initial product with a trivial factor

At the first cut the iteration factor has only one condition. Removing
it leaves exactly the pattern extension. Both the initial trace
properties and localization with bounds from the prepared model hold
in this product extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureStart

open TransitiveModel CaptureVertices CaptureTraces
open PartitionForcing
open Capture.Trace (Budget Alphabet)

open CapturePatterns

variable {M : CTM.{u}} {X D E : ZFSet.{u}} {G H : Set ZFSet.{u}}

/-- The extension by a product with a one-element first factor is just the
extension by the second coordinate of the generic filter. -/
theorem product_carrier {P Q : ForcingPoset M.carrier}
    (hp : ∀ p ∈ P.P, p = P.one) (hH : IsGeneric (prodPoset P Q) H) :
    (M.extend _ hH).carrier =
      (M.extend Q ((prodInr P Q).preimage_isGeneric hH)).carrier := by
  obtain ⟨h₁, h₂, he⟩ := prod_generic_split hH
  let W := (M.extend Q h₂).carrier
  have hs : M.carrier ⊆ W := subset_genericExtension _ h₂.one_mem
  have hg : genericSet Q ((prodInr P Q).preimage H) ∈ W :=
    genericSet_mem_genericExtension _ h₂.toIsFilter
  refine Set.Subset.antisymm (genericExtension_subset_of_mem _ hH.subset hs ?_)
    ((prodInr P Q).genericExtension_subset _)
  have eq : genericSet (prodPoset P Q) H =
      ZFSet.prod P.P (genericSet Q ((prodInr P Q).preimage H)) := by
    ext z
    rw [mem_genericSet hH.subset]
    constructor
    · intro hz
      obtain ⟨p, hp, q, -, rfl⟩ := ZFSet.mem_prod.mp (hH.subset hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hp, (mem_genericSet h₂.subset).mpr ((he _ _).mp hz).2⟩
    intro hz
    obtain ⟨p, hp', q, hq, rfl⟩ := ZFSet.mem_prod.mp hz
    exact (he _ _).mpr ⟨(hp _ hp').symm ▸ h₁.one_mem, (mem_genericSet h₂.subset).mp hq⟩
  rw [eq]
  exact prod_mem (hs P.P_mem) hg

variable {hD : D ∈ M.carrier} (hG : IsGeneric (prep hD) G)
  {P : ForcingPoset (M.extend _ hG).carrier} {hE : E ∈ (M.extend _ hG).carrier}
  (hp : ∀ p ∈ P.P, p = P.one)
  (hH : IsGeneric (prodPoset P ((generic_system hG).poset hE)) H)

include hp

/-- Over the prepared model this product does not add countable subsets of old sets. -/
theorem product_fixed :
    FixedCounts (M.extend _ hG).carrier ((M.extend _ hG).extend _ hH).carrier := by
  rw [product_carrier hp hH]
  exact fixed_of_noNew (poset_noNew hG hE) ((prodInr _ _).preimage_isGeneric hH)

/-- The initial product has all the required trace properties. -/
theorem Setup.product (s : Setup M.carrier X) :
    Setup ((M.extend _ hG).extend _ hH).carrier X := by
  refine s.lift ((prep_fixed hG).transitive (product_fixed hG hp hH)) fun Q hq ↦ ?_
  rw [product_carrier hp hH]
  exact patterns_thin hG ((prodInr _ _).preimage_isGeneric hH) Q hq

/-- The localization statement over the prepared model at the initial product. -/
theorem Setup.product_localizes (s : Setup M.carrier X) :
    Localizes (M.extend _ hG).carrier ((M.extend _ hG).extend _ hH).carrier X :=
  (product_fixed hG hp hH).localizes (s.prepared hG).mem (s.prepared hG).localizes

end TopologyByExample.Forcing.CaptureStart

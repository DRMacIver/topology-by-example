/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Below.Generic
import TopologyByExample.Forcing.Boolean.Over
public import TopologyByExample.Forcing.Boolean.Equality
public import TopologyByExample.Forcing.Boolean.Extension
import TopologyByExample.Forcing.Boolean.Minimality

/-!
# The cone and the original forcing give the same extension

The trace is coded by intersection in the original extension.
The upward closure is coded by separation in the cone extension.
Each model thus contains the generic used for the other.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset

open ZFSet

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P : ForcingPoset M}
  {p q r : ZFSet.{u}} {G H : Set ZFSet.{u}}

variable (hp : p ∈ P.P)

theorem genericSet_belowTrace (hg : IsGeneric P G) (he : p ∈ G) :
    genericSet (P.below hp) (P.belowTrace p G) = genericSet P G ∩ P.coneSet p := by
  ext q
  rw [mem_genericSet (belowTrace_generic hp hg he).subset, mem_inter,
    mem_genericSet hg.subset, mem_coneSet]
  rfl

theorem genericSet_belowLift (hh : IsGeneric (P.below hp) H) :
    genericSet P (P.belowLift H) =
      ZFSet.sep (fun q => ∃ r ∈ genericSet (P.below hp) H, P.Le r q) P.P := by
  ext q
  rw [mem_genericSet (belowLift_generic hp hh).subset, mem_sep]
  constructor
  · rintro ⟨r, hr, he⟩
    exact ⟨he.mem_right, r, (mem_genericSet hh.subset).mpr hr, he⟩
  · rintro ⟨_, r, hr, he⟩
    exact ⟨r, (mem_genericSet hh.subset).mp hr, he⟩

theorem extension_belowLift (hh : IsGeneric (P.below hp) H) :
    genericExtension M (P.below hp).P H = genericExtension M P.P (P.belowLift H) := by
  have hg := belowLift_generic hp hh
  let := transitiveModel_genericExtension hg
  let := transitiveModel_genericExtension hh
  have hs := subset_genericExtension P hg.one_mem
  have ht := subset_genericExtension (P.below hp) hh.one_mem
  apply Set.Subset.antisymm
  · apply genericExtension_subset_of_mem (P.below hp) hh.subset hs
    have he := genericSet_belowTrace hp hg (belowLift_mem hp hh)
    rw [belowTrace_lift hp hh] at he
    rw [he]
    exact inter_mem (genericSet_mem_genericExtension P hg.toIsFilter) (hs (coneSet_mem hp))
  · apply genericExtension_subset_of_mem P hg.subset ht
    rw [genericSet_belowLift hp hh]
    have hm := genericSet_mem_genericExtension (P.below hp) hh.toIsFilter
    exact sep_mem_of_definable
      (P := fun q => ∃ r ∈ genericSet (P.below hp) H, P.Le r q)
      (Delta0Pred.bex_const trans hm ((P.over ht).delta0_le 0 1)).toDefinable (ht P.P_mem)

theorem extension_belowTrace (hg : IsGeneric P G) (he : p ∈ G) :
    genericExtension M (P.below hp).P (P.belowTrace p G) = genericExtension M P.P G := by
  rw [extension_belowLift hp (belowTrace_generic hp hg he), belowLift_trace hg he]

variable {V : CTM.{u}} {Q : ForcingPoset V.carrier} (hq : q ∈ Q.P)

theorem extend_belowLift (hh : IsGeneric (Q.below hq) H) :
    V.extend (Q.below hq) hh = V.extend Q (belowLift_generic hq hh) :=
  CTM.eq_of_carrier_eq (extension_belowLift hq hh)

theorem extend_belowTrace (hg : IsGeneric Q G) (he : q ∈ G) :
    V.extend (Q.below hq) (belowTrace_generic hq hg he) = V.extend Q hg :=
  CTM.eq_of_carrier_eq (extension_belowTrace hq hg he)

end TopologyByExample.Forcing.ForcingPoset

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Completion
public import TopologyByExample.Forcing.NoNewReals.Total
public import TopologyByExample.Forcing.Proper.AlephOne
import TopologyByExample.Forcing.PartitionForcing.Cardinals

/-!
# Keeping one completion through successive totally proper steps

An old set becoming countable would contradict preservation of the first
uncountable ordinal. Thus two successive extensions adding no countable
subsets of old sets have the same property jointly, and the original
completion still suffices to recover adherence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tracked.Boundary

open TransitiveModel RowHitting

variable {A : Boundary.{u}} {T : Space.{u}} {N : CTM.{u}} {Q : ForcingPoset N.carrier}
  {H : Set ZFSet.{u}}

theorem Restores.holds (h : A.Restores T N.carrier) (ht : TotallyProper N.carrier Q)
    (hH : IsGeneric Q H) (hc : T.Close (N.extend Q hH).carrier) :
    A.Holds (N.extend Q hH).carrier :=
  h _ (subset_genericExtension _ hH.one_mem) (proper_preserves_aleph1 _ _ ht.isProperIn hH)
    (ht.hasMasters.noNew _ hH) hc

theorem Restores.extend (h : A.Restores T N.carrier) (ht : TotallyProper N.carrier Q)
    (hH : IsGeneric Q H) : A.Restores T (N.extend Q hH).carrier := by
  have hs : N.carrier ⊆ (N.extend Q hH).carrier := subset_genericExtension _ hH.one_mem
  have ho := proper_preserves_aleph1 _ _ ht.isProperIn hH
  intro W _ hw ho' hn hc
  refine h _ (hs.trans hw) (ho'.trans ho) ?_ hc
  intro D hD x hx hsub hcnt
  have hm := hn D (hs hD) x hx hsub hcnt
  exact ht.hasMasters.noNew _ hH D hD x hm hsub (by_contra fun hu ↦
    PartitionForcing.not_isCountableIn_of_aleph1_eq hw ho' hm hu hcnt)

end TopologyByExample.Forcing.Tracked.Boundary

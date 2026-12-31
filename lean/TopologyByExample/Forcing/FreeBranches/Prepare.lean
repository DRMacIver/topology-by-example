/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBook.Prepares
public import TopologyByExample.Forcing.FreeBranches.Simultaneous
import TopologyByExample.Forcing.FreeBranches.Presentation
import TopologyByExample.Forcing.Boolean.Extension
import TopologyByExample.Forcing.Boolean.Over
import TopologyByExample.Forcing.Boolean.ChainCondition

/-!
# Preparing the finite support stages

A small forcing has a presentation on the first uncountable ordinal.
The same dense embedding works before and after the preparation, so
both the smaller and the larger generic extensions can be identified.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel

/-- The preparation works over any finite support domain below the second
uncountable ordinal. -/
theorem prepares (M : CTM.{u}) : FreeBook.Prepares M (prep family_mem) := by
  intro α hα P he hp G hg K hk
  have hs : HasInjectionIn M.carrier P.P (aleph1In M.carrier) := by
    rw [he]
    exact hasInjectionIn_fsDomain_aleph1 hα
  obtain ⟨T, hT, ht, i, hi⟩ := exists_dense_presentation P aleph1In_mem zero_mem_aleph1 hs
  have inc : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have hi' : (i.over inc).Dense := hi
  have hk' := (i.over inc).preimage_isGeneric hk
  have h := simultaneous hT ht (i.hasCCC hp) hg hk'
  have he₁ : M.extend T hk'.of_lift = M.extend P hk.of_lift :=
    hi.extend_preimage hk.of_lift
  have he₂ : (M.extend _ hg).extend _ hk' = (M.extend _ hg).extend _ hk :=
    hi'.extend_preimage hk
  rw [he₁, he₂] at h
  exact h

end TopologyByExample.Forcing.FreeBranches

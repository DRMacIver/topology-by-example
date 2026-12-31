/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.Criterion
public import TopologyByExample.Forcing.PartitionForcing.Hereditary
public import TopologyByExample.Forcing.Preservation.GCH
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.Cardinals.Unions

/-!
# GCH after an iteration adding no countable sets

The graph of a sequence indexed by a countable ordinal is countable.
Thus the hypothesis on countable subsets gives the short sequences needed
for GCH preservation at the `ℵ₂` chain condition. Conditions hereditarily
of size at most `ℵ₁` then give the required bound on the size of the order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

/-- Every sequence of ground elements indexed by a ground countable ordinal
belongs to the ground model. -/
theorem NoNew.shortSequences (h : NoNew P) (hG : IsGeneric P G) :
    ShortSequences M.carrier (M.extend P hG).carrier (aleph1In M.carrier) := by
  have hMN : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  refine ⟨aleph1In_mem, hMN, ?_⟩
  intro δ Z f hδ hz hf he
  have hd := trans (aleph1In_mem (M := M.carrier)) hδ
  have hc := (isCountableIn_of_mem_aleph1In hδ).mono hMN
  refine h G hG _ (prod_mem hd hz) _ hf he.1
    (isCountableIn_of_subset hf (prod_mem (hMN hd) (ran_mem hf)) ?_
      (isCountableIn_prod (hMN hd) (ran_mem hf) hc (isCountableIn_ran (hMN hd) hc hf he)))
  intro p hp
  obtain ⟨i, hi, y, -, rfl⟩ := ZFSet.mem_prod.mp (he.1 hp)
  exact ZFSet.pair_mem_prod.mpr ⟨hi, mem_ran.mpr ⟨_, hp⟩⟩

/-- An `ℵ₂`-cc order of size at most `ℵ₂` preserves GCH if it adds no
countable subsets of ground sets. -/
theorem NoNew.gchIn (h : NoNew P) (hG : IsGeneric P G) (hg : GCHIn M.carrier)
    (hcc : HasAleph2CC M.carrier P) (hs : HasInjectionIn M.carrier P.P (aleph2In M.carrier)) :
    GCHIn (M.extend P hG).carrier := by
  have hr := isRegularCardinalIn_alephNatIn (M := M.carrier) 1
  refine kappaCC_small_preserves_gchIn M P aleph2In_mem hr.1 hr.2 hcc.hasKappaCC hs hg hG
    fun κ hκ _ _ hk ↦ ?_
  exact (h.shortSequences hG).lower (cardSuccIn_mem hκ)
    ((isCardinalIn_cardSuccIn hκ).subset_of_mem_cardSuccIn aleph1In_mem isOrdinal_aleph1In hk)

/-- The size bound follows for orders with conditions in `H(ω₂)`. -/
theorem NoNew.gchIn_of_small (h : NoNew P) (hG : IsGeneric P G) (hg : GCHIn M.carrier)
    (hcc : HasAleph2CC M.carrier P) (hs : P.P ⊆ PartitionForcing.Small M.carrier) :
    GCHIn (M.extend P hG).carrier :=
  h.gchIn hG hg hcc (hasInjectionIn_trans P.P_mem PartitionForcing.small_mem aleph2In_mem
    (hasInjectionIn_of_subset P.P_mem hs) (PartitionForcing.small_card hg))

end TopologyByExample.Forcing.NoNewReals

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.AllIndices
public import TopologyByExample.Forcing.FreeBranches.Common
public import TopologyByExample.Forcing.FreeBranches.ClosedProduct
import TopologyByExample.Forcing.Preservation.ClosedCCC

/-!
# Preparing all ground ccc orders at once

In the product extension use only the branches recording the selected
order. They capture cofinal chains. Each individual relation remains
thin there, and commuting the filters gives the genericity needed for
the embedding along each branch.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel FarRelationRows

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G K : Set ZFSet.{u}} {D : ZFSet.{u}}

local notation "W" => aleph1In M.carrier
local notation "F" => finSubsetsIn M.carrier W
local notation "I" => family M.carrier
local notation "Q" => prep (family_mem (V := M.carrier))

private theorem indexed (he : P.P = W) (ho : P.one = ∅) (hp : HasCCC M.carrier P)
    (hk : IsGeneric P K) (hd : ∀ S, S ∈ D ↔ FreePoset.Thin (M.extend _ hk).carrier S) :
    Indexed (decodes (genericSet P K)) W F D (matching I P.le) := by
  have hl : P.le ⊆ ZFSet.prod W W := he ▸ P.le_subset
  constructor
  · intro S hs
    obtain ⟨τ, rfl, ht⟩ := total_name hk ((hd S).mp hs)
    obtain ⟨i, hi, hsub, hprefix, hf, hall⟩ := named_index he ho hp τ ht
    have h := hall K hk
    have him : i ∈ I := mem_family.mpr ⟨hi, hsub, (fun z hz ↦ (h.1 z hz).1), h.2, _,
      P.le_mem, hl, hprefix, hf⟩
    exact ⟨_, ZFSet.mem_sep.mpr ⟨him, hprefix⟩, h⟩
  intro i hi
  have hm := trans family_mem (ZFSet.mem_sep.mp hi).1
  obtain ⟨S, -, ht, h⟩ := (forcesIndex_iff he ho hm).mp (family_certificate hl hi) K hk
  exact ⟨_, (hd S).mpr ht, h⟩

/-- The same preparation works for every ccc order on the first
uncountable ordinal with zero as greatest condition. -/
theorem simultaneous (he : P.P = W) (ho : P.one = ∅) (hp : HasCCC M.carrier P)
    (hg : IsGeneric Q G) (hk : IsGeneric (P.after hg) K) :
    ∃ U, FreePoset.Thin ((M.extend _ hg).extend _ hk).carrier U ∧
      ∀ S, FreePoset.Thin (M.extend P hk.of_lift).carrier S →
        ∃ e ∈ ((M.extend _ hg).extend _ hk).carrier,
          Embeds ((M.extend _ hg).extend _ hk).carrier S e U := by
  let N := M.extend P hk.of_lift
  let V := ((M.extend _ hg).extend _ hk).carrier
  have hq := closed (family_mem (V := M.carrier))
  have hc := ((isCountablyClosedIn_iff_isSigmaClosed Q).mp hq).lift_hasCCC hp hg
  have hw := (ccc_aleph1In_eq _ _ hc hk).trans (countablyClosed_aleph1In_eq M _ hq hg)
  have hn := ccc_aleph1In_eq _ _ hp hk.of_lift
  have sub : (M.extend _ hg).carrier ⊆ V := subset_genericExtension _ hk.one_mem
  have inc : M.carrier ⊆ V := Set.Subset.trans (subset_genericExtension _ hg.one_mem) sub
  have inN : M.carrier ⊆ N.carrier := subset_genericExtension _ hk.of_lift.one_mem
  have hfilter : genericSet P K ∈ V := genericSet_mem_genericExtension _ hk.toIsFilter
  obtain ⟨D, -, hd⟩ := exists_relations N.carrier
  have hcap : Captures V W (matching I P.le) (trace (family_mem (V := M.carrier)) G) := by
    refine captures_matching hg family_ranked (fun _ ↦ family_covers) (fun i hi ↦ ?_)
      (he ▸ P.le_subset) hc hk
    obtain ⟨-, -, -, -, l, -, hs, hf, -⟩ := mem_family.mp hi
    exact ⟨_, hs, hf⟩
  obtain ⟨hk₀, hg', -⟩ := Product.commute hg hk
  obtain ⟨U, ht, hf⟩ := combine (inc := inN) hg' hn inc hw (sub (trace_mem hg))
    (definable_decodes hfilter) (inc (matching_mem family_mem P.le_mem))
    ZFSet.sep_subset family_ranked (indexed he ho hp hk.of_lift hd) (fun S hs ↦
      ⟨(hd S).mp hs, thin_ccc_preserved hq hg hp hk ((hd S).mp hs)⟩) hcap
  exact ⟨U, ht, fun S h ↦ hf S ((hd S).mpr h)⟩

end TopologyByExample.Forcing.FreeBranches

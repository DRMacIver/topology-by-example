/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PengWuPowers.Products

/-!
# Point-finite open families in finite powers

A countable set of scaling maps on the first columns suffices to meet every open set.
This gives a countability bound even above the Lindelöf threshold.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.PengWuPowers

open Set Cardinal Topology TopologicalSpace

variable {n k : ℕ}

theorem point_finite_power (hn : 0 < n) {ι : Type*} (V : ι → Set (Power n k))
    (ho : ∀ i, IsOpen (V i)) (hf : ∀ x, {i | x ∈ V i}.Finite) :
    {i | (V i).Nonempty}.Countable := by
  let B := blocks n
  have : HereditarilyLindelofSpace B.group := hereditary hn
  exact countable_pointFinite_of_dense (B.scale (k := k)) B.continuous_scale B.scale_hits V ho hf

theorem chain_condition (hn : 0 < n) (S : Set (Set (Power n k)))
    (ho : ∀ U ∈ S, IsOpen U ∧ U.Nonempty) (hd : S.PairwiseDisjoint id) : S.Countable := by
  have hf (x : Power n k) : {i : S | x ∈ i.val}.Finite := by
    apply Set.Subsingleton.finite
    intro i hi j hj
    apply Subtype.ext
    by_contra hne
    exact disjoint_left.mp (hd i.property j.property hne) hi hj
  have he := point_finite_power (k := k) hn (fun i : S ↦ i.val)
    (fun i ↦ (ho _ i.property).1) hf
  have h : (univ : Set S).Countable := he.mono fun i _ ↦ (ho _ i.property).2
  exact countable_coe_iff.mp (countable_univ_iff.mp h)

end TopologyByExample.PengWuPowers

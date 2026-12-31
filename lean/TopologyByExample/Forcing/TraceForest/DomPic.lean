/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TraceForest.DomOrder
public import TopologyByExample.Forcing.ProperIteration.DirectedMasters
import TopologyByExample.Forcing.TreePoset.Iso

/-!
# The proper isomorphism condition for the dominating order

Every pair of countable ordinals is fixed by the isomorphism, and the
image of a commitment is still a commitment. Thus the two copies of
a directed union can be merged by taking the union of the commitments.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.TraceForest

open TransitiveModel

open ProperIteration

namespace Dom

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {θ K L h p a b : ZFSet.{u}}

local notation "W" => aleph1In V

private theorem fixed (H : IsoPair V θ K L h) (hk : p ∈ K) (hp : p ∈ (poset V).P)
    (ha : a ∈ W) (hb : b ∈ W) :
    ZFSet.pair a b ∈ apply h p ↔ ZFSet.pair a b ∈ p := by
  obtain ⟨-, hs, hc⟩ := mem.mp hp
  have he {x y} (hx : x ∈ W) (hy : y ∈ W) (hz : ZFSet.pair x y ∈ p) :
      apply h (ZFSet.pair x y) = ZFSet.pair x y :=
    H.fix (H.model₁.countable_subset hk hc hz)
      (pair_mem_heredCardLtIn aleph1In_mem isRegularCardinalIn_aleph1In omega_mem_aleph1In
        (ordinal_mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In hx)
        (ordinal_mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In hy))
  rw [H.mem_image hk hc]
  refine ⟨?_, fun h ↦ ⟨_, h, he ha hb h⟩⟩
  rintro ⟨z, hz, heq⟩
  rcases ZFSet.mem_union.mp (hs hz) with hz' | hz'
  · obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz'
    rw [he hx hy hz] at heq
    exact heq ▸ hz
  obtain ⟨x, hx, y, -, rfl⟩ := ZFSet.mem_prod.mp hz'
  obtain rfl := ZFSet.mem_singleton.mp hx
  obtain ⟨hx, hy⟩ := H.model₁.unpair (H.model₁.countable_subset hk hc hz)
  rw [H.map_pair hx hy, TreePoset.map_aleph1 H hk] at heq
  exact (ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp heq).1 ▸ ha : a ∈ a)).elim

theorem pic : IsPicIn V (poset V) := by
  apply HasPairedMasters.isPicIn
  apply HasPairedMasters.of_directed
  intro θ K L h H D hx hK hD hc E hy hm hd he
  obtain ⟨hx', h₁⟩ := Directed.lower (V := V) (D := D) ⟨hx.sub, hx.directed⟩ hD hc
  obtain ⟨hy', h₂⟩ := Directed.lower (V := V) (D := E) ⟨hy.sub, hy.directed⟩ hm hd
  have heq {a b} (ha : a ∈ W) (hb : b ∈ W) :
      ZFSet.pair a b ∈ ZFSet.sUnion E ↔ ZFSet.pair a b ∈ ZFSet.sUnion D := by
    constructor
    · intro h
      obtain ⟨t, ht, h⟩ := ZFSet.mem_sUnion.mp h
      obtain ⟨r, hr, rfl⟩ := (he _).mp ht
      exact ZFSet.mem_sUnion.mpr ⟨_, hr, (fixed H (hK hr) (hx.sub hr) ha hb).mp h⟩
    intro h
    obtain ⟨r, hr, h⟩ := ZFSet.mem_sUnion.mp h
    exact ZFSet.mem_sUnion.mpr ⟨_, (he _).mpr ⟨_, hr, rfl⟩,
      (fixed H (hK hr) (hx.sub hr) ha hb).mpr h⟩
  let q := ZFSet.sUnion D ∪ ZFSet.sUnion E
  have hq : q ∈ (poset V).P := by
    obtain ⟨hu, hs, hcu⟩ := mem.mp hx'
    obtain ⟨hv, ht, hcv⟩ := mem.mp hy'
    exact mem.mpr ⟨union_mem hu hv, fun _ h ↦ (ZFSet.mem_union.mp h).elim
      (fun h ↦ hs h) (fun h ↦ ht h), isCountableIn_union hu hv hcu hcv⟩
  have hlx : (poset V).Le q (ZFSet.sUnion D) := le.mpr ⟨hq, hx',
    fun _ h ↦ ZFSet.mem_union.mpr (.inl h), fun _ ha _ hb hz hn ↦
      (hn ((ZFSet.mem_union.mp hz).elim id (heq ha hb).mp)).elim⟩
  have hly : (poset V).Le q (ZFSet.sUnion E) := le.mpr ⟨hq, hy',
    fun _ h ↦ ZFSet.mem_union.mpr (.inr h), fun _ ha _ hb hz hn ↦
      (hn ((ZFSet.mem_union.mp hz).elim (heq ha hb).mpr id)).elim⟩
  exact ⟨q, fun _ h ↦ hlx.trans (h₁ _ h), fun _ h ↦ hly.trans (h₂ _ h)⟩

end Dom

end TopologyByExample.Forcing.TraceForest

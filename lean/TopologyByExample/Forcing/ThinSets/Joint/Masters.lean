/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ThinSets.Joint.Local
public import TopologyByExample.Forcing.ThinSets.Proper

/-!
# Paired masters for sums of P-ideals

The points are hereditarily countable but the indices may be arbitrary sets
of such objects. An isomorphism fixes any index that it maps back into its
domain. Thus, on adding the images of a condition's points, all increments
have indices outside the first submodel and preserve its promises.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ThinSets.IdealFamily

open TransitiveModel ProperIteration TreePoset
open FarRelationRows (fst)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Y X a h K L θ : ZFSet.{u}}

local notation "HC" => heredCardLtIn V (aleph1In V)

/-- An index mapped back into the first submodel is fixed. -/
theorem index_eq {i : ZFSet.{u}} (H : IsoPair V θ K L h) (hi : i ∈ K)
    (hi' : apply h i ∈ K) (hs : i ⊆ HC) (hs' : apply h i ⊆ HC) : i = apply h i :=
  H.model₁.eq_of_forall_mem_iff hi hi' fun x hx ↦
    ⟨fun h ↦ H.fix hx (hs h) ▸ (H.mem_iff hx hi).mp h,
      fun h ↦ (H.mem_iff hx hi).mpr (by rwa [H.fix hx (hs' h)])⟩

variable (S : IdealFamily V Y X)

include S

private theorem outside (hX : X ⊆ HC) (hY : ∀ i ∈ Y, i ⊆ HC)
    (H : IsoPair V θ K L h) (ha : a ∈ S.sum) (haK : a ∈ K) (ha' : apply h a ∈ S.sum) :
    ∀ i x, ZFSet.pair i x ∈ apply h a \ a → i ∉ K := by
  intro i x hx hi
  obtain ⟨hx, hn⟩ := ZFSet.mem_sdiff.mp hx
  have hi' := (ZFSet.pair_mem_prod.mp (S.sub ha' hx)).1
  obtain ⟨z, hz, he⟩ := (H.mem_image haK (S.countable ha)).mp hx
  obtain ⟨j, hj, y, hy, rfl⟩ := ZFSet.mem_prod.mp (S.sub ha hz)
  obtain ⟨hjK, hyK⟩ := H.model₁.unpair (H.model₁.countable_subset haK (S.countable ha) hz)
  rw [H.map_pair hjK hyK, H.fix hyK (hX hy)] at he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact hn (index_eq H hjK hi (hY _ hj) (hY _ hi') ▸ hz)

/-- The promise forcing on the sum has paired masters. -/
theorem hasPairedMasters (hX : X ⊆ HC) (hY : ∀ i ∈ Y, i ⊆ HC) :
    HasPairedMasters V S.isPIdeal.poset := by
  apply S.isPIdeal.hasPairedMasters_of_keeps
  intro θ K L h p H hi hp hpK z hz
  obtain ⟨ha, hP, hk⟩ := mem_conds hp
  obtain ⟨haK, -, hI, ht⟩ := components H.model₁ hp hpK
  have ha' : apply h (fst p) ∈ S.sum := hi ▸ (H.mem_iff haK hI).mp ha
  have hb := S.mono (sdiff_mem (trans S.sum_mem ha') (trans S.sum_mem ha))
    (fun _ hx ↦ (ZFSet.mem_sdiff.mp hx).1) ha'
  have hzK := S.isPIdeal.promises_subset H.model₁ hp hpK hz
  obtain ⟨l, -, A, -, rfl⟩ :=
    ZFSet.mem_prod.mp (((mem_ctbl S.isPIdeal.base_mem).mp hP).2.1 hz)
  have h := S.keeps_outside H.model₁ hI ht haK hzK (hk _ hz) hb (S.outside hX hY H ha haK ha')
  exact h.mono (fun _ hx hn ↦ ZFSet.mem_sdiff.mpr
    ⟨(ZFSet.mem_union.mp hx).resolve_left hn, hn⟩) (ZFSet.empty_subset _)

end TopologyByExample.Forcing.ThinSets.IdealFamily

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FiniteNorm.Iterand
public import TopologyByExample.Forcing.ProperModels.Reals
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
import TopologyByExample.Forcing.PPoint.LimitDense
import TopologyByExample.Forcing.Internal.Selector

/-!
# Bounding posets are almost bounding

If every function in the generic extensions of a poset is dominated by a function in the ground
model, then the poset is almost bounding. So the posets of trees which give uncountable `Q`-sets
and Souslin trees can be iterated together with almost bounding posets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FiniteNorm

open TransitiveModel PPointLimit PartitionForcing PartitionForcing.Different

/-- A poset which gives bounding extensions is almost bounding. -/
theorem AlmostBounding.of_givesBounding {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (h : GivesBounding N Q) : AlmostBounding N.carrier Q := by
  intro p hp D hD
  obtain ⟨G, hG, hpG⟩ := exists_generic N Q hp
  let W := (N.extend Q hG).carrier
  have hω : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  have hωW : ZFSet.omega.{u} ∈ W := omega_mem
  have hDm := hD.mem
  have hDW : D ∈ W := subset_genericExtension _ hG.one_mem hDm
  let K := genericSet Q G
  have hK : K ∈ W := genericSet_mem_genericExtension _ hG.toIsFilter
  have hKi {q} : q ∈ K ↔ q ∈ G := mem_genericSet hG.subset
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (M := W) hωW hωW
    (P := fun n x ↦ ∃ t ∈ K, ZFSet.pair t (ZFSet.pair n x) ∈ D) (by zfdef) fun n hn ↦ by
      have hnN := trans hω hn
      obtain ⟨t, ht, ⟨x, hx, h⟩, -⟩ := hG.meets_definable_denseBelow hpG
        (Q := fun t ↦ ∃ x ∈ ZFSet.omega.{u}, ZFSet.pair t (ZFSet.pair n x) ∈ D) (by zfdef)
        fun v _ hv ↦ by
          obtain ⟨t, ht, x, h⟩ := hD.dense n hn v hv
          exact ⟨t, ht.mem_left, ht, x, (hD.sub _ _ _ h).2.2, h⟩
      exact ⟨x, hx, t, hKi.mpr ht, h⟩
  obtain ⟨g, hg, hfg⟩ := (h G hG).dominated (mem_omegaFunsIn.mpr ⟨hf, hff⟩)
  obtain ⟨hgN, hgf⟩ := mem_omegaFunsIn.mp hg
  have hpair {n} (hn : n ∈ ZFSet.omega.{u}) : ZFSet.pair n (apply g n) ∈ g :=
    pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ hn)
  obtain ⟨q, -, hqp, hq⟩ := simultaneous_dense hG hpG hω
    (R := fun n t ↦ ∃ x ∈ ZFSet.omega.{u}, ∃ y ∈ ZFSet.omega.{u},
      ZFSet.pair t (ZFSet.pair n x) ∈ D ∧ ZFSet.pair n y ∈ g ∧ x ∈ y) (by zfdef)
    (fun _ _ _ ⟨x, hx, y, hy, h, h'⟩ _ hs ↦ ⟨x, hx, y, hy, hD.down _ _ _ _ h hs, h'⟩) fun n hn ↦ by
      obtain ⟨t, ht, h⟩ := hfs n hn
      exact ⟨t, hKi.mp ht, _, apply_mem_codomain hff hn, _, apply_mem_codomain hgf hn, h,
        hpair hn, hfg n hn⟩
  refine ⟨g, hg, fun A _ hAi ↦ ⟨q, hqp, fun m hm s hs ↦ ?_⟩⟩
  obtain ⟨n, hnA, hmn⟩ := hAi.2 m hm
  have hn := hAi.1 hnA
  obtain ⟨t, ht, x, hx, y, hy, hxD, hyg, hxy⟩ := hq n hn s hs
  refine ⟨t, ht, n, hnA, hmn, x, hxD, ?_⟩
  rw [apply_eq_of_mem (isFunction_of_isFunc hgf) hyg]
  exact (isOrdinal_omega.mem hy).isTransitive _ hxy

/-- An infinite set which is almost contained in or almost disjoint from each set of the model is
not split by any of these sets. -/
theorem AddsUnsplit.not_split {N : CTM.{u}} {Q : ForcingPoset N.carrier} (h : AddsUnsplit N Q) :
    ProperIteration.AddsUnsplit N Q := by
  intro H hH
  obtain ⟨R, hR, hRi, h⟩ := h H hH
  refine ⟨R, hR, hRi, fun A hA ⟨h1, h2⟩ ↦ ?_⟩
  rcases h A hA with ⟨m, hm, h⟩ | ⟨m, hm, h⟩
  · obtain ⟨n, hn, hmn⟩ := h2.2 m hm
    exact (ZFSet.mem_sdiff.mp hn).2 (h n (ZFSet.mem_sdiff.mp hn).1 hmn)
  · obtain ⟨n, hn, hmn⟩ := h1.2 m hm
    exact h n (ZFSet.mem_inter.mp hn).1 hmn (ZFSet.mem_inter.mp hn).2

end TopologyByExample.Forcing.FiniteNorm

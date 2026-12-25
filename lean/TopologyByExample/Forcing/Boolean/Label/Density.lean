/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Label.Evaluation
public import TopologyByExample.Forcing.Layer012

/-!
# Dense families of total labels

A fixed-label variant of Vinicius de Oliveira Rodrigues, *Teoria dos Conjuntos*
(26 November 2026), [Lemma 16.3.7](https://vo-rodrigues.github.io/settheory/settheory.pdf#page=470).
Here a single family of total labels is given in the ground. Its density in every
evaluation is equivalent to density of the corresponding pairs. The subsequent
`BooleanTotal.Enumeration` argument obtains such a family from a forced size bound.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.BooleanStage

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {L : GroundLabels M.carrier}
  (F : BooleanStage P L) {D A κ μ : ZFSet.{u}}

/-- A ground family suffices for all evaluations exactly when it works with a dense
prefix to give a dense family of conditions in the two-step presentation. -/
theorem dense_labels_iff (hD : P.IsDense D) (ha : A ∈ M.carrier) (hA : A ⊆ L.X) :
    F.total.IsDense (ZFSet.prod D A) ↔
    ∀ G, ∀ hg : IsGeneric P G, (F.eval hg).IsDense A := by
  constructor
  · intro h G hg y hy
    have hy' : y ∈ L.X := hy
    have hd : Definable1 M.carrier
        (fun p ↦ ∃ z ∈ ZFSet.prod A {y}, ZFSet.pair p z ∈ F.table) :=
      (Delta0Pred.bex_const trans (prod_mem ha (singleton_mem (trans L.mem hy')))
        (Delta0Pred.pair_mem_const trans nonempty F.table_mem 1 0)).toDefinable
    obtain ⟨p, hp, ⟨z, hz, ht⟩, _⟩ := hg.meets_definable_denseBelow hg.one_mem hd fun q hq _ ↦ by
      obtain ⟨s, hs, hle⟩ := h (ZFSet.pair q y) (ZFSet.pair_mem_prod.mpr ⟨hq, hy'⟩)
      obtain ⟨d, _, x, hx, rfl⟩ := ZFSet.mem_prod.mp hs
      obtain ⟨hdq, _, _, he⟩ := F.le_iff.mp hle
      exact ⟨d, hdq.mem_left, hdq, _, ZFSet.pair_mem_prod.mpr
        ⟨hx, ZFSet.mem_singleton.mpr rfl⟩, he⟩
    obtain ⟨x, hx, t, ht', rfl⟩ := ZFSet.mem_prod.mp hz
    obtain rfl := ZFSet.mem_singleton.mp ht'
    have hx' : x ∈ L.X := hA hx
    exact ⟨x, hx, (F.entry_iff (hg.subset hp) hx' hy').mp ht G hg hp⟩
  · intro h s hs
    obtain ⟨p, hp, y, hy, rfl⟩ := ZFSet.mem_prod.mp hs
    obtain ⟨G, hg, hpg⟩ := exists_generic M P hp
    obtain ⟨x, hx, he⟩ := h G hg y hy
    obtain ⟨hm, q, hq, ht⟩ := (ForcingPoset.mem_readRelation hg.subset).mp he
    have hx' := (ZFSet.pair_mem_prod.mp hm).1
    obtain ⟨r, _, hrp, hrq⟩ := hg.directed hpg hq
    obtain ⟨d, hd, hdr⟩ := hD r hrp.mem_left
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hd, hx⟩, F.le_iff.mpr
      ⟨hdr.trans hrp, hx', hy, F.entry_trans (hdr.trans hrq) hx' hx' hy
        (F.entry_refl hdr.mem_left hx') ht⟩⟩

/-- The size estimate concerns a dense presentation, measured inside the ground. -/
theorem dense_bound (hd : D ∈ M.carrier) (ha : A ∈ M.carrier)
    (hk : κ ∈ M.carrier) (hm : μ ∈ M.carrier)
    (hD : P.IsDense D) (hs : D ⊆ P.P) (ht : A ⊆ L.X)
    (he : ∀ G, ∀ hg : IsGeneric P G, (F.eval hg).IsDense A)
    (hi : HasInjectionIn M.carrier D κ) (hj : HasInjectionIn M.carrier A μ) :
    ∃ E ∈ M.carrier, E ⊆ F.total.P ∧ F.total.IsDense E ∧
      HasInjectionIn M.carrier E (ZFSet.prod κ μ) := by
  refine ⟨_, prod_mem hd ha, ?_, (F.dense_labels_iff hD ha ht).mpr he,
    hasInjectionIn_prod_map hd ha hk hm hi hj⟩
  intro s h
  obtain ⟨d, h₁, x, h₂, rfl⟩ := ZFSet.mem_prod.mp h
  exact ZFSet.pair_mem_prod.mpr ⟨hs h₁, ht h₂⟩

end TopologyByExample.Forcing.BooleanStage

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Over
public import TopologyByExample.Forcing.Preservation.NiceNames
public import TopologyByExample.Forcing.Preservation.ShortSequences

/-!
# Descending nice names through an extension

Suppose that the larger model has no new short sequences and the
old order is ccc there. The antichains of a nice name for a subset
of a small ground set are countable subsets of the old order. First
descend those subsets, then the function assigning them to the
members of the small set. Reading off the name in the smaller
generic extension recovers the desired subset.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ShortSequences

open TransitiveModel ZFSet

variable {M N : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {κ μ D A : ZFSet.{u}}

private theorem read (hg : IsGeneric P G) (hd : D ∈ M.carrier)
    {F : ZFSet.{u}} (hf : F ∈ M.carrier) (hu : IsFunction F)
    (he : dom F = D) (hs : A ⊆ D)
    (ht : ∀ x ∈ D, x ∈ A ↔ ∃ q ∈ apply F x, q ∈ G) : A ∈ (M.extend P hg).carrier := by
  let R (x : ZFSet.{u}) := ∃ B ∈ ran F, pair x B ∈ F ∧ ∃ q ∈ B, q ∈ genericSet P G
  have hm : genericSet P G ∈ (M.extend P hg).carrier :=
    genericSet_mem_genericExtension P hg.toIsFilter
  have hr : Definable1 (M.extend P hg).carrier R :=
    (Delta0Pred.bex_const TransitiveModel.trans (hg.base_subset (ran_mem hf))
      ((Delta0Pred.pair_mem_const TransitiveModel.trans nonempty (hg.base_subset hf) 1 0).and
        (Delta0Pred.bex TransitiveModel.trans 0 (Delta0Pred.mem_const hm 0)))).toDefinable
  have hEq : A = ZFSet.sep R D := by
    ext x
    rw [mem_sep]
    constructor
    · intro hx
      have hd := hs hx
      obtain ⟨q, hq, hqg⟩ := (ht x hd).mp hx
      have hp := pair_apply_mem hu (he.symm ▸ hd : x ∈ dom F)
      exact ⟨hd, _, mem_ran.mpr ⟨x, hp⟩, hp, q, hq, (mem_genericSet hg.subset).mpr hqg⟩
    · rintro ⟨hx, B, -, hB, q, hq, hqg⟩
      exact (ht x hx).mpr ⟨q, (apply_eq_of_mem hu hB).symm ▸ hq,
        (mem_genericSet hg.subset).mp hqg⟩
  exact hEq.symm ▸ sep_mem_of_definable hr (hg.base_subset hd)

/-- After forcing with the same ccc order, every subset of a small
ground set in the larger generic extension is in the smaller one. -/
theorem niceSubset (h : ShortSequences M.carrier N.carrier κ) (hw : omega ∈ κ)
    (hp : HasCCC N.carrier (P.over h.subset)) (hg : IsGeneric (P.over h.subset) G)
    (hμ : μ ∈ κ) (hd : D ∈ M.carrier) (hi : HasInjectionIn M.carrier D μ)
    (hA : A ∈ (N.extend _ hg).carrier) (hs : A ⊆ D) :
    A ∈ (M.extend P hg.ground).carrier := by
  obtain ⟨τ, hτ, hn, rfl⟩ := hA
  obtain ⟨F, hF, -, he⟩ := ccc_nice_antichain_map N (P.over h.subset) (h.subset hd) hτ hn
  obtain ⟨hf, hu⟩ := (mem_funsIn (h.subset hd) (antichainsIn_mem _)).mp hF
  have hu' : IsFunc D (powersetIn M.carrier P.P) F := by
    refine ⟨fun z hz ↦ ?_, hu.2⟩
    obtain ⟨x, hx, B, hB, rfl⟩ := mem_prod.mp (hu.1 hz)
    obtain ⟨hb, ha⟩ := (mem_antichainsIn _).mp hB
    have ho := (h.small hw hb P.P_mem ha.1 (hp B hb ha)).1
    exact pair_mem_prod.mpr ⟨hx, (mem_powersetIn P.P_mem).mpr ⟨ho, ha.1⟩⟩
  have hold := h.function hμ hd hi (powersetIn_mem P.P_mem) hf hu'
  exact read hg.ground hd hold (isFunction_of_isFunc hu) (dom_eq_of_isFunc hu) hs
    fun x hx ↦ he x hx G hg

end TopologyByExample.Forcing.ShortSequences

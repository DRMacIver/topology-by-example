/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Poset
public import TopologyByExample.Forcing.Sequence.Finite

/-!
# Successor steps between Miller conditions

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

namespace MillerPPoint

variable {R S T r s t k : ZFSet.{u}}

/-- An edge from R to S uses index k at the stem of R, then allows
an arbitrary gap before the stem of S. -/
def Step (R k S : ZFSet.{u}) : Prop :=
  S ⊆ R ∧ ∃ r ∈ R, IsMillerStem R r ∧ ∃ s ∈ S, IsMillerStem S s ∧
    ∃ w ∈ S, w = snoc r k ∧ w ⊆ s

theorem definable_step : Definable3 M Step :=
  (PureDelta0.subset 2 0).toDefinablePred.and (DefinablePred.bex trans 0
    ((DefinablePred.millerStem 1 0).and (DefinablePred.bex trans 3
      ((DefinablePred.millerStem 4 0).and (DefinablePred.bex trans 4
        (((PureDelta0.isSnoc 2 4 0).and (PureDelta0.subset 0 1)).toDefinablePred))))))

theorem Step.of_cone (hR : IsMillerTree M R) (hr : IsMillerStem R r)
    (hm : snoc r k ∈ R) (hs : (millerPoset M).Le S (millerSubtree R (snoc r k))) :
    Step R k S := by
  obtain ⟨hS, hT, hsub⟩ := millerPoset_le_iff.mp hs
  obtain ⟨s, hs⟩ := hS.exists_stem
  have hw : snoc r k ∈ millerSubtree R (snoc r k) :=
    ZFSet.mem_sep.mpr ⟨hm, .inl fun _ hx ↦ hx⟩
  have hc := (hs.2.2.mono hsub).above_trunk hT.2.1 (hsub hs.1) hw
    (fun _ hx ↦ (ZFSet.mem_sep.mp hx).2)
  exact ⟨fun _ hx ↦ (ZFSet.mem_sep.mp (hsub hx)).1, r, hr.1, hr, s, hs.1, hs, _,
    hS.prefix_mem hs.1 (hR.2.1 hm) hc, rfl, hc⟩

omit [TransitiveModel M]

theorem Step.descend (h : Step R k S) (hS : IsMillerTree M S)
    (hT : IsMillerTree M T) (hts : T ⊆ S) : Step R k T := by
  obtain ⟨hsr, r, hr, hr', s, -, hs, w, hw, he, hws⟩ := h
  obtain ⟨t, ht⟩ := hT.exists_stem
  have hwt : w ⊆ t := fun _ hx ↦ ht.subset_of_tree_subset hS.2.1 hts hs (hws hx)
  exact ⟨fun _ hx ↦ hsr (hts hx), r, hr, hr', t, ht.1, ht, w,
    hT.prefix_mem ht.1 (hS.2.1 hw) hwt, he, hwt⟩

theorem Step.child (h : Step R k S) (hR : IsMillerTree M R)
    (hS : IsMillerTree M S) (hr : IsMillerStem R r) (hs : IsMillerStem S s) :
    snoc r k ⊆ s := by
  obtain ⟨_, r', -, hr', s', -, hs', w, -, rfl, hw⟩ := h
  rw [hr.unique hR.2.1 hr', hs.unique hS.2.1 hs']
  exact hw

theorem Step.longer (h : Step R k S) (hR : IsMillerTree M R)
    (hS : IsMillerTree M S) (hr : IsMillerStem R r) (hs : IsMillerStem S s) :
    dom r ∈ dom s :=
  mem_dom.mpr ⟨k, h.child hR hS hr hs (mem_snoc.mpr (.inl rfl))⟩

end MillerPPoint

end TopologyByExample.Forcing

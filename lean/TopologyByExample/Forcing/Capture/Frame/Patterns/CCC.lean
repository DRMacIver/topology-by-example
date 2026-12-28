/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.Antichains
public import TopologyByExample.Forcing.Boolean.Lift

/-!
# The countable chain condition for the pattern posets

On any set of coordinates the pattern order is ccc, even in product with
any ccc order from the model before the preparation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePatterns

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {M : CTM.{u}} {G : Set ZFSet.{u}}
variable {D E A s t z w : ZFSet.{u}} {hD : D ∈ M.carrier}

/-- Products of compatible pairs are compatible. -/
theorem prod_compat {P Q : ForcingPoset V} (hp : P.Compat s t) (hq : Q.Compat z w) :
    (prodPoset P Q).Compat (ZFSet.pair s z) (ZFSet.pair t w) := by
  obtain ⟨p, hp, hps, hpt⟩ := hp
  obtain ⟨q, hq, hqz, hqw⟩ := hq
  exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩,
    prodPoset_le_iff.mpr ⟨hps, hqz⟩, prodPoset_le_iff.mpr ⟨hpt, hqw⟩⟩

/-- Each pattern order has the countable chain condition after taking a
product with any ccc ground poset. -/
theorem poset_prod_ccc (hG : IsGeneric (prep hD) G) (hE : E ∈ (M.extend _ hG).carrier)
    {Z : ForcingPoset M.carrier} (hc : HasCCC M.carrier Z) :
    HasCCC (M.extend _ hG).carrier (prodPoset ((generic_system hG).poset hE)
      (Z.lift (subset_genericExtension _ hG.one_mem))) := by
  intro A hA ha
  have hi : ∀ z ∈ Z.P, ¬ Z.Incompat z z :=
    fun z hz hn ↦ hn ⟨z, hz, Z.le_refl _ hz, Z.le_refl _ hz⟩
  refine pattern_pairs_countable hG Z.P_mem hi (Z.delta0_incompat 0 1).toDefinable
    (fun B hb hsub hanti ↦ hc B hb ⟨hsub, hanti⟩) hA ?_ ?_
  · intro y hy
    obtain ⟨s, hs, z, hz, rfl⟩ := ZFSet.mem_prod.mp (ha.1 hy)
    exact ZFSet.pair_mem_prod.mpr ⟨(patterns_eq_anchors hG) ▸ (System.mem_poset.mp hs).1, hz⟩
  · intro s t z w hy hy' hn hag hzw
    have hs := (ZFSet.pair_mem_prod.mp (ha.1 hy)).1
    have ht := (ZFSet.pair_mem_prod.mp (ha.1 hy')).1
    exact ha.2 _ hy _ hy' hn (prod_compat ((System.compat_iff hs ht).mpr hag) hzw)

/-- Every pattern order has the countable chain condition. -/
theorem poset_ccc (hG : IsGeneric (prep hD) G) (hE : E ∈ (M.extend _ hG).carrier) :
    HasCCC (M.extend _ hG).carrier ((generic_system hG).poset hE) := by
  intro A hA ha
  have hZ := singleton_mem (empty_mem M.carrier)
  let Z : ZFSet.{u} := {∅}
  let I (_ _ : ZFSet.{u}) := False
  have hc : Thin M.carrier Z I :=
    fun _ hb hs _ ↦ isCountableIn_of_subset hb hZ hs (isCountableIn_singleton (empty_mem _))
  have hv : Z ∈ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem hZ
  have hB := prod_mem hA hv
  have hbc : IsCountableIn (M.extend _ hG).carrier (ZFSet.prod A Z) := by
    refine pattern_pairs_countable hG hZ (I := I) (fun _ _ h ↦ h) (by unfold I; zfdef)
      hc hB ?_ ?_
    · intro y hy
      obtain ⟨s, hs, z, hz, rfl⟩ := ZFSet.mem_prod.mp hy
      exact ZFSet.pair_mem_prod.mpr
        ⟨(patterns_eq_anchors hG) ▸ (System.mem_poset.mp (ha.1 hs)).1, hz⟩
    · intro s t z w hy hy' hn hag
      obtain ⟨hs, hz⟩ := ZFSet.pair_mem_prod.mp hy
      obtain ⟨ht, hw⟩ := ZFSet.pair_mem_prod.mp hy'
      obtain rfl := ZFSet.mem_singleton.mp hz
      obtain rfl := ZFSet.mem_singleton.mp hw
      exact ha.2 _ hs _ ht (fun h ↦ hn (h ▸ rfl))
        ((System.compat_iff (ha.1 hs) (ha.1 ht)).mpr hag)
  exact isCountableIn_of_subset hA (dom_mem hB)
    (fun x hx ↦ mem_dom.mpr ⟨_, ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.mem_singleton.mpr rfl⟩⟩)
    (dom_countable hB hbc)

end TopologyByExample.Forcing.CapturePatterns

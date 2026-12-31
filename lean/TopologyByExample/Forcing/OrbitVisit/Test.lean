/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HereditaryRows.StageRule
public import TopologyByExample.Forcing.OrbitProduct.Centred
public import TopologyByExample.Forcing.OrbitVisit.Many
import TopologyByExample.Forcing.Poset.Inclusion
import TopologyByExample.Forcing.Preservation.PropertyK

/-!
# Testing the first coordinates in a later extension

At the indices caught by the second filter, two pairs from different
indices must be compatible on the first coordinate if its order is still
ccc. Directedness of the filter gives compatibility on the second coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitVisit

open TransitiveModel OrbitProduct

variable {V : Set ZFSet.{u}} [TransitiveModel V] {N : Set ZFSet.{u}}
  {R S f g : ZFSet.{u}}

local notation "W" => aleph1In V

/-- The two pairs and their common extensions can all be sought among
ordinals below the first uncountable ordinal. -/
theorem Hits.find_pair (h : Hits W f g) (hf : f ∈ V) (hg : g ∈ V)
    (hd : Hechler.IsGenericSet N W S g) (hr : R ∈ V) (hc : StageRule.IsCountablePreorder V R) :
    ∃ i ∈ W, ∃ j ∈ W, i ≠ j ∧ ∃ a ∈ W, ∃ b ∈ W, ∃ x ∈ W, ∃ y ∈ W,
      ZFSet.pair i (ZFSet.pair a b) ∈ f ∧ ZFSet.pair j (ZFSet.pair x y) ∈ f ∧
        Meet W R a x ∧ Meet W S b y := by
  let P := ForcingPoset.ofRelation (R := fun i j ↦ ZFSet.pair i j ∈ R)
    (aleph1In_mem (M := V)) zero_mem_aleph1 (by zfdef)
    (fun i hi ↦ hc.refl i hi)
    (fun i j k hi hj hk ↦ hc.trans i hi j hj k hk) (fun i hi ↦ hc.top i hi)
  have hP : HasCCC V P := by
    intro A ha hA
    refine hc.countable _ ha hA.1 fun a hae x hxe hn hmeet ↦ hA.2 a hae x hxe hn ?_
    obtain ⟨r, hr', hra, hrx⟩ := hmeet
    exact ⟨r, hr', ForcingPoset.mem_relation.mpr ⟨hr', hA.1 hae, hra⟩,
      ForcingPoset.mem_relation.mpr ⟨hr', hA.1 hxe, hrx⟩⟩
  let J := ZFSet.sep (fun i ↦ ∃ a ∈ W, ∃ b ∈ g, ZFSet.pair i (ZFSet.pair a b) ∈ f) W
  have hw := aleph1In_mem (M := V)
  have hj : J ∈ V := sep_mem_of_definable (by zfdef) hw
  have hu : ¬ IsCountableIn V J := by
    apply (unbounded_aleph1_iff_not_isCountableIn hj ZFSet.sep_subset).mp
    intro γ hγ
    obtain ⟨i, hi, hγi, he⟩ := h γ hγ
    exact ⟨i, ZFSet.mem_sep.mpr ⟨hi, he⟩, hγi⟩
  by_contra hbad
  refine hu (hP.countable_of_incompatible hj
    (R := fun i a ↦ ∃ b ∈ g, ZFSet.pair i (ZFSet.pair a b) ∈ f)
    (by zfdef) (fun _ hi ↦ (ZFSet.mem_sep.mp hi).2) ?_)
  rintro i hi j hj' a ha x hx ⟨b, hb, hi'⟩ ⟨y, hy, hj''⟩ ⟨r, hr', hra, hrx⟩
  obtain ⟨s, hs, hsb, hsy⟩ := hd.dir b hb y hy
  by_contra hn
  exact hbad ⟨i, (ZFSet.mem_sep.mp hi).1, j, (ZFSet.mem_sep.mp hj').1, hn, a, ha,
    b, hd.sub hb, x, hx, y, hd.sub hy, hi', hj'',
    ⟨r, hr', (ForcingPoset.mem_relation.mp hra).2.2, (ForcingPoset.mem_relation.mp hrx).2.2⟩,
    ⟨s, hd.sub hs, hsb, hsy⟩⟩

end TopologyByExample.Forcing.OrbitVisit

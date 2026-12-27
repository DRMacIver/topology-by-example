/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Cardinals.Basic
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Small character and amalgamation of converging sets

An eventual bound on the codes of all neighbourhood exceptions
specifies a cofinite part of each row.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MartinPower

open Cardinal CardinalCharacteristics Cardinals

/-- Local bases of cardinality below the bounding number suffice for α₁. -/
theorem alpha_one {X : Type} [TopologicalSpace X] (h : character X < boundingNumber) :
    Alpha.Space .one X := by
  classical
  refine ⟨fun x s hs _ ↦ ?_⟩
  obtain ⟨B, hb, hsB, hw⟩ := (character_le_iff (aleph0_le_character X)).mp le_rfl x
  have hc : (⋃ n, s n).Countable := countable_iUnion fun n ↦ (hs n).1
  obtain ⟨c, hi⟩ := countable_iff_exists_injOn.mp hc
  have bad (U : B) (n : ℕ) : BddAbove (c '' (s n \ U.val)) :=
    (((hs n).2.2 U.val ((hb _ U.property).1.mem_nhds (hb _ U.property).2)).image c).bddAbove
  choose b hbound using bad
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt
    (F := range b) (mk_range_le.trans_lt (hw.trans_lt h))
  let W := ⋃ n, {z ∈ s n | g n < c z}
  have hw' : W ⊆ ⋃ n, s n := iUnion_mono fun _ _ hz ↦ hz.1
  have hf (n : ℕ) : (s n \ W).Finite := by
    refine Finite.of_finite_image (f := c) ((finite_Iic (g n)).subset ?_)
      (hi.mono (sdiff_subset.trans (subset_iUnion s n)))
    rintro _ ⟨z, hz, rfl⟩
    exact le_of_not_gt fun hlt ↦ hz.2 (mem_iUnion.mpr ⟨n, hz.1, hlt⟩)
  refine ⟨W, hw', hc.mono hw', ((hs 0).2.1.sdiff (hf 0)).mono
    (fun _ hz ↦ by by_contra k; exact hz.2 ⟨hz.1, k⟩), ?_, hf⟩
  intro V hv
  obtain ⟨O, hov, ho, hx⟩ := mem_nhds_iff.mp hv
  obtain ⟨U, hu, huo⟩ := hsB O ho hx
  obtain ⟨N, hn⟩ := eventually_atTop.1 (hg _ (mem_range_self (f := b) ⟨U, hu⟩))
  refine ((finite_Iio N).biUnion (t := fun n ↦ s n \ V) fun n _ ↦
    (hs n).2.2 V hv).subset ?_
  rintro z ⟨hz, hzv⟩
  obtain ⟨n, hzn, hzu⟩ := mem_iUnion.mp hz
  refine mem_iUnion₂.mpr ⟨n, lt_of_not_ge fun hge ↦ hzu.not_ge (le_trans ?_ (hn n hge)), hzn, hzv⟩
  exact hbound ⟨U, hu⟩ n (mem_image_of_mem c ⟨hzn, fun h ↦ hzv (hov (huo h))⟩)

end TopologyByExample.MartinPower

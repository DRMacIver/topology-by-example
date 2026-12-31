/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakSaturation
import all TopologyByExample.Theorems.WeakSaturation
import all TopologyByExample.Theorems.WeakBaseLimits
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Weak bases and the first sequential closure

A set accumulating at a point, while avoiding every generalisation of
the point, meets some saturated weak basic set infinitely often. We can
choose its centre among the sequential limits of the set. Prescribed
sets containing almost all of the accumulating set further restrict
the possible centres.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RadialMore.Weak

variable {X : Type*} [TopologicalSpace X] [Weak X]

/-- Only nonisolated sequential limits in all the designated closures
are needed to witness infinite intersections. -/
theorem witnesses {C : Set X} {V : ℕ → Set X}
    (hc : {y ∈ seqClosure C | (∀ n, y ∈ closure (V n)) ∧ ¬IsOpen ({y} : Set X)}.Countable) :
    ∃ L : Set (Set X), L.Countable ∧
      ∀ (x : X) (U : Set X), IsOpen U → x ∈ U →
        ∀ S ⊆ C, x ∈ closure S → Disjoint S (saturation {x}) →
          (∀ n, (S \ V n).Finite) → ∃ W ∈ L, W ⊆ U ∧ (W ∩ S).Infinite := by
  obtain ⟨B, -, hm, ho⟩ := Weak.out (X := X)
  let H := {y ∈ seqClosure C | (∀ n, y ∈ closure (V n)) ∧ ¬IsOpen ({y} : Set X)}
  let L := ⋃ y ∈ H, range fun n ↦ saturation (B y n)
  have hl : L.Countable := hc.biUnion fun y _ ↦ countable_range _
  refine ⟨L, hl, fun x U hu hx S hs hcl hd hv ↦ ?_⟩
  let Z := ⋃ z ∈ S, closure ({z} : Set X)
  have hnot : ¬IsOpen (U \ Z) := by
    intro he
    have hxn : x ∉ Z := by
      intro h
      obtain ⟨z, hz, hxz⟩ := mem_iUnion₂.mp h
      exact disjoint_left.mp hd hz (mem_saturation_iff.mpr ⟨x, rfl, hxz⟩)
    obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hcl _ he ⟨hx, hxn⟩
    exact hz.2 (mem_iUnion₂.mpr ⟨z, hz', subset_closure rfl⟩)
  rw [ho] at hnot
  push Not at hnot
  obtain ⟨y, hy, hyb⟩ := hnot
  obtain ⟨k, hk⟩ := (ho _).mp hu y hy.1
  have hit (n : ℕ) : ∃ z ∈ S, z ∈ saturation (B y n) := by
    obtain ⟨t, ht, hn⟩ := not_subset.mp (hyb (max k n))
    have he : t ∈ Z := by_contra fun h ↦ hn ⟨hk (hm y (le_max_left ..) ht), h⟩
    obtain ⟨z, hz, htz⟩ := mem_iUnion₂.mp he
    exact ⟨z, hz, mem_saturation_iff.mpr ⟨t, hm y (le_max_right ..) ht, htz⟩⟩
  choose z hz hb using hit
  have ht : Tendsto z atTop (𝓝 y) := by
    refine tendsto_nhds.mpr fun W hw hyw ↦ ?_
    obtain ⟨n, hn⟩ := (ho _).mp hw y hyw
    exact (eventually_ge_atTop n).mono fun i hi ↦ mem_sInter.mp (hb i) _ ⟨hw, (hm y hi).trans hn⟩
  have hin : (range z).Infinite := by
    intro hf
    have hclosed : IsClosed (⋃ p ∈ range z, closure ({p} : Set X)) :=
      hf.isClosed_biUnion fun _ _ ↦ isClosed_closure
    obtain ⟨p, hp, hpy⟩ := mem_iUnion₂.mp (hclosed.mem_of_tendsto ht
      (Eventually.of_forall fun n ↦ mem_iUnion₂.mpr ⟨z n, mem_range_self n, subset_closure rfl⟩))
    exact hy.2 (mem_iUnion₂.mpr ⟨p, range_subset_iff.mpr hz hp, hpy⟩)
  have huc (W : Set X) (hw : IsOpen W) (hyw : y ∈ W) : (S ∩ W).Infinite := by
    refine (hin.sdiff (WeakLimits.range_converges ht W (hw.mem_nhds hyw))).mono fun t h ↦ ?_
    exact ⟨range_subset_iff.mpr hz h.1, by_contra fun hn ↦ h.2 ⟨h.1, hn⟩⟩
  have hyH : y ∈ H := by
    refine ⟨⟨z, fun n ↦ hs (hz n), ht⟩, fun n ↦ ?_, fun he ↦ ?_⟩
    · by_contra hn
      exact huc _ isClosed_closure.isOpen_compl hn
        ((hv n).subset fun _ h ↦ ⟨h.1, fun h' ↦ h.2 (subset_closure h')⟩)
    exact huc _ he rfl ((finite_singleton y).subset inter_subset_right)
  refine ⟨_, mem_iUnion₂.mpr ⟨y, hyH, mem_range_self k⟩, sInter_subset_of_mem ⟨hu, hk⟩, ?_⟩
  refine (hin.sdiff ((finite_Iio k).image z)).mono ?_
  rintro _ ⟨⟨n, rfl⟩, hn⟩
  have hle : k ≤ n := le_of_not_gt fun h ↦ hn ⟨n, h, rfl⟩
  exact ⟨WeakLimits.sat_mono (hm y hle) (hb n), hz n⟩

end TopologyByExample.RadialMore.Weak

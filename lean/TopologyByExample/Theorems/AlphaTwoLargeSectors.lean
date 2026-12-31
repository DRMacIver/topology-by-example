/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
import all TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
import TopologyByExample.Spaces.HomogeneousSigmaSectors

/-!
# Small compact pieces in a dyadic compactum

The image of the countably supported points is dense. Countably many of
these points fit into the image of one countable subcube.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Function Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha.LargeTower

open CardinalCharacteristics


open HomogeneousSigma CompactHausdorff

private theorem dense_supported (I : Type*) : Dense (sigmaSet (fun _ : I ↦ false)) := by
  classical
  let b := fun _ : I ↦ false
  intro x
  refine mem_closure_iff.mpr fun U hu hx ↦ ?_
  obtain ⟨s, _, hv, hs⟩ := isOpen_pi_iff.mp hu x hx
  let z := fill b s.countable_toSet fun i ↦ x i
  refine ⟨z.val, hs fun i hi ↦ ?_, z.property⟩
  rw [show z.val i = x i from fill_inside s.countable_toSet _ hi]
  exact (hv i hi).2

variable {K Y : Type*} [TopologicalSpace K] [TopologicalSpace Y] [T2Space Y]

/-- After any continuous projection the image of a suitable dense set
is covered by second countable compact pieces, each countable subset
fitting into a single piece. -/
theorem pieces [Nonempty K] [hD : DyadicSpace K] {p : K → Y} (hp : Continuous p) :
    ∃ D : Set K, Dense D ∧ ∀ B ⊆ p '' D, B.Countable →
      ∃ C : Set Y, B ⊆ C ∧ C ⊆ p '' D ∧ IsCompact C ∧ SecondCountableTopology C := by
  obtain ⟨I, q, hq, hsurj⟩ := hD.out.2.2.resolve_left (not_isEmpty_of_nonempty K)
  let b := fun _ : I ↦ false
  let D := q '' sigmaSet b
  refine ⟨D, ?_, fun B hb hc ↦ ?_⟩
  · intro y
    obtain ⟨x, rfl⟩ := hsurj y
    exact mem_closure_image hq.continuousAt (dense_supported I x)
  have hB (a : B) : ∃ z : sigmaSet b, p (q z.val) = a.val := by
    obtain ⟨_, ⟨z, hz, rfl⟩, he⟩ := hb a.property
    exact ⟨⟨z, hz⟩, he⟩
  choose z hz using hB
  have : Countable B := hc.to_subtype
  let T := ⋃ a, HomogeneousSigma.support b (z a).val
  have ht : T.Countable := countable_iUnion fun a ↦ (z a).property
  have : Countable T := ht.to_subtype
  let g : (T → Bool) → Y := fun x ↦ p (q (fill b ht x).val)
  have hg : Continuous g :=
    hp.comp (hq.comp (continuous_subtypeVal.comp (continuous_fill b ht)))
  refine ⟨range g, ?_, ?_, isCompact_range hg,
    secondCountable_of_continuous_surjective_compact_t2 hg.rangeFactorization
      rangeFactorization_surjective⟩
  · intro a ha
    let w := z ⟨a, ha⟩
    have hw : w ∈ sector b T := fun i hi ↦ by_contra fun h ↦ hi (mem_iUnion.mpr ⟨⟨a, ha⟩, h⟩)
    exact ⟨read T w, (congrArg (fun x : sigmaSet b ↦ p (q x.val))
      (fill_read ht hw)).trans (hz ⟨a, ha⟩)⟩
  rintro _ ⟨x, rfl⟩
  exact ⟨_, ⟨_, (fill b ht x).property, rfl⟩, rfl⟩

end TopologyByExample.Alpha.LargeTower

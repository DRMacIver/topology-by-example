/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaFibres.Derivative
public import TopologyByExample.Theorems.AlphaMoving.Hierarchy
import all TopologyByExample.Theorems.WeaklySigmaDiscreteRank
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection

/-!
# On spaces of height at most three, sequence quotients suffice

For every one of the five levels, selection on the sequence quotients
controls all proper images with first-countable fibres. The reason
is local. The fibre meets the second derivative in only finitely many
points, so the closed pieces from the preceding argument reduce the
test to one converging set per piece. Inside a first-countable fibre
these sets admit convergent enumerations.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology
open TopologyByExample.WeaklySigmaDiscreteSpace

namespace TopologyByExample.Alpha

universe u

variable {X : Type u} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {K S : Set X} {x : X} {y : Y} {k : Kind}

namespace Fibres

/-- A set converging within a first-countable subspace is countable. -/
theorem countable_inside [T1Space X] (hb : FirstCountableTopology K)
    (hs : S ⊆ K) (hx : x ∈ S) (ht : Converges x S) : S.Countable := by
  let p : K := ⟨x, hs hx⟩
  let A : Set K := Subtype.val ⁻¹' S
  have he : Subtype.val '' A = S := image_preimage_eq_of_subset
    (hs.trans Subtype.range_coe.symm.subset)
  have ha : Converges p A :=
    (converges_image_iff IsEmbedding.subtypeVal (x := x) rfl A).mp (he.symm ▸ ht)
  obtain ⟨B, hB⟩ := (𝓝 p).exists_antitone_basis
  have hc : A.Countable := by
    apply ((countable_iUnion fun n ↦ (ha _ (hB.mem n)).countable).insert p).mono
    intro q hq
    by_cases h : q = p
    · exact .inl h
    obtain ⟨n, hn⟩ := hB.mem_iff.mp (isClosed_singleton.isOpen_compl.mem_nhds
      (show p ∉ ({q} : Set K) from Ne.symm h))
    exact .inr (mem_iUnion.mpr ⟨n, hq, fun h' ↦ hn h' rfl⟩)
  exact he ▸ hc.image Subtype.val

/-- Enumerate a countable converging set, filling unused places with
its limit. This also handles a finite set. -/
theorem enumerate (hs : S.Countable) (hx : x ∈ S) (ht : Converges x S) :
    ∃ z : ℕ → X, Tendsto z atTop (𝓝 x) ∧ insert x (range z) = S := by
  classical
  obtain ⟨c, hc⟩ := countable_iff_exists_injOn.mp hs
  let z (n : ℕ) := if h : ∃ p ∈ S, c p = n then h.choose else x
  have hz (n) : z n ∈ S ∧ (z n = x ∨ c (z n) = n) := by
    unfold z
    split
    next he => exact ⟨he.choose_spec.1, .inr he.choose_spec.2⟩
    exact ⟨hx, .inl rfl⟩
  refine ⟨z, fun W hw ↦ ?_, Subset.antisymm (insert_subset hx
    (range_subset_iff.mpr fun _ ↦ (hz _).1)) fun p hp ↦ ?_⟩
  · rw [← Nat.cofinite_eq_atTop]
    apply mem_cofinite.mpr
    apply ((ht W hw).image c).subset
    exact fun n hn ↦ ⟨z n, ⟨(hz n).1, hn⟩,
      (hz n).2.resolve_left fun he ↦ hn (show z n ∈ W from he ▸ mem_of_mem_nhds hw)⟩
  right
  have hm : ∃ q ∈ S, c q = c p := ⟨p, hp, rfl⟩
  refine ⟨c p, ?_⟩
  unfold z
  rw [dite_eq_left hm]
  exact hc hm.choose_spec.1 hp hm.choose_spec.2

end Fibres

variable [T2Space X]

/-- A local sufficient condition on a single compact first-countable fibre. -/
theorem SequenceQuotients.at_fibre (h : SequenceQuotients k X) {f : X → Y}
    (hf : Continuous f) (hc : IsClosedMap f) (hs : Surjective f)
    (hk : IsCompact (f ⁻¹' {y})) (hb : FirstCountableTopology (f ⁻¹' {y}))
    (he : ((f ⁻¹' {y}) ∩ cbDerivedSetIter 2 (univ : Set X)).Finite) :
    Selects k y := by
  obtain ⟨p, hp⟩ := hs y
  obtain ⟨I, hi, hi', D, hd, hm, hu, ht⟩ := Fibres.closed_pieces hk ⟨p, hp⟩ he
  have : Finite I := hi'.to_subtype
  refine Fibres.by_pieces hf hc hs hd hm hu hi.to_subtype hk.isClosed fun i ↦ ?_
  have hc' := Fibres.countable_inside hb inter_subset_right (hm i) (ht i)
  obtain ⟨z, hz, he⟩ := Fibres.enumerate hc' (hm i) (ht i)
  rw [← he]
  exact h _ _ hz

/-- Sequence tests, moving-limit tests, and proper image tests coincide
at every level when the third derivative is empty. -/
theorem Motion.height (hr : cbDerivedSetIter 3 (univ : Set X) = ∅) (k : Kind) :
    [Motion.Level X k, SequenceQuotients k X, ProperImages k X].TFAE := by
  tfae_have 1 → 2 := Motion.sequence_iff.mpr
  tfae_have 3 → 1 := fun h ↦ Motion.sequence_iff.mp h.sequence
  tfae_have 2 → 3 := by
    intro h Z _ f hp
    constructor
    intro z
    have hk := hp.proper.isCompact_preimage (isCompact_singleton (x := z))
    refine h.at_fibre hp.proper.continuous hp.proper.isClosedMap hp.onto hk (hp.first _) ?_
    let L := cbDerivedSetIter 2 (univ : Set X)
    have hd : IsDiscrete L := by
      have he : cbDerivedSet L = ∅ := hr
      simpa only [he, sdiff_empty] using discrete_difference L
    exact (hk.inter_right (closed_derivative (closed_derivative isClosed_univ))).finite
      (hd.mono inter_subset_right)
  tfae_finish

end TopologyByExample.Alpha

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StoneCechClosedCopies
public import TopologyByExample.Theorems.SpecialPoints

/-!
# Clopen copies of the remainder avoiding a point

An injective map of the naturals induces a clopen embedding of their remainder.
Choosing one of two disjoint infinite supports gives such a copy avoiding any
prescribed point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
namespace TopologyByExample.StoneCechRemainder

/-- Injective maps of the naturals send free ultrafilters to free ultrafilters. -/
def mapInjection (q : ℕ → ℕ) (hq : Function.Injective q) (u : StoneCechRemainder) :
    StoneCechRemainder := ⟨u.val.map q, by
  rintro ⟨n, hn⟩
  have hmem : q ⁻¹' {n} ∈ u.val := by
    apply Ultrafilter.mem_map.mp
    rw [← hn]
    simp
  exact notMem_of_finite u ((finite_singleton n).preimage hq.injOn) hmem⟩

/-- The induced map on the remainder is continuous. -/
theorem continuous_mapInjection (q : ℕ → ℕ) (hq : Function.Injective q) :
    Continuous (mapInjection q hq) :=
  ((StoneCechNaturals.continuous_map_nat q).comp continuous_subtypeVal).subtype_mk _

/-- A left inverse of a map of naturals induces a left inverse on ultrafilters. -/
theorem map_leftInverse (q r : ℕ → ℕ) (hr : Function.LeftInverse r q) (u : Ultrafilter ℕ) :
    (u.map q).map r = u := by
  rw [Ultrafilter.map_map, hr.comp_eq_id, Ultrafilter.map_id]

/-- The induced map identifies the remainder with the basic set of its support. -/
theorem range_mapInjection (q r : ℕ → ℕ) (hr : Function.LeftInverse r q) :
    range (mapInjection q hr.injective) = basicSet (range q) := by
  ext v
  constructor
  · rintro ⟨u, rfl⟩
    change q ⁻¹' range q ∈ u.val
    exact univ_mem' fun n ↦ mem_range_self n
  · intro hv
    have hmap : (v.val.map r).map q = v.val := by
      apply Ultrafilter.coe_injective
      change Filter.map q (Filter.map r (v.val : Filter ℕ)) = (v.val : Filter ℕ)
      rw [Filter.map_map]
      have he : (q ∘ r) =ᶠ[(v.val : Filter ℕ)] id := mem_of_superset hv (by
        rintro n ⟨k, rfl⟩
        exact congrArg q (hr k))
      exact (Filter.map_congr he).trans Filter.map_id
    have hfree : v.val.map r ∉ range (pure : ℕ → Ultrafilter ℕ) := by
      rintro ⟨n, hn⟩
      have he := congrArg (Ultrafilter.map q) hn
      rw [Ultrafilter.map_pure, hmap] at he
      exact v.property ⟨q n, he⟩
    exact ⟨⟨v.val.map r, hfree⟩, Subtype.ext hmap⟩

/-- An injective map of naturals induces a clopen embedding of the remainder. -/
theorem isOpenEmbedding_mapInjection (q r : ℕ → ℕ) (hr : Function.LeftInverse r q) :
    IsOpenEmbedding (mapInjection q hr.injective) := by
  have hi : Function.Injective (mapInjection q hr.injective) := by
    intro u v h
    have he := congrArg (fun z : StoneCechRemainder ↦ z.val.map r) h
    exact Subtype.ext ((map_leftInverse q r hr u.val).symm.trans
      (he.trans (map_leftInverse q r hr v.val)))
  exact ⟨(continuous_mapInjection q hr.injective).isClosedEmbedding hi |>.isEmbedding,
    by rw [range_mapInjection q r hr]; exact (isClopen_basicSet _).isOpen⟩

/-- Every punctured remainder contains a clopen copy of the whole remainder. -/
theorem exists_isOpenEmbedding_punctured (p : StoneCechRemainder) :
    ∃ f : StoneCechRemainder → SpecialPoints.Punctured p, IsOpenEmbedding f := by
  classical
  have hc : ∃ k : ℕ, natPairColumn k ∉ p.val := by
    by_cases h0 : natPairColumn 0 ∈ p.val
    · refine ⟨1, fun h1 ↦ ?_⟩
      have hn := Ultrafilter.nonempty_of_mem (inter_mem h0 h1)
      rw [(disjoint_natPairColumn (by decide : 0 ≠ 1)).inter_eq] at hn
      exact not_nonempty_empty hn
    · exact ⟨0, h0⟩
  obtain ⟨k, hk⟩ := hc
  let q := Nat.pair k
  let r : ℕ → ℕ := fun n ↦ (Nat.unpair n).2
  have hr : Function.LeftInverse r q := fun n ↦ by simp [r, q]
  have hp (u : StoneCechRemainder) : mapInjection q hr.injective u ≠ p := by
    intro he
    have hm : natPairColumn k ∈ (mapInjection q hr.injective u).val := by
      change q ⁻¹' natPairColumn k ∈ u.val
      exact univ_mem' fun n ↦ by simp [q, natPairColumn]
    exact hk (he ▸ hm)
  let f : StoneCechRemainder → SpecialPoints.Punctured p :=
    fun u ↦ ⟨mapInjection q hr.injective u, hp u⟩
  refine ⟨f, (isOpen_compl_singleton.isOpenEmbedding_subtypeVal).of_comp f ?_⟩
  exact isOpenEmbedding_mapInjection q r hr

end TopologyByExample.StoneCechRemainder

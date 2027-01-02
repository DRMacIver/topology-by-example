/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTimingTests.Tree
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.AlphaTimingTests.Subunions

/-!
# Counting free selective ultrafilters

There are 2^𝔠 free selective ultrafilters under 𝔭 = 𝔠. Every free
image of a selective ultrafilter admits a reduction back. Consequently
no collection of fewer than 2^𝔠 ultrafilters can contain free images
of all selective ultrafilters.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Timing.Ultra

open CardinalCharacteristics SetTheory UltrafilterProperties

/-- The cardinality of the maps allowed for reductions. -/
theorem maps_card : #(ℕ → ℕ) = 𝔠 := by
  simp only [mk_arrow, lift_id, mk_nat, aleph0_power_aleph0]

/-- A binary tree indexed by all the functions gives a family of
2^𝔠 distinct free selective ultrafilters. -/
theorem many_selective (h : pseudoIntersectionNumber = 𝔠) :
    ∃ S : Set (Ultrafilter ℕ), #S = 2 ^ 𝔠 ∧
      ∀ q ∈ S, IsFreeUltrafilter q ∧ IsSelective q := by
  let I := (𝔠 : Cardinal.{0}).ord.ToType
  have hs : #I = 𝔠 := mk_ord_toType _
  have hc (i : I) : #(Iio i) < pseudoIntersectionNumber :=
    (mk_Iio_lt i (by rw [hs, Ordinal.type_toType])).trans_eq (hs.trans h.symm)
  obtain ⟨e⟩ := Cardinal.eq.mp (hs.trans maps_card.symm)
  obtain ⟨q, hq, hm⟩ := Tree.branches hc e
  refine ⟨range q, ?_, ?_⟩
  · have he := mk_range_eq_of_injective hq
    simpa only [lift_id, mk_arrow, mk_bool, hs] using he
  rintro _ ⟨a, rfl⟩
  refine ⟨(hm a).1, fun f ↦ ?_⟩
  obtain ⟨i, rfl⟩ := e.surjective f
  exact (hm a).2 i

/-- A map from a selective ultrafilter to a free ultrafilter is
injective on a large set, so it can be inverted there. -/
theorem map_back {p q : Ultrafilter ℕ} (hq : IsSelective q)
    (hp : IsFreeUltrafilter p) (h : RK p q) : RK q p := by
  obtain ⟨f, rfl⟩ := h
  obtain ⟨A, ha, he⟩ := hq f
  rcases he with ⟨n, hn⟩ | hi
  · exact (notMem_finite hp (finite_singleton n)
      (Ultrafilter.mem_map.mpr (mem_of_superset ha hn))).elim
  refine ⟨invFunOn f A, Ultrafilter.eq_of_le ?_⟩
  intro B hb
  apply Ultrafilter.mem_map.mpr
  apply Ultrafilter.mem_map.mpr
  apply mem_of_superset (inter_mem ha hb)
  intro i hm
  exact show invFunOn f A (f i) ∈ B from (hi.leftInvOn_invFunOn hm.1).symm ▸ hm.2

/-- A small list of ideals and maps cannot account for all selective
ultrafilters, even if each pair of entries can designate one of them. -/
theorem avoids (h : pseudoIntersectionNumber = 𝔠) {F : Set (Set (Set ℕ))}
    (hf : #F < 2 ^ 𝔠) (r : F → (ℕ → ℕ) → Ultrafilter ℕ → Prop)
    (hr : ∀ i f, Set.Subsingleton {q | r i f q}) :
    ∃ q, IsFreeUltrafilter q ∧ IsSelective q ∧ ∀ i f, ¬ r i f q := by
  obtain ⟨S, hs, he⟩ := many_selective h
  by_contra! hn
  choose g f hm using fun q : S ↦ hn q (he q q.property).1 (he q q.property).2
  have hi : Injective fun q : S ↦ (g q, f q) := by
    intro p q h
    obtain ⟨h₁, h₂⟩ := Prod.mk.inj h
    refine Subtype.ext (hr (g p) (f p) (hm p) ?_)
    rw [h₁, h₂]
    exact hm q
  have hc := mk_le_of_injective hi
  rw [hs, mk_prod, lift_id, lift_id, maps_card] at hc
  exact (mul_lt_of_lt (aleph0_le_continuum.trans (cantor _).le) hf (cantor _)).not_ge hc

end TopologyByExample.Alpha.Timing.Ultra

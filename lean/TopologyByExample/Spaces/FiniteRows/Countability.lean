/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteRows.Compact
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CoverGames

/-!
# Countability thresholds for finite row complements

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.FiniteRows

open CoverGames

universe u v

variable {X : Type u} [TopologicalSpace X] {I : Type v} {p : X → I}

namespace Rows

/-- An infinite set of occupied rows gives a countable compact dense
subset, one point from each of countably many rows. -/
theorem transversal (h : Rows p) (hi : (range p).Infinite) :
    ∃ D : Set X, D.Countable ∧ Dense D ∧ IsCompact D := by
  let e := hi.natEmbedding _
  choose f hf using (fun n ↦ (e n).property : ∀ n, ∃ x, p x = (e n).val)
  have hin : Injective (p ∘ f) := fun i j he ↦ e.injective
    (Subtype.ext ((hf i).symm.trans (he.trans (hf j))))
  refine ⟨range f, countable_range f, h.dense ?_, (h.compact_iff _).mpr fun i ↦ ?_⟩
  · rw [← range_comp]
    exact infinite_range_of_injective hin
  · apply Set.Subsingleton.finite
    rintro _ ⟨⟨m, rfl⟩, hm⟩ _ ⟨⟨n, rfl⟩, hn⟩
    exact congrArg f (hin ((show p (f m) = i from hm).trans (show p (f n) = i from hn).symm))

/-- Countable rows imply hereditary separability. In every subspace
with only finitely many occupied rows the whole subspace is countable. -/
theorem hereditary (h : Rows p) (hr : ∀ i, (p ⁻¹' {i}).Countable) :
    HereditarilySeparableSpace X := by
  refine ⟨fun S ↦ ?_⟩
  let q := fun x : S ↦ p x.val
  rcases (range q).finite_or_infinite with hf | hi
  · have hc : (univ : Set S).Countable := by
      refine (hf.countable.biUnion fun i _ ↦
        (hr i).preimage Subtype.val_injective).mono ?_
      exact fun x _ ↦ mem_iUnion₂.mpr ⟨q x, mem_range_self _, rfl⟩
    exact ⟨_, hc, dense_univ⟩
  obtain ⟨D, hc, hd, -⟩ := (h.subspace S).transversal hi
  exact ⟨D, hc, hd⟩

/-- Sigma compactness is equivalent to countability of every row. -/
theorem sigma_iff (h : Rows p) : SigmaCompactSpace X ↔ ∀ i, (p ⁻¹' {i}).Countable := by
  constructor
  · rintro ⟨K, hk, he⟩ i
    refine (countable_iUnion fun n ↦ (h.row_finite (hk n) i).countable).mono ?_
    intro x hx
    obtain ⟨n, hn⟩ := mem_iUnion.mp (show x ∈ ⋃ n, K n by rw [he]; trivial)
    exact mem_iUnion.mpr ⟨n, hn, hx⟩
  intro hr
  choose e hi using (fun i ↦ (hr i).to_subtype.exists_injective_nat)
  let c := fun x ↦ e (p x) ⟨x, rfl⟩
  refine ⟨fun n ↦ c ⁻¹' {n}, fun n ↦ (h.compact_iff _).mpr fun i ↦ ?_,
    eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨c x, rfl⟩⟩
  have he : ∀ x, ∀ hx : x ∈ p ⁻¹' {i}, e i ⟨x, hx⟩ = c x := by
    intro x hx
    obtain rfl : p x = i := hx
    rfl
  apply Set.Subsingleton.finite
  rintro x ⟨hx, hix⟩ y ⟨hy, hiy⟩
  exact congrArg Subtype.val (hi i ((he x hix).trans ((show c x = n from hx).trans
    (((show c y = n from hy).symm).trans (he y hiy).symm))))

/-- With countable rows, the complement of each nonempty open set
is countable, so the cover player has a winning Rothberger strategy. -/
theorem strategic (h : Rows p) [Nonempty X] (hr : ∀ i, (p ⁻¹' {i}).Countable) :
    Wins .point .one .history X := by
  obtain ⟨x⟩ := ‹Nonempty X›
  refine strategic_of_cocountable x fun U hu hx ↦ ?_
  refine (((h U).mp hu ⟨x, hx⟩).countable.biUnion fun i _ ↦ hr i).mono ?_
  exact fun y hy ↦ mem_iUnion₂.mpr ⟨p y, mem_image_of_mem p hy, rfl⟩

end Rows

end TopologyByExample.FiniteRows

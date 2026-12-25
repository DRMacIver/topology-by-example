/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.OpenProblems.Resolved.LowerCylinder
import TopologyByExample.Operators.PairedSpace
import TopologyByExample.Spaces.OmegaOne
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Topology.UnitInterval
import Mathlib.Order.Prod.Lex.Basic
import Mathlib.Topology.Compactness.CountablyCompact

/-!
# A sequentially compact core-compact space without compact neighbourhoods

The base is the unit interval and the linear order is the lexicographic product of the first
uncountable ordinal and the rational numbers, in which countable sets are bounded. At most one
element is removed from every fibre, such that every coded function is met at some point of its
domain. The cylinder is core-compact and sequentially compact, and no point has a compact
neighbourhood. Countable paracompactness follows from countable compactness.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CoreCompactCylinders

open FrontierMined LowerCylinder

private abbrev Long : Type := OmegaOne ×ₗ ℚ

private theorem long_bounded (u : ℕ → Long) : ∃ c, ∀ n, u n ≤ c := by
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (countable_range fun n ↦ (ofLex (u n)).1)
  obtain ⟨b, hb⟩ := exists_gt a
  exact ⟨toLex (b, 0), fun n ↦
    le_of_lt (Prod.Lex.lt_iff.mpr (.inl (lt_of_le_of_lt (ha (mem_range_self n)) hb)))⟩

private theorem long_countable (c : Long) : (Iio c).Countable := by
  have h1 : (Iic (ofLex c).1 ×ˢ (Set.univ : Set ℚ)).Countable :=
    (OmegaOne.countable_Iic _).prod countable_univ
  refine (h1.preimage ofLex.injective).mono fun t ht ↦ ?_
  have h2 : (ofLex t).1 ≤ (ofLex c).1 := by
    rcases Prod.Lex.lt_iff.mp ht with h | h
    · exact h.le
    · exact h.1.le
  exact ⟨h2, mem_univ _⟩

private theorem long_codes (c : Long) :
    ∃ e : ℕ → Long, ∀ s t, s < t → t < c → ∃ n, s < e n ∧ e n ≤ t := by
  rcases (Iio c).eq_empty_or_nonempty with h | h
  · exact ⟨fun _ ↦ c, fun s t _ ht ↦ (h ▸ (show t ∈ Iio c from ht) : t ∈ (∅ : Set Long)).elim⟩
  · obtain ⟨e, he⟩ := (long_countable c).exists_eq_range h
    refine ⟨e, fun s t hst ht ↦ ?_⟩
    obtain ⟨n, rfl⟩ : t ∈ range e := he ▸ ht
    exact ⟨n, hst, le_rfl⟩

private theorem mk_long_le : #Long ≤ 𝔠 := by
  have h : #OmegaOne ≤ 𝔠 := by
    change #(Ordinal.omega 1 : Ordinal.{0}).ToType ≤ 𝔠
    rw [mk_toType, Ordinal.card_omega]
    exact aleph_one_le_continuum
  change #(OmegaOne × ℚ) ≤ 𝔠
  rw [mk_prod, lift_id, lift_id]
  exact mul_le_of_le aleph0_le_continuum h (mk_le_aleph0.trans aleph0_le_continuum)

private theorem continuum_le_of_isOpen {O : Set unitInterval} (hO : IsOpen O) (hne : O.Nonempty) :
    𝔠 ≤ #O := by
  obtain ⟨U, hU, rfl⟩ := isOpen_induced_iff.mp hO
  obtain ⟨x, hx⟩ := hne
  have h1 : (x : ℝ) ∈ closure (Ioo (0 : ℝ) 1) := by
    rw [closure_Ioo zero_ne_one]
    exact x.property
  have h2 : (U ∩ Ioo (0 : ℝ) 1).Nonempty := mem_closure_iff.mp h1 U hU hx
  refine (continuum_le_cardinal_of_isOpen ℝ (hU.inter isOpen_Ioo) h2).trans ?_
  refine mk_le_of_injective (f := fun y ↦
    ⟨⟨y.val, y.property.2.1.le, y.property.2.2.le⟩, y.property.1⟩) fun a b h ↦ ?_
  exact Subtype.ext (congrArg (fun z ↦ ((z.val : unitInterval) : ℝ)) h)

private theorem exists_example : ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧ SeqCompactSpace X ∧ ¬ WeaklyLocallyCompactSpace X := by
  classical
  obtain ⟨b, hbc, -, hb⟩ := exists_countable_basis unitInterval
  obtain ⟨B, rfl⟩ := hbc.exists_eq_range
    (let ⟨u, hu, _⟩ := hb.exists_subset_of_mem_open (mem_univ 0) isOpen_univ; ⟨u, hu⟩)
  let R : Type := {k : Code Long // (B k.1).Nonempty}
  have hR : #R ≤ 𝔠 := (mk_subtype_le _).trans (mk_code_le mk_long_le)
  obtain ⟨f, hf, hf'⟩ := exists_injective_choice (fun k : R ↦ B k.val.1) fun k ↦
    hR.trans (continuum_le_of_isOpen (hb.isOpen (mem_range_self _)) k.property)
  let D (y : unitInterval) : Set Long := {t | ∀ k, f k = y → t ≠ decode B k.val y}
  have hD : ∀ y a c, a < c → ∃ t ∈ D y, a ≤ t ∧ t < c := by
    intro y a c hac
    by_contra! hn
    obtain ⟨d, had, hdc⟩ := exists_between hac
    have key : ∀ t, a ≤ t → t < c → ∃ k, f k = y ∧ t = decode B k.val y := by
      intro t h1 h2
      by_contra! h3
      exact (hn t h3 h1).not_gt h2
    obtain ⟨k, hk, h1⟩ := key a le_rfl hac
    obtain ⟨k', hk', h2⟩ := key d had.le hdc
    obtain rfl : k = k' := hf (hk.trans hk'.symm)
    exact had.ne (h1.trans h2.symm)
  obtain ⟨t, ht, -⟩ : ∃ t ∈ D 0, toLex (Classical.arbitrary OmegaOne, (0 : ℚ)) ≤ t ∧
      t < toLex (Classical.arbitrary OmegaOne, (1 : ℚ)) :=
    hD _ _ _ (Prod.Lex.lt_iff.mpr (.inr ⟨rfl, zero_lt_one⟩))
  have : Nonempty (Cyl D) := ⟨⟨0, t, ht⟩⟩
  refine ⟨Cyl D, inferInstance, coreCompactSpace hD, seqCompactSpace hD long_bounded,
    not_weaklyLocallyCompactSpace hb hD long_codes fun k hk ↦ ?_⟩
  exact ⟨f ⟨k, hk⟩, hf' ⟨k, hk⟩, fun h ↦ h ⟨k, hk⟩ rfl rfl⟩

/-- There is a core-compact, sequentially compact space that is not weakly locally compact. -/
public theorem op10747 : Curated100Frontier10747 := exists_example

/-- There is a core-compact, countably compact space that is not weakly locally compact. -/
public theorem op10836 : Curated100Frontier10836 := by
  obtain ⟨X, _, h1, h2, h3⟩ := exists_example
  exact ⟨X, _, h1, inferInstance, h3⟩

/-- There is a core-compact, countably paracompact space that is not weakly locally compact. -/
public theorem op10212 : Curated100Frontier10212 := by
  obtain ⟨X, _, h1, h2, h3⟩ := exists_example
  refine ⟨X, _, h1, ⟨fun U hUc hUo hU ↦ ?_⟩, h3⟩
  have h4 : ∃ V ⊆ U, V.Finite ∧ Set.univ ⊆ ⋃₀ V := by
    have := hUc.to_subtype
    have h5 : IsCountablyCompact (Set.univ : Set X) := CountablyCompactSpace.isCountablyCompact_univ
    obtain ⟨F, hF⟩ := h5.elim_finite_subcover (U := fun u : U ↦ u.val)
      (fun u ↦ hUo u.val u.property) (by rw [← sUnion_eq_iUnion, hU])
    refine ⟨Subtype.val '' (F : Set U), by simp, F.finite_toSet.image _, hF.trans ?_⟩
    exact iUnion₂_subset fun u hu ↦ subset_sUnion_of_mem ⟨u, hu, rfl⟩
  obtain ⟨V, hVU, hV, hc⟩ := h4
  have := hV.to_subtype
  exact ⟨V, fun v hv ↦ hUo v (hVU hv), univ_subset_iff.mp hc, locallyFinite_of_finite _,
    fun v hv ↦ ⟨v, hVU hv, Subset.rfl⟩⟩

end TopologyByExample.OpenProblems.Resolved.CoreCompactCylinders

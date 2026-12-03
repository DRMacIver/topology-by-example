/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GoodManifoldStripClub

/-!
# A uniform height bound from ordinal vertical sections

If a closed subset of the open long strip eventually avoids a final portion of
every ordinal vertical, it has a uniform height bound outside a bounded initial
strip. The proof uses compact vertical slabs and a countable intersection of
clubs, without classifying closed copies of the first uncountable ordinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order Filter Topology TopologicalSpace

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

/-- Reinterpret the upper portion of the unit interval as an interval in its own right. -/
def upperStripMap (q : ℝ) (hq : 0 < q) (p : OpenLongRay × Ioo q 1) : Strip :=
  (p.1, ⟨p.2.val, hq.trans p.2.property.1, p.2.property.2⟩)

/-- The upper-strip inclusion preserves the product topology. -/
theorem continuous_upperStripMap (q : ℝ) (hq : 0 < q) : Continuous (upperStripMap q hq) :=
  continuous_fst.prodMk ((continuous_subtypeVal.comp continuous_snd).subtype_mk _)

/-- Unbounded intersection with an upper strip gives a club of vertical sections there. -/
theorem exists_club_sections_above {C : Set Strip} (hC : IsClosed C) (q : ℝ) (hq : 0 < q)
    (hCu : ¬BddAbove (Prod.fst '' {p ∈ C | q < (p.2 : ℝ)})) :
    ∃ D : Set Index, IsClub D ∧ ∀ a ∈ D, ∀ ha : zero < a,
      ∃ r : Ioo (0 : ℝ) 1, q < (r : ℝ) ∧ (positiveCut ⟨a, ha⟩, r) ∈ C := by
  let : LocallyCompactSpace (Ioo q 1) := isOpen_Ioo.locallyCompactSpace
  let f := upperStripMap q hq
  have hproj : Prod.fst '' (f ⁻¹' C) = Prod.fst '' {p ∈ C | q < (p.2 : ℝ)} := by
    ext x
    constructor
    · rintro ⟨p, hp, rfl⟩
      exact ⟨f p, ⟨hp, p.2.property.1⟩, rfl⟩
    · rintro ⟨p, ⟨hp, hqp⟩, rfl⟩
      exact ⟨(p.1, ⟨p.2.val, hqp, p.2.property.2⟩), hp, rfl⟩
  obtain ⟨D, hD, hDC⟩ := exists_club_sections_sigmaCompact
    (hC.preimage (continuous_upperStripMap q hq)) (hproj.symm ▸ hCu)
  refine ⟨D, hD, ?_⟩
  intro a ha hapos
  obtain ⟨r, hr⟩ := hDC a ha hapos
  exact ⟨⟨r.val, hq.trans r.property.1, r.property.2⟩, r.property.1, hr⟩

/-- Avoiding a final part of each sufficiently late ordinal vertical forces a bounded
projection above some fixed height. -/
theorem exists_bounded_high_projection {C : Set Strip} (hC : IsClosed C)
    (havoid : ∃ b : Index, ∀ a : PositiveIndex, b < a.val →
      ∃ c : ℝ, c < 1 ∧ ∀ r : Ioo (0 : ℝ) 1, c < (r : ℝ) → (positiveCut a, r) ∉ C) :
    ∃ c : ℝ, 0 < c ∧ c < 1 ∧ BddAbove (Prod.fst '' {p ∈ C | c < (p.2 : ℝ)}) := by
  by_contra! hu
  let Q := Ioo (0 : ℚ) 1
  have hclubs (q : Q) : ∃ D : Set Index, IsClub D ∧ ∀ a ∈ D, ∀ ha : zero < a,
      ∃ r : Ioo (0 : ℝ) 1, (q.val : ℝ) < (r : ℝ) ∧ (positiveCut ⟨a, ha⟩, r) ∈ C := by
    have hq0 : 0 < (q.val : ℝ) := by exact_mod_cast q.property.1
    have hq1 : (q.val : ℝ) < 1 := by exact_mod_cast q.property.2
    exact exists_club_sections_above hC q.val hq0 (hu q.val hq0 hq1)
  choose D hD hDC using hclubs
  have hAll : IsClub (⋂ q : Q, D q) :=
    IsClub.iInter_of_countable omegaOne_cof_ne_aleph0 hD
  obtain ⟨b, hb⟩ := havoid
  obtain ⟨a, ha, hga⟩ := hAll.isCofinal (next (max zero b))
  have hapos : zero < a := (le_max_left zero b).trans_lt ((lt_next _).trans_le hga)
  have hba : b < a := (le_max_right zero b).trans_lt ((lt_next _).trans_le hga)
  obtain ⟨c, hc, hcC⟩ := hb ⟨a, hapos⟩ hba
  obtain ⟨q, hqlo, hqhi⟩ := exists_rat_btwn (max_lt hc (zero_lt_one : (0 : ℝ) < 1))
  have hq0 : (0 : ℚ) < q := by exact_mod_cast (le_max_right c 0).trans_lt hqlo
  have hq1 : q < (1 : ℚ) := by exact_mod_cast hqhi
  obtain ⟨r, hrq, hrC⟩ := hDC ⟨q, hq0, hq1⟩ a (mem_iInter.1 ha _) hapos
  exact hcC r (((le_max_left c 0).trans_lt hqlo).trans hrq) hrC

/-- The closed strip set lies in a bounded ordinal cut together with a lower height band. -/
theorem strip_tail_bound {C : Set Strip} (hC : IsClosed C)
    (havoid : ∃ b : Index, ∀ a : PositiveIndex, b < a.val →
      ∃ c : ℝ, c < 1 ∧ ∀ r : Ioo (0 : ℝ) 1, c < (r : ℝ) → (positiveCut a, r) ∉ C) :
    ∃ b : Index, ∃ c : ℝ, 0 < c ∧ c < 1 ∧
      ∀ p ∈ C, p.1.val ≤ cut b ∨ (p.2 : ℝ) ≤ c := by
  obtain ⟨c, hc0, hc1, d, hd⟩ := exists_bounded_high_projection hC havoid
  let b := next (indexEquiv.symm (ofLex d.val).1)
  have hdb : d.val < cut b := by
    simpa only [b, cut, next, OrderIso.apply_symm_apply, LongRay.ofOmegaOne] using
      LongRay.lt_toLex_succ d.val
  refine ⟨b, c, hc0, hc1, ?_⟩
  intro p hp
  by_cases hpc : (p.2 : ℝ) ≤ c
  · exact Or.inr hpc
  · exact Or.inl ((show p.1.val ≤ d.val from
      hd ⟨p, ⟨hp, lt_of_not_ge hpc⟩, rfl⟩).trans hdb.le)

end TopologyByExample.GoodManifold

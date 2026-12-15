/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.MetricSpace.Pseudo.Defs
public import Mathlib.Topology.Compactness.SigmaCompact
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
import all TopologyByExample.Spaces.DomainTheoryFrontierSpaces

/-!
# The Hofmann–Lawson space is not σ-compact

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.SatV1

/-- No compact subset of the Hofmann–Lawson space meets every fibre over a nondegenerate
rational interval of `[0, 1]`. -/
theorem hofmannLawson_not_forall_mem_fibre {K : Set HofmannLawsonSpace} (hK : IsCompact K)
    {c d : ℚ} (hcd : c < d) (hc0 : 0 ≤ c) (hd1 : d ≤ 1) :
    ¬ ∀ x : Set.Icc (0 : ℝ) 1, (c : ℝ) ≤ x → (x : ℝ) ≤ d → ∃ p ∈ K, p.val.1 = x := by
  intro hfib
  let F : ℚ → Closeds ℝ := fun q ↦
    ⟨Subtype.val '' ((fun p : HofmannLawsonSpace ↦ p.val.1) ''
        (K ∩ {p | (q : ℝ) ≤ p.val.2.val.val})),
      ((HofmannLawsonSpace.isClosed_proj_ge hK q).isCompact.image continuous_subtypeVal).isClosed⟩
  let param₀ : HLParam := (⟨(c, d), hcd, hc0, hd1⟩, F)
  obtain ⟨a, ha⟩ := hlParam_surjective param₀
  let x : ℝ := hlDiagPt a
  have hx_mem : x ∈ Set.Icc (c : ℝ) (d : ℝ) := by
    have hmem := hlDiagPt_mem_interval a
    simp only [hlInterval, ha, param₀] at hmem
    exact hmem
  have hc0' : (0 : ℝ) ≤ c := by exact_mod_cast hc0
  have hd1' : (d : ℝ) ≤ 1 := by exact_mod_cast hd1
  have hx01 : x ∈ Set.Icc (0 : ℝ) 1 := ⟨hc0'.trans hx_mem.1, hx_mem.2.trans hd1'⟩
  let x' : Set.Icc (0 : ℝ) 1 := ⟨x, hx01⟩
  have hfib_ne : ∃ p ∈ K, p.val.1 = x' := hfib x' hx_mem.1 hx_mem.2
  obtain ⟨p, hpK, hpx, hpmax⟩ := HofmannLawsonSpace.exists_max_fibre_of_isCompact hK hfib_ne
  have hF_iff : ∀ q : ℚ, x ∈ (F q).carrier ↔ (q : ℝ) ≤ p.val.2.val.val := fun q ↦ by
    constructor
    · rintro ⟨_, ⟨p₁, ⟨hp₁K, hqle⟩, rfl⟩, hp₁x⟩
      have hEq : p₁.val.1 = x' := Subtype.ext hp₁x
      exact le_trans hqle (hpmax p₁ hp₁K hEq)
    · intro hle
      exact ⟨x', ⟨p, ⟨hpK, hle⟩, hpx⟩, rfl⟩
  have hrat_iff : (∃ q : ℚ, (q : ℝ) = p.val.2.val.val) ↔ IsRatVal F x := by
    constructor
    · rintro ⟨q, hq⟩
      refine ⟨q, (hF_iff q).2 (le_of_eq hq), fun r hqr hmem ↦ ?_⟩
      have hle : (r : ℝ) ≤ p.val.2.val.val := (hF_iff r).1 hmem
      rw [← hq] at hle
      exact not_lt_of_ge hle (Rat.cast_lt.2 hqr)
    · rintro ⟨q, hqF, hqmax⟩
      refine ⟨q, le_antisymm ((hF_iff q).1 hqF) ?_⟩
      by_contra hlt
      push Not at hlt
      obtain ⟨r, hqr, hrp⟩ := exists_rat_btwn hlt
      exact hqmax r (Rat.cast_lt.1 hqr) ((hF_iff r).2 (le_of_lt hrp))
  have hdiag : x ∈ hofmannLawsonDiagSet ↔ ¬ IsRatVal F x := by
    have := hlDiagPt_mem_hlDiagA_iff a
    simpa only [x, ha, param₀] using this
  have hprop : x ∈ hofmannLawsonDiagSet ↔ ∃ q : ℚ, (q : ℝ) = p.val.2.val.val := by
    have := p.prop
    rwa [hpx] at this
  exact iff_not_self (hrat_iff.symm.trans (hprop.symm.trans hdiag))

/-- The Hofmann–Lawson space is not σ-compact: the projections to `[0, 1]` of countably many
compact sets that cover it would cover `[0, 1]` by closed sets, so one of them would contain a
rational interval, contradicting the previous lemma. -/
theorem hofmannLawson_not_sigmaCompactSpace : ¬SigmaCompactSpace HofmannLawsonSpace := by
  intro hσ
  let π : HofmannLawsonSpace → Set.Icc (0 : ℝ) 1 := fun p ↦ p.val.1
  have hπ : Continuous π := continuous_fst.comp HofmannLawsonSpace.isEmbedding_val.continuous
  let T : ℕ → Set (Set.Icc (0 : ℝ) 1) := fun n ↦ π '' compactCovering HofmannLawsonSpace n
  have hTcl : ∀ n, IsClosed (T n) := fun n ↦
    ((isCompact_compactCovering HofmannLawsonSpace n).image hπ).isClosed
  have hTcov : ⋃ n, T n = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨y, -, -, hy⟩ := exists_matching_lowerOpenUnit (x : ℝ) le_rfl zero_lt_one le_rfl
    let p : HofmannLawsonSpace := ⟨(x, y), hy⟩
    have hp : p ∈ ⋃ n, compactCovering HofmannLawsonSpace n := by
      rw [iUnion_compactCovering]; trivial
    obtain ⟨n, hn⟩ := mem_iUnion.1 hp
    exact mem_iUnion.2 ⟨n, p, hn, rfl⟩
  obtain ⟨n, z, hz⟩ := nonempty_interior_of_iUnion_of_closed hTcl hTcov
  obtain ⟨ε, hεpos, hεsub⟩ := Metric.isOpen_iff.1 isOpen_interior z hz
  let lo : ℝ := max 0 ((z : ℝ) - ε / 2)
  let hi : ℝ := min 1 ((z : ℝ) + ε / 2)
  have hlohi : lo < hi := by
    have h0 := z.property.1
    have h1 := z.property.2
    dsimp [lo, hi]
    simp only [max_lt_iff, lt_min_iff]
    exact ⟨⟨zero_lt_one, by linarith⟩, ⟨by linarith, by linarith⟩⟩
  obtain ⟨c, hloc, hchi⟩ := exists_rat_btwn hlohi
  obtain ⟨d, hcd, hdhi⟩ := exists_rat_btwn hchi
  have hc0 : (0 : ℚ) ≤ c := by
    have : (0 : ℝ) ≤ c := le_trans (le_max_left _ _) (le_of_lt hloc)
    exact_mod_cast this
  have hd1 : d ≤ (1 : ℚ) := by
    have : (d : ℝ) ≤ 1 := le_trans (le_of_lt hdhi) (min_le_left _ _)
    exact_mod_cast this
  refine hofmannLawson_not_forall_mem_fibre (isCompact_compactCovering _ n)
    (Rat.cast_lt.1 hcd) hc0 hd1 fun x hcx hxd ↦ ?_
  have hxball : x ∈ Metric.ball z ε := by
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
    have hlo2 : (z : ℝ) - ε / 2 < x :=
      lt_of_le_of_lt (le_max_right _ _) (lt_of_lt_of_le hloc hcx)
    have hhi2 : (x : ℝ) < z + ε / 2 :=
      lt_of_le_of_lt hxd (lt_of_lt_of_le hdhi (min_le_right _ _))
    constructor <;> linarith
  obtain ⟨p, hp, hpx⟩ := interior_subset (hεsub hxball)
  exact ⟨p, hp, hpx⟩

end TopologyByExample.SatV1

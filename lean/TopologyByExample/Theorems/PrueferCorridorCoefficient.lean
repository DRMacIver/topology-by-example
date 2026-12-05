/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.LocallyFinite
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity
/-!
# A flat coefficient on escaping longitude bands

Closed longitude bands that are locally finite away from the central cut admit
a continuous coefficient that is positive off the cut and arbitrarily small
on each band. The construction is a distance to a closed set in the plane:
the vertical axis together with the upper rays over each band. This provides
the quantitative freedom needed to insert a slit near a sequence of compact
fibre envelopes.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter Metric

namespace TopologyByExample.PrueferAttachment

variable {ι : Type*}

/-- The real line with its central cut removed. -/
abbrev PuncturedLongitude := {x : ℝ // x ≠ 0}

/-- The vertical axis and the prescribed upper rays over the longitude bands. -/
def coefficientBarrier (K : ι → Set ℝ) (ε : ι → ℝ) : Set (ℝ × ℝ) :=
  {p | p.1 = 0 ∨ ∃ i, p.1 ∈ K i ∧ ε i ≤ p.2}

/-- Local finiteness away from the central cut makes the barrier closed, even if all bands
accumulate at the cut. The included vertical axis absorbs that possible accumulation. -/
theorem isClosed_coefficientBarrier (K : ι → Set ℝ) (ε : ι → ℝ)
    (hK : ∀ i, IsClosed (K i))
    (hloc : LocallyFinite fun i ↦ (Subtype.val : PuncturedLongitude → ℝ) ⁻¹' K i) :
    IsClosed (coefficientBarrier K ε) := by
  let f : PuncturedLongitude × ℝ → ℝ × ℝ := Prod.map Subtype.val id
  have hopen : IsOpen {x : ℝ | x ≠ 0} := isClosed_singleton.isOpen_compl
  have hf : IsOpenEmbedding f := hopen.isOpenEmbedding_subtypeVal.prodMap .id
  let D : ι → Set (PuncturedLongitude × ℝ) := fun i ↦
    ((Subtype.val : PuncturedLongitude → ℝ) ⁻¹' K i) ×ˢ Ici (ε i)
  have hD : IsClosed (⋃ i, D i) :=
    (hloc.prod_right (fun i ↦ Ici (ε i))).isClosed_iUnion fun i ↦
      ((hK i).preimage continuous_subtypeVal).prod isClosed_Ici
  have heq : (coefficientBarrier K ε)ᶜ = f '' (⋃ i, D i)ᶜ := by
    ext p
    constructor
    · intro hp
      have hx : p.1 ≠ 0 := fun hx ↦ hp (Or.inl hx)
      refine ⟨(⟨p.1, hx⟩, p.2), ?_, rfl⟩
      intro hd
      obtain ⟨i, hi⟩ := mem_iUnion.mp hd
      exact hp (Or.inr ⟨i, hi.1, hi.2⟩)
    · rintro ⟨⟨x, y⟩, hxy, rfl⟩ (hx | ⟨i, hi, hε⟩)
      · exact x.property hx
      · exact hxy (mem_iUnion.mpr ⟨i, ⟨hi, hε⟩⟩)
  rw [← isOpen_compl_iff, heq]
  exact hf.isOpenMap _ hD.isOpen_compl

/-- Distance to the barrier, measured along the horizontal axis. -/
def flatCoefficient (K : ι → Set ℝ) (ε : ι → ℝ) (x : ℝ) : ℝ :=
  infDist (x, 0) (coefficientBarrier K ε)

/-- The flat coefficient is continuous without any positivity or finiteness hypotheses. -/
theorem continuous_flatCoefficient (K : ι → Set ℝ) (ε : ι → ℝ) :
    Continuous (flatCoefficient K ε) :=
  (continuous_infDist_pt (coefficientBarrier K ε)).comp
    (continuous_id.prodMk continuous_const)

/-- Distances give a nonnegative coefficient. -/
theorem flatCoefficient_nonneg (K : ι → Set ℝ) (ε : ι → ℝ) (x : ℝ) :
    0 ≤ flatCoefficient K ε x := infDist_nonneg

/-- A positive height on every band ensures that the coefficient vanishes only at the cut. -/
theorem flatCoefficient_eq_zero_iff (K : ι → Set ℝ) (ε : ι → ℝ)
    (hK : ∀ i, IsClosed (K i))
    (hloc : LocallyFinite fun i ↦ (Subtype.val : PuncturedLongitude → ℝ) ⁻¹' K i)
    (hε : ∀ i, 0 < ε i) (x : ℝ) : flatCoefficient K ε x = 0 ↔ x = 0 := by
  have hne : (coefficientBarrier K ε).Nonempty := ⟨(0, 0), Or.inl rfl⟩
  rw [flatCoefficient, ← (isClosed_coefficientBarrier K ε hK hloc).mem_iff_infDist_zero hne]
  constructor
  · rintro (hx | ⟨i, _, hi⟩)
    · exact hx
    · exact False.elim (not_le_of_gt (hε i) hi)
  · exact Or.inl

/-- The coefficient is at most the prescribed height on each band. -/
theorem flatCoefficient_le (K : ι → Set ℝ) (ε : ι → ℝ)
    (hε : ∀ i, 0 < ε i) {i : ι} {x : ℝ} (hx : x ∈ K i) :
    flatCoefficient K ε x ≤ ε i := by
  have hmem : (x, ε i) ∈ coefficientBarrier K ε := Or.inr ⟨i, hx, le_rfl⟩
  have hdist := infDist_le_dist_of_mem (x := (x, (0 : ℝ))) hmem
  simpa only [flatCoefficient, Prod.dist_eq, dist_self, Real.dist_eq, zero_sub,
    abs_neg, abs_of_pos (hε i), max_eq_right (hε i).le] using hdist

/-- Distance to the included vertical axis also bounds the coefficient by the longitude. -/
theorem flatCoefficient_le_abs (K : ι → Set ℝ) (ε : ι → ℝ) (x : ℝ) :
    flatCoefficient K ε x ≤ |x| := by
  have hmem : (0, 0) ∈ coefficientBarrier K ε := Or.inl rfl
  have hdist := infDist_le_dist_of_mem (x := (x, (0 : ℝ))) hmem
  simpa only [flatCoefficient, Prod.dist_eq, Real.dist_eq, sub_zero, abs_zero,
    max_eq_left (abs_nonneg x)] using hdist

/-- Arbitrary positive error bounds can be imposed on the quadratic coefficient term over
compact sets in the longitude bands. Compactness supplies the required finite height bounds. -/
theorem exists_flatCoefficient_control (K : ι → Set ℝ)
    (hK : ∀ i, IsClosed (K i))
    (hloc : LocallyFinite fun i ↦ (Subtype.val : PuncturedLongitude → ℝ) ⁻¹' K i)
    (B : ι → Set (ℝ × ℝ)) (hB : ∀ i, IsCompact (B i))
    (hBK : ∀ i, ∀ p ∈ B i, p.1 ∈ K i) (δ : ι → ℝ) (hδ : ∀ i, 0 < δ i) :
    ∃ c : ℝ → ℝ, Continuous c ∧ (∀ x, 0 ≤ c x) ∧ (∀ x, c x = 0 ↔ x = 0) ∧
      (∀ x, c x ≤ |x|) ∧
      (∀ i, ∀ p ∈ B i, c p.1 * (max p.2 0) ^ 2 ≤ δ i) := by
  choose R hR hbound using fun i ↦
    ((hB i).image continuous_snd).isBounded.subset_ball_lt 0 0
  let ε := fun i ↦ δ i / (1 + (R i) ^ 2)
  have hden : ∀ i, 0 < 1 + (R i) ^ 2 := fun i ↦ by positivity
  have hε : ∀ i, 0 < ε i := fun i ↦ div_pos (hδ i) (hden i)
  refine ⟨flatCoefficient K ε, continuous_flatCoefficient K ε,
    flatCoefficient_nonneg K ε, flatCoefficient_eq_zero_iff K ε hK hloc hε,
    flatCoefficient_le_abs K ε, ?_⟩
  intro i p hp
  have hy : |p.2| < R i := by
    simpa only [mem_ball, Real.dist_eq, sub_zero] using hbound i ⟨p, hp, rfl⟩
  have hmax : 0 ≤ max p.2 0 := le_max_right _ _
  have hmaxR : max p.2 0 ≤ R i :=
    max_le ((le_abs_self _).trans hy.le) (hR i).le
  have hsquare : (max p.2 0) ^ 2 ≤ 1 + (R i) ^ 2 := by nlinarith
  have hcle := flatCoefficient_le K ε hε (hBK i p hp)
  have hprod : flatCoefficient K ε p.1 * (1 + (R i) ^ 2) ≤ δ i :=
    (le_div_iff₀ (hden i)).mp hcle
  exact (mul_le_mul_of_nonneg_left hsquare (flatCoefficient_nonneg K ε p.1)).trans hprod

/-- For a sequence of compact sets in escaping longitude bands, one coefficient makes the
quadratic correction tend uniformly to zero along every selection of points from those sets. -/
theorem exists_flatCoefficient_tendsto (K : ℕ → Set ℝ)
    (hK : ∀ n, IsClosed (K n))
    (hloc : LocallyFinite fun n ↦ (Subtype.val : PuncturedLongitude → ℝ) ⁻¹' K n)
    (B : ℕ → Set (ℝ × ℝ)) (hB : ∀ n, IsCompact (B n))
    (hBK : ∀ n, ∀ p ∈ B n, p.1 ∈ K n) :
    ∃ c : ℝ → ℝ, Continuous c ∧ (∀ x, 0 ≤ c x) ∧ (∀ x, c x = 0 ↔ x = 0) ∧
      (∀ x, c x ≤ |x|) ∧
      (∀ n, ∀ p ∈ B n, c p.1 * (max p.2 0) ^ 2 ≤ 1 / ((n : ℝ) + 1)) ∧
      (∀ p : ℕ → ℝ × ℝ, (∀ n, p n ∈ B n) →
        Tendsto (fun n ↦ c (p n).1 * (max (p n).2 0) ^ 2) atTop (𝓝 0)) := by
  obtain ⟨c, hc, hc0, hczero, hcabs, hcontrol⟩ :=
    exists_flatCoefficient_control K hK hloc B hB hBK
      (fun n ↦ 1 / ((n : ℝ) + 1)) (fun n ↦ by positivity)
  refine ⟨c, hc, hc0, hczero, hcabs, hcontrol, ?_⟩
  intro p hp
  exact squeeze_zero (fun n ↦ mul_nonneg (hc0 _) (sq_nonneg _))
    (fun n ↦ hcontrol n (p n) (hp n)) tendsto_one_div_add_atTop_nhds_zero_nat

end TopologyByExample.PrueferAttachment

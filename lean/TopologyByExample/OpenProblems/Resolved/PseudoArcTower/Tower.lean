/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import Mathlib.Topology.TietzeExtension
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Topology.MetricSpace.Thickening

/-!
# Scaled towers of an arc-like continuum

Let `P` be a compact connected set in a normed space with two marked points which are
separated by interval maps with small fibres. Given continuous factors `ρ n` on the countable
power of `P`, where `ρ n` depends only on the coordinates below `n`, multiply the `n`-th
coordinate by `ρ 0 * ⋯ * ρ n`. The image of the power under this map is a compact space with the
fixed-point property. It is totally path disconnected if `P` is.

The fixed points come from a coincidence theorem for countably many real functions on the power,
which follows from the fixed-point property of the Hilbert cube applied along paths close to `P`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology Filter Metric

namespace TopologyByExample.PseudoArcTower

open PolishSpaces

local notation "I" => unitInterval

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {P : Set E} {a b : E}

/-- Two points of a connected set are joined by paths arbitrarily close to the set. -/
theorem exists_path_near (hP : IsConnected P) (ha : a ∈ P) (hb : b ∈ P) {ε : ℝ} (hε : 0 < ε) :
    ∃ γ : I → E, Continuous γ ∧ γ 0 = a ∧ γ 1 = b ∧ ∀ t, ∃ p ∈ P, dist (γ t) p < ε := by
  have hsub : P ⊆ thickening ε P := self_subset_thickening hε P
  have hc : IsConnected (thickening ε P) := by
    refine ⟨⟨a, hsub ha⟩, isPreconnected_of_forall a fun y hy ↦ ?_⟩
    obtain ⟨p, hp, hd⟩ := mem_thickening_iff.mp hy
    refine ⟨P ∪ ball p ε, union_subset hsub fun z hz ↦ mem_thickening_iff.mpr ⟨p, hp, hz⟩,
      Or.inl ha, Or.inr hd, hP.isPreconnected.union p hp (mem_ball_self hε)
        (convex_ball p ε).isPreconnected⟩
  obtain ⟨γ, hγ⟩ := (isOpen_thickening.isConnected_iff_isPathConnected.mp hc).joinedIn
    a (hsub ha) b (hsub hb)
  exact ⟨γ, γ.continuous, γ.source, γ.target, fun t ↦ mem_thickening_iff.mp (hγ t)⟩

/-- Continuous functions on the countable power of a continuum, with opposite signs on opposite
faces, have a common zero. -/
theorem exists_common_zero (hc : IsCompact P) (hP : IsConnected P) (ha : a ∈ P) (hb : b ∈ P)
    (f : ℕ → C(ℕ → P, ℝ)) (h0 : ∀ n p, (p n : E) = a → f n p ≤ 0)
    (h1 : ∀ n p, (p n : E) = b → 0 ≤ f n p) : ∃ p, ∀ n, f n p = 0 := by
  have : CompactSpace P := isCompact_iff_compactSpace.mp hc
  let ι : (ℕ → P) → ℕ → E := fun p n ↦ p n
  have hι : IsClosedEmbedding ι := by
    refine Continuous.isClosedEmbedding (by fun_prop) fun p p' h ↦ ?_
    exact funext fun n ↦ Subtype.ext (congrFun h n)
  choose g hg using fun n ↦ (f n).exists_extension' hι
  choose γ hγ h₀ h₁ hd using fun j : ℕ ↦
    exists_path_near hP ha hb (Nat.one_div_pos_of_nat (α := ℝ) (n := j))
  choose w hw using fun j : ℕ ↦ fixedPointProperty_hilbertCube.out
    (fun w n ↦ projIcc (0 : ℝ) 1 zero_le_one (w n - g n fun i ↦ γ j (w i))) (by
      have := hγ j
      refine continuous_pi fun n ↦ continuous_projIcc.comp ?_
      fun_prop)
  choose r hr hdr using fun j n ↦ hd j (w j n)
  let z : ℕ → ℕ → P := fun j n ↦ ⟨r j n, hr j n⟩
  obtain ⟨p, φ, hφ, hz⟩ := CompactSpace.tendsto_subseq z
  have hx : Tendsto (fun j n ↦ γ (φ j) (w (φ j) n)) atTop (𝓝 (ι p)) := by
    refine tendsto_pi_nhds.mpr fun n ↦ ?_
    have h2 : Tendsto (fun j ↦ (z (φ j) n : E)) atTop (𝓝 (p n)) :=
      (continuous_subtypeVal.tendsto _).comp ((tendsto_pi_nhds.mp hz) n)
    refine tendsto_of_tendsto_of_dist h2 (squeeze_zero (fun _ ↦ dist_nonneg)
      (fun j ↦ (dist_comm _ _).trans_le (hdr (φ j) n).le)
      (tendsto_one_div_add_atTop_nhds_zero_nat.comp hφ.tendsto_atTop))
  have hv (n : ℕ) : Tendsto (fun j ↦ g n fun n ↦ γ (φ j) (w (φ j) n)) atTop (𝓝 (f n p)) := by
    have := ((g n).continuous.tendsto _).comp hx
    rwa [show g n (ι p) = f n p from congrFun (hg n) p] at this
  have hx' (n : ℕ) := (tendsto_pi_nhds.mp hx) n
  have key (j n : ℕ) : (w j n : ℝ) = max 0 (min 1 (w j n - g n fun i ↦ γ j (w j i))) := by
    have := congrArg Subtype.val (congrFun (hw j) n)
    simpa [coe_projIcc] using this.symm
  refine ⟨p, fun n ↦ le_antisymm ?_ ?_⟩
  · by_contra! hn
    refine hn.not_ge (h0 n p (tendsto_nhds_unique (hx' n) ?_))
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [(hv n).eventually (lt_mem_nhds hn)] with j hj
    have hk := key (φ j) n
    have h2 := (w (φ j) n).property.1
    have : (w (φ j) n : ℝ) = 0 := by
      rcases h2.eq_or_lt with h | h
      · exact h.symm
      · rcases le_total 0 (min 1 ((w (φ j) n : ℝ) - g n fun i ↦ γ (φ j) (w (φ j) i))) with h' | h'
        · rw [max_eq_right h'] at hk
          linarith [min_le_right 1 ((w (φ j) n : ℝ) - g n fun i ↦ γ (φ j) (w (φ j) i))]
        · rwa [max_eq_left h'] at hk
    rw [show w (φ j) n = 0 from Subtype.ext this, h₀]
  · by_contra! hn
    refine hn.not_ge (h1 n p (tendsto_nhds_unique (hx' n) ?_))
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [(hv n).eventually (gt_mem_nhds hn)] with j hj
    have hk := key (φ j) n
    have h2 := (w (φ j) n).property.1
    have h3 := (w (φ j) n).property.2
    have : (w (φ j) n : ℝ) = 1 := by
      rcases min_choice 1 ((w (φ j) n : ℝ) - g n fun i ↦ γ (φ j) (w (φ j) i)) with h | h
      · rw [h] at hk
        simpa using hk
      · rw [h, max_eq_right (by linarith)] at hk
        linarith
    rw [show w (φ j) n = 1 from Subtype.ext this, h₁]

/-- Factors for a tower. The `n`-th factor depends on the coordinates below `n`. -/
structure Factors (P : Set E) where
  /-- The factors. -/
  rho : ℕ → C(ℕ → P, ℝ)
  nonneg : ∀ n p, 0 ≤ rho n p
  dep : ∀ n p p', (∀ i < n, p i = p' i) → rho n p = rho n p'

namespace Factors

variable (F : Factors P)

/-- The product of the first `n + 1` factors. -/
def scale (n : ℕ) (p : ℕ → P) : ℝ := ∏ i ∈ Finset.range (n + 1), F.rho i p

omit [NormedSpace ℝ E] in
theorem continuous_scale (n : ℕ) : Continuous (F.scale n) :=
  continuous_finsetProd _ fun i _ ↦ (F.rho i).continuous

omit [NormedSpace ℝ E] in
theorem scale_nonneg (n : ℕ) (p : ℕ → P) : 0 ≤ F.scale n p :=
  Finset.prod_nonneg fun i _ ↦ F.nonneg i p

omit [NormedSpace ℝ E] in
theorem scale_eq_zero {m n : ℕ} (h : m ≤ n) {p : ℕ → P} (hm : F.scale m p = 0) :
    F.scale n p = 0 := by
  obtain ⟨i, hi, h0⟩ := Finset.prod_eq_zero_iff.mp hm
  exact Finset.prod_eq_zero (Finset.mem_range.mpr
    ((Finset.mem_range.mp hi).trans_le (Nat.succ_le_succ h))) h0

/-- Scale every coordinate by the corresponding product. -/
def map (p : ℕ → P) (n : ℕ) : E := F.scale n p • (p n : E)

theorem continuous_map : Continuous F.map :=
  continuous_pi fun n ↦ (F.continuous_scale n).smul (by fun_prop)

/-- The scales are determined by the preceding coordinates of the image. -/
theorem scale_eq (n : ℕ) {p p' : ℕ → P} (h : ∀ i < n, F.map p i = F.map p' i) :
    F.scale n p = F.scale n p' := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    have hs (i : ℕ) (hi : i < n) : F.scale i p = F.scale i p' :=
      ih i hi fun j hj ↦ h j (hj.trans hi)
    by_cases hz : ∃ i < n, F.scale i p = 0
    · obtain ⟨i, hi, h0⟩ := hz
      rw [F.scale_eq_zero hi.le h0, F.scale_eq_zero hi.le ((hs i hi).symm.trans h0)]
    · push Not at hz
      have he (i : ℕ) (hi : i < n) : p i = p' i := by
        have hm := h i hi
        rw [map, map, ← hs i hi] at hm
        exact Subtype.ext (smul_right_injective E (hz i hi) hm)
      refine Finset.prod_congr rfl fun i hi ↦ F.dep i p p' fun j hj ↦ he j ?_
      exact hj.trans_le (Nat.lt_succ_iff.mp (Finset.mem_range.mp hi))

/-- The tower is the image of the power. -/
abbrev Tower : Type _ := range F.map

/-- The point of the tower given by a sequence. -/
def pt (p : ℕ → P) : F.Tower := ⟨F.map p, mem_range_self p⟩

theorem continuous_pt : Continuous F.pt := F.continuous_map.subtype_mk _

theorem surjective_pt : Function.Surjective F.pt := by
  rintro ⟨_, p, rfl⟩
  exact ⟨p, rfl⟩

/-- The scales as functions on the tower. -/
def height (n : ℕ) (x : F.Tower) : ℝ := F.scale n (F.surjective_pt x).choose

theorem height_pt (n : ℕ) (p : ℕ → P) : F.height n (F.pt p) = F.scale n p :=
  F.scale_eq n fun i _ ↦
    congrFun (congrArg Subtype.val (F.surjective_pt (F.pt p)).choose_spec) i

theorem height_nonneg (n : ℕ) (x : F.Tower) : 0 ≤ F.height n x := F.scale_nonneg _ _

theorem height_congr (n : ℕ) {x y : F.Tower} (h : ∀ i < n, x.val i = y.val i) :
    F.height n x = F.height n y := by
  obtain ⟨p, rfl⟩ := F.surjective_pt x
  obtain ⟨p', rfl⟩ := F.surjective_pt y
  rw [height_pt, height_pt]
  exact F.scale_eq n h

/-- Every coordinate is a scaled point of the continuum. -/
theorem exists_coord (n : ℕ) (x : F.Tower) : ∃ p ∈ P, x.val n = F.height n x • p := by
  obtain ⟨p, rfl⟩ := F.surjective_pt x
  exact ⟨p n, (p n).property, by rw [height_pt]; rfl⟩

theorem inv_smul_mem {n : ℕ} {x : F.Tower} (h : F.height n x ≠ 0) :
    (F.height n x)⁻¹ • x.val n ∈ P := by
  obtain ⟨p, hp, he⟩ := F.exists_coord n x
  rwa [he, inv_smul_smul₀ h]

section Compact

variable (hc : IsCompact P)
include hc

theorem compactSpace : CompactSpace F.Tower := by
  have : CompactSpace P := isCompact_iff_compactSpace.mp hc
  exact isCompact_iff_compactSpace.mp (isCompact_range F.continuous_map)

theorem continuous_height (n : ℕ) : Continuous (F.height n) := by
  have : CompactSpace P := isCompact_iff_compactSpace.mp hc
  have hq : IsQuotientMap F.pt :=
    F.continuous_pt.isClosedMap.isQuotientMap F.continuous_pt F.surjective_pt
  rw [hq.continuous_iff]
  exact (F.continuous_scale n).congr fun p ↦ (F.height_pt n p).symm

omit hc in
theorem totallyPathDisconnectedSpace (hp : TotallyPathDisconnectedSpace P) :
    TotallyPathDisconnectedSpace F.Tower := by
  refine ⟨fun x y ⟨γ⟩ ↦ ?_⟩
  suffices h : ∀ n s t, (γ s).val n = (γ t).val n by
    exact γ.source.symm.trans ((Subtype.ext (funext fun n ↦ h n 0 1)).trans γ.target)
  intro n
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    have hh (s : I) : F.height n (γ s) = F.height n (γ 0) :=
      F.height_congr n fun i hi ↦ ih i hi s 0
    have hcoord : Continuous fun s ↦ (γ s).val n :=
      (continuous_apply n).comp (continuous_subtypeVal.comp γ.continuous)
    by_cases h0 : F.height n (γ 0) = 0
    · have hz (s : I) : (γ s).val n = 0 := by
        obtain ⟨p, -, he⟩ := F.exists_coord n (γ s)
        rw [he, hh, h0, zero_smul]
      intro s t
      rw [hz, hz]
    let δ : I → P := fun s ↦ ⟨(F.height n (γ 0))⁻¹ • (γ s).val n, by
      rw [← hh s]
      exact F.inv_smul_mem (by rwa [hh s])⟩
    have hδ : Continuous δ := (hcoord.const_smul _).subtype_mk _
    have hconst (s : I) : δ 0 = δ s := by
      refine hp.eq_of_joined _ _ ⟨⟨⟨fun t ↦ δ (t * s), by fun_prop⟩, ?_, ?_⟩⟩ <;> simp
    intro s t
    exact smul_right_injective E (inv_ne_zero h0)
      (congrArg Subtype.val ((hconst s).symm.trans (hconst t)))

/-- Coincidences with a fixed interval coordinate. -/
theorem exists_coincidence (hP : IsConnected P) (ha : a ∈ P) (hb : b ∈ P)
    {g : F.Tower → F.Tower} (hg : Continuous g) (q : C(E, ℝ)) (hq : ∀ x, q x ∈ Icc (0 : ℝ) 1)
    (h0 : q a = 0) (h1 : q b = 1) :
    ∃ p, ∀ n, F.height n (g (F.pt p)) ≠ 0 →
      q ((F.height n (g (F.pt p)))⁻¹ • (g (F.pt p)).val n) = q (p n) := by
  have : CompactSpace P := isCompact_iff_compactSpace.mp hc
  have hmk := F.continuous_pt
  have hh := F.continuous_height hc
  have hpos (j : ℕ) : (0 : ℝ) < 1 / (j + 1) := Nat.one_div_pos_of_nat
  choose p hp using fun j : ℕ ↦ exists_common_zero hc hP ha hb
    (fun n ↦ ⟨fun p ↦ q (p n) - q ((max (F.height n (g (F.pt p))) (1 / (j + 1)))⁻¹ •
      (g (F.pt p)).val n), by
        have hi : Continuous fun p ↦ (max (F.height n (g (F.pt p))) (1 / (j + 1 : ℝ)))⁻¹ :=
          Continuous.inv₀ (by fun_prop) fun p ↦ ((hpos j).trans_le (le_max_right _ _)).ne'
        have hv : Continuous fun p ↦ (g (F.pt p)).val n :=
          (continuous_apply n).comp (continuous_subtypeVal.comp (hg.comp hmk))
        exact (q.continuous.comp (by fun_prop : Continuous fun p : ℕ → P ↦ (p n : E))).sub
          (q.continuous.comp (hi.smul hv))⟩)
    (fun n p h ↦ by
      change q (p n) - _ ≤ 0
      rw [h, h0]
      linarith [(hq ((max (F.height n (g (F.pt p))) (1 / (j + 1 : ℝ)))⁻¹ •
        (g (F.pt p)).val n)).1])
    (fun n p h ↦ by
      change 0 ≤ q (p n) - _
      rw [h, h1]
      linarith [(hq ((max (F.height n (g (F.pt p))) (1 / (j + 1 : ℝ)))⁻¹ •
        (g (F.pt p)).val n)).2])
  obtain ⟨r, φ, hφ, hr⟩ := CompactSpace.tendsto_subseq p
  refine ⟨r, fun n hn ↦ ?_⟩
  have ht (j : ℕ) : q (p (φ j) n) = q ((max (F.height n (g (F.pt (p (φ j)))))
      (1 / (φ j + 1 : ℝ)))⁻¹ • (g (F.pt (p (φ j)))).val n) := sub_eq_zero.mp (hp (φ j) n)
  have hy : Tendsto (fun j ↦ g (F.pt (p (φ j)))) atTop (𝓝 (g (F.pt r))) :=
    ((hg.comp hmk).tendsto r).comp hr
  have hm : Tendsto (fun j ↦ max (F.height n (g (F.pt (p (φ j))))) (1 / (φ j + 1 : ℝ))) atTop
      (𝓝 (F.height n (g (F.pt r)))) := by
    have := (((hh n).tendsto _).comp hy).max
      (tendsto_one_div_add_atTop_nhds_zero_nat.comp hφ.tendsto_atTop)
    rwa [max_eq_left (F.height_nonneg n _)] at this
  have hc' : Tendsto (fun j ↦ (g (F.pt (p (φ j)))).val n) atTop (𝓝 ((g (F.pt r)).val n)) :=
    (((continuous_apply n).comp continuous_subtypeVal).tendsto _).comp hy
  have h2 := (q.continuous.tendsto _).comp ((hm.inv₀ hn).smul hc')
  have h3 : Tendsto (fun j ↦ q (p (φ j) n)) atTop (𝓝 (q (r n))) :=
    ((q.continuous.comp (by fun_prop : Continuous fun p : ℕ → P ↦ (p n : E))).tendsto r).comp hr
  exact tendsto_nhds_unique (h2.congr fun j ↦ (ht j).symm) h3

/-- Towers over arc-like continua with marked ends have the fixed-point property. -/
theorem fixedPointProperty (hP : IsConnected P) (ha : a ∈ P) (hb : b ∈ P)
    (hq : ∀ ε > 0, ∃ q : C(P, ℝ), (∀ x, q x ∈ Icc (0 : ℝ) 1) ∧ q ⟨a, ha⟩ = 0 ∧ q ⟨b, hb⟩ = 1 ∧
      ∀ x y, q x = q y → dist x y < ε) : FixedPointProperty F.Tower := by
  refine ⟨fun g hg ↦ ?_⟩
  have : CompactSpace P := isCompact_iff_compactSpace.mp hc
  choose q hq h0 h1 hd using fun k : ℕ ↦ hq (1 / (k + 1)) Nat.one_div_pos_of_nat
  choose Q₀ hQ₀ using fun k ↦ (q k).exists_extension' hc.isClosed.isClosedEmbedding_subtypeVal
  let Q (k : ℕ) : C(E, ℝ) := ⟨fun x ↦ projIcc (0 : ℝ) 1 zero_le_one (Q₀ k x), by
    exact continuous_subtypeVal.comp (continuous_projIcc.comp (Q₀ k).continuous)⟩
  have hQ (k : ℕ) (x : E) : Q k x ∈ Icc (0 : ℝ) 1 :=
    (projIcc (0 : ℝ) 1 zero_le_one (Q₀ k x)).property
  have hQ' (k : ℕ) (x : P) : Q k x = q k x := by
    change ((projIcc (0 : ℝ) 1 zero_le_one (Q₀ k x) : I) : ℝ) = _
    rw [show Q₀ k x = q k x from congrFun (hQ₀ k) x, projIcc_of_mem _ (hq k x)]
  choose p hp using fun k ↦ F.exists_coincidence hc hP ha hb hg (Q k) (hQ k)
    ((hQ' k ⟨a, ha⟩).trans (h0 k)) ((hQ' k ⟨b, hb⟩).trans (h1 k))
  obtain ⟨r, φ, hφ, hr⟩ := CompactSpace.tendsto_subseq p
  refine ⟨F.pt r, Subtype.ext (funext fun n ↦ ?_)⟩
  have hy : Tendsto (fun j ↦ g (F.pt (p (φ j)))) atTop (𝓝 (g (F.pt r))) :=
    ((hg.comp F.continuous_pt).tendsto r).comp hr
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    have hb' : F.height n (g (F.pt r)) = F.height n (F.pt r) := F.height_congr n ih
    by_cases hz : F.height n (F.pt r) = 0
    · obtain ⟨u, -, hu⟩ := F.exists_coord n (g (F.pt r))
      obtain ⟨v, -, hv⟩ := F.exists_coord n (F.pt r)
      rw [hu, hv, hb', hz, zero_smul, zero_smul]
    rw [← hb'] at hz
    have hh : Tendsto (fun j ↦ F.height n (g (F.pt (p (φ j))))) atTop
        (𝓝 (F.height n (g (F.pt r)))) := ((F.continuous_height hc n).tendsto _).comp hy
    have hc' : Tendsto (fun j ↦ (g (F.pt (p (φ j)))).val n) atTop (𝓝 ((g (F.pt r)).val n)) :=
      (((continuous_apply n).comp continuous_subtypeVal).tendsto _).comp hy
    have hl := (hh.inv₀ hz).smul hc'
    have hr' : Tendsto (fun j ↦ (p (φ j) n : E)) atTop (𝓝 (r n)) :=
      ((by fun_prop : Continuous fun p : ℕ → P ↦ (p n : E)).tendsto r).comp hr
    have he : Tendsto (fun j ↦ (p (φ j) n : E)) atTop
        (𝓝 ((F.height n (g (F.pt r)))⁻¹ • (g (F.pt r)).val n)) := by
      refine tendsto_of_tendsto_of_dist hl (squeeze_zero' (Eventually.of_forall fun _ ↦ dist_nonneg)
        ?_ (tendsto_one_div_add_atTop_nhds_zero_nat.comp hφ.tendsto_atTop))
      filter_upwards [hh.eventually_ne hz] with j hj
      have hs := hp (φ j) n hj
      rw [hQ', show Q (φ j) _ = q (φ j) ⟨_, F.inv_smul_mem hj⟩ from hQ' (φ j) ⟨_, _⟩] at hs
      exact (hd (φ j) _ _ hs).le
    have hfin := tendsto_nhds_unique he hr'
    change _ = F.scale n r • (r n : E)
    rw [← hfin, ← F.height_pt, ← hb', smul_inv_smul₀ hz]

end Compact

end Factors

end TopologyByExample.PseudoArcTower

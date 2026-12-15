/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.KCSquare
public import Mathlib.Topology.Homotopy.Contractible
public import Mathlib.Topology.Instances.RatLemmas
public import Mathlib.Topology.UnitInterval

/-!
# A contractible KC space whose square is not KC (TBE-OP-9520)

Let `Y = ℚ × [0, ∞)`. This is a first-countable Hausdorff space, so its one-point
compactification `Y*` is KC. Since `Y` is not locally compact, `Y*` is not Hausdorff, and a
compact space with KC square is Hausdorff; hence `Y*` does not have a KC square.

The space `Y*` is contractible: the homotopy pushing `(q, r)` at time `t < 1` to
`(q, r + t / (1 - t))` and sending everything to `∞` at time `1` contracts `Y*` to the point
`∞`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology unitInterval NNReal OnePoint

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9520

namespace PushToInfinity

/-- The base space `ℚ × [0, ∞)`. -/
abbrev Y : Type := ℚ × ℝ≥0

/-- The speed of the push at time `t`. -/
noncomputable def speed (t : ℝ) : ℝ≥0 := Real.toNNReal (t / (1 - t))

/-- The push, made continuous on all of `I × Y` by freezing time at `c`. -/
noncomputable def frozen (c : ℝ) (p : I × Y) : Y :=
  (p.2.1, p.2.2 + Real.toNNReal ((p.1 : ℝ) / (1 - min (p.1 : ℝ) c)))

/-- The frozen push is continuous. -/
theorem continuousFrozen {c : ℝ} (hc : c < 1) : Continuous (frozen c) := by
  have ht : Continuous fun p : I × Y ↦ (p.1 : ℝ) := continuous_subtypeVal.comp continuous_fst
  refine (continuous_fst.comp continuous_snd).prodMk ((continuous_snd.comp continuous_snd).add
    (continuous_real_toNNReal.comp (ht.div (continuous_const.sub (ht.min continuous_const))
      fun p ↦ ?_)))
  have : min (p.1 : ℝ) c ≤ c := min_le_right _ _
  linarith

/-- Before the freezing time the frozen push agrees with the push. -/
theorem frozenEq {c : ℝ} {p : I × Y} (h : (p.1 : ℝ) ≤ c) :
    frozen c p = (p.2.1, p.2.2 + speed p.1) := by
  simp only [frozen, speed, min_eq_left h]

/-- The contracting homotopy. -/
noncomputable def push (p : I × OnePoint Y) : OnePoint Y :=
  p.2.elim ∞ fun y ↦ if (p.1 : ℝ) < 1 then (((y.1, y.2 + speed p.1) : Y) : OnePoint Y) else ∞

/-- The push fixes `∞`. -/
theorem pushInfty (t : I) : push (t, ∞) = ∞ := rfl

/-- The push of a point of `Y`. -/
theorem pushCoe (t : I) (y : Y) : push (t, (y : OnePoint Y)) =
    if (t : ℝ) < 1 then (((y.1, y.2 + speed t) : Y) : OnePoint Y) else ∞ := rfl

/-- The speed exceeds `b` at times `t` with `b / (1 + b) < t < 1`. -/
theorem speedGt {b : ℝ≥0} {t : ℝ} (ht : (b : ℝ) / (1 + b) < t) (ht1 : t < 1) :
    (b : ℝ) < speed t := by
  have hpos : (0 : ℝ) < 1 - t := by linarith
  have hb : (0 : ℝ) ≤ b := b.property
  have h1 : (b : ℝ) < t * (1 + b) := by
    rwa [div_lt_iff₀ (by linarith)] at ht
  have : (b : ℝ) < t / (1 - t) := by
    rw [lt_div_iff₀ hpos]; nlinarith
  simp only [speed, Real.coe_toNNReal']
  exact lt_of_lt_of_le this (le_max_left _ _)

/-- The second coordinate is bounded on a compact subset of `Y`. -/
theorem boundOfCompact {K : Set Y} (hK : IsCompact K) : ∃ b : ℝ≥0, ∀ k ∈ K, k.2 ≤ b := by
  obtain ⟨b, hb⟩ := (hK.image continuous_snd).bddAbove
  exact ⟨b, fun k hk ↦ hb ⟨k, hk, rfl⟩⟩

/-- Tendsto to `∞` through the basis of closed compact sets. -/
theorem tendstoInfty {l : Filter (I × OnePoint Y)}
    (h : ∀ K : Set Y, IsClosed K → IsCompact K → ∀ᶠ p in l, push p ∉ ((↑) : Y → OnePoint Y) '' K) :
    Tendsto push l (𝓝 ∞) := by
  refine OnePoint.hasBasis_nhds_infty.tendsto_right_iff.2 fun K hK ↦ ?_
  filter_upwards [h K hK.1 hK.2] with p hp
  cases hq : push p with
  | infty => exact Or.inr rfl
  | coe z =>
    refine Or.inl ⟨z, fun hz ↦ hp ⟨z, hz, ?_⟩, rfl⟩
    rw [hq]

/-- The push is continuous at time `1`. -/
theorem continuousAtOfOne {t : I} (ht : ¬ (t : ℝ) < 1) (x : OnePoint Y) :
    ContinuousAt push (t, x) := by
  have hpush : push (t, x) = ∞ := by
    cases x with
    | infty => rfl
    | coe y => rw [pushCoe]; simp only [ht, ↓reduceIte]
  rw [ContinuousAt, hpush]
  refine tendstoInfty fun K _ hK ↦ ?_
  obtain ⟨b, hb⟩ := boundOfCompact hK
  have hb1 : (b : ℝ) / (1 + b) < 1 := by
    rw [div_lt_one (by positivity)]; linarith
  have ht1 : (t : ℝ) = 1 := le_antisymm t.property.2 (not_lt.1 ht)
  have hev : ∀ᶠ p : I × OnePoint Y in 𝓝 (t, x), (b : ℝ) / (1 + b) < (p.1 : ℝ) :=
    ((continuous_subtypeVal.comp continuous_fst).tendsto (t, x)).eventually
      (lt_mem_nhds (by simpa [ht1] using hb1))
  filter_upwards [hev] with p hp
  rintro ⟨k, hk, hkp⟩
  obtain ⟨s, z⟩ := p
  cases z with
  | infty => exact OnePoint.coe_ne_infty k hkp
  | coe y =>
    rw [pushCoe] at hkp
    split_ifs at hkp with hs
    · have hk' := OnePoint.coe_injective hkp
      have : (b : ℝ) < (k.2 : ℝ) := by
        rw [hk']
        exact lt_of_lt_of_le (speedGt hp hs) (by simp)
      exact absurd (hb k hk) (not_le.2 (by exact_mod_cast this))
    · exact OnePoint.coe_ne_infty k hkp

/-- The push is continuous at points of `Y` before time `1`. -/
theorem continuousAtCoe {t : I} (ht : (t : ℝ) < 1) (y : Y) :
    ContinuousAt push (t, (y : OnePoint Y)) := by
  set c : ℝ := ((t : ℝ) + 1) / 2
  have hc : c < 1 := by simp only [c]; linarith
  have htc : (t : ℝ) < c := by simp only [c]; linarith
  have he : IsOpenEmbedding (Prod.map id ((↑) : Y → OnePoint Y) : I × Y → I × OnePoint Y) :=
    IsOpenEmbedding.id.prodMap OnePoint.isOpenEmbedding_coe
  change ContinuousAt push (Prod.map id ((↑) : Y → OnePoint Y) (t, y))
  rw [← he.continuousAt_iff]
  have hev : ∀ᶠ p : I × Y in 𝓝 (t, y), (p.1 : ℝ) < c :=
    ((continuous_subtypeVal.comp continuous_fst).tendsto (t, y)).eventually (gt_mem_nhds htc)
  refine ContinuousAt.congr (f := fun p ↦ ((frozen c p : Y) : OnePoint Y))
    (OnePoint.continuous_coe.comp (continuousFrozen hc)).continuousAt ?_
  filter_upwards [hev] with p hp
  change _ = push (p.1, (p.2 : OnePoint Y))
  rw [pushCoe, frozenEq hp.le]
  simp only [hp.trans hc, ↓reduceIte]

/-- The push is continuous at `∞` before time `1`. -/
theorem continuousAtInfty {t : I} (ht : (t : ℝ) < 1) : ContinuousAt push (t, ∞) := by
  set c : ℝ := ((t : ℝ) + 1) / 2
  have hc : c < 1 := by simp only [c]; linarith
  have htc : (t : ℝ) < c := by simp only [c]; linarith
  rw [ContinuousAt, pushInfty]
  refine tendstoInfty fun K hKc hK ↦ ?_
  obtain ⟨b, hb⟩ := boundOfCompact hK
  let Z : Set (I × Y) := {p | (p.1 : ℝ) ≤ c} ∩ frozen c ⁻¹' K
  have hZc : IsClosed Z :=
    (isClosed_le (continuous_subtypeVal.comp continuous_fst) continuous_const).inter
      (hKc.preimage (continuousFrozen hc))
  have hZsub : Z ⊆ univ ×ˢ ((Prod.fst '' K) ×ˢ Icc 0 b) := by
    rintro ⟨s, q, r⟩ ⟨hs, hK'⟩
    refine ⟨trivial, ⟨_, hK', rfl⟩, zero_le, ?_⟩
    have := hb _ hK'
    exact le_trans (le_self_add) this
  have hZ : IsCompact Z :=
    (isCompact_univ.prod ((hK.image continuous_fst).prod isCompact_Icc)).of_isClosed_subset
      hZc hZsub
  let A : Set Y := Prod.snd '' Z
  have hA : IsCompact A := hZ.image continuous_snd
  have hev1 : ∀ᶠ p : I × OnePoint Y in 𝓝 (t, ∞), (p.1 : ℝ) < c :=
    ((continuous_subtypeVal.comp continuous_fst).tendsto (t, ∞)).eventually (gt_mem_nhds htc)
  have hev2 : ∀ᶠ p : I × OnePoint Y in 𝓝 (t, ∞), p.2 ∈ ((↑) : Y → OnePoint Y) '' Aᶜ ∪ {∞} :=
    continuous_snd.continuousAt.eventually
      (OnePoint.hasBasis_nhds_infty.mem_of_mem ⟨hA.isClosed, hA⟩)
  filter_upwards [hev1, hev2] with p hp1 hp2
  rintro ⟨k, hk, hkp⟩
  obtain ⟨s, z⟩ := p
  cases z with
  | infty => exact OnePoint.coe_ne_infty k hkp
  | coe y =>
    rw [pushCoe] at hkp
    simp only [hp1.trans hc, ↓reduceIte] at hkp
    have hk' := OnePoint.coe_injective hkp
    rcases hp2 with ⟨y', hy', hyy⟩ | hinf
    · have hyy' : y' = y := OnePoint.coe_injective hyy
      subst hyy'
      refine hy' ⟨(s, y'), ⟨hp1.le, ?_⟩, rfl⟩
      change frozen c (s, y') ∈ K
      rw [frozenEq hp1.le, ← hk']
      exact hk
    · exact OnePoint.coe_ne_infty y hinf

/-- The push is continuous. -/
theorem continuousPush : Continuous push := by
  refine continuous_iff_continuousAt.2 fun ⟨t, x⟩ ↦ ?_
  by_cases ht : (t : ℝ) < 1
  · cases x with
    | infty => exact continuousAtInfty ht
    | coe y => exact continuousAtCoe ht y
  · exact continuousAtOfOne ht x

/-- At time `0` the push is the identity. -/
theorem pushZero (x : OnePoint Y) : push (0, x) = x := by
  cases x with
  | infty => rfl
  | coe y =>
    rw [pushCoe]
    simp [speed]

/-- At time `1` the push is constant at `∞`. -/
theorem pushOne (x : OnePoint Y) : push (1, x) = ∞ := by
  cases x with
  | infty => rfl
  | coe y =>
    rw [pushCoe]
    simp

/-- The homotopy from the identity to the constant map at `∞`. -/
noncomputable def contraction :
    ContinuousMap.Homotopy (ContinuousMap.id (OnePoint Y)) (ContinuousMap.const _ ∞) where
  toFun := push
  continuous_toFun := continuousPush
  map_zero_left := pushZero
  map_one_left := pushOne

/-- `Y*` is contractible. -/
theorem contractibleSpace : ContractibleSpace (OnePoint Y) :=
  (contractible_iff_id_nullhomotopic _).2 ⟨∞, ⟨contraction⟩⟩

/-- `Y*` is not Hausdorff, as `ℚ × [0, ∞)` is not locally compact. -/
theorem notT2Space : ¬ T2Space (OnePoint Y) := by
  intro _
  obtain ⟨U, V, hU, hV, hyU, hinf, hUV⟩ :=
    t2_separation (OnePoint.coe_ne_infty ((0, 0) : Y))
  have hK := ((OnePoint.isOpen_iff_of_mem hinf).1 hV).2
  set K : Set Y := (((↑) : Y → OnePoint Y) ⁻¹' V)ᶜ
  have hW : IsOpen (((↑) : Y → OnePoint Y) ⁻¹' U) := hU.preimage OnePoint.continuous_coe
  have hWK : ((↑) : Y → OnePoint Y) ⁻¹' U ⊆ K := fun y hy hyV ↦
    Set.disjoint_left.1 hUV hy hyV
  have hint : (Prod.fst '' (((↑) : Y → OnePoint Y) ⁻¹' U)) ⊆ interior (Prod.fst '' K) :=
    interior_maximal (image_mono hWK) (isOpenMap_fst _ hW)
  rw [Rat.interior_compact_eq_empty (hK.image continuous_fst)] at hint
  exact hint ⟨((0, 0) : Y), hyU, rfl⟩

/-- `Y*` is KC. -/
theorem kcSpace : KCSpace (OnePoint Y) :=
  TopologyByExample.OnePoint.kcSpace_of_t2_of_firstCountable

/-- `Y*` does not have a KC square. -/
theorem notKCSquare : ¬ KCSquare (OnePoint Y) := fun _ ↦
  notT2Space (t2Space_of_compactSpace_of_kcSquare (X := OnePoint Y))

end PushToInfinity

/-- `TBE-OP-9520`: a contractible KC space whose square is not KC. -/
theorem curated100Frontier9520 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9520 :=
  ⟨OnePoint PushToInfinity.Y, inferInstance, PushToInfinity.contractibleSpace,
    PushToInfinity.kcSpace, PushToInfinity.notKCSquare⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9520

/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import TopologyByExample.OpenProblems.Resolved.IntervalLimits
import TopologyByExample.OpenProblems.Resolved.LapApproximation
import Mathlib.Tactic

/-!
# Approximable maps between inverse limits of arcs

Let `P` and `Q` be inverse limits of sequences of open surjections of the unit interval. A
continuous surjection of `P` onto `Q` is a uniform limit, coordinate by coordinate, of maps
induced by open maps of the interval if and only if it is confluent.

A uniform limit of open maps is confluent by a compactness argument. Conversely, a coordinate of a
confluent map is close to a function `h` of one coordinate of `P`, confluence shows that prominent
local maxima and minima of `h` have values close to `1` and `0`, and such a function is close to an
open map.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter Function

namespace TopologyByExample.OpenProblems.Resolved.ApproximableConfluent

open IntervalLimits LapApproximation

private theorem peaks_of_lift {X : Type*} [TopologicalSpace X] {φ π : X → ℝ} {H : ℝ → ℝ} {η : ℝ}
    (hπ : Continuous π) (hπs : ∀ t ∈ Icc (0 : ℝ) 1, ∃ x, π x = t) (hπm : ∀ x, π x ∈ Icc (0 : ℝ) 1)
    (hH : ∀ x, |H (π x) - φ x| < η)
    (hlift : ∀ (x : X) (a : ℝ), a ≤ φ x →
      ∃ C : Set X, IsPreconnected C ∧ x ∈ C ∧ (∀ y ∈ C, a ≤ φ y) ∧ ∃ y ∈ C, φ y = 1) :
    Peaks η H := by
  intro u v w hu huv hvw hw hmax hu' hw'
  obtain ⟨x, hx⟩ := hπs v ⟨hu.trans huv, hvw.trans hw⟩
  have h1 := abs_lt.1 (hH x)
  rw [hx] at h1
  obtain ⟨C, hC, hxC, hCa, y, hy, hy1⟩ := hlift x (H v - η) (by linarith)
  have hlow {z : X} (hz : z ∈ C) : H v - 2 * η < H (π z) := by
    linarith [hCa z hz, (abs_lt.1 (hH z)).1]
  have hη : 0 < η := (abs_nonneg _).trans_lt (hH x)
  have hord : OrdConnected (π '' C) := (hC.image _ hπ.continuousOn).ordConnected
  have hv : v ∈ π '' C := ⟨x, hxC, hx⟩
  have hyπ : π y ∈ π '' C := ⟨y, hy, rfl⟩
  have hyu : u ≤ π y := by
    by_contra! hlt
    obtain ⟨z, hz, hzu⟩ := hord.out hyπ hv ⟨hlt.le, huv⟩
    rcases hu' with h | h
    · linarith [(hπm y).1]
    · have := hlow hz
      rw [hzu] at this; linarith
  have hyw : π y ≤ w := by
    by_contra! hlt
    obtain ⟨z, hz, hzw⟩ := hord.out hv hyπ ⟨hvw, hlt.le⟩
    rcases hw' with h | h
    · linarith [(hπm y).2]
    · have := hlow hz
      rw [hzw] at this; linarith
  linarith [hmax _ ⟨hyu, hyw⟩, (abs_lt.1 (hH y)).1]

/-- Being within `ε` of an open function of the `i`-th coordinate. -/
private def App {a : ℕ → unitInterval → unitInterval} (φ : Lim a → unitInterval) (i : ℕ)
    (ε : ℝ) : Prop :=
  ∃ G : unitInterval → unitInterval, Continuous G ∧ IsOpenMap G ∧
    ∀ x : Lim a, dist (G (x.val i)) (φ x) < ε

private theorem App.mono {a : ℕ → unitInterval → unitInterval} (hc : ∀ n, Continuous (a n))
    (ho : ∀ n, IsOpenMap (a n)) {φ : Lim a → unitInterval} {i j : ℕ} {ε : ℝ} (hij : i ≤ j)
    (h : App φ i ε) : App φ j ε := by
  induction hij with
  | refl => exact h
  | @step m _ ih =>
    obtain ⟨G, hG, hGo, H⟩ := ih
    refine ⟨G ∘ a m, hG.comp (hc m), hGo.comp (ho m), fun x ↦ ?_⟩
    have := H x
    rwa [← x.property] at this

private theorem exists_seq {a : ℕ → unitInterval → unitInterval} (hc : ∀ n, Continuous (a n))
    (ho : ∀ n, IsOpenMap (a n)) {φ : Lim a → unitInterval} (h : ∀ ε : ℝ, 0 < ε → ∃ N, App φ N ε) :
    ∃ g : ℕ → unitInterval → unitInterval, (∀ i, Continuous (g i) ∧ IsOpenMap (g i)) ∧
      ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ i ≥ N, ∀ x : Lim a, dist (g i (x.val i)) (φ x) < ε := by
  classical
  let e (k : ℕ) : ℝ := 2 * (1 / ((k : ℝ) + 1))
  have he (k : ℕ) : 0 < e k := by positivity
  have h0 (i : ℕ) : App φ i (e 0) := ⟨id, continuous_id, IsOpenMap.id, fun x ↦ by
    have h1 := (x.val i).property
    have h2 := (φ x).property
    change |((x.val i : ℝ)) - φ x| < 2 * (1 / (((0 : ℕ) : ℝ) + 1))
    rw [abs_lt]
    constructor <;> norm_num <;> linarith [h1.1, h1.2, h2.1, h2.2]⟩
  let k (i : ℕ) : ℕ := Nat.findGreatest (fun k ↦ App φ i (e k)) i
  have hk (i : ℕ) : App φ i (e (k i)) :=
    Nat.findGreatest_spec (P := fun k ↦ App φ i (e k)) (Nat.zero_le i) (h0 i)
  choose g hgc hgo hg using hk
  refine ⟨g, fun i ↦ ⟨hgc i, hgo i⟩, fun ε hε ↦ ?_⟩
  obtain ⟨m, hm⟩ := exists_nat_one_div_lt (half_pos hε)
  obtain ⟨N, hN⟩ := h (e m) (he m)
  refine ⟨max N m, fun i hi x ↦ (hg i x).trans ?_⟩
  have hmk : m ≤ k i := Nat.le_findGreatest ((le_max_right _ _).trans hi)
    (hN.mono hc ho ((le_max_left _ _).trans hi))
  have h1 : 1 / ((k i : ℝ) + 1) ≤ 1 / ((m : ℝ) + 1) :=
    one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.succ_le_succ hmk)
  change 2 * (1 / ((k i : ℝ) + 1)) < ε
  linarith

private theorem exists_open {h : unitInterval → unitInterval} {g : ℝ → ℝ} {κ : ℝ} {H : ℝ → ℝ}
    (hHh : ∀ t : unitInterval, H t = h t) (hg : Good H κ 0 1 g) :
    ∃ G : unitInterval → unitInterval, Continuous G ∧ IsOpenMap G ∧ ∀ t, dist (G t) (h t) ≤ κ := by
  let G (t : unitInterval) : unitInterval := ⟨g t, hg.maps t.property⟩
  refine ⟨G, ?_, fun U hU ↦ ?_, fun t ↦ ?_⟩
  · exact (continuousOn_iff_continuous_domRestrict.1 hg.cont).subtype_mk _
  · rw [Metric.isOpen_iff]
    rintro _ ⟨t, ht, rfl⟩
    obtain ⟨ε, hε, hεU⟩ := Metric.isOpen_iff.1 hU t ht
    obtain ⟨δ, hδ, hδ'⟩ := hg.onto t t.property ε hε
    refine ⟨δ, hδ, fun y hy ↦ ?_⟩
    obtain ⟨s, hs, hst, hsy⟩ := hδ' y y.property hy
    exact ⟨⟨s, hs⟩, hεU hst, Subtype.ext hsy⟩
  · have := hg.close t t.property
    rwa [hHh] at this

private theorem app_of_lift {a : ℕ → unitInterval → unitInterval} (hc : ∀ n, Continuous (a n))
    (hs : ∀ n, Surjective (a n)) {φ : Lim a → unitInterval} (hφ : Continuous φ)
    (hφs : Surjective φ)
    (hlift : ∀ (c d : unitInterval) (x : Lim a), φ x ∈ Icc c d →
      ∃ C ⊆ φ ⁻¹' Icc c d, x ∈ C ∧ IsConnected C ∧ φ '' C = Icc c d) {ε : ℝ} (hε : 0 < ε) :
    ∃ N, App φ N ε := by
  let η : ℝ := min (1 / 20) (ε / 17)
  have hη : 0 < η := lt_min (by norm_num) (by positivity)
  have hη1 : η ≤ 1 / 20 := min_le_left _ _
  have hη2 : η ≤ ε / 17 := min_le_right _ _
  obtain ⟨N, h, hh, hN⟩ := exists_factor hc hφ hη
  let H (t : ℝ) : ℝ := h (projIcc 0 1 zero_le_one t)
  have hH : Continuous H := continuous_subtypeVal.comp (hh.comp continuous_projIcc)
  have hHh (t : unitInterval) : H t = h t := by
    change ((h (projIcc 0 1 zero_le_one t) : unitInterval) : ℝ) = _
    rw [projIcc_val]
  let π (x : Lim a) : ℝ := x.val N
  have hπ : Continuous π :=
    continuous_subtypeVal.comp ((continuous_apply N).comp continuous_subtypeVal)
  have hπs (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 1) : ∃ x, π x = t := by
    obtain ⟨x, hx⟩ := surjective_proj hs N ⟨t, ht⟩
    exact ⟨x, congrArg Subtype.val hx⟩
  have hπm (x : Lim a) : π x ∈ Icc (0 : ℝ) 1 := (x.val N).property
  have hclose (x : Lim a) : |H (π x) - φ x| < η := by
    change |H (x.val N) - φ x| < η
    rw [hHh]; exact hN x
  have hp : Peaks η H := by
    refine peaks_of_lift (φ := fun x ↦ φ x) hπ hπs hπm hclose fun x b hb ↦ ?_
    have hx1 := (φ x).property.2
    let c : unitInterval := ⟨max 0 b, le_max_left _ _, max_le zero_le_one (hb.trans hx1)⟩
    obtain ⟨C, hC, hxC, hCc, hCi⟩ := hlift c 1 x
      ⟨Subtype.coe_le_coe.1 (max_le (φ x).property.1 hb), unitInterval.le_one'⟩
    refine ⟨C, hCc.isPreconnected, hxC, fun y hy ↦
      (le_max_right 0 b).trans (Subtype.coe_le_coe.2 (hC hy).1), ?_⟩
    obtain ⟨y, hy, hy1⟩ : (1 : unitInterval) ∈ φ '' C := by
      rw [hCi]; exact ⟨unitInterval.le_one', le_rfl⟩
    exact ⟨y, hy, by rw [hy1]; rfl⟩
  have ht : Peaks η fun t ↦ 1 - H t := by
    refine peaks_of_lift (φ := fun x ↦ 1 - φ x) hπ hπs hπm (fun x ↦ ?_) fun x b hb ↦ ?_
    · rw [abs_sub_comm]; convert! hclose x using 2; ring
    · have hx0 := (φ x).property.1
      let d : unitInterval := ⟨min 1 (1 - b), le_min zero_le_one (by linarith), min_le_left _ _⟩
      obtain ⟨C, hC, hxC, hCc, hCi⟩ := hlift 0 d x
        ⟨unitInterval.nonneg', Subtype.coe_le_coe.1 (le_min (φ x).property.2 (by linarith))⟩
      refine ⟨C, hCc.isPreconnected, hxC, fun y hy ↦ ?_, ?_⟩
      · have : (φ y : ℝ) ≤ min 1 (1 - b) := Subtype.coe_le_coe.2 (hC hy).2
        linarith [min_le_right 1 (1 - b)]
      · obtain ⟨y, hy, hy1⟩ : (0 : unitInterval) ∈ φ '' C := by
          rw [hCi]; exact ⟨le_rfl, unitInterval.nonneg'⟩
        exact ⟨y, hy, by rw [hy1]; norm_num⟩
  obtain ⟨x₀, hx₀⟩ := hφs 0
  obtain ⟨x₁, hx₁⟩ := hφs 1
  obtain ⟨g, hg⟩ := exists_good hη hη1 hH (fun t ↦ (h _).property) hp ht
    ⟨π x₀, hπm x₀, by
      have := (abs_lt.1 (hclose x₀)).2
      rw [hx₀] at this; norm_num at this; linarith⟩
    ⟨π x₁, hπm x₁, by
      have := (abs_lt.1 (hclose x₁)).1
      rw [hx₁] at this; norm_num at this; linarith⟩
  obtain ⟨G, hG, hGo, hGh⟩ := exists_open hHh hg
  refine ⟨N, G, hG, hGo, fun x ↦ (dist_triangle _ (h (x.val N)) _).trans_lt ?_⟩
  linarith [hGh (x.val N), hN x]

/-- Between inverse limits of arcs with open bonding surjections, a continuous surjection is
approximable by open maps of the arcs if and only if it is confluent. -/
public theorem op3318 :
    HoustonAndNadlerContinua.DebskiApproximableCoincidesWithConfluentOpenIntervalLimits := by
  intro a b ha hb P Q f hf hfs
  have : CompactSpace (Lim a) := compactSpace_lim fun n ↦ (ha n).1
  have : CompactSpace (Lim b) := compactSpace_lim fun n ↦ (hb n).1
  have hpc (i : ℕ) : Continuous fun x : Lim a ↦ x.val i :=
    (continuous_apply i).comp continuous_subtypeVal
  have hqc (i : ℕ) : Continuous fun x : Lim b ↦ x.val i :=
    (continuous_apply i).comp continuous_subtypeVal
  have hpo := isOpenMap_proj (fun n ↦ (ha n).1) (fun n ↦ (ha n).2.1) fun n ↦ (ha n).2.2
  have hqo := isOpenMap_proj (fun n ↦ (hb n).1) (fun n ↦ (hb n).2.1) fun n ↦ (hb n).2.2
  constructor
  · intro h
    refine isConfluentMap_of_proj (X := Lim a) hf hfs fun j K hK hKc x hx ↦ ?_
    obtain ⟨g, hg, hlim⟩ := h j
    exact exists_lift_of_limit (φ := fun x : Lim a ↦ (f x).val j) ((hqc j).comp hf)
      (ψ := fun i x ↦ g i (x.val i)) (fun i ↦ (hg i).1.comp (hpc i))
      (fun i ↦ (hg i).2.comp (hpo i)) hlim hK hKc hx
  · rintro ⟨-, -, h⟩ j
    refine exists_seq (φ := fun x : Lim a ↦ (f x).val j) (fun n ↦ (ha n).1) (fun n ↦ (ha n).2.1)
      fun ε hε ↦ app_of_lift (fun n ↦ (ha n).1) (fun n ↦ (ha n).2.2) ((hqc j).comp hf)
        ((surjective_proj (fun n ↦ (hb n).2.2) j).comp hfs) (fun c d x hx ↦ ?_) hε
    obtain ⟨C, hC, hxC, hCc, hCi⟩ := exists_lift_of_isOpenMap (hqc j) (hqo j) isClosed_Icc
      isPreconnected_Icc (x := f x) hx
    have hcl : closure C ⊆ (fun x : Lim b ↦ x.val j) ⁻¹' Icc c d :=
      closure_minimal hC (isClosed_Icc.preimage (hqc j))
    obtain ⟨D, hD, hxD, hDc, hDi⟩ := h (closure C) isClosed_closure.isCompact hCc.closure
      hCc.closure.nonempty x (subset_closure hxC)
    refine ⟨D, fun z hz ↦ hcl (hD hz), hxD, hDc,
      subset_antisymm (image_subset_iff.2 fun z hz ↦ hcl (hD hz)) fun t ht ↦ ?_⟩
    rw [← hCi] at ht
    obtain ⟨y, hy, rfl⟩ := ht
    have hy' : y ∈ f '' D := by rw [hDi]; exact subset_closure hy
    obtain ⟨z, hz, rfl⟩ := hy'
    exact ⟨z, hz, rfl⟩

end TopologyByExample.OpenProblems.Resolved.ApproximableConfluent

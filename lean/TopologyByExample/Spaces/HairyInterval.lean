/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.PointClosureGDelta
public import Mathlib.Topology.Separation.PerfectlyNormal
public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# A hairy interval

The space is a unit interval (the trunk) with a unit interval (a hair) attached by its end `0` at
each point `1 / (n + 1)` of the trunk, carrying the final topology of all these intervals: a set
is open when its traces on the trunk and on every hair are open.

* Fixed points: retracting onto the trunk gives a fixed point `t` of the induced self-map of the
  trunk. If the map sends `t` up the hair attached at `t`, retracting onto that hair gives a fixed
  point of the induced self-map of the hair, which is not its base and hence a genuine fixed point.
* Perfect normality: every closed set is the zero set of a continuous function, built from the
  distance function on the trunk and, on each hair, a rescaled distance function matching the
  value at the base.
* The point `0` of the trunk lies in the closure of the union of the hairs, but no sequence of hair
  points converges to it: such a sequence visits each hair only finitely often, so its range is
  closed. Hence the space is not Fréchet–Urysohn, and a perfectly normal radial space would be.

The declarations are in the namespace `TopologyByExample.HairyInterval`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology unitInterval

namespace TopologyByExample.HairyInterval

/-- The attaching point `1 / (n + 1)` of the `n`th hair. -/
def base (n : ℕ) : I := ⟨1 / (n + 1), by
  constructor
  · positivity
  · rw [div_le_one (by positivity)]
    linarith [(n.cast_nonneg : (0 : ℝ) ≤ n)]⟩

theorem base_pos (n : ℕ) : 0 < (base n : ℝ) := by
  change (0 : ℝ) < 1 / (n + 1)
  positivity

/-- The points: trunk points and the points of the hairs other than their bases. -/
inductive Pt : Type
  /-- A point of the trunk. -/
  | trunk : I → Pt
  /-- The point at height `s > 0` of the `n`th hair. -/
  | hair (n : ℕ) (s : I) (hs : 0 < (s : ℝ)) : Pt

open Pt

/-- The parametrisation of the `n`th hair, starting at its base. -/
def hairMap (n : ℕ) (s : I) : Pt :=
  if hs : 0 < (s : ℝ) then hair n s hs else trunk (base n)

theorem hairMap_zero (n : ℕ) {s : I} (hs : ¬ 0 < (s : ℝ)) : hairMap n s = trunk (base n) := by
  simp [hairMap, hs]

theorem hairMap_pos (n : ℕ) {s : I} (hs : 0 < (s : ℝ)) : hairMap n s = hair n s hs := by
  simp [hairMap, hs]

/-- The final topology of the trunk and the hairs. -/
instance : TopologicalSpace Pt where
  IsOpen U := IsOpen (trunk ⁻¹' U) ∧ ∀ n, IsOpen (hairMap n ⁻¹' U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ isOpen_univ⟩
  isOpen_inter U V hU hV := ⟨hU.1.inter hV.1, fun n ↦ (hU.2 n).inter (hV.2 n)⟩
  isOpen_sUnion 𝒰 h𝒰 := by
    refine ⟨?_, fun n ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (h𝒰 U hU).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (h𝒰 U hU).2 n

theorem continuous_trunk : Continuous trunk := ⟨fun _ hU ↦ hU.1⟩

theorem continuous_hairMap (n : ℕ) : Continuous (hairMap n) := ⟨fun _ hU ↦ hU.2 n⟩

/-- A map out of the space is continuous when it is continuous on the trunk and on each hair. -/
theorem continuous_of_pieces {Y : Type*} [TopologicalSpace Y] {g : Pt → Y}
    (ht : Continuous (g ∘ trunk)) (hh : ∀ n, Continuous (g ∘ hairMap n)) : Continuous g :=
  ⟨fun _ hV ↦ ⟨(hV.preimage ht), fun n ↦ hV.preimage (hh n)⟩⟩

/-! ### Retractions and the fixed-point property -/

/-- The retraction onto the trunk. -/
def rho : Pt → I
  | trunk t => t
  | hair n _ _ => base n

theorem continuous_rho : Continuous rho := by
  refine continuous_of_pieces continuous_id fun n ↦ ?_
  convert (continuous_const : Continuous fun _ : I ↦ base n) using 1
  ext s
  by_cases hs : 0 < (s : ℝ)
  · simp [hairMap_pos n hs, rho]
  · simp [hairMap_zero n hs, rho]

/-- The retraction onto the `n`th hair. -/
def sigma (n : ℕ) : Pt → I
  | trunk _ => 0
  | hair m s _ => if m = n then s else 0

theorem continuous_sigma (n : ℕ) : Continuous (sigma n) := by
  refine continuous_of_pieces continuous_const fun m ↦ ?_
  by_cases hm : m = n
  · subst hm
    convert (continuous_id : Continuous fun s : I ↦ s) using 1
    ext s
    by_cases hs : 0 < (s : ℝ)
    · simp [hairMap_pos m hs, sigma]
    · simp only [Function.comp_apply, hairMap_zero m hs, sigma, id_eq]
      have : (s : ℝ) = ((0 : I) : ℝ) := le_antisymm (not_lt.1 hs) s.property.1
      exact this.symm
  · convert (continuous_const : Continuous fun _ : I ↦ (0 : I)) using 1
    ext s
    by_cases hs : 0 < (s : ℝ)
    · simp [hairMap_pos m hs, sigma, hm]
    · simp [hairMap_zero m hs, sigma]

theorem fixedPointProperty : FixedPointProperty Pt := by
  refine ⟨fun f hf ↦ ?_⟩
  obtain ⟨t0, ht0⟩ : ∃ u, (rho ∘ f ∘ trunk) u = u :=
    UnitInterval.exists_isFixedPt (continuous_rho.comp (hf.comp continuous_trunk))
  rcases hx : f (trunk t0) with t | ⟨n, s, hs⟩
  · refine ⟨trunk t0, ?_⟩
    have : rho (f (trunk t0)) = t0 := ht0
    rw [hx] at this ⊢
    exact congrArg trunk this
  · have hbase : base n = t0 := by
      have : rho (f (trunk t0)) = t0 := ht0
      rw [hx] at this
      exact this
    obtain ⟨s1, hs1⟩ : ∃ u, (sigma n ∘ f ∘ hairMap n) u = u :=
      UnitInterval.exists_isFixedPt
        ((continuous_sigma n).comp (hf.comp (continuous_hairMap n)))
    have hs1pos : 0 < (s1 : ℝ) := by
      by_contra hneg
      have h0 : (sigma n ∘ f ∘ hairMap n) s1 = s := by
        simp only [Function.comp_apply, hairMap_zero n hneg, hbase, hx, sigma, ite_true]
      have : (s1 : ℝ) = 0 := le_antisymm (not_lt.1 hneg) s1.property.1
      rw [hs1] at h0
      rw [← h0] at hs
      exact hneg hs
    refine ⟨hair n s1 hs1pos, ?_⟩
    have hval : sigma n (f (hair n s1 hs1pos)) = s1 := by
      have := hs1
      simp only [Function.comp_apply, hairMap_pos n hs1pos] at this
      exact this
    rcases hy : f (hair n s1 hs1pos) with t' | ⟨m, s', hs'⟩
    · rw [hy] at hval
      simp only [sigma] at hval
      rw [← hval] at hs1pos
      simp at hs1pos
    · rw [hy] at hval
      simp only [sigma] at hval
      split_ifs at hval with hm
      · subst hm
        subst hval
        rfl
      · rw [← hval] at hs1pos
        simp at hs1pos

/-! ### Perfect normality -/

/-- A distance-type function vanishing exactly on a closed subset of `I`. -/
def zf (T : Set I) (x : I) : ℝ := if T = ∅ then 1 else Metric.infDist x T

theorem continuous_zf (T : Set I) : Continuous (zf T) := by
  unfold zf
  split_ifs
  · exact continuous_const
  · exact Metric.continuous_infDist_pt T

theorem zf_nonneg (T : Set I) (x : I) : 0 ≤ zf T x := by
  unfold zf
  split_ifs
  · exact zero_le_one
  · exact Metric.infDist_nonneg

theorem zf_eq_zero {T : Set I} (hT : IsClosed T) (x : I) : zf T x = 0 ↔ x ∈ T := by
  unfold zf
  split_ifs with h
  · simp [h]
  · exact (hT.mem_iff_infDist_zero (ne_empty_iff_nonempty.1 h)).symm

theorem perfectlyNormalSpace : PerfectlyNormalSpace Pt := by
  refine perfectlyNormalSpace_iff_forall_isClosed_preimage_zero.2 fun K hK ↦ ?_
  have hT : IsClosed (trunk ⁻¹' K) := hK.preimage continuous_trunk
  have hH (n : ℕ) : IsClosed (hairMap n ⁻¹' K) := hK.preimage (continuous_hairMap n)
  let a : I → ℝ := zf (trunk ⁻¹' K)
  let hv (n : ℕ) (s : I) : ℝ :=
    if a (base n) = 0 then zf (hairMap n ⁻¹' K) s
    else a (base n) * min 1 (zf (hairMap n ⁻¹' K) s / zf (hairMap n ⁻¹' K) 0)
  let F : Pt → ℝ := fun x ↦ match x with
    | trunk t => a t
    | hair n s _ => hv n s
  have hv0 (n : ℕ) : hv n 0 = a (base n) := by
    simp only [hv]
    split_ifs with h
    · rw [h, zf_eq_zero (hH n)]
      have : (0 : ℝ) = 0 := rfl
      rw [mem_preimage, hairMap_zero n (by simp), ← mem_preimage]
      exact (zf_eq_zero hT _).1 h
    · have hne : zf (hairMap n ⁻¹' K) 0 ≠ 0 := by
        rw [Ne, zf_eq_zero (hH n), mem_preimage, hairMap_zero n (by simp), ← mem_preimage,
          ← zf_eq_zero hT]
        exact h
      rw [div_self hne, min_self, mul_one]
  have hFh (n : ℕ) : F ∘ hairMap n = hv n := by
    ext s
    by_cases hs : 0 < (s : ℝ)
    · simp [hairMap_pos n hs, F]
    · have : s = 0 := Subtype.ext (le_antisymm (not_lt.1 hs) s.property.1)
      subst this
      simp only [Function.comp_apply, hairMap_zero n hs, F]
      exact (hv0 n).symm
  have hcont : Continuous F := by
    refine continuous_of_pieces (continuous_zf _) fun n ↦ ?_
    rw [hFh n]
    simp only [hv]
    split_ifs
    · exact continuous_zf _
    · exact continuous_const.mul (continuous_const.min
        ((continuous_zf _).div_const _))
  have hzero : ∀ x, F x = 0 ↔ x ∈ K := by
    intro x
    rcases x with t | ⟨n, s, hs⟩
    · exact zf_eq_zero hT t
    · have hmem : hair n s hs ∈ K ↔ s ∈ hairMap n ⁻¹' K := by
        rw [mem_preimage, hairMap_pos n hs]
      rw [hmem]
      change hv n s = 0 ↔ _
      simp only [hv]
      split_ifs with h
      · exact zf_eq_zero (hH n) s
      · have hpos : 0 < zf (hairMap n ⁻¹' K) 0 := lt_of_le_of_ne (zf_nonneg _ _) (by
          intro h'
          rw [eq_comm, zf_eq_zero (hH n), mem_preimage, hairMap_zero n (by simp),
            ← mem_preimage, ← zf_eq_zero hT] at h'
          exact h h')
        rw [← zf_eq_zero (hH n) s, mul_eq_zero, or_iff_right h]
        constructor
        · intro h'
          rcases min_eq_iff.1 h' with ⟨h1, -⟩ | ⟨h1, -⟩
          · exact absurd h1 one_ne_zero
          · exact (div_eq_zero_iff.1 h1).resolve_right hpos.ne'
        · intro h'
          rw [h', zero_div]
          exact min_eq_right zero_le_one
  have hnonneg : ∀ x, 0 ≤ F x := by
    intro x
    rcases x with t | ⟨n, s, hs⟩
    · exact zf_nonneg _ t
    · change 0 ≤ hv n s
      simp only [hv]
      split_ifs with h
      · exact zf_nonneg _ s
      · exact mul_nonneg (zf_nonneg _ _) (le_min zero_le_one
          (div_nonneg (zf_nonneg _ _) (zf_nonneg _ _)))
  refine ⟨⟨fun x ↦ min (F x) 1, hcont.min continuous_const⟩, ?_, fun x ↦ ?_⟩
  · ext x
    simp only [mem_preimage, mem_singleton_iff, ContinuousMap.coe_mk]
    rw [← hzero x]
    constructor
    · intro h
      rw [h]
      exact min_eq_left zero_le_one
    · intro h
      rcases min_eq_iff.1 h with ⟨h1, -⟩ | ⟨h1, -⟩
      · exact h1
      · exact absurd h1 one_ne_zero
  · simp only [ContinuousMap.coe_mk]
    exact ⟨le_min (hnonneg x) zero_le_one, min_le_right _ _⟩

/-! ### Not Fréchet–Urysohn, hence not radial -/

/-- The hair points. -/
def hairs : Set Pt := {x | ∃ n s hs, x = hair n s hs}

theorem trunk_zero_mem_closure : trunk 0 ∈ closure hairs := by
  rw [mem_closure_iff]
  intro U hU h0
  obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hU.1 0 h0
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hδ
  have hbn : trunk (base n) ∈ U := hball (by
    rw [Metric.mem_ball, Subtype.dist_eq]
    change dist (1 / ((n : ℝ) + 1)) 0 < δ
    rw [Real.dist_eq, sub_zero, abs_of_pos (by positivity)]
    exact hn)
  have h0' : (0 : I) ∈ hairMap n ⁻¹' U := by
    rw [mem_preimage, hairMap_zero n (by simp)]
    exact hbn
  obtain ⟨ε, hε, hball'⟩ := Metric.isOpen_iff.1 (hU.2 n) 0 h0'
  let s : I := ⟨min (ε / 2) 1, le_min (by positivity) zero_le_one, min_le_right _ _⟩
  have hs : 0 < (s : ℝ) := lt_min (by positivity) one_pos
  have hsU : s ∈ hairMap n ⁻¹' U := hball' (by
    rw [Metric.mem_ball, Subtype.dist_eq]
    change dist (min (ε / 2) 1) 0 < ε
    rw [Real.dist_eq, sub_zero, abs_of_pos hs]
    exact (min_le_left _ _).trans_lt (by linarith))
  rw [mem_preimage, hairMap_pos n hs] at hsU
  exact ⟨_, hsU, n, s, hs, rfl⟩

theorem not_tendsto {u : ℕ → Pt} (hu : ∀ k, u k ∈ hairs)
    (hlim : Tendsto u atTop (𝓝 (trunk 0))) : False := by
  have hρ : Tendsto (fun k ↦ (rho (u k) : ℝ)) atTop (𝓝 0) := by
    have := ((continuous_subtypeVal.comp continuous_rho).tendsto _).comp hlim
    exact this
  have hfin : ∀ n, {k | rho (u k) = base n}.Finite := fun n ↦ by
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hρ.eventually (gt_mem_nhds (base_pos n)))
    refine (finite_lt_nat N).subset fun k hk ↦ ?_
    by_contra hkN
    have := hN k (not_lt.1 hkN)
    rw [show rho (u k) = base n from hk] at this
    exact lt_irrefl _ this
  have hopen : IsOpen (range u)ᶜ := by
    refine ⟨?_, fun n ↦ ?_⟩
    · convert isOpen_univ
      ext t
      simp only [mem_preimage, mem_compl_iff, mem_range, mem_univ, iff_true, not_exists]
      intro k hk
      obtain ⟨m, s, hs, he⟩ := hu k
      rw [he] at hk
      cases hk
    · rw [preimage_compl, isOpen_compl_iff]
      refine (((hfin n).image fun k ↦ sigma n (u k)).subset ?_).isClosed
      rintro s ⟨k, hk⟩
      by_cases hs : 0 < (s : ℝ)
      · rw [hairMap_pos n hs] at hk
        exact ⟨k, by simp [hk, rho], by simp [hk, sigma]⟩
      · rw [hairMap_zero n hs] at hk
        obtain ⟨m, s', hs', he⟩ := hu k
        rw [he] at hk
        cases hk
  have h0 : trunk 0 ∈ (range u)ᶜ := by
    rintro ⟨k, hk⟩
    obtain ⟨m, s, hs, he⟩ := hu k
    rw [he] at hk
    cases hk
  obtain ⟨k, hk⟩ := (hlim.eventually (hopen.mem_nhds h0)).exists
  exact hk ⟨k, rfl⟩

theorem not_radialSpace : ¬ RadialSpace Pt := fun _ ↦ by
  have := perfectlyNormalSpace
  have := RadialSpace.frechetUrysohnSpace_of_perfectlyNormalSpace (X := Pt)
  obtain ⟨u, hu, hlim⟩ := mem_closure_iff_seq_limit.1 trunk_zero_mem_closure
  exact not_tendsto hu hlim

end TopologyByExample.HairyInterval

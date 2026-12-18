/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.Normed.Group.AddCircle
import Mathlib.Analysis.PSeries
import Mathlib.Topology.Covering.AddCircle
import Mathlib.Topology.Homotopy.Lifting
public import TopologyByExample.Theorems.Connectedness
import Mathlib.Tactic.ENatToNat
import Mathlib.Tactic.Echelon.Zsqrtd
import Mathlib.Tactic.Inclusion.Extension.Core.Core
import Mathlib.Tactic.Inclusion.Extension.Interval.BinarySplit
import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Exp
import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Log
import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Sqrt
import Mathlib.Tactic.Inclusion.Extension.IntervalInt.Basic
import Mathlib.Tactic.Inclusion.Extension.IntervalInt.Hypotheses
import Mathlib.Tactic.Lemma
import Mathlib.Tactic.Measurability.Init
import Mathlib.Tactic.Monotonicity.Lemmas
import Mathlib.Tactic.NormNum.Irrational
import Mathlib.Tactic.NormNum.IsCoprime
import Mathlib.Tactic.NormNum.IsSquare
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.NormNum.ModEq
import Mathlib.Tactic.NormNum.NatFib
import Mathlib.Tactic.NormNum.NatLog
import Mathlib.Tactic.NormNum.NatSqrt
import Mathlib.Tactic.NormNum.Ordinal
import Mathlib.Tactic.NormNum.Parity
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.NormNum.RealSqrt
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Tactic.TypeStar

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.TbeOp1672`

Consolidated from 8 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp1672/Boundary.lean
section _Consolidated_001

/-!
# Connected neighborhoods at the limiting seam

Consider a sequence of layers joining full copies of a locally connected space. Suppose
each layer consists of connected panels meeting the two adjacent seams, and the diameters
of the panels tend uniformly to zero. The limiting seam has connected neighborhoods.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1672

/-- Small connected panels between consecutive seams give connected neighborhoods at the
limiting seam. The last cover hypothesis says that sufficiently low nonzero points belong
to panels of arbitrarily late index. -/
theorem bottom_connected_nhds {T Y : Type*} [MetricSpace T] [MetricSpace Y]
    [LocallyConnectedSpace Y] {o : T} {τ : ℕ → T} (hτ : Tendsto τ atTop (𝓝 o))
    {X : Set (T × Y)} {J : ℕ → Type*} (P : (n : ℕ) → J n → Set (T × Y))
    (hsub : ∀ n i, P n i ⊆ X) (hconn : ∀ n i, IsPreconnected (P n i))
    (hthrough : ∀ n y, ∃ i, (τ n, y) ∈ P n i)
    (htouch : ∀ n i, ∃ y, (τ (n + 1), y) ∈ P n i)
    (hsmall : ∀ r > 0, ∀ᶠ n in atTop, ∀ i, ∀ a ∈ P n i, ∀ b ∈ P n i, dist a b < r)
    (hcover : ∀ N : ℕ, ∃ δ > 0, ∀ z ∈ X, dist z.1 o < δ →
      z.1 = o ∨ ∃ n ≥ N, ∃ i, z ∈ P n i)
    (z : X) (hz : z.val.1 = o) (U : Set X) (hU : U ∈ 𝓝 z) :
    ∃ V ∈ 𝓝 z, IsPreconnected V ∧ V ⊆ U := by
  classical
  obtain ⟨⟨t, y⟩, hzX⟩ := z
  change t = o at hz
  subst t
  obtain ⟨ε, hε, hεU⟩ := Metric.mem_nhds_iff.mp hU
  obtain ⟨A, hAε, hAo, hyA, hAc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
    ‹LocallyConnectedSpace Y› y (ball y (ε / 4)) (ball_mem_nhds _ (by positivity))
  obtain ⟨s, hs, hsA⟩ := Metric.mem_nhds_iff.mp (hAo.mem_nhds hyA)
  let r := min (s / 4) (ε / 8)
  have hr : 0 < r := lt_min (by positivity) (by positivity)
  have hrs : r ≤ s / 4 := min_le_left _ _
  have hrε : r ≤ ε / 8 := min_le_right _ _
  have htail : ∀ᶠ n in atTop, dist (τ n) o < ε / 4 := hτ (ball_mem_nhds o (by positivity))
  obtain ⟨N, hN⟩ := eventually_atTop.mp (htail.and (hsmall r hr))
  obtain ⟨δ, hδ, hδX⟩ := hcover N
  let p := (o, y)
  let K := X ∩ closedBall p (ε / 2)
  let C := connectedComponentIn K (τ N, y)
  have hCK : C ⊆ K := connectedComponentIn_subset _ _
  have hattach {H : Set (T × Y)} (hc : IsPreconnected H) (hHK : H ⊆ K) {a : T × Y}
      (haH : a ∈ H) (haC : a ∈ C) : H ⊆ C := by
    change H ⊆ connectedComponentIn K (τ N, y)
    rw [connectedComponentIn_eq haC]
    exact hc.subset_connectedComponentIn haH hHK
  let arc (n : ℕ) := Prod.mk (τ n) '' A
  have harc (n : ℕ) : IsPreconnected (arc n) :=
    hAc.2.image _ (continuous_const.prodMk continuous_id).continuousOn
  have harcK (n : ℕ) (hn : N ≤ n) : arc n ⊆ K := by
    rintro _ ⟨v, hv, rfl⟩
    obtain ⟨i, hi⟩ := hthrough n v
    refine ⟨hsub n i hi, ?_⟩
    change max (dist (τ n) o) (dist v y) ≤ ε / 2
    have ht : dist (τ n) o < ε / 4 := (hN n hn).1
    have hv' : dist v y < ε / 4 := hAε hv
    exact max_le (by linarith) (by linarith)
  have hseams (n : ℕ) (hn : N ≤ n) : arc n ⊆ C := by
    induction n, hn using Nat.le_induction with
    | base =>
      have ha : (τ N, y) ∈ arc N := mem_image_of_mem _ hyA
      exact hattach (harc _) (harcK _ le_rfl) ha (mem_connectedComponentIn (harcK _ le_rfl ha))
    | succ n hn ih =>
      obtain ⟨i, hi⟩ := hthrough n y
      have hPK : P n i ⊆ K := by
        intro a ha
        refine ⟨hsub n i ha, ?_⟩
        have h₁ := (hN n hn).2 i a ha (τ n, y) hi
        have h₂ : dist (τ n, y) p < ε / 4 := by simpa only [dist_prod_same_right,
            p] using (hN n hn).1
        change dist a p ≤ ε / 2
        linarith [dist_triangle a (τ n, y) p]
      have hPC := hattach (hconn n i) hPK hi (ih (mem_image_of_mem _ hyA))
      obtain ⟨v, hv⟩ := htouch n i
      have hvsmall := (hN n hn).2 i (τ (n + 1), v) hv (τ n, y) hi
      have hva : v ∈ A := hsA (show dist v y < s by
        have := (le_max_right _ _).trans_lt hvsmall
        change dist v y < r at this
        linarith)
      exact hattach (harc _) (harcK _ (Nat.le_succ_of_le hn)) (mem_image_of_mem _ hva) (hPC hv)
  let V : Set X := Subtype.val ⁻¹' closure C
  refine ⟨V, ?_, ?_, ?_⟩
  · apply Metric.mem_nhds_iff.mpr
    refine ⟨min δ r, lt_min hδ hr, ?_⟩
    rintro ⟨⟨t, v⟩, hvX⟩ hv
    change dist (t, v) p < min δ r at hv
    have ht : dist t o < δ := (le_max_left _ _).trans_lt (hv.trans_le (min_le_left _ _))
    have hvr : dist v y < r := (le_max_right _ _).trans_lt (hv.trans_le (min_le_right _ _))
    change (t, v) ∈ closure C
    rcases hδX (t, v) hvX ht with hzero | ⟨n, hn, i, hi⟩
    · change t = o at hzero
      subst t
      apply mem_closure_of_tendsto (hτ.prodMk_nhds (tendsto_const_nhds (x := v)))
      exact eventually_atTop.mpr ⟨N, fun n hn ↦ hseams n hn
        (mem_image_of_mem _ (hsA (show dist v y < s by linarith)))⟩
    · have hPK : P n i ⊆ K := by
        intro a ha
        refine ⟨hsub n i ha, ?_⟩
        change dist a p ≤ ε / 2
        have h₁ := (hN n hn).2 i a ha (t, v) hi
        have h₂ := hv.trans_le (min_le_right _ _)
        linarith [dist_triangle a (t, v) p]
      obtain ⟨b, hb⟩ := htouch n i
      have hba : b ∈ A := hsA (show dist b y < s by
        have h₁ := (le_max_right _ _).trans_lt ((hN n hn).2 i (τ (n + 1), b) hb (t, v) hi)
        change dist b v < r at h₁
        linarith [dist_triangle b v y])
      have hbC := hseams (n + 1) (Nat.le_succ_of_le hn) (mem_image_of_mem _ hba)
      exact subset_closure (hattach (hconn n i) hPK hb hbC hi)
  · apply Topology.IsInducing.subtypeVal.isPreconnected_image.mp
    rw [show Subtype.val '' V = X ∩ closure C from Subtype.image_preimage_coe X (closure C)]
    exact isPreconnected_connectedComponentIn.subset_closure
      (fun a ha ↦ ⟨(hCK ha).1, subset_closure ha⟩) inter_subset_right
  · intro a ha
    apply hεU
    have hc := closure_minimal (hCK.trans inter_subset_right) isClosed_closedBall ha
    change dist a.val p ≤ ε / 2 at hc
    change dist a.val p < ε
    linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp1672

end
end _Consolidated_001

-- Source: TbeOp1672/Model.lean
section _Consolidated_002

/-!
# A cylinder assembled from winding panels

The reciprocal height intervals accumulate at the bottom circle. Across strip number `n`, each
panel moves forward by two angular mesh intervals. Its two boundary intervals have full mesh
width, and its angular slices at intermediate heights are slightly narrower.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology Filter
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1672

/-- Angular coordinate, measured in turns. -/
abbrev Angle := AddCircle (1 : ℝ)

/-- Height from the upper to the lower seam of a strip. -/
noncomputable def height (n : ℕ) (v : I) : I :=
  ⟨1 / ((n : ℝ) + 1 + v), by
    have hv := v.property.1
    exact ⟨by positivity, (div_le_one (by positivity)).2
      (by linarith [Nat.cast_nonneg (α := ℝ) n])⟩⟩

/-- The height of the upper seam of a strip. -/
noncomputable def seam (n : ℕ) : I := height n 0

/-- The lower seam of one strip is the upper seam of the next. -/
theorem height_one (n : ℕ) : height n 1 = seam (n + 1) := by
  ext
  simp only [height, Icc.coe_one, add_assoc, one_div, seam, Nat.cast_add, Nat.cast_one,
      Icc.coe_zero, add_zero]

/-- Heights in a strip decrease continuously. -/
theorem continuous_height (n : ℕ) : Continuous (height n) := by
  apply Continuous.subtype_mk
  exact continuous_const.div (continuous_const.add continuous_subtypeVal)
    (fun v ↦ ne_of_gt (by have := v.property.1; positivity))

/-- Heights distinguish all parameters in a strip. -/
theorem strictAnti_height (n : ℕ) : StrictAnti (height n) := by
  intro a b hab
  change 1 / _ < 1 / _
  apply one_div_lt_one_div_of_lt (by have := a.property.1; positivity)
  linarith [show (a : ℝ) < b from hab]

/-- The first seam is at the top of the cylinder. -/
theorem seam_zero : seam 0 = 1 := by ext; norm_num [seam, height]

/-- Successive seam heights strictly decrease. -/
theorem strictAnti_seam : StrictAnti seam := by
  apply strictAnti_nat_of_succ_lt
  intro n
  rw [← height_one]
  exact strictAnti_height n (by exact zero_lt_one : (0 : I) < 1)

/-- Strip heights tend to zero. -/
theorem tendsto_seam : Tendsto seam atTop (𝓝 0) := by
  apply tendsto_subtype_rng.mpr
  simpa only [seam, height, Icc.coe_zero, add_zero,
      one_div] using (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))

/-- Margin on each side of a panel's angular interval. -/
noncomputable def margin (v : I) : ℝ := (v : ℝ) * (1 - v) / 4

/-- Affine parametrization of the angular interval after removing its two margins. -/
noncomputable def offset (v z : I) : ℝ := margin v + (1 - 2 * margin v) * z

/-- The panel angle stays between its two grid boundaries. -/
theorem offset_bounds (v z : I) : margin v ≤ offset v z ∧ offset v z ≤ 1 - margin v := by
  have hv := v.property
  have hz := z.property
  have hm : 0 ≤ 1 - 2 * margin v := by
    dsimp only [margin]
    nlinarith [sq_nonneg ((v : ℝ) - 1 / 2)]
  exact ⟨le_add_of_nonneg_right (mul_nonneg hm hz.1), by
    dsimp only [offset]
    linarith [mul_le_mul_of_nonneg_left hz.2 hm]⟩

/-- Points of the rectangular panel indexed by an angular grid interval. -/
noncomputable def point (n : ℕ) (i : Fin (n + 1)) (q : I × I) : I × Angle :=
  (height n q.1, ((((i.val : ℝ) + 2 * q.1 + offset q.1 q.2) / ((n : ℝ) + 1) : ℝ) : Angle))

/-- Each parametrized panel is a continuous image of the square. -/
theorem continuous_point (n : ℕ) (i : Fin (n + 1)) : Continuous (point n i) := by
  apply (continuous_height n |>.comp continuous_fst).prodMk
  apply (AddCircle.continuous_mk' (1 : ℝ)).comp
  dsimp only [offset, margin]
  fun_prop

/-- The closed panel traced out by a square of parameters. -/
noncomputable def panel (n : ℕ) (i : Fin (n + 1)) : Set (I × Angle) := range (point n i)

/-- The winding space, including the whole limiting circle. -/
def spaceSet : Set (I × Angle) := {p | p.1 = 0 ∨ ∃ n i, p ∈ panel n i}

/-- Every panel is compact. -/
theorem compact_panel (n : ℕ) (i : Fin (n + 1)) : IsCompact (panel n i) :=
  isCompact_range (continuous_point n i)

/-- Every panel is connected. -/
theorem connected_panel (n : ℕ) (i : Fin (n + 1)) : IsConnected (panel n i) :=
  isConnected_range (continuous_point n i)

/-- A panel belongs to the winding space. -/
theorem panel_subset (n : ℕ) (i : Fin (n + 1)) : panel n i ⊆ spaceSet :=
  fun _ h ↦ Or.inr ⟨n, i, h⟩

/-- Every point in a panel lies between its two seams. -/
theorem panel_height {n : ℕ} {i : Fin (n + 1)} {p : I × Angle} (hp : p ∈ panel n i) :
    seam (n + 1) ≤ p.1 ∧ p.1 ≤ seam n := by
  obtain ⟨⟨v, z⟩, rfl⟩ := hp
  exact ⟨height_one n ▸ (strictAnti_height n).antitone v.property.2,
    (strictAnti_height n).antitone v.property.1⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1672

end
end _Consolidated_002

-- Source: TbeOp1672/OpenProjection.lean
section _Consolidated_003

/-!
# Openness of projection from a union of panels

A panel has product coordinates over a closed interval of heights. Panels in adjacent
intervals cover both sides of their common height. At height zero openness follows
from uniform control of the horizontal displacement of panels in the tail.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Filter Topology
local notation "I" => unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1672

private lemma choose_slab {a : ℕ → I} (ha0 : a 0 = 1) (halim : Tendsto a atTop (𝓝 0))
    {t : I} (ht : 0 < t) : ∃ n, a (n + 1) < t ∧ t ≤ a n := by
  classical
  have he : ∃ k, a k < t := (halim.eventually (Iio_mem_nhds ht)).exists
  have hh := Nat.find_spec he
  generalize hn : Nat.find he = k at hh
  cases k with
  | zero => exact (not_lt_of_ge (show t ≤ 1 from le_top) (ha0 ▸ hh)).elim
  | succ n =>
    refine ⟨n, hh, le_of_not_gt ?_⟩
    exact Nat.find_min he (hn ▸ Nat.lt_succ_self n)

private lemma open_at_positive {a : ℕ → I} (ha0 : a 0 = 1) (ha : StrictAnti a)
    (halim : Tendsto a atTop (𝓝 0)) {t : I} (ht : 0 < t) {U : Set I}
    (hu : ∀ n, t ∈ Icc (a (n + 1)) (a n) → U ∈ 𝓝[Icc (a (n + 1)) (a n)] t) :
    U ∈ 𝓝 t := by
  obtain ⟨n, hl, hr⟩ := choose_slab ha0 halim ht
  have h := hu n ⟨hl.le, hr⟩
  rcases hr.lt_or_eq with hr | rfl
  · rwa [nhdsWithin_eq_nhds.mpr (Icc_mem_nhds hl hr)] at h
  · cases n with
    | zero =>
      have hnb : Icc (a (0 + 1)) (a 0) ∈ 𝓝 (a 0) :=
        mem_of_superset (Ioi_mem_nhds hl) fun s hs => ⟨hs.le, ha0.symm ▸ le_top⟩
      rwa [nhdsWithin_eq_nhds.mpr hnb] at h
    | succ n =>
      have hr := ha (Nat.lt_succ_self n)
      have h' := hu n ⟨le_rfl, hr.le⟩
      let S := Icc (a (n + 1 + 1)) (a (n + 1)) ∪ Icc (a (n + 1)) (a n)
      have hs : S ∈ 𝓝 (a (n + 1)) := by
        apply mem_of_superset (Icc_mem_nhds hl hr)
        intro s hp
        rcases le_total s (a (n + 1)) with hs | hs
        · exact Or.inl ⟨hp.1, hs⟩
        · exact Or.inr ⟨hs, hp.2⟩
      have hm : U ∈ 𝓝[S] (a (n + 1)) := by
        rw [show S = _ ∪ _ from rfl, nhdsWithin_union]
        exact ⟨h, h'⟩
      rwa [nhdsWithin_eq_nhds.mpr hs] at hm

/-- The height projection is open for continuous rectangular panels over descending slabs,
provided each slab covers the fiber at both of its ends and angular motion tends uniformly
to zero at the bottom. -/
theorem isOpenMap_panel_projection {A : Type*} [PseudoMetricSpace A] {ι : ℕ → Type*}
    (X : Set (I × A)) (a : ℕ → I) (ha0 : a 0 = 1) (ha : StrictAnti a)
    (halim : Tendsto a atTop (𝓝 0)) (e : ∀ n, I ≃ₜ Icc (a (n + 1)) (a n))
    (point : ∀ n, ι n → I × I → I × A) (hcont : ∀ n i, Continuous (point n i))
    (hheight : ∀ n i q, (point n i q).1 = (e n q.1).val)
    (hX : ∀ n i q, point n i q ∈ X)
    (hslab : ∀ n (p : X), p.val.1 ∈ Icc (a (n + 1)) (a n) → ∃ i q, point n i q = p.val)
    (hseam : ∀ n θ, ∃ i z, (point n i (0, z)).2 = θ)
    (hsmall : ∀ ε > 0, ∀ᶠ n in atTop, ∀ i (q : I × I),
      dist (point n i q).2 (point n i (0, q.2)).2 < ε) :
    IsOpenMap (fun p : X => p.val.1) := by
  let f (p : X) := p.val.1
  intro U hU
  apply isOpen_iff_mem_nhds.mpr
  rintro _ ⟨x, hx, rfl⟩
  change f '' U ∈ 𝓝 (f x)
  by_cases h0 : f x = 0
  · obtain ⟨ε, hε, hB⟩ := Metric.isOpen_iff.mp hU x hx
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hsmall ε hε)
    have hpos : 0 < a N := lt_of_le_of_lt bot_le (ha (Nat.lt_succ_self N))
    rw [h0]
    apply mem_of_superset (inter_mem (Iio_mem_nhds hpos) (Metric.ball_mem_nhds 0 hε))
    intro t ht
    rcases eq_or_lt_of_le (show 0 ≤ t from bot_le) with h | h
    · exact ⟨x, hx, h0.trans h⟩
    obtain ⟨n, hl, hr⟩ := choose_slab ha0 halim h
    have hn : N ≤ n := by
      by_contra! hlt
      exact (ha.antitone (Nat.succ_le_of_lt hlt)).not_gt (hl.trans ht.1)
    obtain ⟨i, z, hz⟩ := hseam n x.val.2
    let s : Icc (a (n + 1)) (a n) := ⟨t, hl.le, hr⟩
    let v := (e n).symm s
    let y : X := ⟨point n i (v, z), hX ..⟩
    have hy : f y = t := (hheight ..).trans (congrArg Subtype.val ((e n).apply_symm_apply s))
    refine ⟨y, hB ?_, hy⟩
    change max (dist (f y) (f x)) (dist (point n i (v, z)).2 x.val.2) < ε
    rw [hy, h0, ← hz]
    exact max_lt ht.2 (hN n hn i (v, z))
  · apply open_at_positive ha0 ha halim (lt_of_le_of_ne bot_le (Ne.symm h0))
    intro n ht
    obtain ⟨i, q, hq⟩ := hslab n x ht
    let s : Icc (a (n + 1)) (a n) := ⟨f x, ht⟩
    let g (r : Icc (a (n + 1)) (a n)) : X :=
      ⟨point n i ((e n).symm r, q.2), hX ..⟩
    have hg : Continuous g := ((hcont n i).comp
      ((e n).symm.continuous.prodMk continuous_const)).subtype_mk _
    have hfg (r) : f (g r) = r.val :=
      (hheight ..).trans (congrArg Subtype.val ((e n).apply_symm_apply r))
    have hq₁ : e n q.1 = s := Subtype.ext ((hheight ..).symm.trans (congrArg Prod.fst hq))
    have hgx : g s = x := by
      apply Subtype.ext
      change point n i ((e n).symm s, q.2) = x.val
      rw [← hq₁, (e n).symm_apply_apply]
      exact hq
    rw [nhdsWithin_eq_map_subtypeVal ht]
    change Subtype.val ⁻¹' (f '' U) ∈ 𝓝 s
    have hr : g ⁻¹' U ∈ 𝓝 s := hg.continuousAt (hU.mem_nhds (hgx.symm ▸ hx))
    apply mem_of_superset hr
    exact fun r hr => ⟨g r, hr, hfg r⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1672

end
end _Consolidated_003

-- Source: TbeOp1672/FiniteStrips.lean
section _Consolidated_004

/-!
# Finite unions of panels

Above any positive seam height only finitely many strips occur, and these form a compact
locally connected set as a Hausdorff quotient of a finite disjoint union of squares.
This gives local connectedness at positive height. It also shows that the full space,
including its limiting circle, is closed in the compact cylinder.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set Topology TopologicalSpace Filter
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1672

private abbrev Indices (N : ℕ) := (n : Fin N) × Fin (n.val + 1)

private noncomputable def firstPanels (N : ℕ) : Set (I × Angle) := ⋃ j : Indices N, panel j.1 j.2

private theorem firstPanels_closed (N : ℕ) : IsClosed (firstPanels N) :=
  isClosed_iUnion_of_finite fun j ↦ (compact_panel j.1.val j.2).isClosed

private theorem mem_firstPanels {N : ℕ} {p : I × Angle} (hp : p ∈ spaceSet) (h : seam N < p.1) :
    p ∈ firstPanels N := by
  obtain hz | ⟨n, i, hpi⟩ := hp
  · exact (h.not_ge (hz.trans_le bot_le)).elim
  · have hn : n < N := by
      by_contra! hN
      exact h.not_ge ((panel_height hpi).2.trans (strictAnti_seam.antitone hN))
    exact mem_iUnion.mpr ⟨⟨⟨n, hn⟩, i⟩, hpi⟩

private theorem firstPanels_subset (N : ℕ) : firstPanels N ⊆ spaceSet := by
  intro p hp
  obtain ⟨j, hpi⟩ := mem_iUnion.mp hp
  exact panel_subset j.1 j.2 hpi

/-- The full winding space is compact. -/
theorem compact_spaceSet : IsCompact spaceSet := by
  apply IsClosed.isCompact
  apply isOpen_compl_iff.mp
  apply isOpen_iff_forall_mem_open.mpr
  intro p hp
  have hp₀ : (0 : I) < p.1 := lt_of_le_of_ne bot_le (fun h ↦ hp (Or.inl h.symm))
  obtain ⟨N, hN⟩ := (tendsto_seam.eventually_lt_const hp₀).exists
  let V := {q : I × Angle | seam N < q.1} ∩ (firstPanels N)ᶜ
  refine ⟨V, fun q hq hqX ↦ hq.2 (mem_firstPanels hqX hq.1), ?_, ?_⟩
  · exact (isOpen_lt continuous_const continuous_fst).inter (firstPanels_closed N).isOpen_compl
  · exact ⟨hN, fun h ↦ hp (firstPanels_subset N h)⟩

private theorem finite_union_lc (N : ℕ) :
    LocallyConnectedSpace (Subtype.val ⁻¹' firstPanels N : Set spaceSet) := by
  let : TopologicalSpace (Indices N) := ⊥
  have : DiscreteTopology (Indices N) := ⟨rfl⟩
  have : LocallyConnectedSpace I := locallyConnectedSpace_of_orderTopology
  let f (p : Indices N × (I × I)) : (Subtype.val ⁻¹' firstPanels N : Set spaceSet) :=
    ⟨⟨point p.1.1 p.1.2 p.2, panel_subset _ _ (mem_range_self _)⟩,
      mem_iUnion.mpr ⟨p.1, mem_range_self p.2⟩⟩
  have hf : Continuous f := continuous_prod_of_discrete_left.mpr fun j ↦
    ((continuous_point j.1 j.2).subtype_mk _).subtype_mk _
  have hs : Function.Surjective f := by
    rintro ⟨⟨p, hp⟩, h⟩
    obtain ⟨j, q, heq⟩ := mem_iUnion.mp (show p ∈ firstPanels N from h)
    exact ⟨(j, q), Subtype.ext (Subtype.ext heq)⟩
  exact (IsQuotientMap.of_surjective_continuous hs hf).isCoinducing.locallyConnectedSpace

/-- At positive height, the winding space has a neighborhood basis of connected subsets. -/
theorem positive_connected_nhds (p : spaceSet) (hp : 0 < p.val.1) (U : Set spaceSet)
    (hU : U ∈ 𝓝 p) : ∃ V ∈ 𝓝 p, IsPreconnected V ∧ V ⊆ U := by
  obtain ⟨N, hN⟩ := (tendsto_seam.eventually_lt_const hp).exists
  let F : Set spaceSet := Subtype.val ⁻¹' firstPanels N
  have hnF : F ∈ 𝓝 p := Filter.mem_of_superset
    ((isOpen_lt continuous_const (continuous_fst.comp continuous_subtypeVal)).mem_nhds hN)
    (fun z hz ↦ mem_firstPanels z.property hz)
  let x : F := ⟨p, mem_of_mem_nhds hnF⟩
  have hmap : map ((↑) : F → spaceSet) (𝓝 x) = 𝓝 p :=
    map_nhds_subtypeVal_eq_nhds x.property hnF
  obtain ⟨V, hV, hconn, hsub⟩ := locallyConnectedSpace_iff_connected_subsets.mp
    (finite_union_lc N) x (Subtype.val ⁻¹' U) (continuous_subtypeVal.continuousAt hU)
  refine ⟨Subtype.val '' V, hmap ▸ Filter.image_mem_map hV,
    hconn.image _ continuous_subtypeVal.continuousOn, ?_⟩
  exact image_subset_iff.mpr hsub

end TopologyByExample.OpenProblems.Solutions.TbeOp1672

end
end _Consolidated_004

-- Source: TbeOp1672/Geometry.lean
section _Consolidated_005

/-!
# Seams, angular gaps and the mesh of the winding space

The panels fill each of their boundary circles. Inside a strip the margin leaves a gap between
consecutive panels. Both the heights and the angular diameters of the panels tend to zero.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set Topology Filter
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1672

/-- Each seam point is attained by a boundary point of at least one panel of the strip. -/
theorem seam_coverage (n : ℕ) (v : I) (hv : v = 0 ∨ v = 1) (a : Angle) :
    ∃ (i : Fin (n + 1)) (z : I), (point n i (v, z)).2 = a := by
  let b : ℝ := 2 * (v : ℝ) / ((n : ℝ) + 1)
  let u := AddCircle.equivIco (1 : ℝ) 0 (a - (b : Angle))
  let r := (u : ℝ) * ((n : ℝ) + 1)
  have hn : 0 < (n : ℝ) + 1 := by positivity
  have hr : 0 ≤ r := mul_nonneg u.property.1 hn.le
  have hl : r < (n + 1 : ℕ) := by
    push_cast
    exact (mul_lt_mul_of_pos_right (by simpa using u.property.2 : (u : ℝ) < 1) hn).trans_eq
      (one_mul _)
  let i : Fin (n + 1) := ⟨⌊r⌋₊, (Nat.floor_lt hr).2 hl⟩
  let z : I := ⟨r - ⌊r⌋₊, sub_nonneg.mpr (Nat.floor_le hr), (Nat.self_sub_floor_lt_one r).le⟩
  have hoff : offset v z = (z : ℝ) := by rcases hv with rfl | rfl <;> simp [offset, margin]
  refine ⟨i, z, ?_⟩
  change ((((i.val : ℝ) + 2 * v + offset v z) / ((n : ℝ) + 1) : ℝ) : Angle) = a
  rw [hoff]
  have he : ((i.val : ℝ) + 2 * v + z) / ((n : ℝ) + 1) = (u : ℝ) + b := by
    dsimp only [i, r, z, b]
    field_simp
    ring
  rw [he, AddCircle.coe_add, show ((u : ℝ) : Angle) = a - (b : Angle) from AddCircle.coe_equivIco]
  abel

private theorem seam_pos (n : ℕ) : (0 : I) < seam n := by
  change (0 : ℝ) < 1 / ((n : ℝ) + 1 + 0)
  positivity

/-- The panels of a strip cover every point of the space between its two boundary heights. -/
theorem slab_coverage {n : ℕ} {p : I × Angle} (hp : p ∈ spaceSet)
    (hlo : seam (n + 1) ≤ p.1) (hhi : p.1 ≤ seam n) : ∃ i, p ∈ panel n i := by
  have boundary (v : I) (hv : v = 0 ∨ v = 1) (he : height n v = p.1) :
      ∃ i, p ∈ panel n i := by
    obtain ⟨i, z, hz⟩ := seam_coverage n v hv p.2
    exact ⟨i, (v, z), Prod.ext he hz⟩
  rcases hlo.eq_or_lt with he | hlo
  · exact boundary 1 (Or.inr rfl) ((height_one n).trans he)
  rcases hhi.eq_or_lt with he | hhi
  · exact boundary 0 (Or.inl rfl) he.symm
  rcases hp with he | ⟨m, i, hi⟩
  · exact False.elim (by simpa [he] using (seam_pos (n + 1)).trans hlo)
  obtain ⟨hm₁, hm₂⟩ := panel_height hi
  obtain h | rfl | h := lt_trichotomy m n
  · exact False.elim ((strictAnti_seam.antitone (Nat.succ_le_of_lt h)).not_gt (hm₁.trans_lt hhi))
  · exact ⟨i, hi⟩
  · exact False.elim ((strictAnti_seam.antitone (Nat.succ_le_of_lt h)).not_gt (hlo.trans_le hm₂))

/-- In the open part of the strip the winding angle, in units of the mesh, avoids integers
after subtracting the prescribed rotation. -/
theorem interior_angle {n : ℕ} {v : I} {a : Angle} (hv : 0 < v) (hv' : v < 1)
    (hp : (height n v, a) ∈ spaceSet) :
    ∃ k : ℤ, ∃ w : ℝ, 0 < w ∧ w < 1 ∧
      a = ((((k : ℝ) + 2 * v + w) / ((n : ℝ) + 1) : ℝ) : Angle) := by
  obtain ⟨i, ⟨u, z⟩, he⟩ := slab_coverage hp
    (height_one n ▸ (strictAnti_height n).antitone hv'.le) ((strictAnti_height n).antitone hv.le)
  obtain rfl : u = v := (strictAnti_height n).injective (congrArg Prod.fst he)
  have hmar : 0 < margin u := by
    exact div_pos (mul_pos hv (sub_pos.mpr hv')) (by norm_num)
  obtain ⟨hl, hr⟩ := offset_bounds u z
  exact ⟨i.val, offset u z, hmar.trans_le hl, by linarith, by simpa [point] using
    (congrArg Prod.snd he).symm⟩

private theorem offset_unit (v z : I) : 0 ≤ offset v z ∧ offset v z ≤ 1 := by
  have hm : 0 ≤ margin v := by
    exact div_nonneg (mul_nonneg v.property.1 (sub_nonneg.mpr v.property.2)) (by norm_num)
  obtain ⟨h, h'⟩ := offset_bounds v z
  exact ⟨hm.trans h, by linarith⟩

/-- Uniformly over their angular indices the panels of the tail have arbitrarily small diameter. -/
theorem panels_small {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ n in atTop, ∀ i, ∀ p ∈ panel n i, ∀ q ∈ panel n i, dist p q < ε := by
  have ht := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually_lt_const
    (show 0 < ε / 4 by positivity)
  filter_upwards [ht] with n hn
  intro i p hp q hq
  obtain ⟨⟨v, z⟩, rfl⟩ := hp
  obtain ⟨⟨v', z'⟩, rfl⟩ := hq
  apply max_lt
  · change |(height n v : ℝ) - (height n v' : ℝ)| < ε
    have h1 : (height n v : ℝ) ≤ (seam n : ℝ) := (strictAnti_height n).antitone v.property.1
    have h2 : (height n v' : ℝ) ≤ (seam n : ℝ) := (strictAnti_height n).antitone v'.property.1
    have hs : (seam n : ℝ) < ε / 4 := by simpa only [seam, height, Icc.coe_zero, add_zero,
        one_div] using hn
    exact abs_lt.mpr ⟨by linarith [(height n v).property.1], by linarith [(height n v').property.1]⟩
  · let f (x y : I) := ((i.val : ℝ) + 2 * x + offset x y) / ((n : ℝ) + 1)
    change dist ((f v z : ℝ) : Angle) ((f v' z' : ℝ) : Angle) < ε
    rw [dist_eq_norm, ← AddCircle.coe_sub]
    apply lt_of_le_of_lt QuotientAddGroup.norm_mk_le_norm
    change |f v z - f v' z'| < ε
    have hden : 0 < (n : ℝ) + 1 := by positivity
    have hmul := (div_lt_iff₀ hden).mp hn
    dsimp only [f]
    rw [← sub_div, abs_div, abs_of_pos hden, div_lt_iff₀ hden]
    obtain ⟨hz₀, hz₁⟩ := offset_unit v z
    obtain ⟨hz₀', hz₁'⟩ := offset_unit v' z'
    rw [abs_lt]
    constructor <;> nlinarith [v.property.1, v.property.2, v'.property.1, v'.property.2]

end TopologyByExample.OpenProblems.Solutions.TbeOp1672

end
end _Consolidated_005

-- Source: TbeOp1672/NoSection.lean
section _Consolidated_006

/-!
# The angular obstruction to a section

Lift an angular path along the real line covering of the circle. In strip number `n` the
rescaled angular displacement minus the panel drift avoids the integers in the interior.
The intermediate value theorem bounds its backward motion by one unit. Telescoping the
resulting lower bounds for the lift gives the divergent harmonic series.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set Filter Topology unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1672

private theorem endpoint_difference (f : C(I, ℝ))
    (havoids : ∀ v : I, 0 < v → v < 1 → ∀ z : ℤ, f v ≠ z) : f 0 ≤ f 1 + 1 := by
  by_contra! h
  let z : ℤ := ⌊f 1⌋ + 1
  have hz₀ : f 1 < z := by simp only [Int.cast_add, Int.cast_one, Int.lt_floor_add_one, z]
  have hz₁ : (z : ℝ) < f 0 := by
    dsimp only [z]
    push_cast
    linarith [Int.floor_le (f 1)]
  obtain ⟨v, hv, hfv⟩ :=
    intermediate_value_Icc' (f := f) (show (0 : I) ≤ 1 from bot_le) f.continuous.continuousOn
      ⟨hz₀.le, hz₁.le⟩
  have hv₀ : 0 < v := lt_of_le_of_ne hv.1 (fun he ↦ hz₁.ne (he ▸ hfv).symm)
  have hv₁ : v < 1 := lt_of_le_of_ne hv.2 (fun he ↦ hz₀.ne (he ▸ hfv))
  exact havoids v hv₀ hv₁ z hfv

/-- No continuous angular path through all heights can stay inside the winding panels. -/
theorem no_section (g : I → Angle) (hg : Continuous g)
    (hpanel : ∀ (n : ℕ) (v : I), 0 < v → v < 1 → ∃ k : ℤ, ∃ w : ℝ,
      0 < w ∧ w < 1 ∧ g (height n v) = ((((k : ℝ) + 2 * v + w) / (n + 1) : ℝ) : Angle)) :
    False := by
  obtain ⟨a, ha⟩ := QuotientAddGroup.mk_surjective (g 0)
  obtain ⟨A, hA, -⟩ := (AddCircle.isCoveringMap_coe (1 : ℝ)).exists_path_lifts
    (⟨g, hg⟩ : C(I, AddCircle (1 : ℝ))) a ha.symm
  let z (n : ℕ) := A (height n 0)
  have hdiff (n : ℕ) : z n + 1 / (n + 1 : ℝ) ≤ z (n + 1) := by
    let F : C(I, ℝ) := ⟨fun v ↦ ((n : ℝ) + 1) * A (height n v) - 2 * v,
      (continuous_const.mul (A.continuous.comp (continuous_height n))).sub
        (continuous_const.mul continuous_subtypeVal)⟩
    -- Each open panel lies strictly between two consecutive lifted integer boundaries.
    have h := endpoint_difference F (by
      intro v hv₀ hv₁ m hm
      obtain ⟨k, w, hw₀, hw₁, hge⟩ := hpanel n v hv₀ hv₁
      have hp := (congrFun hA (height n v)).trans hge
      obtain ⟨j, hj⟩ := AddSubgroup.mem_zmultiples_iff.mp (QuotientAddGroup.eq_iff_sub_mem.mp hp)
      have hh : (j : ℝ) = A (height n v) - ((k : ℝ) + 2 * v + w) / (n + 1) := by
        simpa only [Function.comp_apply, zsmul_eq_mul, mul_one] using hj
      have hn : (n : ℝ) + 1 ≠ 0 := by positivity
      field_simp [hn] at hh
      have hw : w = ((m - k - (n + 1 : ℤ) * j : ℤ) : ℝ) := by
        dsimp only [ContinuousMap.coe_mk, F] at hm
        push_cast
        linarith only [hh, hm, mul_comm (A (height n v)) (n + 1 : ℝ),
          mul_comm (j : ℝ) (n + 1 : ℝ)]
      rw [hw] at hw₀ hw₁
      have hp₀ : (0 : ℤ) < m - k - (n + 1 : ℤ) * j := by exact_mod_cast hw₀
      have hp₁ : m - k - (n + 1 : ℤ) * j < 1 := by exact_mod_cast hw₁
      omega)
    change ((n : ℝ) + 1) * z n - 2 * (0 : I) ≤
      ((n : ℝ) + 1) * A (height n 1) - 2 * (1 : I) + 1 at h
    rw [height_one] at h
    change ((n : ℝ) + 1) * z n - 2 * 0 ≤ ((n : ℝ) + 1) * z (n + 1) - 2 * 1 + 1 at h
    have hn : (0 : ℝ) < (n : ℝ) + 1 := by positivity
    rw [add_comm, ← le_sub_iff_add_le, div_le_iff₀ hn]
    nlinarith only [h]
  -- At least one mesh interval is gained from each upper seam to the next.
  have hsum (n : ℕ) : z 0 + ∑ i ∈ Finset.range n, (1 / (i + 1) : ℝ) ≤ z n := by
    induction n with
    | zero => simp only [Finset.range_zero, one_div, Finset.sum_empty, add_zero, Std.le_refl]
    | succ n ih =>
      rw [Finset.sum_range_succ, ← add_assoc]
      exact (add_le_add_left ih _).trans (hdiff n)
  obtain ⟨x, -, hx⟩ := isCompact_univ.exists_isMaxOn
    (s := (univ : Set I)) univ_nonempty A.continuous.continuousOn
  obtain ⟨n, hn⟩ := (tendsto_atTop.1 Real.tendsto_sum_range_one_div_nat_succ_atTop
    (A x - z 0 + 1)).exists
  have hle : z n ≤ A x := isMaxOn_iff.mp hx _ (mem_univ _)
  linarith [hsum n]

end TopologyByExample.OpenProblems.Solutions.TbeOp1672

end
end _Consolidated_006

-- Source: TbeOp1672/Bottom.lean
section _Consolidated_007

/-!
# The bottom circle of the winding space

The small-panel neighborhood theorem supplies connected neighborhoods on the limiting
circle. All seam circles and panels lie in one component, whose closure contains the
bottom circle as well.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1672

private theorem hits_upper (n : ℕ) (a : Angle) : ∃ i, (seam n, a) ∈ panel n i := by
  obtain ⟨i, z, hz⟩ := seam_coverage n 0 (Or.inl rfl) a
  exact ⟨i, (0, z), Prod.ext rfl hz⟩

private theorem hits_lower (n : ℕ) (i : Fin (n + 1)) : ∃ a, (seam (n + 1), a) ∈ panel n i :=
  ⟨_, (1, 0), Prod.ext (height_one n) rfl⟩

private theorem low_points (N : ℕ) : ∃ δ > 0, ∀ z ∈ spaceSet, dist z.1 (0 : I) < δ →
    z.1 = 0 ∨ ∃ n ≥ N, ∃ i, z ∈ panel n i := by
  refine ⟨(seam N : ℝ), ?_, ?_⟩
  · change 0 < 1 / ((N : ℝ) + 1 + 0)
    positivity
  · intro z hz ht
    rcases hz with hz | ⟨n, i, hzi⟩
    · exact Or.inl hz
    · refine Or.inr ⟨n, ?_, i, hzi⟩
      change |(z.1 : ℝ) - 0| < (seam N : ℝ) at ht
      rw [sub_zero, abs_of_nonneg z.1.property.1] at ht
      by_contra! hn
      have hl : seam N ≤ z.1 :=
        (strictAnti_seam.antitone (Nat.succ_le_of_lt hn)).trans (panel_height hzi).1
      exact ht.not_ge hl

/-- A boundary point in the limiting circle has connected neighborhoods of arbitrarily
small radius in the winding space. -/
theorem bottom_nhds (z : spaceSet) (hz : z.val.1 = 0) (U : Set spaceSet) (hU : U ∈ 𝓝 z) :
    ∃ V ∈ 𝓝 z, IsPreconnected V ∧ V ⊆ U := by
  let : LocallyConnectedSpace Angle :=
    (QuotientAddGroup.isOpenQuotientMap_mk (N := AddSubgroup.zmultiples (1 : ℝ))).isQuotientMap
      |>.isCoinducing.locallyConnectedSpace
  exact bottom_connected_nhds tendsto_seam panel panel_subset (fun n i ↦ (connected_panel n i).2)
    hits_upper hits_lower (fun r hr ↦ panels_small hr) low_points z hz U hU

/-- The entire winding space is connected. -/
theorem connected_spaceSet : IsConnected spaceSet := by
  let C := connectedComponentIn spaceSet (seam 0, 0)
  have hCX : C ⊆ spaceSet := connectedComponentIn_subset _ _
  have hattach {H : Set (I × Angle)} (hH : IsPreconnected H) (hHX : H ⊆ spaceSet)
      {a : I × Angle} (ha : a ∈ H) (hc : a ∈ C) : H ⊆ C := by
    change H ⊆ connectedComponentIn spaceSet _
    rw [connectedComponentIn_eq hc]
    exact hH.subset_connectedComponentIn ha hHX
  let arc (n : ℕ) := range (Prod.mk (seam n) : Angle → I × Angle)
  have hseamX (n : ℕ) : arc n ⊆ spaceSet := by
    rintro _ ⟨a, rfl⟩
    obtain ⟨i, hi⟩ := hits_upper n a
    exact panel_subset n i hi
  have harc (n : ℕ) : IsPreconnected (arc n) :=
    isPreconnected_range (continuous_const.prodMk continuous_id)
  have hseams (n : ℕ) : arc n ⊆ C := by
    induction n with
    | zero =>
      exact hattach (harc 0) (hseamX 0) (mem_range_self (0 : Angle))
        (mem_connectedComponentIn (hseamX 0 (mem_range_self (0 : Angle))))
    | succ n ih =>
      obtain ⟨i, hi⟩ := hits_upper n 0
      have hP := hattach (connected_panel n i).2 (panel_subset n i) hi 
        (ih (mem_range_self (0 : Angle)))
      obtain ⟨a, ha⟩ := hits_lower n i
      exact hattach (harc _) (hseamX _) (mem_range_self a) (hP ha)
  refine ⟨⟨(0, 0), Or.inl rfl⟩, isPreconnected_connectedComponentIn.subset_closure hCX ?_⟩
  rintro ⟨t, a⟩ (hzero | ⟨n, i, hi⟩)
  · change t = 0 at hzero
    subst t
    exact mem_closure_of_tendsto (tendsto_seam.prodMk_nhds (tendsto_const_nhds (x := a)))
      (Eventually.of_forall fun n ↦ hseams n (mem_range_self a))
  · obtain ⟨b, hb⟩ := hits_lower n i
    exact subset_closure (hattach (connected_panel n i).2 (panel_subset n i) hb
      (hseams (n + 1) (mem_range_self b)) hi)

end TopologyByExample.OpenProblems.Solutions.TbeOp1672

end
end _Consolidated_007

-- Source: TbeOp1672/OpenMap.lean
section _Consolidated_008

/-!
# The height map on the winding compactum

The reciprocal height parametrizes each closed strip by a homeomorphism. Coverage of the
seams and the shrinking diameters of the panels yield openness of the height map.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1672

private noncomputable def heightHomeo (n : ℕ) : I ≃ₜ Icc (seam (n + 1)) (seam n) := by
  let f (v : I) : Icc (seam (n + 1)) (seam n) :=
    ⟨height n v, height_one n ▸ (strictAnti_height n).antitone v.property.2,
      (strictAnti_height n).antitone v.property.1⟩
  have hc : Continuous f := (continuous_height n).subtype_mk _
  have hinj : Function.Injective f := fun _ _ h =>
    (strictAnti_height n).injective (congrArg Subtype.val h)
  have hsur : Function.Surjective f := by
    intro t
    have ht : t.val ∈ Icc (height n 1) (height n 0) := by
      rw [height_one]
      exact t.property
    obtain ⟨v, _, hv⟩ := intermediate_value_Icc' (show (0 : I) ≤ 1 from zero_le_one)
      (continuous_height n).continuousOn ht
    exact ⟨v, Subtype.ext hv⟩
  exact (Equiv.ofBijective f ⟨hinj, hsur⟩).toHomeomorphOfContinuousClosed hc hc.isClosedMap

/-- The projection onto height is open on the winding space. -/
theorem isOpenMap_height_projection :
    IsOpenMap (fun p : spaceSet => p.val.1) := by
  apply isOpenMap_panel_projection spaceSet seam seam_zero strictAnti_seam tendsto_seam
    heightHomeo point continuous_point (fun _ _ _ => rfl)
    (fun n i q => panel_subset n i (mem_range_self q))
  · intro n p hp
    exact slab_coverage p.prop hp.1 hp.2
  · intro n θ
    exact seam_coverage n 0 (Or.inl rfl) θ
  · intro ε hε
    filter_upwards [panels_small hε] with n hn i q
    exact (le_max_right _ _).trans_lt (hn i _ (mem_range_self q) _ (mem_range_self (0, q.2)))

end TopologyByExample.OpenProblems.Solutions.TbeOp1672

end
end _Consolidated_008

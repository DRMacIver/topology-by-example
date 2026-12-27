/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PseudoArcNotPseudoContractible
import TopologyByExample.Theorems.TinyBundle047

/-!
# Folding the pseudo-arc over a prescribed subcontinuum

The fold used for Illanes' obstruction to pseudo-contractions can be made
at an arbitrarily small prescribed location. A chart on the whole space
is rescaled to be onto the unit interval on a subcontinuum whose chosen
extremal points stay a definite distance apart. The untruncated rescaling
controls nearby chart values on the whole space, including points mapped
outside the unit interval.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.PseudoArcConstruction

open PseudoArcPseudoContraction

/-- A folded interval chart over a subcontinuum in a prescribed region.
The chart has mesh below δ on a band of width five times the fold
parameter. Its chosen extremal points are more than 3η apart. -/
structure LocalFold (B : Set Space) (δ η : ℝ) where
  /-- Subcontinuum carrying the whole fold. -/
  K : Set Space
  sub : K ⊆ B
  compact : IsCompact K
  conn : IsConnected K
  /-- Left endpoint in the chart. -/
  p : K
  /-- Right endpoint in the chart. -/
  q : K
  /-- Unfolded chart. -/
  u : Space → ℝ
  /-- Folded chart. -/
  v : Space → ℝ
  hu : Continuous u
  hv : Continuous v
  /-- Width of the end regions. -/
  a : ℝ
  ha : 0 < a
  ha' : a < 1 - a
  interval : ∀ x ∈ K, u x ∈ Icc (0 : ℝ) 1
  vp : v p = 0
  vq : v q = 3 - 4 * a
  arms : ∀ x, Arm a (u x) (v x)
  up : u p = 0
  uq : u q = 1
  far : 3 * η < dist p.val q.val
  near : ∀ x y, |u x - u y| ≤ 5 * a → dist x y < δ

namespace LocalFold

variable {B : Set Space} {δ η : ℝ}

private theorem truncate (hk : IsCompact B) (hc : IsPreconnected B)
    {p z : Space} (hp : p ∈ B) (hz : z ∈ B) {w : Space → ℝ} (hw : Continuous w)
    (hpz : w p ≤ w z) :
    ∃ K : Set Space, K ⊆ B ∧ IsCompact K ∧ IsConnected K ∧ p ∈ K ∧
      (∀ x ∈ K, w x ≤ w z) ∧ ∃ q ∈ K, w q = w z := by
  let U := {x | w z < w x}
  by_cases h : (B ∩ U).Nonempty
  · have hD := hk.isClosed.sdiff (show IsOpen U from isOpen_lt continuous_const hw)
    have hp' : p ∈ B \ U := ⟨hp, hpz.not_gt⟩
    obtain ⟨q, hq, hq'⟩ :=
      MillerTheory.connectedComponentIn_diff_inter_closure_nonempty_of_compact_diff
        hc hD.isCompact h hp'
    let K := connectedComponentIn (B \ U) p
    have hK : K ⊆ B \ U := connectedComponentIn_subset _ _
    have hqz : w z ≤ w q :=
      closure_minimal (s := U) (t := {x | w z ≤ w x}) (fun x hx => (show w z < w x from hx).le)
        (isClosed_le continuous_const hw) hq'
    exact ⟨K, fun _ hx => (hK hx).1,
      (isClosed_connectedComponentIn_of_isClosed hD p).isCompact,
      ⟨⟨p, mem_connectedComponentIn hp'⟩, isPreconnected_connectedComponentIn⟩,
      mem_connectedComponentIn hp', fun _ hx => le_of_not_gt (hK hx).2,
      q, hq, le_antisymm (le_of_not_gt (hK hq).2) hqz⟩
  · exact ⟨B, Subset.rfl, hk, ⟨⟨p, hp⟩, hc⟩, hp,
      fun x hx => le_of_not_gt fun h' => h ⟨x, hx, h'⟩, z, hz, rfl⟩

private theorem oriented_chart {s t : Space} (hd : δ < dist s t) (hδ : 0 < δ) :
    ∃ (w : Space → ℝ) (e : ℝ), Continuous w ∧ w s < w t ∧ 0 < e ∧ e < 1 - e ∧
      (∀ x, w x ∈ Icc (0 : ℝ) 1) ∧ (∀ x y, |w x - w y| ≤ 4 * e → dist x y < δ) := by
  obtain ⟨w, e, hw, -, -, he, he', hi, hn, -⟩ := fine hδ
  have h : w s ≠ w t :=
    fun h => hd.not_gt (hn s t (by rw [h, sub_self, abs_zero]; positivity))
  rcases lt_or_gt_of_ne h with h | h
  · exact ⟨w, e, hw, h, he, he', hi, hn⟩
  refine ⟨fun x => 1 - w x, e, continuous_const.sub hw, by linarith, he, he', ?_, ?_⟩
  · intro x
    exact ⟨sub_nonneg.mpr (hi x).2, sub_le_self _ (hi x).1⟩
  · intro x y hxy
    apply hn
    rwa [abs_sub_comm, sub_sub_sub_cancel_left] at hxy

/-- The fold can be placed with each end arbitrarily close to a prescribed
point, given two points separated by more than the sum of the required
endpoint separation and the two tolerances. -/
theorem exists_near (hk : IsCompact B) (hc : IsPreconnected B)
    {s t : Space} (hs : s ∈ B) (ht : t ∈ B) (hd : 3 * η + 2 * δ < dist s t)
    (hδ : 0 < δ) (hle : δ ≤ η) :
    ∃ L : LocalFold B δ η, dist L.p.val s < δ ∧ dist L.q.val t < δ := by
  obtain ⟨w, e, hw, hwst, he, he', hi, hn⟩ := oriented_chart
    (show δ < dist s t by linarith) hδ
  obtain ⟨A, hab, hca, hco, hsa, hmax, q, hq, hqt⟩ :=
    truncate hk hc hs ht hw hwst.le
  obtain ⟨K, hka, hck, hconn, hqk, hmin, p, hpk, hp'⟩ :=
    truncate hca hco.2 hq hsa hw.neg (neg_le_neg (hwst.le.trans hqt.ge))
  have hps : w p = w s := neg_injective hp'
  have hleft : dist p s < δ := hn p s (by rw [hps, sub_self, abs_zero]; positivity)
  have hright : dist q t < δ := hn q t (by rw [hqt, sub_self, abs_zero]; positivity)
  have hpq : 3 * η < dist p q := by
    linarith [dist_triangle s p t, dist_triangle p q t, dist_comm s p]
  let r := w t - w s
  have hr : 0 < r := sub_pos.mpr hwst
  have hr' : r ≤ 1 := sub_le_self _ (hi s).1 |>.trans (hi t).2
  let u : Space → ℝ := fun x => (w x - w s) / r
  have hu : Continuous u := (hw.sub continuous_const).div_const _
  have hup : u p = 0 := by simp [u, hps]
  have huq : u q = 1 := by simpa [u, hqt, r] using div_self hr.ne'
  have huK (x) (hx : x ∈ K) : u x ∈ Icc (0 : ℝ) 1 :=
    ⟨div_nonneg (sub_nonneg.mpr (neg_le_neg_iff.mp (hmin x hx))) hr.le,
      (div_le_one hr).2 (sub_le_sub (hmax x (hka hx)) le_rfl)⟩
  let a := e / 2
  have ha : 0 < a := half_pos he
  have ha' : a < 1 - a := by unfold a; linarith
  obtain ⟨v, hv, hvp, hvq, hv'⟩ := fold u hu hup huq a ha ha'
  refine ⟨⟨K, hka.trans hab, hck, hconn, ⟨p, hpk⟩, ⟨q, hqk⟩, u, v, hu, hv, a, ha, ha',
    huK, hvp, hvq, hv', hup, huq, hpq, fun x y h => hn x y ?_⟩, hleft, hright⟩
  have heq : w x - w y = (u x - u y) * r := by
    unfold u
    rw [← sub_div, div_mul_cancel₀ _ hr.ne']
    ring
  rw [heq, abs_mul, abs_of_pos hr]
  refine (mul_le_of_le_one_right (abs_nonneg _) hr').trans ?_
  unfold a at h
  linarith

/-- Any sufficiently large compact connected set contains a subcontinuum
carrying a local fold at the required scale. -/
theorem exists_of_dist (hk : IsCompact B) (hc : IsPreconnected B)
    {s t : Space} (hs : s ∈ B) (ht : t ∈ B) (hd : 8 * η < dist s t)
    (hδ : 0 < δ) (hle : δ ≤ η) : Nonempty (LocalFold B δ η) := by
  obtain ⟨L, -, -⟩ := exists_near hk hc hs ht (η := η) (by linarith) hδ hle
  exact ⟨L⟩

variable (L : LocalFold B δ η)

/-- The diamond boundary consists of pairs with nearby chart values. -/
theorem diamond_le (x y : L.K)
    (h : |L.v x - (1 - L.a)| + |L.v y - (2 - 3 * L.a)| = 1 - 2 * L.a) :
    |L.u x - L.u y| ≤ 4 * L.a := by
  classical
  let j (z : Space) : Space := if z ∈ L.K then z else L.p
  have hj (z) : j z ∈ L.K := by
    unfold j
    split
    · assumption
    exact L.p.property
  have hx : j x = x := ite_eq_left x.property
  have hy : j y = y := ite_eq_left y.property
  have hd := diamond (u := fun z => L.u (j z)) (v := fun z => L.v (j z)) L.ha
    (fun z => L.interval _ (hj z)) (fun z => L.arms _) x y (by rwa [hx, hy])
  rwa [hx, hy] at hd

/-- The second turning level has a single unfolded chart value. -/
theorem level {y : Space} (hy : L.v y = 2 - 3 * L.a) : L.u y = L.a := by
  have := L.ha'
  rcases L.arms y with ⟨h, h'⟩ | h | ⟨h, h'⟩ <;> linarith

/-- The second turning level lies close to the left endpoint. -/
theorem near_left {y : Space} (hy : L.v y = 2 - 3 * L.a) : dist y L.p.val < δ := by
  apply L.near
  rw [L.level hy, L.up, sub_zero, abs_of_pos L.ha]
  linarith [L.ha]

/-- Hitting both turning levels requires two well-separated points. -/
theorem separate (hle : δ ≤ η) {x y : Space}
    (hx : L.v x = 1 - L.a) (hy : L.v y = 2 - 3 * L.a) : η < dist x y := by
  have hux := (center L.ha' L.arms hx hy).1
  have hxq : dist x L.q.val < δ := by
    apply L.near
    rw [hux, L.uq, abs_le]
    constructor <;> linarith [L.ha]
  linarith [L.far, L.near_left hy, dist_triangle L.p.val y L.q.val,
    dist_triangle y x L.q.val, dist_comm y L.p.val, dist_comm y x]

end LocalFold

end TopologyByExample.PseudoArcConstruction

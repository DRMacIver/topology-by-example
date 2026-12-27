/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Convex.PathConnected
public import Mathlib.Analysis.Normed.Module.Convex
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Order.IntermediateValue
public import TopologyByExample.Spaces.Minc.Tube
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# Local connectedness at the limiting segment

At small positive heights the two obstacles are tiny and lie very near
the horizontal axis of that level. A detour around them yields short
polygonal paths to the limiting segment.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Minc

/-! ## Small connections at the limiting segment

To reach the limiting segment it suffices to move above or below both
square holes in the horizontal plane. Then one can descend straight to
height zero, where there is no further obstruction.
-/

section

open Set Function Filter Topology

open Channel

/-- The endpoints belong to a connected subset of U. -/
def Link (U : Set Point) (p q : Point) :=
  ∃ L ⊆ U, p ∈ L ∧ q ∈ L ∧ IsPreconnected L

theorem Link.trans {U : Set Point} {p q r : Point} (h : Link U p q) (k : Link U q r) :
    Link U p r := by
  obtain ⟨P, hp, ha, hb, hc⟩ := h
  obtain ⟨Q, hq, hd, he, hf⟩ := k
  exact ⟨P ∪ Q, union_subset hp hq, Or.inl ha, Or.inr he, hc.union q hb hd hf⟩

theorem link_line {U : Set Point} (f : ℝ → Point) (hf : Continuous f) {a b : ℝ}
    (h : ∀ t ∈ uIcc a b, f t ∈ U) : Link U (f a) (f b) :=
  ⟨f '' uIcc a b, image_subset_iff.mpr (fun _ e ↦ h _ e), mem_image_of_mem f left_mem_uIcc,
    mem_image_of_mem f right_mem_uIcc, isPreconnected_uIcc.image f hf.continuousOn⟩

/-- Parameters for the small box around a point of the limiting segment. -/
structure Zone where
  /-- Abscissa of the point. -/
  a : ℝ
  /-- It lies on the segment. -/
  bound : |a| ≤ 1
  /-- Height bound. -/
  d : ℝ
  /-- The neighborhood has positive width. -/
  pos : 0 < d
  /-- A convenient bound for staying in the ambient box. -/
  small : d ≤ 1

namespace Zone

variable (Z : Zone) {x y z : ℝ}

/-- The centre on the limiting segment. -/
def origin : Point := (Z.a, 0, 0)

/-- The working neighborhood. -/
def region : Set Point :=
  {p | p ∈ K ∧ |p.1 - Z.a| ≤ 2 * Z.d ∧ |p.2.1| ≤ 2 * Z.d ∧ |ht p| ≤ Z.d}

theorem size (hx : |x - Z.a| ≤ 2 * Z.d) (hy : |y| ≤ 2 * Z.d) (hz : |z| ≤ Z.d) :
    (x, y, z) ∈ box := by
  rw [box_coords]
  change |x| ≤ 3 ∧ |y| ≤ 3 ∧ |z| ≤ 3
  exact ⟨by linarith [abs_sub_abs_le_abs_sub x Z.a, Z.bound, Z.small],
    by linarith [Z.small], by linarith [Z.small]⟩

theorem region_mem (hx : |x - Z.a| ≤ 2 * Z.d) (hy : |y| ≤ 2 * Z.d) (hz : |z| ≤ Z.d)
    (h : ∀ c : Channel, (x, y, z) ∉ c.hole) : (x, y, z) ∈ Z.region :=
  ⟨⟨Z.size hx hy hz, h⟩, hx, hy, hz⟩

theorem plane_mem (hx : |x - Z.a| ≤ 2 * Z.d) (hy : |y| ≤ 2 * Z.d) : (x, y, 0) ∈ Z.region :=
  Z.region_mem hx hy ((abs_zero (α := ℝ)).le.trans Z.pos.le) fun _ h ↦ lt_irrefl 0 h.1

theorem between {x y t b d : ℝ} (hx : |x - b| ≤ d) (hy : |y - b| ≤ d) (h : t ∈ uIcc x y) :
    |t - b| ≤ d := by
  rw [abs_le] at *
  rcases mem_uIcc.mp h with ⟨h, k⟩ | ⟨h, k⟩ <;> constructor <;> linarith

theorem between_abs {x y t d : ℝ} (hx : |x| ≤ d) (hy : |y| ≤ d) (h : t ∈ uIcc x y) :
    |t| ≤ d := abs_le.mpr (uIcc_subset_Icc (abs_le.mp hx) (abs_le.mp hy) h)

theorem to_origin (hx : |x - Z.a| ≤ 2 * Z.d) (hy : |y| ≤ 2 * Z.d) :
    Link Z.region (x, y, 0) Z.origin := by
  have e : |(0 : ℝ)| ≤ 2 * Z.d := by rw [abs_zero]; linarith [Z.pos]
  have h := link_line (U := Z.region) (fun t ↦ (x, t, 0))
    (by fun_prop) (a := y) (b := 0) (fun _ ht ↦ Z.plane_mem hx (between_abs hy e ht))
  exact h.trans (link_line (U := Z.region) (fun t ↦ (t, 0, 0)) (by fun_prop) (a := x) (b := Z.a)
    (fun _ ht ↦ Z.plane_mem (between hx (by simpa using e : |Z.a - Z.a| ≤ 2 * Z.d) ht) e))

theorem down (hx : |x - Z.a| ≤ 2 * Z.d) (hy : |y| ≤ 2 * Z.d) (hz : |z| ≤ Z.d)
    (he : z ≤ 0 ∨ |y| = 2 * Z.d) : Link Z.region (x, y, z) Z.origin := by
  suffices h : ∀ t ∈ uIcc z 0, (x, y, t) ∈ Z.region from
    (link_line _ (by fun_prop) h).trans (Z.to_origin hx hy)
  intro t ht'
  have ht := between_abs hz ((abs_zero (α := ℝ)).le.trans Z.pos.le) ht'
  refine Z.region_mem hx hy ht fun c hc ↦ ?_
  have hpos : 0 < t := hc.1
  rcases he with he | he
  · rw [uIcc_of_le he] at ht'
    exact hpos.not_ge ht'.2
  have e := (abs_sub_abs_le_abs_sub y (c.center t).2).trans (offset_y.trans_lt hc.2.2).le
  change |y| - |(c.center t).2| ≤ scale t / 16 at e
  linarith [c.y_le hpos, (show scale t ≤ t from min_le_left _ _), (abs_le.mp ht).2]

end Zone

end

/-! ## Going around the deleted squares

Unless both squares obstruct the vertical line, choose the direction
moving away from the one possible obstruction. When both obstruct the
line, the horizontal line through the point is clear.
-/

section

open Set Function Filter Topology

open Channel

namespace Zone

variable (Z : Zone) {x y z : ℝ} {c : Channel}

/-- The vertical line meets the open square centred on this axis. -/
def blocks (c : Channel) (x z : ℝ) := |x - (c.center z).1| < rad z

theorem blocked_y (hk : (x, y, z) ∈ K) (hz : 0 < z) (hz' : z < 1)
    (hb : blocks c x z) : rad z ≤ |y - (c.center z).2| := by
  by_contra! hn
  exact hk.2 c ⟨hz, hz'.trans_le c.top_ge, max_lt hb hn⟩

theorem choose_sign (hy : |y| ≤ 2 * Z.d) (b : ℝ) :
    ∃ s, |s| = 2 * Z.d ∧ ∀ t ∈ uIcc y s, |y - b| ≤ |t - b| := by
  by_cases h : b ≤ y
  · refine ⟨2 * Z.d, abs_of_nonneg (by linarith [Z.pos]), ?_⟩
    rw [uIcc_of_le (abs_le.mp hy).2]
    intro t ht
    rw [abs_of_nonneg (sub_nonneg.mpr h), abs_of_nonneg (sub_nonneg.mpr (h.trans ht.1))]
    exact sub_le_sub ht.1 le_rfl
  refine ⟨-(2 * Z.d), by rw [abs_neg, abs_of_nonneg (by linarith [Z.pos] : 0 ≤ 2 * Z.d)], ?_⟩
  rw [uIcc_of_ge (abs_le.mp hy).1]
  intro t ht
  have e := le_of_not_ge h
  rw [abs_of_nonpos (sub_nonpos.mpr e), abs_of_nonpos (sub_nonpos.mpr (ht.2.trans e))]
  linarith [ht.2]

theorem one_clear (hx : |x - Z.a| ≤ 2 * Z.d) (hy : |y| ≤ 2 * Z.d)
    (hz : 0 < z) (hz' : z < Z.d) (hk : (x, y, z) ∈ K)
    (c : Channel) (h : ∀ d, d ≠ c → ¬ blocks d x z) :
    Link Z.region (x, y, z) Z.origin := by
  have ez := (abs_of_pos hz).le.trans hz'.le
  obtain ⟨s, hs, he⟩ := Z.choose_sign hy (c.center z).2
  suffices ∀ t ∈ uIcc y s, (x, t, z) ∈ Z.region from
    (link_line _ (by fun_prop) this).trans (Z.down hx hs.le ez (Or.inr hs))
  intro t ht'
  refine Z.region_mem hx (between_abs hy hs.le ht') ez fun d hd ↦ ?_
  have hblock : blocks d x z := offset_x.trans_lt hd.2.2
  have eq : d = c := Classical.byContradiction fun hn ↦ h d hn hblock
  subst d
  exact (blocked_y hk hz (hz'.trans_le Z.small) hblock).not_gt
    ((he _ ht').trans_lt (offset_y.trans_lt hd.2.2))

theorem shift_free (hz : 0 < z) (hz' : z < Z.d) (h : blocks c x z) :
    ¬ blocks c (x + Z.d) z := by
  intro k
  unfold blocks rad at *
  linarith [(abs_lt.mp h).1, (abs_lt.mp k).2, (show scale z ≤ z from min_le_left _ _)]

theorem join (hx : |x - Z.a| < Z.d) (hy : |y| < Z.d) (hz' : |z| < Z.d)
    (hk : (x, y, z) ∈ K) : Link Z.region (x, y, z) Z.origin := by
  have ex := hx.le.trans (by linarith [Z.pos] : Z.d ≤ 2 * Z.d)
  have ey := hy.le.trans (by linarith [Z.pos] : Z.d ≤ 2 * Z.d)
  by_cases hz : 0 < z
  · have e := (abs_lt.mp hz').2
    by_cases hb : ∀ c, blocks c x z
    · have hx' : |x + Z.d - Z.a| ≤ 2 * Z.d := by
        obtain ⟨a, b⟩ := abs_lt.mp hx
        rw [abs_le]
        constructor <;> linarith [Z.pos]
      have h (t) (ht' : t ∈ uIcc x (x + Z.d)) : (t, y, z) ∈ Z.region := by
        refine Z.region_mem (between ex hx' ht') ey hz'.le fun c hc ↦ ?_
        exact (blocked_y hk hz (e.trans_le Z.small) (hb c)).not_gt (offset_y.trans_lt hc.2.2)
      refine (link_line _ (by fun_prop) h).trans
        (Z.one_clear hx' ey hz e (h _ right_mem_uIcc).1 inner ?_)
      exact fun d _ ↦ Z.shift_free hz e (hb d)
    push Not at hb
    obtain ⟨c, hc⟩ := hb
    cases c
    · apply Z.one_clear ex ey hz e hk outer
      intro d hd
      cases d
      · exact hc
      exact (hd rfl).elim
    apply Z.one_clear ex ey hz e hk inner
    intro d hd
    cases d
    · exact (hd rfl).elim
    exact hc
  exact Z.down ex ey hz'.le (Or.inl (le_of_not_gt hz))

end Zone

end

/-! ## Local connectedness of the separator

Use the small connections at the exceptional segment and the
neighborhood retractions on its complement.
-/

section

open Set Function Filter Topology

open Metric

theorem box_convex : Convex ℝ box := by
  simpa only [box, closedBall, dist_zero_right] using convex_closedBall (0 : Point) 3

theorem RetractsAt.links {p : Point} (h : RetractsAt p) (hp : p ∈ K) {ε : ℝ} (he : 0 < ε) :
    ∃ δ > 0, ∀ q ∈ K, dist q p < δ → Link (K ∩ ball p ε) q p := by
  obtain ⟨r, U, hu, hc, hm, hf⟩ := h
  have rp : r p = p := hf ⟨hp, mem_of_mem_nhds hu⟩
  have hpre : r ⁻¹' ball p ε ∈ 𝓝 p :=
    (hc.continuousAt hu).preimage_mem_nhds (by rw [rp]; exact ball_mem_nhds _ he)
  obtain ⟨δ, hd, hv⟩ := Metric.mem_nhds_iff.mp (inter_mem hu hpre)
  let W := box ∩ ball p δ
  have e : W ⊆ box ∩ U := fun _ h ↦ ⟨h.1, (hv h.2).1⟩
  refine ⟨δ, hd, fun q hq hdist ↦ ⟨r '' W, ?_, ?_, ?_, ?_⟩⟩
  · rintro _ ⟨x, hx, rfl⟩
    exact ⟨hm (e hx), (hv hx.2).2⟩
  · exact ⟨q, ⟨hq.1, hdist⟩, hf ⟨hq, (hv hdist).1⟩⟩
  · exact ⟨p, ⟨hp.1, mem_ball_self hd⟩, rp⟩
  exact (box_convex.inter (convex_ball _ _)).isPreconnected.image _
    (hc.mono (e.trans inter_subset_right))

theorem Zone.small_links (Z : Zone) {ε : ℝ} (he : 2 * Z.d < ε)
    (q : Point) (hq : q ∈ K) (h : dist q Z.origin < Z.d) :
    Link (K ∩ ball Z.origin ε) q Z.origin := by
  rcases q with ⟨x, y, z⟩
  simp only [origin, Prod.dist_eq, Real.dist_eq, max_lt_iff, sub_zero] at h
  obtain ⟨L, hl, ha, hb, hc⟩ := Z.join h.1 h.2.1 h.2.2 hq
  refine ⟨L, ?_, ha, hb, hc⟩
  intro w hw
  obtain ⟨hk, hx, hy, hz⟩ := hl hw
  refine ⟨hk, ?_⟩
  simp only [mem_ball, origin, Prod.dist_eq, Real.dist_eq, max_lt_iff, sub_zero]
  exact ⟨hx.trans_lt he, hy.trans_lt he, hz.trans_lt (by linarith [Z.pos])⟩

theorem small_links {p : Point} (hp : p ∈ K) {ε : ℝ} (he : 0 < ε) :
    ∃ δ > 0, ∀ q ∈ K, dist q p < δ → Link (K ∩ ball p ε) q p := by
  by_cases hj : p ∈ J
  · let Z : Zone := ⟨p.1, hj.1, min (ε / 3) 1, lt_min (by linarith) one_pos,
      min_le_right _ _⟩
    have hz : Z.origin = p := Prod.ext rfl (Prod.ext hj.2.1.symm hj.2.2.symm)
    have h : 2 * Z.d < ε := by
      have e : Z.d ≤ ε / 3 := min_le_left _ _
      linarith
    rw [← hz]
    exact ⟨Z.d, Z.pos, Z.small_links h⟩
  exact (retract_exists hp hj).links hp he

/-- The two channels leave a locally connected compactum. -/
theorem space_locallyConnected : LocallyConnectedSpace K := by
  apply locallyConnectedSpace_iff_connected_subsets.mpr
  intro p U hu
  refine ⟨connectedComponentIn U p, ?_, isPreconnected_connectedComponentIn,
    connectedComponentIn_subset U p⟩
  obtain ⟨ε, he, hε⟩ := Metric.mem_nhds_iff.mp hu
  obtain ⟨δ, hd, hδ⟩ := small_links p.property he
  refine Metric.mem_nhds_iff.mpr ⟨δ, hd, fun q hq ↦ ?_⟩
  obtain ⟨L, hl, ha, hb, hc⟩ := hδ q q.property hq
  have e : IsPreconnected (Subtype.val ⁻¹' L : Set K) := by
    apply IsInducing.subtypeVal.isPreconnected_image.mp
    rwa [Subtype.image_preimage_coe, inter_eq_right.mpr (hl.trans inter_subset_left)]
  exact e.subset_connectedComponentIn hb (fun _ h ↦ hε (hl h).2) ha

end

end TopologyByExample.Minc

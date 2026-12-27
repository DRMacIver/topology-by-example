/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.IntermediateValue
public import TopologyByExample.Spaces.Minc.Tube
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Topology.TietzeExtension

/-!
# Localizing fixed points of extensions

If a continuous self-map of the separator is fixed-point-free, it
has a continuous extension to the box whose fixed points all lie in a
truncated inner channel, and which takes its walls into the separator.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Minc

/-! ## Extending a self-map with no fixed points

If the map carries the limiting interval into itself, it already has
a fixed point. Otherwise use a local retraction at some image point
to make a whole neighborhood of the source point map into the separator.
-/

section

open Set Function Filter Topology

/-- Clamp one coordinate to the box. -/
def trim (x : ℝ) := max (-3 : ℝ) (min 3 x)

theorem trim_le (x : ℝ) : |trim x| ≤ 3 :=
  abs_le.mpr ⟨le_max_left _ _, max_le (by norm_num) (min_le_left _ _)⟩

theorem trim_eq {x : ℝ} (h : |x| ≤ 3) : trim x = x := by
  rw [trim, min_eq_right (abs_le.mp h).2, max_eq_right (abs_le.mp h).1]

/-- Continuous clamping to the enclosing box. -/
def clamp (p : Point) : Point := (trim p.1, trim p.2.1, trim p.2.2)

theorem clamp_cont : Continuous clamp := by unfold clamp trim; fun_prop

theorem clamp_mem (p : Point) : clamp p ∈ box :=
  box_coords.mpr ⟨trim_le _, trim_le _, trim_le _⟩

theorem clamp_eq {p : Point} (hp : p ∈ box) : clamp p = p := by
  obtain ⟨x, y, z⟩ := box_coords.mp hp
  exact Prod.ext (trim_eq x) (Prod.ext (trim_eq y) (trim_eq z))

theorem extend_box {A : Set Point} (ha : IsClosed A) {f : A → Point}
    (hf : Continuous f) (hm : ∀ x, f x ∈ box) :
    ∃ g : Point → Point, Continuous g ∧ (∀ p, g p ∈ box) ∧ ∀ x : A, g x = f x := by
  let F₀ : C(A, Point) := ⟨f, hf⟩
  obtain ⟨G, he⟩ := F₀.exists_extension' ha.isClosedEmbedding_subtypeVal
  refine ⟨clamp ∘ G, clamp_cont.comp G.continuous, fun _ ↦ clamp_mem _, fun x ↦ ?_⟩
  rw [comp_apply, show G x = f x from congrFun he x, clamp_eq (hm x)]

/-- A continuous map into the box taking K back to itself without fixed points on K. -/
structure Free (g : Point → Point) : Prop where
  /-- Continuity on the whole space. -/
  cont : Continuous g
  /-- Its image is bounded by the box. -/
  bounded : ∀ p, g p ∈ box
  /-- The separator is invariant. -/
  maps : MapsTo g K K
  /-- The restriction to the separator has no fixed points. -/
  avoid : ∀ p ∈ K, g p ≠ p

theorem free_of_map {f : K → K} (hf : Continuous f) (hn : ∀ x, f x ≠ x) :
    ∃ g, Free g := by
  obtain ⟨g, hg, hm, he⟩ := extend_box space_compact.isClosed (continuous_subtypeVal.comp hf)
    (fun x ↦ (f x).property.1)
  refine ⟨g, hg, hm, ?_, ?_⟩
  · intro p hp
    rw [he ⟨p, hp⟩]
    exact (f _).property
  intro p hp e
  exact hn ⟨p, hp⟩ (Subtype.ext ((he ⟨p, hp⟩).symm.trans e))

namespace Free

variable {g : Point → Point}

theorem exits (h : Free g) : ∃ p ∈ J, g p ∉ J := by
  by_contra! hn
  let f (x : ℝ) : ℝ := (g (x, 0, 0)).1
  have hc : Continuous f := h.cont.fst.comp (continuous_id.prodMk continuous_const)
  have a : (-1 : ℝ) ∈ Icc (-1 : ℝ) 1 := by norm_num
  have b : (1 : ℝ) ∈ Icc (-1 : ℝ) 1 := by norm_num
  have he (x) (hx : x ∈ Icc (-1 : ℝ) 1) : (x, 0, 0) ∈ J :=
    ⟨abs_le.mpr hx, rfl, rfl⟩
  obtain ⟨x, hx, hfx⟩ := isPreconnected_Icc.intermediate_value₂ a b continuousOn_id
    hc.continuousOn (abs_le.mp (hn _ (he _ a)).1).1 (abs_le.mp (hn _ (he _ b)).1).2
  have h₁ := hn _ (he x hx)
  exact h.avoid _ (segment_sub (he x hx)) (Prod.ext hfx.symm (Prod.ext h₁.2.1 h₁.2.2))

theorem localize (h : Free g) :
    ∃ (G : Point → Point) (j : Point), Free G ∧ j ∈ J ∧ ∀ᶠ p in 𝓝 j, G p ∈ K := by
  classical
  obtain ⟨j, hj, he⟩ := h.exits
  obtain ⟨r, U, hu, hc, hm, hf⟩ := retract_exists (h.maps (segment_sub hj)) he
  obtain ⟨V, hv, hv', hs⟩ := exists_mem_nhds_isClosed_subset
    (h.cont.continuousAt.preimage_mem_nhds hu)
  let P := V.piecewise (r ∘ g) g
  have eq : EqOn P g K := by
    intro p hp
    by_cases e : p ∈ V
    · rw [show P p = r (g p) from piecewise_eq_of_mem _ _ _ e]
      exact hf ⟨h.maps hp, hs e⟩
    exact piecewise_eq_of_notMem _ _ _ e
  have re : EqOn P (r ∘ g) V := fun _ e ↦ piecewise_eq_of_mem _ _ _ e
  have cv : ContinuousOn P (K ∪ V) :=
    (h.cont.continuousOn.congr eq).union_of_isClosed
      ((hc.comp h.cont.continuousOn hs).congr re) space_compact.isClosed hv'
  have mv : MapsTo P V K := fun p e ↦ (re e).symm ▸ hm ⟨h.bounded p, hs e⟩
  have mb (p : ↥(K ∪ V)) : P p ∈ box := by
    rcases p.property with hp | hp
    · rw [eq hp]
      exact h.bounded _
    exact (mv hp).1
  obtain ⟨G, hG, hB, hE⟩ := extend_box (space_compact.isClosed.union hv')
    (continuousOn_iff_continuous_domRestrict.mp cv) mb
  have ek : EqOn G g K := fun p hp ↦ (hE ⟨p, Or.inl hp⟩).trans (eq hp)
  refine ⟨G, j, ⟨hG, hB, ?_, ?_⟩, hj, ?_⟩
  · exact fun _ e ↦ (ek e).symm ▸ h.maps e
  · intro p hp
    rw [ek hp]
    exact h.avoid _ hp
  filter_upwards [hv] with p hp
  exact (show G p = P p from hE ⟨p, Or.inr hp⟩).symm ▸ mv hp

end Free

end

/-! ## Choosing a common cutoff

Both channels pass along the entire limiting segment at arbitrarily
small heights. Thus their closed bottom squares can be placed in the
same prescribed neighborhood and below every fixed point.
-/

section

open Set Function Filter Topology

open Channel

theorem level_small (t : ℝ) (ht : 0 ≤ t) {δ : ℝ} (hδ : 0 < δ) :
    ∃ n : ℕ, level n t < δ := by
  obtain ⟨n, hn⟩ := exists_nat_gt (1 / δ)
  have he : 1 / δ < speed n - 2 + t := by
    unfold speed
    rw [Nat.cast_succ]
    linarith [(Nat.cast_nonneg n : 0 ≤ (n : ℝ))]
  refine ⟨n, ?_⟩
  have h := one_div_lt_one_div_of_lt (one_div_pos.mpr hδ) he
  rwa [one_div_one_div] at h

theorem same_passage {j : Point} (hj : j ∈ J) {δ : ℝ} (hδ : 0 < δ) :
    ∃ a, 0 < a ∧ a < 1 ∧ a < δ ∧ ∀ c : Channel, (c.center a).1 = j.1 := by
  obtain ⟨h₀, h₁, hl, hr⟩ := Motion.passage hj.1
  let t := (j.1 + 11) / 2
  have ht : 0 ≤ t := by dsimp [t]; linarith
  obtain ⟨n, hn⟩ := level_small t ht hδ
  have e : phase (level n t) = t := phase_level _ ht (by dsimp [t]; linarith)
  refine ⟨level n t, level_pos _ ht, level_lt_one _ ht, hn, ?_⟩
  intro c
  change c.X (phase _) = _
  rw [e]
  cases c
  · exact hl
  exact hr

theorem cap_close {c : Channel} {p j : Point} {δ : ℝ} (hj : j ∈ J)
    (hz : 0 < ht p) (hx : (c.center (ht p)).1 = j.1)
    (ho : c.offset p ≤ rad (ht p)) (he : ht p < δ / 2) : dist p j < δ := by
  have e : scale (ht p) ≤ ht p := min_le_left _ _
  have ha := offset_x.trans ho
  rw [hx, rad] at ha
  have hb := (abs_sub_abs_le_abs_sub p.2.1 (c.center (ht p)).2).trans (offset_y.trans ho)
  rw [rad] at hb
  change dist (p.1, p.2.1, ht p) (j.1, j.2.1, ht j) < δ
  simp only [Prod.dist_eq, Real.dist_eq, max_lt_iff, hj.2.1, hj.2.2, sub_zero, abs_of_pos hz]
  exact ⟨by linarith, by linarith [c.y_le hz], by linarith⟩

/-- A free restriction with a height at which both squares map into K. -/
structure Ready (g : Point → Point) (a : ℝ) : Prop extends Free g where
  /-- The cutoff is positive. -/
  pos : 0 < a
  /-- It is below the top of the inner channel. -/
  small : a < 1
  /-- All possible fixed points lie above the cutoff. -/
  above : ∀ p, g p = p → a < ht p
  /-- The two bottom caps both map to the separator. -/
  caps : ∀ c : Channel, ∀ p, ht p = a → c.offset p ≤ rad (ht p) → g p ∈ K

namespace Free

variable {g : Point → Point}

theorem high (h : Free g) : ∃ δ > 0, ∀ p, g p = p → δ ≤ ht p := by
  let L := {p | g p = p}
  have hb (p) (hp : g p = p) : p ∈ box := hp ▸ h.bounded p
  have hc : IsCompact L := box_compact.of_isClosed_subset (isClosed_eq h.cont continuous_id)
    (fun p ↦ hb p)
  by_cases hn : L.Nonempty
  · obtain ⟨p, hp, hm⟩ := hc.exists_isMinOn hn ht_cont.continuousOn
    have hz : 0 < ht p := lt_of_not_ge fun e ↦ h.avoid p (below (hb _ hp) e) hp
    exact ⟨ht p, hz, fun _ he ↦ hm he⟩
  exact ⟨1, one_pos, fun p e ↦ (hn ⟨p, e⟩).elim⟩

theorem choose_cutoff (h : Free g) : ∃ G a, Ready G a := by
  obtain ⟨G, j, hG, hj, he⟩ := h.localize
  obtain ⟨δ, hd, hv⟩ := Metric.mem_nhds_iff.mp he
  obtain ⟨ε, hε, hs⟩ := hG.high
  obtain ⟨a, ha, hb, hc, hm⟩ := same_passage hj (lt_min (half_pos hd) hε)
  obtain ⟨hc₁, hc₂⟩ := lt_min_iff.mp hc
  refine ⟨G, a, hG, ha, hb, fun p hp ↦ hc₂.trans_le (hs p hp), ?_⟩
  intro c p hp ho
  refine hv (cap_close hj ?_ ?_ ho ?_)
  · rwa [hp]
  · rw [hp, hm]
  rwa [hp]

end Free

end

/-! ## Confining fixed points to the inner tube

Project the whole outer channel off its open part above the cutoff.
Its boundary goes to the compactum, so the new map has no fixed point
there. All possible fixed points lie in the truncated inner tube.
-/

section

open Set Function Filter Topology

open Channel

/-- A bounded map whose fixed points are confined to the open unit cube
in coordinates of T, with the boundary mapping to the separator. -/
structure Enclosed (T : Tube) (G : Point → Point) : Prop where
  /-- Continuity everywhere. -/
  cont : Continuous G
  /-- Image in the enclosing box. -/
  bounded : ∀ p, G p ∈ box
  /-- No fixed points outside the open cube in these coordinates. -/
  avoids : ∀ w, 1 ≤ ‖w‖ → G (T.send w) ≠ T.send w
  /-- The boundary goes into K. -/
  wall : ∀ w, ‖w‖ = 1 → G (T.send w) ∈ K

namespace Ready

variable {g : Point → Point} {a : ℝ} (h : Ready g a)

/-- The given channel cut off at the chosen height. -/
def tube (h : Ready g a) (c : Channel) : Tube := ⟨c, a, h.pos, h.small⟩

/-- Project off the outer channel before applying the map. -/
def project (h : Ready g a) (p : Point) := g ((h.tube outer).push (clamp p))

theorem project_cont : Continuous h.project := by
  refine h.cont.comp (g := g) (continuous_iff_continuousAt.mpr fun p ↦ ?_)
  exact ((h.tube outer).push_cont ((h.tube outer).outer_read rfl (clamp_mem p))).comp
    clamp_cont.continuousAt

theorem project_eq {p : Point} (hp : p ∈ box) (he : p ∉ outer.hole) : h.project p = g p := by
  rw [project, clamp_eq hp, (h.tube outer).eq_outside _ he]

theorem fixed {p : Point} (he : h.project p = p) : a < ht p ∧ p ∈ inner.hole := by
  have hb : p ∈ box := he ▸ h.bounded ((h.tube outer).push (clamp p))
  have hn : p ∉ K := fun hp ↦ h.avoid p hp ((h.project_eq hb (hp.2 _)).symm.trans he)
  rw [project, clamp_eq hb] at he
  have hl : 1 ≤ ‖(h.tube outer).read p‖ := by
    by_contra! hw
    apply hn
    rw [← he]
    rcases (h.tube outer).hits_wall hb ((h.tube outer).outer_read rfl hb) hw with hr | hr
    · exact h.maps hr
    exact h.caps outer _ hr.1 hr.2
  rw [(h.tube outer).push_norm _ hl] at he
  have hz := h.above p he
  have ho : p ∉ outer.hole := fun hp ↦ hl.not_gt (((h.tube outer).open_iff p).mpr ⟨hz, hp⟩)
  exact ⟨hz, Classical.byContradiction fun hk ↦ hn ⟨hb, fun c ↦ by
    cases c
    · exact hk
    exact ho⟩⟩

theorem enclosed : Enclosed (h.tube inner) h.project := by
  refine ⟨h.project_cont, fun _ ↦ h.bounded _, ?_, ?_⟩
  · exact fun w hw he ↦ hw.not_gt (((h.tube inner).send_inside w).mpr (h.fixed he))
  intro w hw
  let T := h.tube inner
  have hz : ht (T.send w) ≤ 3 := (T.z_mem hw.le).2.trans (by
    change (1 : ℝ) ≤ 3
    norm_num)
  have he : T.send w ∉ outer.hole := not_in_other (c := inner) (fun h ↦ nomatch h)
    (T.pos.trans_le (T.z_mem hw.le).1) (T.send_near hw.le)
  change h.project (T.send w) ∈ K
  rw [h.project_eq (T.wall_box hw.le hz) he]
  rcases T.wall hw hz with hK | hc
  · exact h.maps hK
  exact h.caps inner _ hc.1 hc.2

end Ready

end

end TopologyByExample.Minc

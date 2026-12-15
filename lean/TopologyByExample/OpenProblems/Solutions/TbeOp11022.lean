/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import Mathlib.Analysis.Convex.PathConnected
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Instances.Rat
public import TopologyByExample.Theorems.PathToArc
public import TopologyByExample.Theorems.CountableDispersionSet

/-!
# The rational grid (TBE-OP-11022)

The rational grid is the set of points of the plane with at least one rational coordinate.

* It is locally path connected: in an open square around a point of the grid, every point of
  the grid is joined to a fixed point with both coordinates rational by at most two segments,
  each on a horizontal or vertical line with rational coordinate. A Hausdorff locally path
  connected space is locally arc connected.
* The points with both coordinates rational form a countable dispersion set: for a rational
  `c`, no other point of the grid lies on the lines `x + y = c` and `x - y = c`, and these lines
  separate any two distinct points.
* It is not a Baire space: it is the union of countably many rational horizontal and vertical
  lines, each closed with empty interior.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11022

namespace RationalGrid

/-- The rational grid: the points of the plane with at least one rational coordinate. -/
def grid : Set (ℝ × ℝ) := {p | (∃ q : ℚ, p.1 = q) ∨ ∃ q : ℚ, p.2 = q}

/-- The points of the plane with both coordinates rational. -/
def ratPts : Set (ℝ × ℝ) := range fun q : ℚ × ℚ ↦ ((q.1 : ℝ), (q.2 : ℝ))

theorem memBall {c p : ℝ × ℝ} {ε : ℝ} :
    p ∈ ball c ε ↔ |p.1 - c.1| < ε ∧ |p.2 - c.2| < ε := by
  rw [mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq, max_lt_iff]

/-- A segment inside an open ball and on a line of the grid lies in the grid. -/
theorem joinedFst {c : ℝ × ℝ} {ε : ℝ} (q : ℚ) {x y : ℝ × ℝ} (hx : x ∈ ball c ε)
    (hy : y ∈ ball c ε) (hxq : x.1 = q) (hyq : y.1 = q) : JoinedIn (ball c ε ∩ grid) x y := by
  refine JoinedIn.of_segment_subset ?_
  have hconv : Convex ℝ (ball c ε ∩ Prod.fst ⁻¹' {(q : ℝ)}) :=
    (convex_ball c ε).inter ((convex_singleton _).linear_preimage (LinearMap.fst ℝ ℝ ℝ))
  refine (hconv.segment_subset ⟨hx, hxq⟩ ⟨hy, hyq⟩).trans ?_
  rintro z ⟨hz, hzq⟩
  exact ⟨hz, Or.inl ⟨q, hzq⟩⟩

/-- A segment inside an open ball and on a line of the grid lies in the grid. -/
theorem joinedSnd {c : ℝ × ℝ} {ε : ℝ} (q : ℚ) {x y : ℝ × ℝ} (hx : x ∈ ball c ε)
    (hy : y ∈ ball c ε) (hxq : x.2 = q) (hyq : y.2 = q) : JoinedIn (ball c ε ∩ grid) x y := by
  refine JoinedIn.of_segment_subset ?_
  have hconv : Convex ℝ (ball c ε ∩ Prod.snd ⁻¹' {(q : ℝ)}) :=
    (convex_ball c ε).inter ((convex_singleton _).linear_preimage (LinearMap.snd ℝ ℝ ℝ))
  refine (hconv.segment_subset ⟨hx, hxq⟩ ⟨hy, hyq⟩).trans ?_
  rintro z ⟨hz, hzq⟩
  exact ⟨hz, Or.inr ⟨q, hzq⟩⟩

/-- The trace of an open ball on the grid is path connected. -/
theorem isPathConnectedBall (c : ℝ × ℝ) {ε : ℝ} (hε : 0 < ε) :
    IsPathConnected (ball c ε ∩ grid) := by
  obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (sub_lt_self c.1 hε)
  obtain ⟨s, hs1, hs2⟩ := exists_rat_btwn (sub_lt_self c.2 hε)
  have hlt (a b : ℝ) (h1 : b - ε < a) (h2 : a < b) : |a - b| < ε := by
    rw [abs_lt]; constructor <;> linarith
  have hr : |(r : ℝ) - c.1| < ε := hlt _ _ hr1 hr2
  have hs : |(s : ℝ) - c.2| < ε := hlt _ _ hs1 hs2
  have hbase : ((r : ℝ), (s : ℝ)) ∈ ball c ε := memBall.2 ⟨hr, hs⟩
  refine ⟨((r : ℝ), (s : ℝ)), ⟨hbase, Or.inl ⟨r, rfl⟩⟩, fun {p} hp ↦ ?_⟩
  obtain ⟨hpb, hpg⟩ := hp
  have hp' := memBall.1 hpb
  rcases hpg with ⟨q, hq⟩ | ⟨q, hq⟩
  · have hm : ((q : ℝ), (s : ℝ)) ∈ ball c ε := memBall.2 ⟨hq ▸ hp'.1, hs⟩
    exact (joinedSnd s hbase hm rfl rfl).trans (joinedFst q hm hpb rfl hq)
  · have hm : ((r : ℝ), (q : ℝ)) ∈ ball c ε := memBall.2 ⟨hr, hq ▸ hp'.2⟩
    exact (joinedFst r hbase hm rfl rfl).trans (joinedSnd q hm hpb rfl hq)

/-- The rational grid is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace grid := by
  refine LocallyPathConnectedSpace.of_bases (p := fun _ ε ↦ 0 < ε)
    (s := fun x ε ↦ Subtype.val ⁻¹' (ball x.val ε ∩ grid)) (fun x ↦ ?_) fun x ε hε ↦
      (isPathConnectedBall x.val hε).preimage_coe inter_subset_right
  rw [nhds_subtype]
  refine (nhds_basis_ball.comap Subtype.val).congr (fun _ ↦ Iff.rfl) fun ε _ ↦ ?_
  ext z
  exact ⟨fun h ↦ ⟨h, z.property⟩, fun h ↦ h.1⟩

/-- The rational grid is locally arc connected. -/
theorem locallyArcConnectedSpace : LocallyArcConnectedSpace grid := by
  have := locallyPathConnectedSpace
  have : LocallyInjectivelyPathConnectedSpace grid :=
    locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected
  exact .of_locallyInjectivelyPathConnectedSpace

/-- A real function on the grid that never takes a rational value on a preconnected set is
constant on it. -/
theorem eqOfPreconnected {t : Set grid} (ht : IsPreconnected t) {φ : grid → ℝ}
    (hφ : Continuous φ) (hrat : ∀ p ∈ t, ∀ c : ℚ, φ p ≠ c) {x y : grid} (hx : x ∈ t)
    (hy : y ∈ t) : φ x = φ y := by
  have himg := ht.image φ hφ.continuousOn
  have key {a b : grid} (ha : a ∈ t) (hb : b ∈ t) : ¬ φ a < φ b := fun hlt ↦ by
    obtain ⟨c, hc1, hc2⟩ := exists_rat_btwn hlt
    obtain ⟨p, hp, hpc⟩ :=
      himg.Icc_subset (mem_image_of_mem φ ha) (mem_image_of_mem φ hb) ⟨hc1.le, hc2.le⟩
    exact hrat p hp c hpc
  exact le_antisymm (not_lt.1 (key hy hx)) (not_lt.1 (key hx hy))

/-- The points with both coordinates rational form a countable dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet grid := by
  refine ⟨⟨Subtype.val ⁻¹' ratPts, (countable_range _).preimage Subtype.val_injective, ?_⟩⟩
  intro t hts ht x hx y hy
  have hnot (p : grid) (hp : p ∈ t) (a b : ℚ) (h1 : p.val.1 = a) (h2 : p.val.2 = b) : False :=
    hts hp ⟨(a, b), Prod.ext h1.symm h2.symm⟩
  have hsum : x.val.1 + x.val.2 = y.val.1 + y.val.2 := by
    refine eqOfPreconnected ht (φ := fun p ↦ p.val.1 + p.val.2) (by fun_prop)
      (fun p hp c hc ↦ ?_) hx hy
    rcases p.property with ⟨q, hq⟩ | ⟨q, hq⟩
    · exact hnot p hp q (c - q) hq (by push_cast; linarith)
    · exact hnot p hp (c - q) q (by push_cast; linarith) hq
  have hdiff : x.val.1 - x.val.2 = y.val.1 - y.val.2 := by
    refine eqOfPreconnected ht (φ := fun p ↦ p.val.1 - p.val.2) (by fun_prop)
      (fun p hp c hc ↦ ?_) hx hy
    rcases p.property with ⟨q, hq⟩ | ⟨q, hq⟩
    · exact hnot p hp q (q - c) hq (by push_cast; linarith)
    · exact hnot p hp (c + q) q (by push_cast; linarith) hq
  exact Subtype.ext (Prod.ext (by linarith) (by linarith))

/-- The lines of the grid, indexed by a rational and a choice of direction. -/
def line : ℚ × Bool → Set grid
  | (q, true) => {x | x.val.1 = q}
  | (q, false) => {x | x.val.2 = q}

/-- The rational grid is not a Baire space. -/
theorem notBaireSpace : ¬ BaireSpace grid := by
  intro hB
  have hne : Nonempty grid := ⟨⟨(0, 0), Or.inl ⟨0, by simp⟩⟩⟩
  have hclosed : ∀ i, IsClosed (line i) := by
    rintro ⟨q, _ | _⟩
    · exact isClosed_eq (continuous_snd.comp continuous_subtypeVal) continuous_const
    · exact isClosed_eq (continuous_fst.comp continuous_subtypeVal) continuous_const
  have hunion : ⋃ i, line i = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    rcases x.property with ⟨q, hq⟩ | ⟨q, hq⟩
    · exact mem_iUnion.2 ⟨(q, true), hq⟩
    · exact mem_iUnion.2 ⟨(q, false), hq⟩
  obtain ⟨i, y, hy⟩ := nonempty_interior_of_iUnion_of_closed hclosed hunion
  have hnhds : line i ∈ 𝓝 y := mem_interior_iff_mem_nhds.1 hy
  rw [nhds_subtype] at hnhds
  obtain ⟨ε, hε, hsub⟩ := (nhds_basis_ball.comap Subtype.val).mem_iff.1 hnhds
  have h2 : 0 < ε / 2 := half_pos hε
  have habs : |ε / 2| < ε := by rw [abs_of_pos h2]; linarith
  have hrat (a : ℝ) : ∃ s : ℚ, |(s : ℝ) - a| < ε := by
    obtain ⟨s, hs1, hs2⟩ := exists_rat_btwn (lt_add_of_pos_right a hε)
    exact ⟨s, by rw [abs_lt]; constructor <;> linarith⟩
  obtain ⟨q, _ | _⟩ := i
  · obtain ⟨s, hs⟩ := hrat y.val.1
    have hz : ((s : ℝ), y.val.2 + ε / 2) ∈ ball y.val ε :=
      memBall.2 ⟨hs, by simpa using habs⟩
    have := hsub (show (⟨_, Or.inl ⟨s, rfl⟩⟩ : grid) ∈ Subtype.val ⁻¹' ball y.val ε from hz)
    have hyq : y.val.2 = q := hsub (mem_ball_self hε)
    change y.val.2 + ε / 2 = q at this
    linarith
  · obtain ⟨s, hs⟩ := hrat y.val.2
    have hz : (y.val.1 + ε / 2, (s : ℝ)) ∈ ball y.val ε :=
      memBall.2 ⟨by simpa using habs, hs⟩
    have := hsub (show (⟨_, Or.inr ⟨s, rfl⟩⟩ : grid) ∈ Subtype.val ⁻¹' ball y.val ε from hz)
    have hyq : y.val.1 = q := hsub (mem_ball_self hε)
    change y.val.1 + ε / 2 = q at this
    linarith

end RationalGrid

/-- `Curated100Frontier11022` holds: the rational grid has a countable dispersion set, is locally
arc connected, and is not a Baire space. -/
theorem curated100Frontier11022 : OpenProblems.FrontierMined.Curated100Frontier11022 :=
  ⟨RationalGrid.grid, inferInstance, RationalGrid.hasCountableDispersionSet,
    RationalGrid.locallyArcConnectedSpace, RationalGrid.notBaireSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11022

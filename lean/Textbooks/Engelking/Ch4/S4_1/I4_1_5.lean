import Engelking.Glossary.Ch4
open Set Topology
namespace Engelking

universe u

/-- A ball about any point is open in the topology induced by a metric. -/
private theorem hedgehog_ball_isOpen {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ)
    (x : X) (r : ℝ) : @IsOpen X (metricTopology ρ) (openBall ρ x r) := by
  rw [isOpen_metricTopology_iff]
  intro y hy
  have hxy : ρ x y < r := hy
  refine ⟨r - ρ x y, by linarith, fun z hz => ?_⟩
  show ρ x z < r
  have htri := hρ.1.2.2.2 x y z
  linarith

/-- Distance between two points on the same spine of the hedgehog. -/
private theorem hedgehogMetricJ_same (m : Cardinal.{u}) (s : m.out) (x y : unitInterval) :
    hedgehogMetricJ m (hedgehogPointJ m s x) (hedgehogPointJ m s y) = |(x : ℝ) - (y : ℝ)| :=
  (hedgehogMetric_mk (s, x) (s, y)).trans (hedgehogDist_of_eq (a := (s, x)) (b := (s, y)) rfl)

/-- Distance between two points on different spines of the hedgehog. -/
private theorem hedgehogMetricJ_diff (m : Cardinal.{u}) {s t : m.out} (hst : s ≠ t)
    (x y : unitInterval) :
    hedgehogMetricJ m (hedgehogPointJ m s x) (hedgehogPointJ m t y) = (x : ℝ) + (y : ℝ) :=
  (hedgehogMetric_mk (s, x) (t, y)).trans (hedgehogDist_of_ne (a := (s, x)) (b := (t, y)) hst)

/-- Two height-one points on different spines are at distance `2`. -/
private theorem hedgehogMetricJ_one_diff (m : Cardinal.{u}) {s t : m.out} (hst : s ≠ t) :
    hedgehogMetricJ m (hedgehogPointJ m s 1) (hedgehogPointJ m t 1) = 2 := by
  rw [hedgehogMetricJ_diff m hst]
  show (1 : ℝ) + 1 = 2
  norm_num

/-- A map that is an isometry into a space whose metric topology is the given one is an embedding. -/
private theorem isEmbedding_of_isometry_metric {X : Type*} [MetricSpace X] {Y : Type u}
    {ρ : Y → Y → ℝ} (hρ : IsMetric ρ) (f : X → Y) (hf : ∀ x x', ρ (f x) (f x') = dist x x') :
    @Topology.IsEmbedding X Y _ (metricTopology ρ) f := by
  let _inst : MetricSpace Y := hρ.toMetricSpace
  have hiso : Isometry f := isometry_iff_dist_eq.2 hf
  rw [← IsMetric.toMetricSpace_topology hρ]
  exact hiso.isEmbedding

/-- Engelking 4.1.5. The relation `E` on `S × I` (identify all points at height `0`, and otherwise
identify only equal points) is an equivalence relation, for an infinite cardinal `𝔪` and a set `S`
of cardinality `𝔪`. -/
theorem hedgehogRelation_equivalence (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) (S : Type u)
    (hS : Cardinal.mk S = m) :
    Equivalence (fun a b : S × unitInterval => (a.2 = 0 ∧ b.2 = 0) ∨ (a.1 = b.1 ∧ a.2 = b.2)) := by
  have _ := hm
  have _ := hS
  refine ⟨fun a => Or.inr ⟨rfl, rfl⟩, fun {a b} h => ?_, fun {a b c} h₁ h₂ => ?_⟩
  · rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · exact Or.inl ⟨h2, h1⟩
    · exact Or.inr ⟨h1.symm, h2.symm⟩
  · rcases h₁ with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> rcases h₂ with ⟨h3, h4⟩ | ⟨h3, h4⟩
    · exact Or.inl ⟨h1, h4⟩
    · exact Or.inl ⟨h1, h4.symm.trans h2⟩
    · exact Or.inl ⟨h2.trans h3, h4⟩
    · exact Or.inr ⟨h1.trans h3, h2.trans h4⟩

/-- Engelking 4.1.5. The hedgehog formula defines a metric on the set of `E`-classes, for an infinite
cardinal `𝔪` and a set `S` of cardinality `𝔪`. -/
theorem isMetric_hedgehogMetric_classes (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) (S : Type u)
    (hS : Cardinal.mk S = m) : IsMetric (hedgehogMetric S) := by
  have _ := hm
  have _ := hS
  exact isMetric_hedgehogMetric S

/-- Engelking 4.1.5. The hedgehog metric between two points on the same spine is the distance
between their heights, for an infinite cardinal `𝔪` and a set `S` of cardinality `𝔪`. -/
theorem hedgehogMetric_same_spine (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) (S : Type u)
    (hS : Cardinal.mk S = m) (s : S) (x y : unitInterval) :
    hedgehogMetric S (hedgehogPoint s x) (hedgehogPoint s y) = |(x : ℝ) - (y : ℝ)| := by
  have _ := hm
  have _ := hS
  exact (hedgehogMetric_mk (s, x) (s, y)).trans (hedgehogDist_of_eq (a := (s, x)) (b := (s, y)) rfl)

/-- Engelking 4.1.5. The hedgehog metric between points on different spines is the sum of
their heights, for an infinite cardinal `𝔪` and a set `S` of cardinality `𝔪`. -/
theorem hedgehogMetric_different_spines (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) (S : Type u)
    (hS : Cardinal.mk S = m) {s t : S} (hst : s ≠ t) (x y : unitInterval) :
    hedgehogMetric S (hedgehogPoint s x) (hedgehogPoint t y) = (x : ℝ) + (y : ℝ) := by
  have _ := hm
  have _ := hS
  exact (hedgehogMetric_mk (s, x) (t, y)).trans (hedgehogDist_of_ne (a := (s, x)) (b := (t, y)) hst)

/-- Engelking 4.1.5. For each spine `s`, the map sending a height `x` to the class of `(x, s)`
is a homeomorphic embedding of the unit interval into the hedgehog, for infinite `𝔪`. -/
theorem hedgehogPoint_isEmbedding (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) (s : m.out) :
    Topology.IsEmbedding (fun x : unitInterval => (hedgehogPointJ m s x)) := by
  have _ := hm
  have h := isEmbedding_of_isometry_metric (X := unitInterval) (Y := Hedgehog m)
    (ρ := hedgehogMetricJ m) (isMetric_hedgehogMetric m.out) (fun x => hedgehogPointJ m s x) (by
      intro x x'
      rw [Subtype.dist_eq, Real.dist_eq]
      exact hedgehogMetricJ_same m s x x')
  exact h

/-- Engelking 4.1.5. The balls of rational radii around the points `[(r, s)]` with rational height
`r` form a base of the hedgehog `J(𝔪)`, for infinite `𝔪`. -/
theorem hedgehog_rationalBalls_isBase (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    IsBase {U : Set (Hedgehog m) | ∃ (s : m.out) (r : ℚ) (hr : (r : ℝ) ∈ Set.Icc (0 : ℝ) 1) (q : ℚ),
      0 < q ∧ U = openBall (hedgehogMetricJ m) (hedgehogPointJ m s ⟨(r : ℝ), hr⟩) (q : ℝ)} := by
  have _ := hm
  rw [isBase_iff_forall_isNbhd]
  refine ⟨?_, ?_⟩
  · rintro U ⟨s, r, hr, q, -, rfl⟩
    exact hedgehog_ball_isOpen (isMetric_hedgehogMetric m.out) _ _
  · rintro p V ⟨hV, hpV⟩
    obtain ⟨ε, hε, hball⟩ := (isOpen_metricTopology_iff (ρ := hedgehogMetricJ m)).1 hV p hpV
    obtain ⟨⟨s, x⟩, hpx⟩ := Quotient.exists_rep (p : HedgehogSet m.out)
    have hp : hedgehogPointJ m s x = p := hpx
    subst hp
    have hx0 : (0 : ℝ) ≤ (x : ℝ) := x.2.1
    have hx1 : (x : ℝ) ≤ 1 := x.2.2
    have hδ : (0 : ℝ) < ε / 4 := by positivity
    obtain ⟨r, hr_lo, hr_hi⟩ := exists_rat_btwn
      (show max (0 : ℝ) ((x : ℝ) - ε / 4) < min (1 : ℝ) ((x : ℝ) + ε / 4) from
        max_lt (lt_min zero_lt_one (by linarith)) (lt_min (by linarith) (by linarith)))
    have hr0 : (0 : ℝ) ≤ (r : ℝ) := le_trans (le_max_left _ _) hr_lo.le
    have hr1 : (r : ℝ) ≤ 1 := le_trans hr_hi.le (min_le_left _ _)
    have hrt : |(x : ℝ) - (r : ℝ)| < ε / 4 := by
      rw [abs_sub_lt_iff]
      constructor <;> linarith [le_max_right (0 : ℝ) ((x : ℝ) - ε / 4),
        min_le_right (1 : ℝ) ((x : ℝ) + ε / 4)]
    obtain ⟨q, hq_lo, hq_hi⟩ := exists_rat_btwn (show |(x : ℝ) - (r : ℝ)| < ε / 2 by linarith)
    have hq0 : (0 : ℝ) < (q : ℝ) := lt_of_le_of_lt (abs_nonneg _) hq_lo
    have hq : (0 : ℚ) < q := by exact_mod_cast hq0
    refine ⟨openBall (hedgehogMetricJ m) (hedgehogPointJ m s ⟨(r : ℝ), ⟨hr0, hr1⟩⟩) (q : ℝ),
      ⟨s, r, ⟨hr0, hr1⟩, q, hq, rfl⟩, ?_, ?_⟩
    · show hedgehogMetricJ m (hedgehogPointJ m s ⟨(r : ℝ), ⟨hr0, hr1⟩⟩) (hedgehogPointJ m s x) < (q : ℝ)
      rw [hedgehogMetricJ_same]
      show |(r : ℝ) - (x : ℝ)| < (q : ℝ)
      rw [abs_sub_comm]
      exact hq_lo
    · intro y hy
      apply hball y
      have hy' : hedgehogMetricJ m (hedgehogPointJ m s ⟨(r : ℝ), ⟨hr0, hr1⟩⟩) y < (q : ℝ) := hy
      have htri : hedgehogMetricJ m (hedgehogPointJ m s x) y ≤
          hedgehogMetricJ m (hedgehogPointJ m s x) (hedgehogPointJ m s ⟨(r : ℝ), ⟨hr0, hr1⟩⟩) +
          hedgehogMetricJ m (hedgehogPointJ m s ⟨(r : ℝ), ⟨hr0, hr1⟩⟩) y :=
        (isMetric_hedgehogMetric m.out).1.2.2.2 _ _ _
      have hpp : hedgehogMetricJ m (hedgehogPointJ m s x) (hedgehogPointJ m s ⟨(r : ℝ), ⟨hr0, hr1⟩⟩)
          = |(x : ℝ) - (r : ℝ)| := hedgehogMetricJ_same m s x ⟨(r : ℝ), ⟨hr0, hr1⟩⟩
      linarith

/-- The hedgehog ball of indexed data: spine, rational height, rational radius. -/
private noncomputable def hedgehogBallIndexed (m : Cardinal.{u}) (i : m.out × ℚ × ℚ) :
    Set (Hedgehog m) :=
  openBall (hedgehogMetricJ m) (hedgehogPointJ m i.1 (Set.projIcc (0 : ℝ) 1 zero_le_one (i.2.1 : ℝ)))
    (i.2.2 : ℝ)

/-- Engelking 4.1.5. The weight of the hedgehog `J(𝔪)` is at most `𝔪`, for infinite `𝔪`. -/
theorem weight_hedgehog_le (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    weight (Hedgehog m) ≤ m := by
  rw [weight_le_iff]
  refine ⟨_, hedgehog_rationalBalls_isBase m hm, ?_⟩
  refine (Cardinal.mk_le_mk_of_subset (s := _) (t := Set.range (hedgehogBallIndexed m)) ?_).trans ?_
  · rintro U ⟨s, r, hr, q, -, rfl⟩
    refine ⟨(s, r, q), ?_⟩
    have hp : Set.projIcc (0 : ℝ) 1 zero_le_one (r : ℝ) = ⟨(r : ℝ), hr⟩ :=
      Set.projIcc_of_mem zero_le_one hr
    show openBall (hedgehogMetricJ m)
      (hedgehogPointJ m s (Set.projIcc (0 : ℝ) 1 zero_le_one (r : ℝ))) (q : ℝ) = _
    rw [hp]
  · refine Cardinal.mk_range_le.trans ?_
    have hQ : Cardinal.mk (ℚ × ℚ) ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0
    have hQ' : Cardinal.lift.{u} (Cardinal.mk (ℚ × ℚ)) ≤ Cardinal.aleph0 :=
      (Cardinal.lift_le.2 hQ).trans_eq Cardinal.lift_aleph0
    rw [Cardinal.mk_prod, Cardinal.mk_out, Cardinal.lift_uzero]
    calc m * Cardinal.lift.{u} (Cardinal.mk (ℚ × ℚ)) ≤ m * Cardinal.aleph0 :=
          mul_le_mul_of_nonneg_left hQ' (zero_le : (0 : Cardinal.{u}) ≤ m)
      _ ≤ m * m := mul_le_mul_of_nonneg_left hm (zero_le : (0 : Cardinal.{u}) ≤ m)
      _ = m := Cardinal.mul_eq_self hm

/-- Engelking 4.1.5. The points `[(1, s)]` of the hedgehog `J(𝔪)`, for `s` ranging over the spines,
form a discrete subspace, for infinite `𝔪`. -/
theorem hedgehog_one_points_discrete (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    DiscreteTopology (Set.range fun s : m.out => (hedgehogPointJ m s 1)) := by
  have _ := hm
  rw [discreteTopology_iff_isOpen_singleton]
  rintro ⟨y, s, rfl⟩
  have hO : IsOpen (openBall (hedgehogMetricJ m) (hedgehogPointJ m s 1) 1) :=
    hedgehog_ball_isOpen (isMetric_hedgehogMetric m.out) _ _
  refine isOpen_induced_iff.2 ⟨openBall (hedgehogMetricJ m) (hedgehogPointJ m s 1) 1, hO, ?_⟩
  ext ⟨q, s', rfl⟩
  simp only [Set.mem_preimage, Set.mem_singleton_iff]
  constructor
  · intro h
    have hs : s' = s := by
      by_contra hne
      have h2 : hedgehogMetricJ m (hedgehogPointJ m s 1) (hedgehogPointJ m s' 1) = 2 :=
        hedgehogMetricJ_one_diff m (Ne.symm hne)
      have h3 : hedgehogMetricJ m (hedgehogPointJ m s 1) (hedgehogPointJ m s' 1) < 1 := h
      linarith
    rw [hs]
  · intro h
    have hz : hedgehogMetricJ m (hedgehogPointJ m s 1) (hedgehogPointJ m s 1) = 0 :=
      (isMetric_hedgehogMetric m.out).1.1 _
    have h' : hedgehogPointJ m s' 1 = hedgehogPointJ m s 1 := congrArg Subtype.val h
    show hedgehogMetricJ m (hedgehogPointJ m s 1) (hedgehogPointJ m s' 1) < 1
    rw [h', hz]
    norm_num

/-- Engelking 4.1.5. The set of points `[(1, s)]` of the hedgehog `J(𝔪)`, for `s` ranging over the
spines, has cardinality `𝔪`, for infinite `𝔪`. -/
theorem hedgehog_one_points_card (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    Cardinal.mk (Set.range fun s : m.out => (hedgehogPointJ m s 1)) = m := by
  have _ := hm
  have hinj : Function.Injective (fun s : m.out => hedgehogPointJ m s 1) := by
    intro s t h
    have h' : hedgehogPointJ m s 1 = hedgehogPointJ m t 1 := h
    by_contra hne
    have h0 : hedgehogMetricJ m (hedgehogPointJ m s 1) (hedgehogPointJ m t 1) = 0 := by
      rw [h']
      exact (isMetric_hedgehogMetric m.out).1.1 _
    have h2 := hedgehogMetricJ_one_diff m hne
    rw [h0] at h2
    norm_num at h2
  have h := Cardinal.mk_range_eq_of_injective hinj
  simp only [Cardinal.lift_id, Cardinal.mk_out] at h
  exact h

/-- Engelking 4.1.5. The weight of the hedgehog `J(𝔪)` equals `𝔪`, for infinite `𝔪`. -/
theorem weight_hedgehog_eq (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    weight (Hedgehog m) = m := by
  refine le_antisymm (weight_hedgehog_le m hm) ?_
  obtain ⟨B, hB, e⟩ := exists_isBase_mk_eq_weight (X := Hedgehog m)
  rw [← e]
  have hU : ∀ s : m.out, ∃ U ∈ B, hedgehogPointJ m s 1 ∈ U ∧
      U ⊆ openBall (hedgehogMetricJ m) (hedgehogPointJ m s 1) 1 := by
    intro s
    have hO : IsOpen (openBall (hedgehogMetricJ m) (hedgehogPointJ m s 1) 1) :=
      hedgehog_ball_isOpen (isMetric_hedgehogMetric m.out) _ _
    have hz : hedgehogMetricJ m (hedgehogPointJ m s 1) (hedgehogPointJ m s 1) = 0 :=
      (isMetric_hedgehogMetric m.out).1.1 _
    have hmem : hedgehogPointJ m s 1 ∈ openBall (hedgehogMetricJ m) (hedgehogPointJ m s 1) 1 := by
      show hedgehogMetricJ m (hedgehogPointJ m s 1) (hedgehogPointJ m s 1) < 1
      rw [hz]
      norm_num
    exact ((isBase_iff_forall_isNbhd.1 hB).2 _ _ ⟨hO, hmem⟩)
  choose U hUB hsU hUsub using hU
  have hinj : Function.Injective (fun s : m.out => (⟨U s, hUB s⟩ : B)) := by
    intro s t h
    have h' : U s = U t := congrArg Subtype.val h
    by_contra hne
    have hsU' : hedgehogPointJ m s 1 ∈ U t := h' ▸ hsU s
    have hlt : hedgehogMetricJ m (hedgehogPointJ m t 1) (hedgehogPointJ m s 1) < 1 :=
      hUsub t hsU'
    have h2 := hedgehogMetricJ_one_diff m (Ne.symm hne)
    linarith
  calc m = Cardinal.mk m.out := (Cardinal.mk_out m).symm
    _ ≤ Cardinal.mk B := Cardinal.mk_le_of_injective hinj

end Engelking

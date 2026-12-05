import Engelking.Glossary.Ch4
import Engelking.Ch4.S4_1.I4_1_2
open Set Topology
namespace Engelking

-- LOCAL DEF: the Euclidean plane ℝ², with its natural metric `dist`.
abbrev Plane42 := EuclideanSpace ℝ (Fin 2)

-- LOCAL DEF: the punctured circle S¹ ∖ {(0,1)} inside ℝ² (the target of the homeomorphism `h` of 4.2.14).
noncomputable def punctCircle42 : Set Plane42 :=
  Metric.sphere (0 : Plane42) 1 \ {EuclideanSpace.single (1 : Fin 2) (1 : ℝ)}

-- LOCAL DEF: the metric `ρ₂(x,y) = ρ(h(x), h(y))` on ℝ, where `ρ` is the natural metric of ℝ² and `h` is a
-- homeomorphism of ℝ onto `punctCircle42`. The book leaves `h` arbitrary, so every statement below takes it as a hypothesis.
noncomputable def pullbackDist42 (h : ℝ ≃ₜ punctCircle42) : ℝ → ℝ → ℝ :=
  fun x y => dist (h x : Plane42) (h y : Plane42)

-- LOCAL DEF: the mapping `f(i) = i` of ℕ to ℝ (the book's `f` in the proof of 4.2.14).
def ident42 : ℕ → ℝ := fun n => (n : ℝ)

-- LOCAL DEF: the mapping `f_i` of ℕ to ℝ with `f_i(i) = -i` and `f_i(k) = k` for `k ≠ i`.
def perturbed42 (i : ℕ) : ℕ → ℝ := Function.update ident42 i (-(i : ℝ))

private theorem punct_mem_sphere (x : punctCircle42) : (x : Plane42) ∈ Metric.sphere (0 : Plane42) 1 := by
  have hx : (x : Plane42) ∈ Metric.sphere (0 : Plane42) 1 \ {EuclideanSpace.single (1 : Fin 2) (1 : ℝ)} := x.2
  exact hx.1

private theorem pullbackDist42_self (h : ℝ ≃ₜ punctCircle42) (x : ℝ) : pullbackDist42 h x x = 0 := by
  unfold pullbackDist42
  exact dist_self _

private theorem pullbackDist42_nonneg (h : ℝ ≃ₜ punctCircle42) (x y : ℝ) : 0 ≤ pullbackDist42 h x y := by
  unfold pullbackDist42
  exact dist_nonneg

private theorem pullbackDist42_comm (h : ℝ ≃ₜ punctCircle42) (x y : ℝ) :
    pullbackDist42 h x y = pullbackDist42 h y x := by
  unfold pullbackDist42
  exact dist_comm _ _

private theorem pullbackDist42_triangle (h : ℝ ≃ₜ punctCircle42) (x y z : ℝ) :
    pullbackDist42 h x z ≤ pullbackDist42 h x y + pullbackDist42 h y z := by
  unfold pullbackDist42
  exact dist_triangle _ _ _

private theorem pullbackDist42_le_two (h : ℝ ≃ₜ punctCircle42) (x y : ℝ) :
    pullbackDist42 h x y ≤ 2 := by
  have hx : dist (h x : Plane42) 0 = 1 := Metric.mem_sphere.mp (punct_mem_sphere (h x))
  have hy : dist (h y : Plane42) 0 = 1 := Metric.mem_sphere.mp (punct_mem_sphere (h y))
  have hy' : dist (0 : Plane42) (h y : Plane42) = 1 := by
    rw [dist_comm]
    exact hy
  have htri := dist_triangle (h x : Plane42) 0 (h y : Plane42)
  show dist (h x : Plane42) (h y : Plane42) ≤ 2
  linarith

/-- Engelking 4.2.14: the truncated distance `ρ₁(x,y) = min(1, |x - y|)` is a metric on `ℝ`. -/
theorem isMetric_minOneMetric_real :
    IsMetric (minOneMetric (dist : ℝ → ℝ → ℝ)) :=
  isMetric_minOneMetric (isMetric_dist (X := ℝ))

/-- Engelking 4.2.14: the distance `ρ₂(x,y) = ρ(h(x), h(y))` is a metric on `ℝ` for any homeomorphism `h` of `ℝ`
onto the punctured circle. -/
theorem isMetric_pullbackDist42 (h : ℝ ≃ₜ punctCircle42) :
    IsMetric (pullbackDist42 h) :=
  ⟨⟨pullbackDist42_self h, pullbackDist42_nonneg h, pullbackDist42_comm h, pullbackDist42_triangle h⟩,
    fun x y hxy => by
      unfold pullbackDist42 at hxy
      exact h.injective (Subtype.ext (dist_eq_zero.mp hxy))⟩

/-- Helper for 4.2.14: for each `ε > 0`, the points `h t` with `|t|` large lie within `ε` of `(0,1)`.
The complement of such a ball in the circle is compact and misses the removed point, so its preimage under `h`
is bounded. -/
private theorem near_p0 (h : ℝ ≃ₜ punctCircle42) (ε : ℝ) (hε : 0 < ε) :
    ∃ M : ℝ, ∀ t : ℝ, M < |t| → dist (h t : Plane42) (EuclideanSpace.single (1 : Fin 2) (1 : ℝ)) < ε := by
  have hC : IsCompact (Metric.sphere (0 : Plane42) 1 \ Metric.ball (EuclideanSpace.single (1 : Fin 2) (1 : ℝ)) ε) :=
    (isCompact_sphere (0 : Plane42) 1).diff Metric.isOpen_ball
  have hCsub : Metric.sphere (0 : Plane42) 1 \ Metric.ball (EuclideanSpace.single (1 : Fin 2) (1 : ℝ)) ε
      ⊆ punctCircle42 := by
    intro x hx
    have hne : x ≠ EuclideanSpace.single (1 : Fin 2) (1 : ℝ) :=
      fun e => hx.2 (e ▸ Metric.mem_ball_self hε)
    exact ⟨hx.1, fun hm => hne hm⟩
  have hK : IsCompact ((Subtype.val : punctCircle42 → Plane42) ⁻¹'
      (Metric.sphere (0 : Plane42) 1 \ Metric.ball (EuclideanSpace.single (1 : Fin 2) (1 : ℝ)) ε)) := by
    apply Topology.IsEmbedding.subtypeVal.isCompact_iff.mpr
    rw [Subtype.image_preimage_coe, Set.inter_eq_right.mpr hCsub]
    exact hC
  have hK' := hK.image h.symm.continuous
  obtain ⟨M, hM⟩ := isBounded_iff_forall_norm_le.mp hK'.isBounded
  refine ⟨M, fun t ht => ?_⟩
  by_contra hnot
  have hmemC : (h t : Plane42) ∈ Metric.sphere (0 : Plane42) 1 \ Metric.ball (EuclideanSpace.single (1 : Fin 2) (1 : ℝ)) ε :=
    ⟨punct_mem_sphere (h t), fun hb => hnot (Metric.mem_ball.mp hb)⟩
  have hmemI : t ∈ h.symm '' ((Subtype.val : punctCircle42 → Plane42) ⁻¹'
      (Metric.sphere (0 : Plane42) 1 \ Metric.ball (EuclideanSpace.single (1 : Fin 2) (1 : ℝ)) ε)) :=
    ⟨h t, hmemC, h.symm_apply_apply t⟩
  have hn := hM t hmemI
  rw [Real.norm_eq_abs] at hn
  linarith

theorem tendsto_pullbackDist42_neg_self (h : ℝ ≃ₜ punctCircle42) :
    Filter.Tendsto (fun i : ℕ => pullbackDist42 h (-(i : ℝ)) (i : ℝ)) Filter.atTop (𝓝 0) := by
  rw [Metric.tendsto_nhds]
  intro ε hε
  obtain ⟨M, hM⟩ := near_p0 h (ε / 2) (half_pos hε)
  rw [Filter.eventually_atTop]
  refine ⟨⌈M⌉₊ + 1, fun n hn => ?_⟩
  have hnM : M < (n : ℝ) := by
    have h1 : ((⌈M⌉₊ + 1 : ℕ) : ℝ) ≤ n := by exact_mod_cast hn
    have h2 := Nat.le_ceil M
    push_cast at h1
    linarith
  have habs : M < |(n : ℝ)| := by
    rw [abs_of_nonneg (Nat.cast_nonneg n)]
    exact hnM
  have habs' : M < |-(n : ℝ)| := by
    rw [abs_neg]
    exact habs
  have h1 := hM _ habs'
  have h2 := hM _ habs
  have htri := dist_triangle (h (-(n : ℝ)) : Plane42) (EuclideanSpace.single (1 : Fin 2) (1 : ℝ))
    (h (n : ℝ) : Plane42)
  have h3 : dist (EuclideanSpace.single (1 : Fin 2) (1 : ℝ)) (h (n : ℝ) : Plane42)
      = dist (h (n : ℝ) : Plane42) (EuclideanSpace.single (1 : Fin 2) (1 : ℝ)) := dist_comm _ _
  have hd : pullbackDist42 h (-(n : ℝ)) (n : ℝ) = dist (h (-(n : ℝ)) : Plane42) (h (n : ℝ) : Plane42) := rfl
  show dist (pullbackDist42 h (-(n : ℝ)) (n : ℝ)) 0 < ε
  rw [hd, Real.dist_eq, sub_zero, abs_of_nonneg dist_nonneg]
  linarith

/-- Helper: the truncated metric `min(1, |x - y|)` on `ℝ` induces the usual topology of `ℝ`. -/
private theorem metricTopology_minOne_eq :
    metricTopology (minOneMetric (dist : ℝ → ℝ → ℝ)) = (inferInstance : TopologicalSpace ℝ) := by
  ext U
  rw [isOpen_metricTopology_iff, Metric.isOpen_iff]
  constructor
  · intro hU x hx
    obtain ⟨r, hr, hr'⟩ := hU x hx
    refine ⟨min r 1, lt_min hr one_pos, fun y hy => hr' y ?_⟩
    rw [Metric.mem_ball, dist_comm] at hy
    show min 1 (dist x y) < r
    exact (min_le_right _ _).trans_lt (hy.trans_le (min_le_left _ _))
  · intro hU x hx
    obtain ⟨ε, hε, hball⟩ := hU x hx
    refine ⟨min ε 1, lt_min hε one_pos, fun y hy => hball ?_⟩
    rw [Metric.mem_ball, dist_comm]
    have hy' : min 1 (dist x y) < min ε 1 := hy
    rcases le_total (dist x y) 1 with h1 | h1
    · rw [min_eq_right h1] at hy'
      exact lt_of_lt_of_le hy' (min_le_left _ _)
    · rw [min_eq_left h1] at hy'
      exact absurd hy' (not_lt.mpr (min_le_right _ _))

/-- Helper: the metric `ρ₂` on `ℝ` induces the usual topology of `ℝ`, since `h` is an embedding of `ℝ` into `ℝ²`. -/
private theorem metricTopology_pullback_eq (h : ℝ ≃ₜ punctCircle42) :
    metricTopology (pullbackDist42 h) = (inferInstance : TopologicalSpace ℝ) := by
  have hg : Topology.IsInducing (fun t : ℝ => (h t : Plane42)) :=
    (Topology.IsEmbedding.subtypeVal.comp h.isEmbedding).isInducing
  ext U
  rw [isOpen_metricTopology_iff, hg.isOpen_iff]
  constructor
  · intro hU
    have hex : ∀ x : ℝ, ∃ r : ℝ, x ∈ U → (0 < r ∧ ∀ y, pullbackDist42 h x y < r → y ∈ U) := by
      intro x
      by_cases hx : x ∈ U
      · obtain ⟨r, hr, hr'⟩ := hU x hx
        exact ⟨r, fun _ => ⟨hr, hr'⟩⟩
      · exact ⟨1, fun h' => absurd h' hx⟩
    choose r hr using hex
    refine ⟨⋃ x ∈ U, Metric.ball (h x : Plane42) (r x), isOpen_biUnion fun x _ => Metric.isOpen_ball, ?_⟩
    ext y
    constructor
    · intro hy
      obtain ⟨x, hxU, hxy⟩ := Set.mem_iUnion₂.mp hy
      have hd : dist (h x : Plane42) (h y : Plane42) < r x := by
        rw [dist_comm]
        exact Metric.mem_ball.mp hxy
      exact (hr x hxU).2 y hd
    · intro hy
      refine Set.mem_iUnion₂.mpr ⟨y, hy, ?_⟩
      exact Metric.mem_ball_self (hr y hy).1
  · rintro ⟨t, ht, rfl⟩ x hx
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp ht _ hx
    refine ⟨ε, hε, fun y hy => hball ?_⟩
    rw [Metric.mem_ball, dist_comm]
    exact hy

/-- Engelking 4.2.14: the metrics `ρ₁` and `ρ₂` on `ℝ` are equivalent, that is, induce the same topology. -/
theorem equivalentMetrics_minOneMetric_pullbackDist42 (h : ℝ ≃ₜ punctCircle42) :
    EquivalentMetrics (minOneMetric (dist : ℝ → ℝ → ℝ)) (pullbackDist42 h) := by
  unfold EquivalentMetrics
  rw [metricTopology_minOne_eq, metricTopology_pullback_eq]

/-- Engelking 4.2.14: for each `i ≥ 1`, the points `-i` and `i` are at `ρ₁`-distance `1`. -/
theorem minOneMetric_neg_self_eq_one :
    ∀ i : ℕ, 1 ≤ i → minOneMetric (dist : ℝ → ℝ → ℝ) (-(i : ℝ)) (i : ℝ) = 1 := by
  intro i hi
  have hi' : (1 : ℝ) ≤ i := by exact_mod_cast hi
  show min 1 (dist (-(i : ℝ)) (i : ℝ)) = 1
  rw [Real.dist_eq, show -(i : ℝ) - i = -(2 * i) by ring, abs_neg,
    abs_of_nonneg (show (0 : ℝ) ≤ 2 * (i : ℝ) by linarith)]
  exact min_eq_left (show (1 : ℝ) ≤ 2 * (i : ℝ) by linarith)

/-- Helper: for a metric `ρ` on `ℝ`, the sup distance `ρ̂(f, f_i)` equals `ρ(i, -i)`. -/
private theorem supMetric_ident42_perturbed42 {ρ : ℝ → ℝ → ℝ} (h0 : ∀ x, ρ x x = 0)
    (hnn : ∀ x y, 0 ≤ ρ x y) (i : ℕ) :
    supMetric ρ ident42 (perturbed42 i) = ρ (i : ℝ) (-(i : ℝ)) := by
  have hF : ∀ k : ℕ, ρ (ident42 k) (perturbed42 i k) ≤ ρ (i : ℝ) (-(i : ℝ)) := by
    intro k
    by_cases hk : k = i
    · subst hk
      simp [perturbed42, ident42]
    · have e : perturbed42 i k = ident42 k := Function.update_of_ne hk _ _
      rw [e, h0]
      exact hnn _ _
  unfold supMetric
  apply le_antisymm
  · exact ciSup_le hF
  · exact le_ciSup_of_le ⟨ρ (i : ℝ) (-(i : ℝ)), by rintro _ ⟨k, rfl⟩; exact hF k⟩ i
      (le_of_eq (by simp [perturbed42, ident42]))

/-- Engelking 4.2.14: for each `i ≥ 1`, the sup distance `ρ̂₁(f, f_i)` equals `1`. -/
theorem supMetric_minOneMetric_ident42_perturbed42 :
    ∀ i : ℕ, 1 ≤ i →
      supMetric (minOneMetric (dist : ℝ → ℝ → ℝ)) ident42 (perturbed42 i) = 1 := by
  intro i hi
  have bdd : BddAbove (Set.range fun k : ℕ =>
      minOneMetric (dist : ℝ → ℝ → ℝ) (ident42 k) (perturbed42 i k)) :=
    ⟨1, by rintro _ ⟨k, rfl⟩; exact min_le_left _ _⟩
  have key : minOneMetric (dist : ℝ → ℝ → ℝ) (ident42 i) (perturbed42 i i) = 1 := by
    have e : perturbed42 i i = -(i : ℝ) := by simp [perturbed42]
    rw [e]
    show min 1 (dist (i : ℝ) (-(i : ℝ))) = 1
    rw [dist_comm]
    exact minOneMetric_neg_self_eq_one i hi
  unfold supMetric
  apply le_antisymm
  · exact ciSup_le fun k => show min 1 (dist (ident42 k) (perturbed42 i k)) ≤ 1 from min_le_left _ _
  · exact le_ciSup_of_le bdd i key.ge

/-- Engelking 4.2.14: as `i → ∞`, the sup distance `ρ̂₂(f, f_i)` tends to `0`, for any homeomorphism `h`
of `ℝ` onto the punctured circle. -/
theorem tendsto_supMetric_pullbackDist42_ident42_perturbed42 (h : ℝ ≃ₜ punctCircle42) :
    Filter.Tendsto (fun i : ℕ => supMetric (pullbackDist42 h) ident42 (perturbed42 i))
      Filter.atTop (𝓝 0) := by
  have e : ∀ i : ℕ, pullbackDist42 h (-(i : ℝ)) (i : ℝ) = supMetric (pullbackDist42 h) ident42 (perturbed42 i) :=
    fun i => by
      rw [supMetric_ident42_perturbed42 (pullbackDist42_self h) (pullbackDist42_nonneg h) i]
      exact pullbackDist42_comm h _ _
  exact (tendsto_pullbackDist42_neg_self h).congr e

/-- Helper: the sup metric of a metric `ρ` on `ℝ` bounded by `B` is a metric on `ℕ → ℝ`. -/
private theorem isMetric_supMetric_of {ρ : ℝ → ℝ → ℝ} (hρ : IsMetric ρ) {B : ℝ} (hB : ∀ x y, ρ x y ≤ B) :
    IsMetric (fun f g : ℕ → ℝ => supMetric ρ f g) := by
  obtain ⟨⟨h1, h2, h3, h4⟩, h5⟩ := hρ
  have bdd : ∀ f g : ℕ → ℝ, BddAbove (Set.range fun x => ρ (f x) (g x)) := fun f g =>
    ⟨B, by rintro _ ⟨x, rfl⟩; exact hB _ _⟩
  refine ⟨⟨fun f => ?_, fun f g => ?_, fun f g => ?_, fun f g k => ?_⟩, fun f g hfg => ?_⟩
  · show (⨆ x, ρ (f x) (f x)) = 0
    simp only [h1, ciSup_const]
  · show 0 ≤ ⨆ x, ρ (f x) (g x)
    exact le_ciSup_of_le (bdd f g) 0 (h2 _ _)
  · show (⨆ x, ρ (f x) (g x)) = ⨆ x, ρ (g x) (f x)
    exact iSup_congr fun x => h3 _ _
  · show (⨆ x, ρ (f x) (k x)) ≤ (⨆ x, ρ (f x) (g x)) + ⨆ x, ρ (g x) (k x)
    refine ciSup_le fun x => ?_
    have a : ρ (f x) (g x) ≤ ⨆ y, ρ (f y) (g y) := le_ciSup (bdd f g) x
    have b : ρ (g x) (k x) ≤ ⨆ y, ρ (g y) (k y) := le_ciSup (bdd g k) x
    linarith [h4 (f x) (g x) (k x)]
  · funext x
    have hfg' : (⨆ y, ρ (f y) (g y)) = 0 := hfg
    have a : ρ (f x) (g x) ≤ ⨆ y, ρ (f y) (g y) := le_ciSup (bdd f g) x
    exact h5 _ _ (le_antisymm (by linarith) (h2 _ _))

/-- Engelking 4.2.14: the sup distance `ρ̂₁(f,g) = sup_x ρ₁(f x, g x)` is a metric on the mappings `ℕ → ℝ`
(the set `ℝ^ℕ`, which is the set of continuous maps since `ℕ` is discrete). -/
theorem isMetric_supMetric_minOneMetric :
    IsMetric (fun f g : ℕ → ℝ => supMetric (minOneMetric (dist : ℝ → ℝ → ℝ)) f g) :=
  isMetric_supMetric_of (isMetric_minOneMetric (isMetric_dist (X := ℝ))) (B := 1)
    (fun x y => show min 1 (dist x y) ≤ 1 from min_le_left _ _)

/-- Engelking 4.2.14: the sup distance `ρ̂₂(f,g) = sup_x ρ₂(f x, g x)` is a metric on the mappings `ℕ → ℝ`,
for any homeomorphism `h` of `ℝ` onto the punctured circle. -/
theorem isMetric_supMetric_pullbackDist42 (h : ℝ ≃ₜ punctCircle42) :
    IsMetric (fun f g : ℕ → ℝ => supMetric (pullbackDist42 h) f g) :=
  isMetric_supMetric_of (isMetric_pullbackDist42 h) (B := 2) (pullbackDist42_le_two h)

/-- Engelking 4.2.14: the sup metrics `ρ̂₁` and `ρ̂₂` on the mappings `ℕ → ℝ` are not equivalent, for any
homeomorphism `h` of `ℝ` onto the punctured circle, even though `ρ₁` and `ρ₂` are equivalent on `ℝ`. -/
theorem not_equivalentMetrics_supMetric_pullbackDist42 (h : ℝ ≃ₜ punctCircle42) :
    ¬ EquivalentMetrics (fun f g : ℕ → ℝ => supMetric (minOneMetric (dist : ℝ → ℝ → ℝ)) f g)
      (fun f g : ℕ → ℝ => supMetric (pullbackDist42 h) f g) := by
  intro heq
  have hconv := (equivalentMetrics_iff_same_convergence isMetric_supMetric_minOneMetric
    (isMetric_supMetric_pullbackDist42 h)).mp heq ident42 perturbed42
  have h2 : ConvergesTo (fun f g : ℕ → ℝ => supMetric (pullbackDist42 h) f g) perturbed42 ident42 :=
    tendsto_supMetric_pullbackDist42_ident42_perturbed42 h
  have h1 : Filter.Tendsto (fun i : ℕ => supMetric (minOneMetric (dist : ℝ → ℝ → ℝ)) ident42 (perturbed42 i))
      Filter.atTop (𝓝 0) := hconv.mpr h2
  have hT := h1.eventually (gt_mem_nhds (show (0 : ℝ) < 1 / 2 by norm_num))
  obtain ⟨i, hi1, hi2⟩ := (hT.and (Filter.eventually_ge_atTop 1)).exists
  rw [supMetric_minOneMetric_ident42_perturbed42 i hi2] at hi1
  norm_num at hi1

end Engelking

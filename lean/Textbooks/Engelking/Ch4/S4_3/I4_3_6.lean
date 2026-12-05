import Engelking.Glossary.Ch4
open Set Topology
open scoped BoundedContinuousFunction
namespace Engelking

universe u

/-- Triangle inequality in the form `|ρ(x,z) - ρ(y,z)| ≤ ρ(x,y)`. -/
private theorem i436_abs_sub_le {X : Type u} (ρ : X → X → ℝ) (hρ : IsPseudometric ρ) (x y z : X) :
    |ρ x z - ρ y z| ≤ ρ x y := by
  obtain ⟨_, _, hs, ht⟩ := id hρ
  have h1 := ht x y z
  have h2 := ht y x z
  have h3 := hs x y
  rw [abs_sub_le_iff]
  constructor <;> linarith

/-- The coordinates `(1/2)^n · min(1, ρ(x, u_n))` lie in `[0,1]`. -/
private theorem i436_coord_mem {X : Type u} (ρ : X → X → ℝ) (hρ : IsPseudometric ρ) (u : ℕ → X)
    (x : X) (n : ℕ) : (1/2 : ℝ) ^ n * min 1 (ρ x (u n)) ∈ Set.Icc (0 : ℝ) 1 := by
  obtain ⟨_, hnn, _, _⟩ := id hρ
  have h0 : (0 : ℝ) ≤ min 1 (ρ x (u n)) := le_min zero_le_one (hnn x (u n))
  have h1 : (1/2 : ℝ) ^ n ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
  have h2 : (0 : ℝ) ≤ (1/2 : ℝ) ^ n := by positivity
  have h3 : min 1 (ρ x (u n)) ≤ 1 := min_le_left _ _
  refine ⟨mul_nonneg h2 h0, ?_⟩
  calc (1/2 : ℝ) ^ n * min 1 (ρ x (u n)) ≤ 1 * 1 := mul_le_mul h1 h3 h0 zero_le_one
    _ = 1 := one_mul 1

/-- The bounded continuous map `ℕ → ℝ`, `n ↦ (1/2)^n · min(1, ρ(x, u_n))`, depending on `x`. -/
private noncomputable def i436_psi {X : Type u} (ρ : X → X → ℝ) (hρ : IsPseudometric ρ) (u : ℕ → X)
    (x : X) : ℕ →ᵇ ℝ :=
  BoundedContinuousFunction.mkOfBound
    ⟨fun n => (1/2 : ℝ) ^ n * min 1 (ρ x (u n)), continuous_of_discreteTopology⟩ 1
    (fun n m => Real.dist_le_of_mem_Icc_01 (i436_coord_mem ρ hρ u x n) (i436_coord_mem ρ hρ u x m))

private theorem i436_psi_apply {X : Type u} (ρ : X → X → ℝ) (hρ : IsPseudometric ρ) (u : ℕ → X)
    (x : X) (n : ℕ) : i436_psi ρ hρ u x n = (1/2 : ℝ) ^ n * min 1 (ρ x (u n)) := rfl

/-- `x ↦ ψ x` is `1`-Lipschitz from `ρ` to the sup metric. -/
private theorem i436_dist_psi_le {X : Type u} (ρ : X → X → ℝ) (hρ : IsPseudometric ρ) (u : ℕ → X)
    (x y : X) : dist (i436_psi ρ hρ u x) (i436_psi ρ hρ u y) ≤ ρ x y := by
  obtain ⟨_, hnn, _, _⟩ := id hρ
  rw [BoundedContinuousFunction.dist_le (hnn x y)]
  intro n
  rw [Real.dist_eq, i436_psi_apply, i436_psi_apply, ← mul_sub, abs_mul,
    abs_of_nonneg (show (0 : ℝ) ≤ (1/2 : ℝ) ^ n by positivity)]
  have h1 : |min 1 (ρ x (u n)) - min 1 (ρ y (u n))| ≤ ρ x y :=
    (abs_min_sub_min_le_max _ _ _ _).trans
      (max_le (by simp [hnn x y]) (i436_abs_sub_le ρ hρ x y (u n)))
  have h2 : (1/2 : ℝ) ^ n ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
  calc (1/2 : ℝ) ^ n * |min 1 (ρ x (u n)) - min 1 (ρ y (u n))|
      ≤ 1 * |min 1 (ρ x (u n)) - min 1 (ρ y (u n))| :=
        mul_le_mul_of_nonneg_right h2 (abs_nonneg _)
    _ ≤ ρ x y := by rw [one_mul]; exact h1

/-- Lower bound: if `ρ(x,y) ≥ η` then `ψ x` and `ψ y` are a fixed positive distance apart, the
constant depending only on `x` and `η`. This uses density of `u` at `x`. -/
private theorem i436_dist_psi_ge {X : Type u} (ρ : X → X → ℝ) (hρ : IsPseudometric ρ) (u : ℕ → X)
    (hu : ∀ x r, 0 < r → ∃ n, ρ x (u n) < r) (x : X) (η : ℝ) (hη : 0 < η) (hη1 : η ≤ 1) :
    ∃ n : ℕ, ∀ y, η ≤ ρ x y →
      (1/2 : ℝ) ^ n * (η / 3) ≤ dist (i436_psi ρ hρ u x) (i436_psi ρ hρ u y) := by
  obtain ⟨_, _, hsymm, htri⟩ := id hρ
  obtain ⟨n, hn⟩ := hu x (η / 3) (by positivity)
  refine ⟨n, fun y hy => ?_⟩
  have htri' := htri x (u n) y
  have hs' := hsymm (u n) y
  have hA : min 1 (ρ x (u n)) < η / 3 := lt_of_le_of_lt (min_le_right _ _) hn
  have hB : 2 * η / 3 ≤ min 1 (ρ y (u n)) := le_min (by linarith) (by linarith)
  have hd : η / 3 ≤ |min 1 (ρ x (u n)) - min 1 (ρ y (u n))| := by
    have : η / 3 ≤ min 1 (ρ y (u n)) - min 1 (ρ x (u n)) := by linarith
    exact this.trans ((le_abs_self _).trans (abs_sub_comm _ _).le)
  have hdist := BoundedContinuousFunction.dist_coe_le_dist
    (f := i436_psi ρ hρ u x) (g := i436_psi ρ hρ u y) n
  rw [i436_psi_apply, i436_psi_apply, Real.dist_eq, ← mul_sub, abs_mul,
    abs_of_nonneg (show (0 : ℝ) ≤ (1/2 : ℝ) ^ n by positivity)] at hdist
  have hpos : (0 : ℝ) ≤ (1/2 : ℝ) ^ n := by positivity
  calc (1/2 : ℝ) ^ n * (η / 3)
      ≤ (1/2 : ℝ) ^ n * |min 1 (ρ x (u n)) - min 1 (ρ y (u n))| :=
        mul_le_mul_of_nonneg_left hd hpos
    _ ≤ dist (i436_psi ρ hρ u x) (i436_psi ρ hρ u y) := hdist

/-- `ψ` is injective when `ρ` is a metric. -/
private theorem i436_psi_injective {X : Type u} (ρ : X → X → ℝ) (hρ : IsPseudometric ρ)
    (hz : ∀ x y, ρ x y = 0 → x = y) (u : ℕ → X)
    (hu : ∀ x r, 0 < r → ∃ n, ρ x (u n) < r) :
    Function.Injective (i436_psi ρ hρ u) := by
  intro x y hxy
  by_contra hne
  obtain ⟨_, hnn, _, _⟩ := id hρ
  have hpos : 0 < ρ x y := lt_of_le_of_ne (hnn x y) (fun h => hne (hz x y h.symm))
  have hη : 0 < min 1 (ρ x y) := lt_min one_pos hpos
  obtain ⟨n, hn⟩ := i436_dist_psi_ge ρ hρ u hu x (min 1 (ρ x y)) hη (min_le_left _ _)
  have h := hn y (min_le_right _ _)
  rw [hxy, dist_self] at h
  have : (0 : ℝ) < (1/2 : ℝ) ^ n * (min 1 (ρ x y) / 3) :=
    mul_pos (by positivity) (div_pos hη (by norm_num))
  linarith

/-- The sup-metric induced by `ψ` is a metric on `X`. -/
private theorem i436_isMetric_psi {X : Type u} (ρ : X → X → ℝ) (hρ : IsPseudometric ρ)
    (hz : ∀ x y, ρ x y = 0 → x = y) (u : ℕ → X)
    (hu : ∀ x r, 0 < r → ∃ n, ρ x (u n) < r) :
    IsMetric (fun x y => dist (i436_psi ρ hρ u x) (i436_psi ρ hρ u y)) := by
  unfold IsMetric IsPseudometric
  refine ⟨⟨fun x => dist_self _, fun x y => dist_nonneg, fun x y => dist_comm _ _,
    fun x y z => dist_triangle _ _ _⟩, fun x y h => ?_⟩
  exact i436_psi_injective ρ hρ hz u hu (dist_eq_zero.1 h)

/-- The topology of the sup-metric induced by `ψ` is the topology of `X`. -/
private theorem i436_top_psi {X : Type u} [TopologicalSpace X] (ρ : X → X → ℝ)
    (hρ : IsPseudometric ρ) (u : ℕ → X) (ht : metricTopology ρ = ‹TopologicalSpace X›)
    (hu : ∀ x r, 0 < r → ∃ n, ρ x (u n) < r) :
    metricTopology (fun x y => dist (i436_psi ρ hρ u x) (i436_psi ρ hρ u y))
      = ‹TopologicalSpace X› := by
  apply TopologicalSpace.ext
  funext U
  apply propext
  constructor
  · intro hU
    rw [isOpen_metricTopology_iff] at hU
    rw [← ht, isOpen_metricTopology_iff]
    intro x hx
    obtain ⟨r, hr, h⟩ := hU x hx
    exact ⟨r, hr, fun y hy => h y (lt_of_le_of_lt (i436_dist_psi_le ρ hρ u x y) hy)⟩
  · intro hU
    rw [← ht, isOpen_metricTopology_iff] at hU
    rw [isOpen_metricTopology_iff]
    intro x hx
    obtain ⟨r, hr, h⟩ := hU x hx
    obtain ⟨n, hn⟩ := i436_dist_psi_ge ρ hρ u hu x (min 1 r) (lt_min one_pos hr) (min_le_left _ _)
    refine ⟨(1/2 : ℝ) ^ n * (min 1 r / 3),
      mul_pos (by positivity) (div_pos (lt_min one_pos hr) (by norm_num)),
      fun y hy => h y (lt_of_not_ge fun hc => ?_)⟩
    have h2 := hn y (le_trans (min_le_right 1 r) hc)
    exact absurd hy (not_lt.2 h2)

/-- If two reals have floors in the same unit-box then they are within distance one. -/
private theorem i436_floor_close {s t : ℝ} (hs : 0 ≤ s) (ht : 0 ≤ t) (h : ⌊s⌋₊ = ⌊t⌋₊) :
    |s - t| < 1 := by
  have h1 := Nat.floor_le hs
  have h2 := Nat.lt_floor_add_one s
  have h3 := Nat.floor_le ht
  have h4 := Nat.lt_floor_add_one t
  rw [h] at h1 h2
  rw [abs_sub_lt_iff]
  constructor <;> linarith

/-- Same floor of `p/δ` and `q/δ` forces `|p - q| < δ`. -/
private theorem i436_close_of_floor {p q δ : ℝ} (hδ : 0 < δ) (hp : 0 ≤ p) (hq : 0 ≤ q)
    (h : ⌊p / δ⌋₊ = ⌊q / δ⌋₊) : |p - q| < δ := by
  have hδ' : δ ≠ 0 := hδ.ne'
  have h1 := i436_floor_close (div_nonneg hp hδ.le) (div_nonneg hq hδ.le) h
  have e : p - q = δ * (p / δ - q / δ) := by field_simp
  rw [e, abs_mul, abs_of_pos hδ]
  calc δ * |p / δ - q / δ| < δ * 1 := mul_lt_mul_of_pos_left h1 hδ
    _ = δ := mul_one δ

/-- The sup-metric induced by `ψ` makes `X` totally bounded. Pigeonhole on finitely many boxes
for the first `N` coordinates, the remaining coordinates being uniformly small. -/
private theorem i436_tb_psi {X : Type u} [Nonempty X] (ρ : X → X → ℝ) (hρ : IsPseudometric ρ)
    (u : ℕ → X) :
    IsTotallyBoundedMetric (fun x y => dist (i436_psi ρ hρ u x) (i436_psi ρ hρ u y)) := by
  obtain ⟨_, hnn, _, _⟩ := id hρ
  unfold IsTotallyBoundedMetric IsEpsDense
  intro ε hε
  have hδ : (0 : ℝ) < ε / 2 := half_pos hε
  obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one hδ (by norm_num : (1/2 : ℝ) < 1)
  let b : X → (Fin N → ℕ) := fun x i => ⌊min 1 (ρ x (u i)) / (ε / 2)⌋₊
  have hfin : (Set.range b).Finite := by
    refine (Set.Finite.pi (t := fun _ : Fin N => Set.Iic ⌊1 / (ε / 2)⌋₊)
      (fun _ => Set.finite_Iic _)).subset ?_
    rintro _ ⟨x, rfl⟩
    rw [Set.mem_pi]
    intro i _
    show ⌊min 1 (ρ x (u i)) / (ε / 2)⌋₊ ≤ ⌊1 / (ε / 2)⌋₊
    apply Nat.floor_mono
    exact div_le_div_of_nonneg_right (min_le_left _ _) hδ.le
  refine ⟨Function.invFun b '' Set.range b, hfin.image _, fun x => ?_⟩
  have hbx : b (Function.invFun b (b x)) = b x := Function.invFun_eq ⟨x, rfl⟩
  refine ⟨Function.invFun b (b x), ⟨b x, ⟨x, rfl⟩, rfl⟩, ?_⟩
  show dist (i436_psi ρ hρ u x) (i436_psi ρ hρ u (Function.invFun b (b x))) < ε
  refine lt_of_le_of_lt ((BoundedContinuousFunction.dist_le hδ.le).2 ?_) (by linarith)
  intro n
  rw [i436_psi_apply, i436_psi_apply, Real.dist_eq, ← mul_sub, abs_mul,
    abs_of_nonneg (show (0 : ℝ) ≤ (1/2 : ℝ) ^ n by positivity)]
  have hw1 : (1/2 : ℝ) ^ n ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
  by_cases hn : n < N
  · have hfl : ⌊min 1 (ρ (Function.invFun b (b x)) (u n)) / (ε / 2)⌋₊
        = ⌊min 1 (ρ x (u n)) / (ε / 2)⌋₊ := congrFun hbx ⟨n, hn⟩
    have hpa : 0 ≤ min 1 (ρ (Function.invFun b (b x)) (u n)) :=
      le_min zero_le_one (hnn _ _)
    have hpx : 0 ≤ min 1 (ρ x (u n)) := le_min zero_le_one (hnn _ _)
    have hlt := i436_close_of_floor hδ hpa hpx hfl
    calc (1/2 : ℝ) ^ n * |min 1 (ρ x (u n)) - min 1 (ρ (Function.invFun b (b x)) (u n))|
        ≤ 1 * |min 1 (ρ x (u n)) - min 1 (ρ (Function.invFun b (b x)) (u n))| :=
          mul_le_mul_of_nonneg_right hw1 (abs_nonneg _)
      _ ≤ ε / 2 := by
          rw [one_mul, abs_sub_comm]
          exact hlt.le
  · have hNn : N ≤ n := not_lt.1 hn
    have hw : (1/2 : ℝ) ^ n ≤ (1/2 : ℝ) ^ N :=
      pow_le_pow_of_le_one (by norm_num) (by norm_num) hNn
    have hd1 : |min 1 (ρ x (u n)) - min 1 (ρ (Function.invFun b (b x)) (u n))| ≤ 1 := by
      have := Real.dist_le_of_mem_Icc_01
        (x := min 1 (ρ x (u n))) (y := min 1 (ρ (Function.invFun b (b x)) (u n)))
        ⟨le_min zero_le_one (hnn _ _), min_le_left _ _⟩
        ⟨le_min zero_le_one (hnn _ _), min_le_left _ _⟩
      rwa [Real.dist_eq] at this
    calc (1/2 : ℝ) ^ n * |min 1 (ρ x (u n)) - min 1 (ρ (Function.invFun b (b x)) (u n))|
        ≤ (1/2 : ℝ) ^ n * 1 := mul_le_mul_of_nonneg_left hd1 (by positivity)
      _ = (1/2 : ℝ) ^ n := mul_one _
      _ ≤ (1/2 : ℝ) ^ N := hw
      _ ≤ ε / 2 := hN.le

/-- A metrizable space with a countable dense set `u` carries a totally bounded metric inducing
its topology (used for the converse direction). -/
private theorem i436_tb_of_dense {X : Type u} [TopologicalSpace X] [Nonempty X]
    (ρ : X → X → ℝ) (hρ : IsPseudometric ρ) (hz : ∀ x y, ρ x y = 0 → x = y)
    (ht : metricTopology ρ = ‹TopologicalSpace X›)
    (u : ℕ → X) (hu : ∀ x r, 0 < r → ∃ n, ρ x (u n) < r) :
    IsMetricOn (fun x y => dist (i436_psi ρ hρ u x) (i436_psi ρ hρ u y)) ∧
      IsTotallyBoundedMetric (fun x y => dist (i436_psi ρ hρ u x) (i436_psi ρ hρ u y)) :=
  And.intro (And.intro (i436_isMetric_psi ρ hρ hz u hu) (i436_top_psi ρ hρ u ht hu))
    (i436_tb_psi ρ hρ u)

/-- Engelking 4.3.6. A topological space admits a totally bounded metric inducing its topology
exactly when it is regular and second-countable. -/
theorem isMetrizableByTotallyBounded_iff_regular_secondCountable (X : Type u)
    [TopologicalSpace X] :
    IsMetrizableByTotallyBounded X ↔ IsRegularSpace X ∧ SecondCountable X := by
  constructor
  · intro h
    unfold IsMetrizableByTotallyBounded at h
    obtain ⟨ρ, hρ, hb⟩ := h
    obtain ⟨hm, ht⟩ := hρ
    have hb' : ∀ ε : ℝ, 0 < ε → ∃ A : Set X, A.Finite ∧ ∀ x, ∃ x' ∈ A, ρ x x' < ε := hb
    have hMS : TopologicalSpace.MetrizableSpace X :=
      isMetrizable_iff_metrizableSpace.1 (Exists.intro ρ (And.intro hm ht))
    have hsep : TopologicalSpace.SeparableSpace X := by
      choose A hAfin hAdense using fun n : ℕ => hb' (1 / ((n : ℝ) + 1)) (by positivity)
      refine ⟨⋃ n, A n, Set.countable_iUnion fun n => (hAfin n).countable, ?_⟩
      refine dense_iff_inter_open.2 fun U hU hne => ?_
      obtain ⟨x, hx⟩ := hne
      rw [← ht, isOpen_metricTopology_iff] at hU
      obtain ⟨r, hr, hball⟩ := hU x hx
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hr
      obtain ⟨a, ha, hxa⟩ := hAdense n x
      exact ⟨a, hball a (lt_trans hxa hn), Set.mem_iUnion.2 ⟨n, ha⟩⟩
    refine ⟨(isRegularSpace_iff_t3Space).2 inferInstance, secondCountable_iff.2 ?_⟩
    have := hsep
    let := TopologicalSpace.pseudoMetrizableSpaceUniformity X
    have := TopologicalSpace.pseudoMetrizableSpaceUniformity_countably_generated X
    exact UniformSpace.secondCountable_of_separable X
  · rintro ⟨hR, hS⟩
    have hT3 : T3Space X := (isRegularSpace_iff_t3Space).1 hR
    have hS' : SecondCountableTopology X := secondCountable_iff.1 hS
    have hMS : TopologicalSpace.MetrizableSpace X := inferInstance
    obtain ⟨ρ, hρ⟩ := isMetrizable_iff_metrizableSpace.2 hMS
    obtain ⟨hm, ht⟩ := hρ
    obtain ⟨hpm, hz⟩ := hm
    unfold IsMetrizableByTotallyBounded
    rcases isEmpty_or_nonempty X with hE | hNE
    · refine Exists.intro ρ (And.intro (And.intro (And.intro hpm hz) ht) ?_)
      unfold IsTotallyBoundedMetric IsEpsDense
      intro ε _
      exact ⟨∅, Set.finite_empty, fun x => isEmptyElim x⟩
    · have := hNE
      obtain ⟨u, hu⟩ := TopologicalSpace.exists_dense_seq X
      have hdense : ∀ x r, 0 < r → ∃ n, ρ x (u n) < r := by
        intro x r hr
        obtain ⟨hself, _, _, htri⟩ := id hpm
        have hopen : IsOpen[metricTopology ρ] {y | ρ x y < r} := by
          rw [isOpen_metricTopology_iff]
          intro y hy
          have hy' : ρ x y < r := hy
          refine ⟨r - ρ x y, by linarith, fun z hz' => ?_⟩
          have hz'' : ρ y z < r - ρ x y := hz'
          have := htri x y z
          show ρ x z < r
          linarith
        rw [ht] at hopen
        obtain ⟨_, ⟨n, rfl⟩, hn⟩ :=
          Dense.exists_mem_open hu hopen ⟨x, show ρ x x < r by rw [hself]; exact hr⟩
        exact ⟨n, hn⟩
      exact Exists.intro (fun x y => dist (i436_psi ρ hpm u x) (i436_psi ρ hpm u y))
        (i436_tb_of_dense ρ hpm hz ht u hdense)

end Engelking

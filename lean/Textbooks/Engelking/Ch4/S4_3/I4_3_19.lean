import Engelking.Glossary.Ch4
import Engelking.Ch4.S4_1.I4_1_15
import Engelking.Ch4.S4_3.I4_3_2
import Engelking.Ch4.S4_3.I4_3_14
import Engelking.Ch4.S4_3.I4_3_18
open Set Topology
namespace Engelking

universe u

/-- Helper: density in a metric topology, read off from the metric. -/
private theorem i4319_dense_iff {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ) (S : Set X) :
    @Dense X (metricTopology ρ) S ↔ ∀ x : X, ∀ ε : ℝ, 0 < ε → ∃ s ∈ S, ρ x s < ε := by
  let _m := hρ.toMetricSpace
  rw [← hρ.toMetricSpace_topology, Metric.dense_iff]
  constructor
  · intro h x ε hε
    obtain ⟨y, hy, hyS⟩ := h x ε hε
    have hxy : dist x y < ε := by
      rw [dist_comm]
      exact Metric.mem_ball.1 hy
    exact ⟨y, hyS, hxy⟩
  · intro h x r hr
    obtain ⟨s, hs, hlt⟩ := h x r hr
    refine ⟨s, Metric.mem_ball.2 ?_, hs⟩
    rw [dist_comm]
    exact hlt

/-- Helper: a metric topology is `T1`. -/
private theorem i4319_t1 {Z : Type u} {σ : Z → Z → ℝ} (hσ : IsMetric σ) :
    @T1Space Z (metricTopology σ) := by
  let _m := hσ.toMetricSpace
  rw [← hσ.toMetricSpace_topology]
  infer_instance

/-- Helper: a finite dense set in a `T1` space is the whole space. -/
private theorem i4319_eq_univ {Z : Type u} [TopologicalSpace Z] [T1Space Z] {E : Set Z}
    (hE : E.Finite) (hd : Dense E) : E = univ :=
  hE.isClosed.closure_eq.symm.trans hd.closure_eq

/-- Helper: in a metrizable space, weight is at most `m` iff there is a dense set of cardinality at most `m`
(Engelking 4.1.15, the equivalence of (i) and (vii)). -/
private theorem i4319_weight_le {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X)
    (m : Cardinal.{u}) :
    weight X ≤ m ↔ ∃ D : Set X, Dense D ∧ Cardinal.mk D ≤ m := by
  rw [weight_le_iff]
  exact (isMetrizable_tfae_card_le hX m).out 1 7

/-- Helper: the image of a dense set under an isometry into a space where the image of the isometry is dense
is dense. -/
private theorem i4319_dense_image {X Z : Type u} {ρ : X → X → ℝ} {σ : Z → Z → ℝ}
    (hρ : IsMetric ρ) (hσ : IsMetric σ) (f : X → Z) (hf : IsIsometryWrt ρ σ f)
    (hd : @Dense Z (metricTopology σ) (Set.range f)) (D : Set X)
    (hDd : @Dense X (metricTopology ρ) D) :
    @Dense Z (metricTopology σ) (f '' D) := by
  rw [i4319_dense_iff hσ] at hd ⊢
  rw [i4319_dense_iff hρ] at hDd
  intro z ε hε
  obtain ⟨_, ⟨x, rfl⟩, hx⟩ := hd z (ε / 2) (by linarith)
  obtain ⟨d, hdD, hxd⟩ := hDd x (ε / 2) (by linarith)
  refine ⟨f d, ⟨d, hdD, rfl⟩, ?_⟩
  have h1 := hσ.1.2.2.2 z (f x) (f d)
  rw [hf x d] at h1
  linarith

/-- Helper: from a dense set of cardinality at most `m` in the completion, one gets a dense set of the same
bound in the original space (infinite `m` by approximating, finite `m` because then the completion is finite). -/
private theorem i4319_dense_preimage {X Z : Type u} {ρ : X → X → ℝ} {σ : Z → Z → ℝ}
    (hρ : IsMetric ρ) (hσ : IsMetric σ) (f : X → Z) (hf : IsIsometryWrt ρ σ f)
    (hd : @Dense Z (metricTopology σ) (Set.range f)) (m : Cardinal.{u}) (E : Set Z)
    (hEd : @Dense Z (metricTopology σ) E) (hEm : Cardinal.mk E ≤ m) :
    ∃ D : Set X, @Dense X (metricTopology ρ) D ∧ Cardinal.mk D ≤ m := by
  have hinj : Function.Injective f := by
    intro x y h
    apply hρ.2 x y
    have h1 := hf x y
    rw [h, hσ.1.1 (f y)] at h1
    exact h1.symm
  by_cases hm : Cardinal.aleph0 ≤ m
  · rw [i4319_dense_iff hσ] at hEd hd
    have hex : ∀ (e : E) (n : ℕ), ∃ x : X, σ (e : Z) (f x) < 1 / ((n : ℝ) + 1) := by
      intro e n
      obtain ⟨_, ⟨x, rfl⟩, hx⟩ := hd (e : Z) (1 / ((n : ℝ) + 1)) (by positivity)
      exact ⟨x, hx⟩
    choose g hg using hex
    refine ⟨Set.range (fun p : E × ℕ => g p.1 p.2), ?_, ?_⟩
    · rw [i4319_dense_iff hρ]
      intro x0 ε hε
      obtain ⟨e, he, hel⟩ := hEd (f x0) (ε / 3) (by linarith)
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt (show 0 < ε / 3 by linarith)
      refine ⟨g ⟨e, he⟩ n, ⟨(⟨e, he⟩, n), rfl⟩, ?_⟩
      have h1 := hσ.1.2.2.2 (f x0) e (f (g ⟨e, he⟩ n))
      rw [hf x0 (g ⟨e, he⟩ n)] at h1
      have h2 : σ e (f (g ⟨e, he⟩ n)) < 1 / ((n : ℝ) + 1) := hg ⟨e, he⟩ n
      linarith
    · have hp : Cardinal.mk (E × ℕ) = Cardinal.mk E * Cardinal.aleph0 := by
        rw [Cardinal.mk_prod, Cardinal.mk_nat, Cardinal.lift_aleph0, Cardinal.lift_uzero]
      calc Cardinal.mk (Set.range (fun p : E × ℕ => g p.1 p.2))
          ≤ Cardinal.mk (E × ℕ) := Cardinal.mk_range_le
        _ ≤ m := by
          rw [hp]
          exact (Cardinal.mul_le_max _ _).trans (max_le (max_le hEm hm) hm)
  · rw [not_le] at hm
    have hEf : E.Finite := Cardinal.lt_aleph0_iff_set_finite.1 (lt_of_le_of_lt hEm hm)
    have hEu : E = univ := @i4319_eq_univ Z (metricTopology σ) (i4319_t1 hσ) E hEf hEd
    refine ⟨univ, @dense_univ X (metricTopology ρ), ?_⟩
    rw [hEu, Cardinal.mk_univ] at hEm
    rw [Cardinal.mk_univ]
    exact (Cardinal.mk_le_of_injective hinj).trans hEm

/-- Engelking 4.3.19. Existence part: every metric space `(X, ρ)` has a completion, that is, a complete metric
space `(Z, σ)` containing a dense subspace isometric to `(X, ρ)`. -/
theorem exists_isCompletionOf_of_isMetric {X : Type u} (ρ : X → X → ℝ) (hρ : IsMetric ρ) :
    ∃ (Z : Type u) (σ : Z → Z → ℝ), IsCompletionOf ρ σ := by
  obtain ⟨Y, τ, hτ, hc, f, hf⟩ := exists_complete_metric_isometric_embedding ρ hρ
  let _m := hτ.toMetricSpace
  have hYc : CompleteSpace Y :=
    (@isCompleteMetric_dist_iff Y hτ.toMetricSpace.toPseudoMetricSpace).1 hc
  have hcl : IsClosed (closure (range f)) := isClosed_closure
  have : CompleteSpace ↥(closure (range f)) := hcl.completeSpace_coe
  have hσ' : IsMetric (dist : ↥(closure (range f)) → ↥(closure (range f)) → ℝ) := isMetric_dist
  refine ⟨↥(closure (range f)), dist, ?_⟩
  unfold IsCompletionOf
  refine ⟨hσ', ?_, fun x => ⟨f x, subset_closure ⟨x, rfl⟩⟩, ?_, ?_⟩
  · exact (isCompleteMetric_dist_iff).2 inferInstance
  · intro x y
    exact hf x y
  · rw [i4319_dense_iff hσ']
    intro z ε hε
    obtain ⟨_, ⟨x, rfl⟩, hb⟩ := Metric.mem_closure_iff.1 z.2 ε hε
    refine ⟨⟨f x, subset_closure ⟨x, rfl⟩⟩, ⟨x, rfl⟩, ?_⟩
    rw [Subtype.dist_eq]
    exact hb

/-- Engelking 4.3.19. Uniqueness part: any two completions of a metric space `(X, ρ)` are isometric to each
other. -/
theorem areIsometric_of_isCompletionOf {X : Type u} (ρ : X → X → ℝ) (hρ : IsMetric ρ)
    {Z₁ Z₂ : Type u} (σ₁ : Z₁ → Z₁ → ℝ) (σ₂ : Z₂ → Z₂ → ℝ)
    (h₁ : IsCompletionOf ρ σ₁) (h₂ : IsCompletionOf ρ σ₂) :
    AreIsometric σ₁ σ₂ := by
  obtain ⟨hσ₁, hc₁, f₁, hf₁, hd₁⟩ := h₁
  obtain ⟨hσ₂, hc₂, f₂, hf₂, hd₂⟩ := h₂
  have hinj₁ : Function.Injective f₁ := by
    intro x y h
    apply hρ.2 x y
    have h1 := hf₁ x y
    rw [h, hσ₁.1.1 (f₁ y)] at h1
    exact h1.symm
  have hinj₂ : Function.Injective f₂ := by
    intro x y h
    apply hρ.2 x y
    have h1 := hf₂ x y
    rw [h, hσ₂.1.1 (f₂ y)] at h1
    exact h1.symm
  let e₁ := Equiv.ofInjective f₁ hinj₁
  let e₂ := Equiv.ofInjective f₂ hinj₂
  let φ : Set.range f₁ ≃ Set.range f₂ := e₁.symm.trans e₂
  have hφ : ∀ a : Set.range f₁, ((φ a : Set.range f₂) : Z₂) = f₂ (e₁.symm a) := fun a => rfl
  have hfa : ∀ a : Set.range f₁, (a : Z₁) = f₁ (e₁.symm a) := by
    intro a
    have h2 : ((e₁ (e₁.symm a) : Set.range f₁) : Z₁) = (a : Z₁) :=
      congrArg Subtype.val (e₁.apply_symm_apply a)
    exact h2.symm
  have hiso : IsIsometryWrt (restrictMetric σ₁ (Set.range f₁))
      (restrictMetric σ₂ (Set.range f₂)) φ := by
    intro a b
    show σ₂ ((φ a : Set.range f₂) : Z₂) ((φ b : Set.range f₂) : Z₂) = σ₁ (a : Z₁) (b : Z₁)
    rw [hφ a, hφ b, hf₂, hfa a, hfa b, hf₁]
  obtain ⟨F, hFbij, hFiso, -⟩ := exists_isometry_extension_of_dense_isometry σ₁ σ₂ hσ₁ hσ₂ hc₁ hc₂
    (Set.range f₁) (Set.range f₂) hd₁ hd₂ φ φ.bijective hiso
  exact ⟨F, hFbij, hFiso⟩

/-- Engelking 4.3.19. Weight part: for a completion `(Z, σ)` of a metric space `(X, ρ)`, the weight of `Z` in the
metric topology of `σ` equals the weight of `X` in the metric topology of `ρ`. -/
theorem weight_isCompletionOf_eq {X Z : Type u} (ρ : X → X → ℝ) (hρ : IsMetric ρ)
    (σ : Z → Z → ℝ) (h : IsCompletionOf ρ σ) :
    @weight Z (metricTopology σ) = @weight X (metricTopology ρ) := by
  obtain ⟨hσ, -, f, hf, hd⟩ := h
  have hX : @IsMetrizable X (metricTopology ρ) := ⟨ρ, hρ, rfl⟩
  have hZ : @IsMetrizable Z (metricTopology σ) := ⟨σ, hσ, rfl⟩
  have key : ∀ m : Cardinal.{u},
      @weight Z (metricTopology σ) ≤ m ↔ @weight X (metricTopology ρ) ≤ m := by
    intro m
    rw [@i4319_weight_le Z (metricTopology σ) hZ m, @i4319_weight_le X (metricTopology ρ) hX m]
    constructor
    · rintro ⟨E, hE, hEm⟩
      exact i4319_dense_preimage hρ hσ f hf hd m E hE hEm
    · rintro ⟨D, hD, hDm⟩
      exact ⟨f '' D, i4319_dense_image hρ hσ f hf hd D hD, Cardinal.mk_image_le.trans hDm⟩
  exact le_antisymm ((key (@weight X (metricTopology ρ))).2 le_rfl)
    ((key (@weight Z (metricTopology σ))).1 le_rfl)

/-- Engelking 4.3.19. Total boundedness part: if a metric space `(X, ρ)` is totally bounded, then so is every
completion `(Z, σ)` of it. -/
theorem isTotallyBoundedMetric_of_isCompletionOf {X Z : Type u} (ρ : X → X → ℝ) (hρ : IsMetric ρ)
    (hb : IsTotallyBoundedMetric ρ) (σ : Z → Z → ℝ) (h : IsCompletionOf ρ σ) :
    IsTotallyBoundedMetric σ := by
  have _hρ := hρ
  obtain ⟨hσ, -, f, hf, hd⟩ := h
  rw [i4319_dense_iff hσ] at hd
  intro ε hε
  obtain ⟨B, hBf, hB⟩ := hb (ε / 2) (by linarith)
  refine ⟨f '' B, hBf.image f, ?_⟩
  intro z
  obtain ⟨_, ⟨x, rfl⟩, hx⟩ := hd z (ε / 2) (by linarith)
  obtain ⟨b, hbB, hxb⟩ := hB x
  refine ⟨f b, ⟨b, hbB, rfl⟩, ?_⟩
  have h1 := hσ.1.2.2.2 z (f x) (f b)
  rw [hf x b] at h1
  linarith

end Engelking

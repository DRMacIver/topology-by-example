import Engelking.Glossary.Ch4
open Set Topology
namespace Engelking

universe u v

/-- Auxiliary: in a metric space, Engelking's diameter (with the metric `dist`) is Mathlib's
extended diameter. -/
private theorem diam_dist_eq_ediam {X : Type u} [MetricSpace X] (A : Set X) :
    diam (dist : X → X → ℝ) A = Metric.ediam A := by
  simp only [diam, Metric.ediam, edist_dist]

/-- Auxiliary: the statement for a Mathlib metric space, with Mathlib's extended diameter. -/
private theorem core_metric {X : Type u} [MetricSpace X] :
    CompleteSpace X ↔
      ∀ (S : Type v) (F : S → Set X), (∀ s, IsClosed (F s)) → FiniteIntersectionProperty F →
        (∀ ε : ℝ, 0 < ε → ∃ s, Metric.ediam (F s) < ENNReal.ofReal ε) → (⋂ s, F s).Nonempty := by
  classical
  constructor
  · intro hc S F hcl hfip hsmall
    unfold FiniteIntersectionProperty at hfip
    obtain ⟨hne, hT⟩ := hfip
    choose σ hσ using fun j : ℕ => hsmall (1 / ((j : ℝ) + 1)) (by positivity)
    have hbd : ∀ n, Bornology.IsBounded (F (σ n)) := fun n =>
      Metric.isBounded_iff_ediam_ne_top.2 (ne_top_of_lt (hσ n))
    have hdiam : ∀ n, Metric.diam (F (σ n)) ≤ 1 / ((n : ℝ) + 1) := by
      intro n
      unfold Metric.diam
      exact ENNReal.toReal_le_of_le_ofReal (by positivity) (hσ n).le
    have htend : Filter.Tendsto (fun n => Metric.diam (F (σ n))) Filter.atTop (𝓝 0) :=
      tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
        tendsto_one_div_add_atTop_nhds_zero_nat (fun n => Metric.diam_nonneg) hdiam
    have hfin : ∀ s₀ : S, ∀ N : ℕ, (F s₀ ∩ ⋂ j, ⋂ (_ : j ≤ N), F (σ j)).Nonempty := by
      intro s₀ N
      refine (hT (insert s₀ ((Finset.range (N + 1)).image σ)) (Finset.insert_nonempty _ _)).mono ?_
      intro x hx
      refine ⟨mem_iInter₂.1 hx s₀ (Finset.mem_insert_self _ _), mem_iInter₂.2 fun j hj =>
        mem_iInter₂.1 hx (σ j) (Finset.mem_insert_of_mem
          (Finset.mem_image_of_mem σ (Finset.mem_range.2 (Nat.lt_succ_of_le hj))))⟩
    have hmain : ∀ s₀ : S, (F s₀ ∩ ⋂ j, F (σ j)).Nonempty := by
      intro s₀
      have hsub : ∀ n, (F s₀ ∩ ⋂ j, ⋂ (_ : j ≤ n), F (σ j)) ⊆ F (σ n) :=
        fun n x hx => mem_iInter₂.1 hx.2 n le_rfl
      have hcl' : ∀ n, IsClosed (F s₀ ∩ ⋂ j, ⋂ (_ : j ≤ n), F (σ j)) := fun n =>
        (hcl s₀).inter (isClosed_iInter fun j => isClosed_iInter fun _ => hcl _)
      have hbb : ∀ n, Bornology.IsBounded (F s₀ ∩ ⋂ j, ⋂ (_ : j ≤ n), F (σ j)) := fun n =>
        (hbd n).subset (hsub n)
      have hnonempty : ∀ N : ℕ, (⋂ n ≤ N, F s₀ ∩ ⋂ j, ⋂ (_ : j ≤ n), F (σ j)).Nonempty := fun N =>
        (hfin s₀ N).mono fun x (hx : x ∈ F s₀ ∩ ⋂ j, ⋂ (_ : j ≤ N), F (σ j)) =>
          mem_iInter₂.2 fun n (hn : n ≤ N) =>
            ⟨hx.1, mem_iInter₂.2 fun j (hj : j ≤ n) => mem_iInter₂.1 hx.2 j (le_trans hj hn)⟩
      have htend' : Filter.Tendsto
          (fun n => Metric.diam (F s₀ ∩ ⋂ j, ⋂ (_ : j ≤ n), F (σ j))) Filter.atTop (𝓝 0) :=
        tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds htend
          (fun n => Metric.diam_nonneg) (fun n => Metric.diam_mono (hsub n) (hbd n))
      obtain ⟨y, hy⟩ := Metric.nonempty_iInter_of_nonempty_biInter hcl' hbb hnonempty htend'
      refine ⟨y, (mem_iInter.1 hy 0).1, mem_iInter.2 fun j => ?_⟩
      exact mem_iInter₂.1 (mem_iInter.1 hy j).2 j le_rfl
    obtain ⟨s₁⟩ := hne
    obtain ⟨y, hy⟩ := hmain s₁
    refine ⟨y, mem_iInter.2 fun s => ?_⟩
    obtain ⟨z, hzs, hz⟩ := hmain s
    have hdist : dist y z ≤ 0 :=
      ge_of_tendsto htend (Filter.Eventually.of_forall fun n =>
        Metric.dist_le_diam_of_mem (hbd n) (mem_iInter.1 hy.2 n) (mem_iInter.1 hz n))
    rw [dist_le_zero.1 hdist]
    exact hzs
  · intro h
    apply Metric.complete_of_cauchySeq_tendsto
    intro u hu
    have hfip : FiniteIntersectionProperty (fun n : ULift.{v} ℕ => closure (u '' Set.Ici n.down)) := by
      refine ⟨⟨ULift.up 0⟩, fun T _ => ⟨u (T.sup (fun n : ULift.{v} ℕ => n.down)), mem_iInter₂.2 fun s hs =>
        subset_closure ⟨T.sup (fun n : ULift.{v} ℕ => n.down),
          Set.mem_Ici.2 (Finset.le_sup (f := fun n : ULift.{v} ℕ => n.down) hs), rfl⟩⟩⟩
    have hsmall : ∀ ε : ℝ, 0 < ε → ∃ s : ULift.{v} ℕ,
        Metric.ediam (closure (u '' Set.Ici s.down)) < ENNReal.ofReal ε := by
      intro ε hε
      obtain ⟨N, hN⟩ := Metric.cauchySeq_iff'.1 hu (ε / 4) (by positivity)
      refine ⟨ULift.up N, ?_⟩
      rw [Metric.ediam_closure]
      have hb : Metric.ediam (u '' Set.Ici N) ≤ ENNReal.ofReal (ε / 2) := by
        apply Metric.ediam_le_of_forall_dist_le
        rintro _ ⟨i, hi, rfl⟩ _ ⟨j, hj, rfl⟩
        have hi' : N ≤ i := hi
        have hj' : N ≤ j := hj
        have h1 := hN i hi'
        have h2 := hN j hj'
        have h3 := dist_triangle_right (u i) (u j) (u N)
        linarith
      exact lt_of_le_of_lt hb ((ENNReal.ofReal_lt_ofReal_iff (by positivity)).2 (by linarith))
    obtain ⟨x, hx⟩ := h (ULift.{v} ℕ) (fun n : ULift.{v} ℕ => closure (u '' Set.Ici n.down))
      (fun _ => isClosed_closure) hfip hsmall
    refine ⟨x, ?_⟩
    rw [Metric.tendsto_atTop]
    intro ε hε
    obtain ⟨M, hM⟩ := Metric.cauchySeq_iff'.1 hu (ε / 3) (by positivity)
    obtain ⟨_, ⟨k, hk, rfl⟩, hxk⟩ :=
      Metric.mem_closure_iff.1 (mem_iInter.1 hx ⟨M⟩) (ε / 3) (by positivity)
    refine ⟨M, fun n hn => ?_⟩
    have hk' : M ≤ k := hk
    have h1 := hM n hn
    have h2 := hM k hk'
    have h3 := dist_triangle (u n) (u M) x
    have h4 := dist_triangle (u M) (u k) x
    rw [dist_comm x (u k)] at hxk
    rw [dist_comm (u M) (u k)] at h4
    linarith

/-- Engelking 4.3.10. A metric space `(X, ρ)` is complete if and only if every indexed family of
closed sets with the finite intersection property, which for every `ε > 0` contains a member of
diameter less than `ε`, has non-empty intersection. Closedness is taken in the topology `metricTopology ρ`. -/
theorem isCompleteMetric_iff_nonempty_iInter_of_fip_of_small_diam {X : Type u}
    (ρ : X → X → ℝ) (hρ : IsMetric ρ) :
    IsCompleteMetric ρ ↔
      ∀ (S : Type v) (F : S → Set X),
        (∀ s, @IsClosed X (metricTopology ρ) (F s)) →
        FiniteIntersectionProperty F →
        (∀ ε : ℝ, 0 < ε → ∃ s, diam ρ (F s) < ENNReal.ofReal ε) →
        (⋂ s, F s).Nonempty := by
  let m : MetricSpace X := hρ.toMetricSpace
  have hτ : m.toUniformSpace.toTopologicalSpace = metricTopology ρ :=
    IsMetric.toMetricSpace_topology hρ
  have hc : IsCompleteMetric ρ ↔ CompleteSpace X := isCompleteMetric_dist_iff
  have hd : ∀ A : Set X, diam ρ A = Metric.ediam A := fun A => diam_dist_eq_ediam A
  rw [hc, ← hτ]
  simp only [hd]
  exact core_metric

end Engelking

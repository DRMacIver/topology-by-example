import Engelking.Glossary.Ch4
import Engelking.Ch4.S4_1.I4_1_17
open Set Topology Filter
namespace Engelking

universe u

/-- Engelking 4.3.7 (helper). In the discrete metric, a Cauchy sequence is eventually constant: after
some index `N` all terms equal the `N`-th one, since two distinct points are at distance `1`. -/
private theorem exists_eventually_const_aux {X : Type u} (s : ℕ → X)
    (hs : IsCauchySeqMetric (discreteMetric X) s) :
    ∃ N : ℕ, ∀ i, N ≤ i → s i = s N := by
  obtain ⟨N, hN⟩ := hs (1 / 2) (by norm_num)
  refine ⟨N, fun i hi => ?_⟩
  by_contra hne
  have h := hN i hi
  have h1 : discreteMetric X (s i) (s N) = 1 := by simp [discreteMetric, hne]
  rw [h1] at h
  norm_num at h

/-- Engelking 4.3.7. The discrete metric space of 4.1.4 is complete. -/
theorem isCompleteMetric_discreteMetric (X : Type u) :
    IsCompleteMetric (discreteMetric X) := by
  intro s hs
  obtain ⟨N, hN⟩ := exists_eventually_const_aux s hs
  refine ⟨s N, ?_⟩
  unfold ConvergesTo
  have hev : (fun i => discreteMetric X (s N) (s i)) =ᶠ[atTop] fun _ => (0:ℝ) := by
    filter_upwards [eventually_ge_atTop N] with i hi
    rw [hN i hi]
    simp [discreteMetric]
  exact tendsto_const_nhds.congr' hev.symm

/-- Engelking 4.3.7. In the discrete metric space of 4.1.4, every Cauchy sequence is eventually
constant. -/
theorem exists_eventually_const_of_isCauchySeqMetric_discreteMetric {X : Type u}
    (s : ℕ → X) (hs : IsCauchySeqMetric (discreteMetric X) s) :
    ∃ N : ℕ, ∀ i, N ≤ i → s i = s N := by
  exact exists_eventually_const_aux s hs

/-- Engelking 4.3.7. The real line with its natural metric is a complete metric space. -/
theorem isCompleteMetric_real_dist :
    IsCompleteMetric (dist : ℝ → ℝ → ℝ) :=
  isCompleteMetric_dist_iff.2 inferInstance

/-- Engelking 4.3.7. Every closed interval `[a, b]` of the real line, with the restricted natural
metric, is a complete metric space. -/
theorem isCompleteMetric_dist_Icc (a b : ℝ) (hab : a ≤ b) :
    IsCompleteMetric (dist : ↥(Set.Icc a b) → ↥(Set.Icc a b) → ℝ) := by
  exact (fun _ : a ≤ b => isCompleteMetric_dist_iff.2 isClosed_Icc.isComplete.completeSpace_coe) hab

/-- Engelking 4.3.7 (cf. Theorem 4.3.28). Every compact metric space is complete. -/
theorem isCompleteMetric_dist_of_compactSpace (X : Type u) [MetricSpace X] [CompactSpace X] :
    IsCompleteMetric (dist : X → X → ℝ) :=
  isCompleteMetric_dist_iff.2 inferInstance

-- LOCAL DEF
/-- Engelking 4.3.7. The sequence `n ↦ 1 - 1/(n+1)` (the book's `1 - 1/n`, indexed from
0), regarded as a sequence in the open interval `(-1, 1)`. -/
noncomputable def oneMinusInvSeqInOpenInterval : ℕ → ↥(Set.Ioo (-1:ℝ) 1) := fun n =>
  ⟨1 - 1 / ((n:ℝ) + 1), by
    have h0 : (0:ℝ) < 1 / ((n:ℝ) + 1) := by positivity
    have h1 : 1 / ((n:ℝ) + 1) ≤ 1 := by
      rw [div_le_one (by positivity)]
      linarith [(Nat.cast_nonneg n : (0:ℝ) ≤ n)]
    exact Set.mem_Ioo.mpr ⟨by linarith, by linarith⟩⟩

/-- Engelking 4.3.7 (helper). The coordinates of `oneMinusInvSeqInOpenInterval` tend to `1` in `ℝ`. -/
private theorem tendsto_oneMinusInvSeq_val :
    Tendsto (fun n => ((oneMinusInvSeqInOpenInterval n : ↥(Set.Ioo (-1:ℝ) 1)) : ℝ)) atTop
      (𝓝 (1:ℝ)) := by
  have h : Tendsto (fun n : ℕ => (1:ℝ) - 1 / ((n:ℝ) + 1)) atTop (𝓝 (1 - 0)) :=
    (tendsto_const_nhds : Tendsto (fun _ : ℕ => (1:ℝ)) atTop (𝓝 1)).sub
      tendsto_one_div_add_atTop_nhds_zero_nat
  rw [sub_zero] at h
  exact h

/-- Engelking 4.3.7 (helper). A sequence in `(a, b)` whose coordinates converge in `ℝ` is Cauchy in the
restricted natural metric. -/
private theorem isCauchySeqMetric_Ioo_of_tendsto {a b : ℝ} (s : ℕ → ↥(Set.Ioo a b)) {L : ℝ}
    (h : Tendsto (fun n => ((s n : ↥(Set.Ioo a b)) : ℝ)) atTop (𝓝 L)) :
    IsCauchySeqMetric (dist : ↥(Set.Ioo a b) → ↥(Set.Ioo a b) → ℝ) s := by
  rw [isCauchySeqMetric_dist_iff, Metric.cauchySeq_iff]
  intro ε hε
  obtain ⟨N, hN⟩ := Metric.cauchySeq_iff.1 h.cauchySeq ε hε
  exact ⟨N, fun m hm n hn => by rw [Subtype.dist_eq]; exact hN m hm n hn⟩

/-- Engelking 4.3.7. The sequence `1 - 1/n` is a Cauchy sequence in the open interval `(-1, 1)`. -/
theorem isCauchySeqMetric_dist_oneMinusInvSeqInOpenInterval :
    IsCauchySeqMetric (dist : ↥(Set.Ioo (-1:ℝ) 1) → ↥(Set.Ioo (-1:ℝ) 1) → ℝ)
      oneMinusInvSeqInOpenInterval :=
  isCauchySeqMetric_Ioo_of_tendsto _ tendsto_oneMinusInvSeq_val

/-- Engelking 4.3.7. The sequence `1 - 1/n` does not converge to any point of the open interval
`(-1, 1)`. -/
theorem not_convergesTo_dist_oneMinusInvSeqInOpenInterval (p : ↥(Set.Ioo (-1:ℝ) 1)) :
    ¬ ConvergesTo (dist : ↥(Set.Ioo (-1:ℝ) 1) → ↥(Set.Ioo (-1:ℝ) 1) → ℝ)
      oneMinusInvSeqInOpenInterval p := by
  intro h
  have h1 : Tendsto (fun n => ((oneMinusInvSeqInOpenInterval n : ↥(Set.Ioo (-1:ℝ) 1)) : ℝ)) atTop
      (𝓝 (p : ℝ)) :=
    (continuous_subtype_val.tendsto p).comp (convergesTo_dist_iff.1 h)
  have h2 := tendsto_nhds_unique h1 tendsto_oneMinusInvSeq_val
  have h3 := (Set.mem_Ioo.1 p.2).2
  linarith

/-- Engelking 4.3.7 (helper). The sequence `n ↦ a + (b - a)/(n+2)` in the open interval `(a, b)`. -/
private noncomputable def seqInIoo {a b : ℝ} (hab : a < b) (n : ℕ) : ↥(Set.Ioo a b) :=
  ⟨a + (b - a) / ((n:ℝ) + 2), by
    have h0 : 0 < (b - a) / ((n:ℝ) + 2) := div_pos (sub_pos.2 hab) (by positivity)
    have h1 : (b - a) / ((n:ℝ) + 2) < b - a := by
      rw [div_lt_iff₀ (by positivity)]
      nlinarith [mul_nonneg (sub_pos.2 hab).le (Nat.cast_nonneg (α := ℝ) n)]
    exact Set.mem_Ioo.mpr ⟨by linarith, by linarith⟩⟩

/-- Engelking 4.3.7 (helper). The coordinates of `seqInIoo` tend to `a`. -/
private theorem tendsto_seqInIoo_val {a b : ℝ} (hab : a < b) :
    Tendsto (fun n => ((seqInIoo hab n : ↥(Set.Ioo a b)) : ℝ)) atTop (𝓝 a) := by
  have hd : Tendsto (fun n : ℕ => (b - a) / ((n:ℝ) + 2)) atTop (𝓝 0) :=
    Tendsto.div_atTop tendsto_const_nhds
      (tendsto_atTop_add_const_right _ 2 tendsto_natCast_atTop_atTop)
  have h := (tendsto_const_nhds (x := a)).add hd
  rw [add_zero] at h
  exact h

/-- Engelking 4.3.7. Every open interval `(a, b)` of the real line, with the restricted natural
metric, is not a complete metric space. -/
theorem not_isCompleteMetric_dist_Ioo (a b : ℝ) (hab : a < b) :
    ¬ IsCompleteMetric (dist : ↥(Set.Ioo a b) → ↥(Set.Ioo a b) → ℝ) := by
  intro h
  obtain ⟨p, hp⟩ := h (seqInIoo hab) (isCauchySeqMetric_Ioo_of_tendsto _ (tendsto_seqInIoo_val hab))
  have h1 : Tendsto (fun n => ((seqInIoo hab n : ↥(Set.Ioo a b)) : ℝ)) atTop (𝓝 (p : ℝ)) :=
    (continuous_subtype_val.tendsto p).comp (convergesTo_dist_iff.1 hp)
  have h2 := tendsto_nhds_unique h1 (tendsto_seqInIoo_val hab)
  have h3 := (Set.mem_Ioo.1 p.2).1
  linarith

/-- Engelking 4.3.7. The open interval `(-1, 1)` is homeomorphic to the real line. -/
theorem homeomorphic_Ioo_neg_one_one_real :
    Homeomorphic ↥(Set.Ioo (-1:ℝ) 1) ℝ :=
  homeomorphic_iff_nonempty.2 ⟨(orderIsoIooNegOneOne ℝ).symm.toHomeomorph⟩

/-- Engelking 4.3.7. The open interval `(-1, 1)` is a completely metrizable space. -/
theorem isCompletelyMetrizableSpace_Ioo_neg_one_one :
    TopologicalSpace.IsCompletelyMetrizableSpace ↥(Set.Ioo (-1:ℝ) 1) :=
  isOpen_Ioo.isCompletelyMetrizableSpace

/-- Engelking 4.3.7. A metric space isometric to a complete metric space is complete. -/
theorem isCompleteMetric_of_areIsometric {X Y : Type u} (ρ : X → X → ℝ) (σ : Y → Y → ℝ)
    (hiso : AreIsometric ρ σ) (hY : IsCompleteMetric σ) :
    IsCompleteMetric ρ := by
  obtain ⟨f, hbij, hf⟩ := hiso
  intro s hs
  have hs' : IsCauchySeqMetric σ (f ∘ s) := by
    intro ε hε
    obtain ⟨k, hk⟩ := hs ε hε
    refine ⟨k, fun i hi => ?_⟩
    rw [Function.comp_apply, Function.comp_apply, hf]
    exact hk i hi
  obtain ⟨q, hq⟩ := hY (f ∘ s) hs'
  obtain ⟨p, rfl⟩ := hbij.2 q
  refine ⟨p, ?_⟩
  unfold ConvergesTo at hq ⊢
  exact Filter.Tendsto.congr (fun i => hf p (s i)) hq

/-- Engelking 4.3.7. The open subset `(-1, 1)` of the complete real line is an open subset that is
not complete. -/
theorem isOpen_Ioo_neg_one_one_and_not_isCompleteMetric :
    IsOpen (Set.Ioo (-1:ℝ) 1) ∧
      ¬ IsCompleteMetric (dist : ↥(Set.Ioo (-1:ℝ) 1) → ↥(Set.Ioo (-1:ℝ) 1) → ℝ) :=
  ⟨isOpen_Ioo, not_isCompleteMetric_dist_Ioo (-1) 1 (by norm_num)⟩

end Engelking

import Engelking.Glossary.Ch4
open Set Topology
namespace Engelking

universe u

/-- Engelking 4.3.28. If `X` is a compact space and `ρ` is a metric on `X` (one whose metric topology
is the given topology of `X`), then `(X, ρ)` is a complete metric space. -/
theorem isCompleteMetric_of_compactSpace {X : Type u} [TopologicalSpace X] [CompactSpace X]
    (ρ : X → X → ℝ) (hρ : IsMetricOn ρ) :
    IsCompleteMetric ρ := by
  obtain ⟨hρm, hτ⟩ := hρ
  -- Open balls are open in the topology of `X`, since `ρ` induces it.
  have hopen : ∀ (x : X) (r : ℝ), IsOpen (openBall ρ x r) := by
    intro x r
    have : @IsOpen X (metricTopology ρ) (openBall ρ x r) := by
      rw [isOpen_metricTopology_iff]
      intro y hy
      have hxy : ρ x y < r := hy
      refine ⟨r - ρ x y, sub_pos.2 hxy, fun z hz => ?_⟩
      show ρ x z < r
      have := hρm.1.2.2.2 x y z
      linarith
    rw [hτ] at this
    exact this
  unfold IsCompleteMetric
  intro s hs
  -- The tails of the sequence have closures that are nonempty, closed and decreasing.
  let F : ℕ → Set X := fun n => closure (s '' Ici n)
  have hFanti : ∀ n, F (n + 1) ⊆ F n := fun n =>
    closure_mono (image_mono (Ici_subset_Ici.2 (Nat.le_succ n)))
  have hFne : ∀ n, (F n).Nonempty := fun n =>
    closure_nonempty_iff.2 ((nonempty_Ici).image s)
  -- Cantor's intersection theorem: a decreasing sequence of nonempty compact sets has a common point.
  obtain ⟨p, hp⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed F hFanti hFne
    (isClosed_closure.isCompact) (fun n => isClosed_closure)
  refine ⟨p, ?_⟩
  unfold ConvergesTo
  rw [Metric.tendsto_atTop]
  intro ε hε
  -- Cauchy condition with radius ε/3.
  obtain ⟨k, hk⟩ := hs (ε / 3) (by linarith)
  have hpk : p ∈ F k := mem_iInter.1 hp k
  have hball : p ∈ openBall ρ p (ε / 3) := by
    show ρ p p < ε / 3
    rw [hρm.1.1 p]
    linarith
  -- `p` lies in the closure of the tail, so some tail term is within ε/3 of `p`.
  obtain ⟨y, hyball, hyS⟩ := mem_closure_iff.1 hpk _ (hopen p (ε / 3)) hball
  obtain ⟨i, hi, rfl⟩ := hyS
  have hpi : ρ p (s i) < ε / 3 := hyball
  have hki : k ≤ i := hi
  refine ⟨k, fun j hj => ?_⟩
  have hsymm : ∀ a b : X, ρ a b = ρ b a := hρm.1.2.2.1
  have tri := hρm.1.2.2.2
  have hnn : 0 ≤ ρ p (s j) := hρm.1.2.1 _ _
  have h1 : ρ p (s j) ≤ ρ p (s i) + ρ (s i) (s j) := tri _ _ _
  have h2 : ρ (s i) (s j) ≤ ρ (s i) (s k) + ρ (s k) (s j) := tri _ _ _
  have h3 : ρ (s i) (s k) ≤ ε / 3 := hk i hki
  have h4 : ρ (s k) (s j) ≤ ε / 3 := by
    rw [hsymm]
    exact hk j hj
  rw [Real.dist_eq, sub_zero, abs_of_nonneg hnn]
  linarith

end Engelking

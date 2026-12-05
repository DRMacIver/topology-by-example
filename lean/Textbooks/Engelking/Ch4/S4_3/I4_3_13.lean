import Engelking.Glossary.Ch4
import Engelking.Ch4.S4_2.I4_2_19
open Set Topology
namespace Engelking

universe u

/-- Private helper: a bounded mapping has a real bound on the distances between its values. -/
private theorem bound_of_isBoundedMapping {X Y : Type u} {ρ : Y → Y → ℝ} {f : X → Y}
    (h : IsBoundedSet ρ (Set.range f)) : ∃ M : ℝ, ∀ x y : X, ρ (f x) (f y) ≤ M := by
  refine ⟨(diam ρ (Set.range f)).toReal, fun x y => ?_⟩
  have hle : ENNReal.ofReal (ρ (f x) (f y)) ≤ diam ρ (Set.range f) :=
    le_iSup₂_of_le (f x) ⟨x, rfl⟩ (le_iSup₂_of_le (f y) ⟨y, rfl⟩ le_rfl)
  exact (ENNReal.ofReal_le_iff_le_toReal (ne_top_of_lt h)).1 hle

/-- Private helper: the sup distance of two bounded mappings dominates each pointwise distance. -/
private theorem le_supMetric_of_bounded {X Y : Type u} {ρ : Y → Y → ℝ} (hm : IsMetric ρ)
    {f g : X → Y} (hf : IsBoundedSet ρ (Set.range f)) (hg : IsBoundedSet ρ (Set.range g)) (x : X) :
    ρ (f x) (g x) ≤ supMetric ρ f g := by
  have hbdd : BddAbove (Set.range fun y : X => ρ (f y) (g y)) := by
    obtain ⟨Mf, hMf⟩ := bound_of_isBoundedMapping hf
    obtain ⟨Mg, hMg⟩ := bound_of_isBoundedMapping hg
    refine ⟨Mf + ρ (f x) (g x) + Mg, ?_⟩
    rintro _ ⟨y, rfl⟩
    have h1 := hMf y x
    have h2 := hMg x y
    have t1 := hm.1.2.2.2 (f y) (f x) (g y)
    have t2 := hm.1.2.2.2 (f x) (g x) (g y)
    show ρ (f y) (g y) ≤ Mf + ρ (f x) (g x) + Mg
    linarith
  unfold supMetric
  exact le_ciSup hbdd x

/-- Private helper: a Cauchy sequence for the sup metric is pointwise Cauchy, and its pointwise limits
form a uniform limit. -/
private theorem exists_uniform_limit {X Y : Type u} {ρ : Y → Y → ℝ} (hm : IsMetric ρ)
    (hc : IsCompleteMetric ρ) {fi : ℕ → X → Y} (hbd : ∀ i, IsBoundedSet ρ (Set.range (fi i)))
    (hcs : ∀ ε : ℝ, 0 < ε → ∃ k : ℕ, ∀ i : ℕ, k ≤ i → supMetric ρ (fi i) (fi k) ≤ ε) :
    ∃ f : X → Y, UniformlyConvergesWrt ρ fi f := by
  have hpt : ∀ x : X, ∃ y : Y, ConvergesTo ρ (fun i => fi i x) y := by
    intro x
    refine hc (fun i => fi i x) ?_
    unfold IsCauchySeqMetric
    intro ε hε
    obtain ⟨k, hk⟩ := hcs ε hε
    exact ⟨k, fun i hi => le_trans (le_supMetric_of_bounded hm (hbd i) (hbd k) x) (hk i hi)⟩
  choose f hf using hpt
  refine ⟨f, ?_⟩
  unfold UniformlyConvergesWrt
  intro ε hε
  obtain ⟨k, hk⟩ := hcs (ε / 3) (by linarith)
  refine ⟨k, fun i hi x => ?_⟩
  have hpair : ∀ j, k ≤ j → ρ (fi j x) (fi i x) ≤ 2 * (ε / 3) := by
    intro j hj
    have h1 : ρ (fi j x) (fi k x) ≤ ε / 3 :=
      le_trans (le_supMetric_of_bounded hm (hbd j) (hbd k) x) (hk j hj)
    have h2 : ρ (fi i x) (fi k x) ≤ ε / 3 :=
      le_trans (le_supMetric_of_bounded hm (hbd i) (hbd k) x) (hk i hi)
    have h3 : ρ (fi k x) (fi i x) = ρ (fi i x) (fi k x) := hm.1.2.2.1 _ _
    have t := hm.1.2.2.2 (fi j x) (fi k x) (fi i x)
    linarith
  have hlim : Filter.Tendsto (fun j => ρ (f x) (fi j x)) Filter.atTop (nhds 0) := hf x
  have hb : ρ (f x) (fi i x) - 2 * (ε / 3) ≤ 0 := by
    refine ge_of_tendsto hlim (Filter.eventually_atTop.2 ⟨k, fun j hj => ?_⟩)
    have t := hm.1.2.2.2 (f x) (fi j x) (fi i x)
    linarith [hpair j hj]
  linarith

/-- Private helper: members of `boundedContinuousMaps ρ` are bounded mappings. -/
private theorem isBounded_of_mem_boundedContinuousMaps {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] {ρ : Y → Y → ℝ} (g : boundedContinuousMaps (X := X) ρ) :
    IsBoundedSet ρ (Set.range ((g.1 : C(X, Y)) : X → Y)) :=
  g.2

/-- Engelking 4.3.13. If `ρ` is a complete metric on a space `Y`, then for every topological space `X`
the set of bounded continuous maps `X → Y`, with the sup metric `ρ̂` (formula (7) of §4.2), is a
complete metric space. -/
theorem isCompleteMetric_supMetric_boundedContinuousMaps {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] {ρ : Y → Y → ℝ}
    (hρ : IsMetricOn ρ) (hc : IsCompleteMetric ρ) :
    IsCompleteMetric
      (fun f g : boundedContinuousMaps ρ => supMetric ρ (f.1 : X → Y) (g.1 : X → Y)) := by
  unfold IsCompleteMetric
  intro s hs
  have hcs : ∀ ε : ℝ, 0 < ε → ∃ k : ℕ, ∀ i : ℕ, k ≤ i →
      supMetric ρ ((s i).1 : X → Y) ((s k).1 : X → Y) ≤ ε := hs
  obtain ⟨f, hf⟩ := exists_uniform_limit (fi := fun i => ((s i).1 : X → Y)) hρ.1 hc
    (fun i => isBounded_of_mem_boundedContinuousMaps (s i)) hcs
  have hcont : Continuous f :=
    continuous_of_uniformlyConvergesWrt hρ (fi := fun i => ((s i).1 : X → Y))
      (fun i => (s i).1.continuous) hf
  have hbounded : IsBoundedMapping ρ f :=
    isBoundedMapping_of_uniformlyConvergesWrt hρ (fi := fun i => ((s i).1 : X → Y))
      (fun i => (s i).1.continuous) hf (fun i => isBounded_of_mem_boundedContinuousMaps (s i))
  refine ⟨⟨⟨f, hcont⟩, hbounded⟩, ?_⟩
  unfold ConvergesTo
  rw [Metric.tendsto_nhds]
  intro ε hε
  obtain ⟨k, hk⟩ := hf (ε / 2) (half_pos hε)
  rw [Filter.eventually_atTop]
  refine ⟨k, fun i hi => ?_⟩
  have hnn : 0 ≤ supMetric ρ f ((s i).1 : X → Y) := by
    unfold supMetric
    exact Real.iSup_nonneg (fun x => hρ.1.1.2.1 _ _)
  have hsup : supMetric ρ f ((s i).1 : X → Y) ≤ ε / 2 := by
    unfold supMetric
    exact Real.iSup_le (fun x => (hk i hi x).le) (by linarith)
  show dist (supMetric ρ f ((s i).1 : X → Y)) 0 < ε
  rw [Real.dist_eq, sub_zero, abs_of_nonneg hnn]
  linarith

end Engelking

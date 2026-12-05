import Engelking.Glossary.Ch4
open Set Topology
namespace Engelking

universe u

/-- Helper (Engelking 4.3.2): a point of the closure of `M` in `metricTopology ρ` lies within any
positive distance of some point of `M`. The open ball about `x` is open, and it meets `M`. -/
private theorem exists_lt_of_mem_closure_metric {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ)
    {M : Set X} {x : X} (hx : x ∈ @closure X (metricTopology ρ) M) {r : ℝ} (hr : 0 < r) :
    ∃ m ∈ M, ρ x m < r := by
  have hopen : @IsOpen X (metricTopology ρ) {y | ρ x y < r} := by
    rw [isOpen_metricTopology_iff]
    intro y hy
    have hy' : ρ x y < r := hy
    refine ⟨r - ρ x y, by linarith, fun z hz => ?_⟩
    have h1 := hρ.1.2.2.2 x y z
    show ρ x z < r
    linarith
  have hxU : x ∈ {y | ρ x y < r} := by
    show ρ x x < r
    rw [hρ.1.1 x]
    exact hr
  obtain ⟨m, hmo, hmM⟩ := (@mem_closure_iff X (metricTopology ρ) x M).1 hx _ hopen hxU
  exact ⟨m, hmM, hmo⟩

/-- Engelking 4.3.2. A subset of a totally bounded metric space, carrying the restricted metric,
is totally bounded. -/
theorem isTotallyBoundedMetric_subset_of_isTotallyBoundedMetric {X : Type u} (ρ : X → X → ℝ)
    (hρ : IsMetric ρ) (hX : IsTotallyBoundedMetric ρ) (M : Set X) :
    IsTotallyBoundedMetric (fun x y : M => ρ (x : X) (y : X)) := by
  intro ε hε
  obtain ⟨A, hAf, hA⟩ := hX (ε / 2) (by positivity)
  rcases isEmpty_or_nonempty (↥M) with hM0 | ⟨⟨m0, hm0⟩⟩
  · exact ⟨∅, Set.finite_empty, fun x => isEmptyElim x⟩
  have hchoose : ∀ a : X, ∃ m : M, (∃ m' : M, ρ a m' < ε / 2) → ρ a m < ε / 2 := by
    intro a
    by_cases h : ∃ m' : M, ρ a m' < ε / 2
    · obtain ⟨m', hm'⟩ := h
      exact ⟨m', fun _ => hm'⟩
    · exact ⟨⟨m0, hm0⟩, fun h' => absurd h' h⟩
  choose f hf using hchoose
  refine ⟨f '' (A ∩ {a | ∃ m : M, ρ a m < ε / 2}), (hAf.subset Set.inter_subset_left).image f,
    fun x => ?_⟩
  obtain ⟨a, haA, hxa⟩ := hA (x : X)
  have hmem : ∃ m : M, ρ a m < ε / 2 := by
    refine ⟨x, ?_⟩
    rw [hρ.1.2.2.1 a (x : X)]
    exact hxa
  refine ⟨f a, ⟨a, ⟨haA, hmem⟩, rfl⟩, ?_⟩
  show ρ (x : X) ((f a : M) : X) < ε
  have h1 := hρ.1.2.2.2 (x : X) (a : X) ((f a : M) : X)
  have h2 := hf a hmem
  linarith

/-- Engelking 4.3.2. If a subset of a metric space is totally bounded in the restricted metric,
then its closure is also totally bounded in the restricted metric. -/
theorem isTotallyBoundedMetric_closure_of_isTotallyBoundedMetric_subset {X : Type u}
    (ρ : X → X → ℝ) (hρ : IsMetric ρ) (M : Set X)
    (hM : IsTotallyBoundedMetric (fun x y : M => ρ (x : X) (y : X))) :
    IsTotallyBoundedMetric (fun x y : @closure X (metricTopology ρ) M => ρ (x : X) (y : X)) := by
  intro ε hε
  obtain ⟨A, hAf, hA⟩ := hM (ε / 2) (by positivity)
  refine ⟨(fun m : M => (⟨(m : X), (@subset_closure X (metricTopology ρ) M) m.2⟩ :
    @closure X (metricTopology ρ) M)) '' A, hAf.image _, fun x => ?_⟩
  obtain ⟨m, hmM, hxm⟩ := exists_lt_of_mem_closure_metric hρ x.2 (half_pos hε)
  obtain ⟨a, haA, hma⟩ := hA ⟨m, hmM⟩
  refine ⟨⟨(a : X), (@subset_closure X (metricTopology ρ) M) a.2⟩, ⟨a, haA, rfl⟩, ?_⟩
  show ρ (x : X) (a : X) < ε
  have h1 := hρ.1.2.2.2 (x : X) m (a : X)
  have h2 : ρ m (a : X) < ε / 2 := hma
  linarith

end Engelking

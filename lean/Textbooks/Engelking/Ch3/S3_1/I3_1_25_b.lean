import Engelking.Glossary.Ch3

open Set Topology

namespace Engelking

/-! Both spaces are covered by the increasing open sets `(-(n+1), n+1)`, `n ∈ ℕ`. A compact space
has a directed open cover with a member covering everything, which no member of this cover does. -/

/-- The interval `(-(n+1), n+1)` in `ℝ`. -/
private def ballN (n : ℕ) : Set ℝ := Ioo (-((n : ℝ) + 1)) ((n : ℝ) + 1)

private theorem ballN_mono : Monotone ballN := by
  intro m n hmn
  have hmn' : (m : ℝ) ≤ n := by exact_mod_cast hmn
  exact Ioo_subset_Ioo (by linarith) (by linarith)

private theorem ballN_cover (x : ℝ) : ∃ n : ℕ, x ∈ ballN n := by
  obtain ⟨n, hn⟩ := exists_nat_gt |x|
  refine ⟨n, ?_⟩
  simp only [ballN, mem_Ioo]
  constructor <;> linarith [le_abs_self x, neg_abs_le x]

private theorem ballN_not_mem (n : ℕ) : ∃ x : ℝ, x ∉ ballN n :=
  ⟨(n : ℝ) + 1, by simp [ballN]⟩

/-- A space with an increasing sequence of open sets covering it, none of which is everything
(in the sense that each is missed by some point), is not compact. -/
private theorem not_compact_of_cover {X : Type*} [TopologicalSpace X] (U : ℕ → Set X)
    (hU : Monotone U) (hO : ∀ n, IsOpen (U n)) (hcov : ∀ x : X, ∃ n, x ∈ U n)
    (hne : ∀ n, ∃ x : X, x ∉ U n) : ¬ CompactSpace X := by
  intro h
  obtain ⟨n, hn⟩ := (isCompact_univ : IsCompact (univ : Set X)).elim_directed_cover U hO
    (fun x _ => mem_iUnion.2 (hcov x)) hU.directed_le
  obtain ⟨x, hx⟩ := hne n
  exact hx (hn (mem_univ x))

/-- Engelking 3.1.25.b. The real line, with its usual topology, is not compact in the sense of
`IsCompactSpace` (Hausdorff and quasi-compact). -/
theorem not_isCompactSpace_real : ¬ IsCompactSpace ℝ := by
  intro h
  exact not_compact_of_cover ballN ballN_mono (fun n => isOpen_Ioo) ballN_cover ballN_not_mem
    (isCompactSpace_iff.1 h).2

/-- Preimages in the Sorgenfrey line of open sets of `ℝ` are open: the Sorgenfrey topology is
finer than the usual one. -/
private theorem isOpen_sorgenfrey_preimage (V : Set ℝ) (hV : IsOpen V) :
    IsOpen {x : SorgenfreyLine | (x : ℝ) ∈ V} := by
  rw [isOpen_sorgenfreyLine_iff]
  refine ⟨{I | I ∈ sorgenfreyBase ∧ I ⊆ V}, fun I hI => hI.1, ?_⟩
  refine Set.ext fun (y : ℝ) => ?_
  change y ∈ V ↔ y ∈ ⋃₀ {I | I ∈ sorgenfreyBase ∧ I ⊆ V}
  constructor
  · intro hy
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hV y hy
    obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show y < y + ε by linarith)
    have hsub : Ico y q ⊆ V := by
      intro z hz
      apply hball
      rw [Metric.mem_ball, Real.dist_eq, abs_lt]
      constructor <;> linarith [hz.1, hz.2]
    exact ⟨Ico y q, ⟨⟨y, q, hq1, rfl⟩, hsub⟩, ⟨le_rfl, hq1⟩⟩
  · rintro ⟨t, ⟨_, ht⟩, hy⟩
    exact ht hy

/-- Engelking 3.1.25.b. The Sorgenfrey line is not compact in the sense of `IsCompactSpace`. -/
theorem not_isCompactSpace_sorgenfreyLine : ¬ IsCompactSpace SorgenfreyLine := by
  intro h
  refine not_compact_of_cover (fun n => {x : SorgenfreyLine | (x : ℝ) ∈ ballN n}) ?_ ?_ ?_ ?_
    (isCompactSpace_iff.1 h).2
  · intro m n hmn x hx
    exact ballN_mono hmn hx
  · intro n
    exact isOpen_sorgenfrey_preimage _ isOpen_Ioo
  · intro x
    obtain ⟨n, hn⟩ := ballN_cover (x : ℝ)
    exact ⟨n, hn⟩
  · intro n
    obtain ⟨x, hx⟩ := ballN_not_mem n
    exact ⟨(x : SorgenfreyLine), hx⟩

end Engelking

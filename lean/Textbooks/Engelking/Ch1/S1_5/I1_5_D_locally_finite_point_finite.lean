import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.D.locally-finite-point-finite.
Every locally finite cover (of a space by an indexed family) is point-finite. -/
theorem pointFinite_of_isCover_of_locallyFiniteFamily (X : Type u) [TopologicalSpace X]
    (S : Type u) (A : S → Set X) (_hcov : IsCover A) (hlf : LocallyFiniteFamily A) :
    PointFinite A := by
  -- a neighbourhood of `x` meeting only finitely many `A s` also contains `x` in only those
  intro x
  obtain ⟨U, ⟨_, hxU⟩, hfin⟩ := hlf x
  exact hfin.subset fun s hs => ⟨x, hxU, hs⟩

/-- Engelking 1.5.D.locally-finite-point-finite (local construction for the example).
The index `none` gives the whole interval `I`. The index `some j` (with `j ≥ 0`) gives the open
interval `(1/(j+2), 1/(j+1))` in `I`. This is the book's family of intervals `(1/(i+1), 1/i)`,
`i = 1, 2, …`, re-indexed by `i = j + 1`. -/
-- LOCAL DEF
def exampleIntervalFamily : Option ℕ → Set unitInterval
  | none => univ
  | some j => {x | 1 / ((j : ℝ) + 2) < (x : ℝ) ∧ (x : ℝ) < 1 / ((j : ℝ) + 1)}

/-- Two of the intervals `(1/(j+2), 1/(j+1))` with `j < k` are disjoint. -/
private lemma exampleInterval_disjoint {j k : ℕ} {t : ℝ} (hjk : j < k)
    (hj : 1 / ((j : ℝ) + 2) < t ∧ t < 1 / ((j : ℝ) + 1))
    (hk : 1 / ((k : ℝ) + 2) < t ∧ t < 1 / ((k : ℝ) + 1)) : False := by
  have h0 : j + 1 ≤ k := Nat.succ_le_of_lt hjk
  have h1 : (j : ℝ) + 1 ≤ k := by exact_mod_cast h0
  have h2 : 1 / ((k : ℝ) + 1) ≤ 1 / ((j : ℝ) + 2) :=
    one_div_le_one_div_of_le (by positivity) (by linarith)
  linarith [hj.1, hk.2]

/-- Engelking 1.5.D.locally-finite-point-finite.
The family of the example (the interval `I` together with the intervals `(1/(i+1), 1/i)`) is an
open cover of `I`. -/
theorem isOpenCover_exampleIntervalFamily : IsOpenCover exampleIntervalFamily := by
  refine ⟨?_, ?_⟩
  · -- the member `none` is all of `I`
    refine isCover_iff_forall_exists.2 fun x => ⟨none, ?_⟩
    simp [exampleIntervalFamily]
  · intro s
    cases s with
    | none => exact isOpen_univ
    | some j => exact isOpen_Ioo.preimage continuous_subtype_val

/-- Engelking 1.5.D.locally-finite-point-finite.
The family of the example is point-finite: each point of `I` lies in `I` and in at most one of the
intervals. -/
theorem pointFinite_exampleIntervalFamily : PointFinite exampleIntervalFamily := by
  intro x
  have hsub : {j : ℕ | x ∈ exampleIntervalFamily (some j)}.Subsingleton := by
    intro j hj k hk
    have hj' : 1 / ((j : ℝ) + 2) < (x : ℝ) ∧ (x : ℝ) < 1 / ((j : ℝ) + 1) := hj
    have hk' : 1 / ((k : ℝ) + 2) < (x : ℝ) ∧ (x : ℝ) < 1 / ((k : ℝ) + 1) := hk
    rcases lt_trichotomy j k with h | h | h
    · exact (exampleInterval_disjoint h hj' hk').elim
    · exact h
    · exact (exampleInterval_disjoint h hk' hj').elim
  refine ((hsub.finite.image some).insert none).subset ?_
  rintro (_ | j) hj
  · exact mem_insert _ _
  · exact mem_insert_of_mem _ ⟨j, hj, rfl⟩

/-- Engelking 1.5.D.locally-finite-point-finite.
The family of the example is not locally finite: every neighbourhood of the point `0` meets
infinitely many of the intervals. -/
theorem not_locallyFiniteFamily_exampleIntervalFamily :
    ¬ LocallyFiniteFamily exampleIntervalFamily := by
  intro h
  obtain ⟨U, ⟨hUo, h0U⟩, hfin⟩ := h 0
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hUo
  have h0V : (0 : ℝ) ∈ V := h0U
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hV 0 h0V
  -- only finitely many intervals meet the neighbourhood, so they all have index below some `N`
  have hTfin : {j : ℕ | (Subtype.val ⁻¹' V ∩ exampleIntervalFamily (some j)).Nonempty}.Finite :=
    Set.Finite.preimage (fun a _ b _ hab => Option.some_injective _ hab) hfin
  obtain ⟨N, hN⟩ := hTfin.bddAbove
  -- pick an index `m > N` whose interval lies within `ε` of `0`
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  obtain ⟨m, hmN, hmε⟩ : ∃ m : ℕ, N < m ∧ 1 / ((m : ℝ) + 1) < ε :=
    ⟨n + N + 1, by omega, lt_of_le_of_lt
      (one_div_le_one_div_of_le (by positivity) (by
        push_cast
        have := (Nat.cast_nonneg (α := ℝ) N)
        linarith)) hn⟩
  -- a point of the interval with index `m`, lying in `U`
  have hlo : 1 / ((m : ℝ) + 2) < 1 / ((m : ℝ) + 1) :=
    one_div_lt_one_div_of_lt (by positivity) (by linarith)
  have hle1 : 1 / ((m : ℝ) + 1) ≤ 1 := by
    rw [div_le_one (by positivity)]
    linarith [(Nat.cast_nonneg (α := ℝ) m)]
  obtain ⟨y, hyval⟩ : ∃ y : unitInterval,
      (y : ℝ) = (1 / ((m : ℝ) + 2) + 1 / ((m : ℝ) + 1)) / 2 :=
    ⟨⟨(1 / ((m : ℝ) + 2) + 1 / ((m : ℝ) + 1)) / 2, ⟨by positivity, by linarith⟩⟩, rfl⟩
  have hyI : y ∈ exampleIntervalFamily (some m) := by
    show 1 / ((m : ℝ) + 2) < (y : ℝ) ∧ (y : ℝ) < 1 / ((m : ℝ) + 1)
    rw [hyval]
    constructor <;> linarith
  have hy0 : (0 : ℝ) ≤ (y : ℝ) := y.2.1
  have hyV : (y : ℝ) ∈ V := by
    apply hball
    rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_nonneg hy0, hyval]
    have : (1 / ((m : ℝ) + 2) + 1 / ((m : ℝ) + 1)) / 2 < 1 / ((m : ℝ) + 1) := by linarith
    linarith
  have hmem : m ∈ {j : ℕ | (Subtype.val ⁻¹' V ∩ exampleIntervalFamily (some j)).Nonempty} :=
    ⟨y, hyV, hyI⟩
  have := hN hmem
  omega

end Engelking

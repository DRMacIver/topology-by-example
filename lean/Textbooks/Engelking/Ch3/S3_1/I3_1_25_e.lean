import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- Book's least-upper-bound induction, for a finite-subcover criterion on `[a, b]`. Let `A` be the
set of `x ∈ [a, b]` such that `[a, x]` lies in finitely many of the open sets. We take the supremum
`c` of `A`, cover `c` by one open set, use a small ball around `c` to push past `c` by a bit, and
get a contradiction unless `b ∈ A`. -/
private theorem icc_finite_subcover_aux (a b : ℝ) (hab : a ≤ b) {S : Type*} (V : S → Set ℝ)
    (hV : ∀ s, IsOpen (V s)) (hcov : Icc a b ⊆ ⋃ s, V s) :
    ∃ T : Finset S, Icc a b ⊆ ⋃ s ∈ T, V s := by
  classical
  -- the set of `x` in `[a, b]` such that `[a, x]` is covered by finitely many `V s`
  let A : Set ℝ := {x | a ≤ x ∧ x ≤ b ∧ ∃ T : Finset S, Icc a x ⊆ ⋃ s ∈ T, V s}
  have haA : a ∈ A := by
    obtain ⟨s, hs⟩ := Set.mem_iUnion.mp (hcov ⟨le_rfl, hab⟩)
    refine ⟨le_rfl, hab, {s}, ?_⟩
    intro z hz
    have hza : z = a := le_antisymm hz.2 hz.1
    rw [hza]
    exact Set.mem_iUnion₂.mpr ⟨s, Finset.mem_singleton_self s, hs⟩
  have hbdd : BddAbove A := ⟨b, fun x hx => hx.2.1⟩
  have hne : A.Nonempty := ⟨a, haA⟩
  -- the supremum `c` of `A`
  have hac : a ≤ sSup A := le_csSup hbdd haA
  have hcb : sSup A ≤ b := csSup_le hne (fun x hx => hx.2.1)
  obtain ⟨s0, hs0⟩ := Set.mem_iUnion.mp (hcov ⟨hac, hcb⟩)
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp (hV s0) (sSup A) hs0
  -- some `x ∈ A` lies within `ε` of `c` from below
  obtain ⟨x, hxA, hcx⟩ := exists_lt_of_lt_csSup hne (show sSup A - ε < sSup A by linarith)
  obtain ⟨-, -, T, hT⟩ := hxA
  -- push a little past `c`: the point `min (c + ε/2) b` also lies in `A`
  have hyA : min (sSup A + ε / 2) b ∈ A := by
    refine ⟨le_min (by linarith) hab, min_le_right _ _, insert s0 T, ?_⟩
    intro z hz
    obtain ⟨hza, hzy⟩ := hz
    rcases le_total z x with hzx | hzx
    · obtain ⟨s, hsT, hs⟩ := Set.mem_iUnion₂.mp (hT ⟨hza, hzx⟩)
      exact Set.mem_iUnion₂.mpr ⟨s, Finset.mem_insert_of_mem hsT, hs⟩
    · refine Set.mem_iUnion₂.mpr ⟨s0, Finset.mem_insert_self _ _, ?_⟩
      apply hball
      have h1 : z ≤ sSup A + ε / 2 := le_trans hzy (min_le_left _ _)
      rw [Metric.mem_ball, Real.dist_eq, abs_lt]
      constructor <;> linarith
  have hle : min (sSup A + ε / 2) b ≤ sSup A := le_csSup hbdd hyA
  -- hence `b ≤ c`, so `b` itself is in `A`
  have hbc : b ≤ sSup A := by
    rcases min_choice (sSup A + ε / 2) b with h | h
    · rw [h] at hle
      linarith
    · rw [h] at hle
      exact hle
  have hmin : min (sSup A + ε / 2) b = b := min_eq_right (by linarith)
  have hbA : b ∈ A := by
    have := hyA
    rw [hmin] at this
    exact this
  obtain ⟨-, -, T', hT'⟩ := hbA
  exact ⟨T', hT'⟩

/-- Engelking 3.1.25.e. For real numbers `a ≤ b`, the closed interval `[a, b]` with its subspace
topology from `ℝ` is compact in the glossary's sense (Hausdorff and quasi-compact). The Hausdorff
part comes from `ℝ`; the covering argument is the book's least-upper-bound induction. -/
theorem isCompactSpace_Icc (a b : ℝ) (hab : a ≤ b) :
    Engelking.IsCompactSpace (Icc a b) := by
  have hK : IsCompact (Icc a b) := by
    rw [isCompact_iff_finite_subcover]
    intro ι V hV hcov
    exact icc_finite_subcover_aux a b hab V hV hcov
  exact Engelking.isCompactSpace_iff.mpr ⟨inferInstance, isCompact_iff_compactSpace.mp hK⟩

end Engelking

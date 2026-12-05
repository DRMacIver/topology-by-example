import Engelking.Glossary.Ch8
import Engelking.Ch8.S8_1.I8_1_19
open Set Topology
namespace Engelking

universe u

/-! Helper: the image of `X` under finitely many bounded functions is a totally bounded subset of
`Fin k → ℝ` (with the sup metric), because it lies in a box `∏ [a_j, b_j]`, which is compact. -/
private theorem totallyBounded_range_of_isBoundedFunction {X : Type u} {k : ℕ} (fs : Fin k → X → ℝ)
    (hfs : ∀ j, IsBoundedFunction (fs j)) :
    TotallyBounded (Set.range fun x j => fs j x) := by
  have hab : ∀ j, ∃ ab : ℝ × ℝ, range (fs j) ⊆ Icc ab.1 ab.2 := fun j => by
    obtain ⟨a, b, h⟩ := hfs j
    exact ⟨(a, b), h⟩
  choose ab hab using hab
  refine (isCompact_univ_pi fun j => isCompact_Icc (a := (ab j).1) (b := (ab j).2)).totallyBounded.subset ?_
  rintro _ ⟨x, rfl⟩
  exact Set.mem_univ_pi.2 fun j => hab j ⟨x, rfl⟩

/-- Engelking 8.3.4. For a Tychonoff space `X`, the uniform space `(X, 𝒞*)` of Example 8.1.19 is totally
bounded. -/
theorem isTotallyBoundedUniform_uniformityCStar {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) :
    IsTotallyBoundedUniform (uniformityCStar X) := by
  have _ := hX
  intro V hV
  obtain ⟨-, ρ, ⟨k, fs, hfs, rfl⟩, i, -, -, hsub⟩ := hV
  rcases isEmpty_or_nonempty X with hE | hN
  · exact ⟨∅, finite_empty, fun x => isEmptyElim x⟩
  have hδ : (0 : ℝ) < (1 / (2 : ℝ) ^ i) / 2 := by positivity
  obtain ⟨t, hts, htf, hcov⟩ :=
    Metric.finite_approx_of_totallyBounded
      (totallyBounded_range_of_isBoundedFunction fs fun j => (hfs j).2) _ hδ
  have hex : ∀ y ∈ t, ∃ x : X, ∀ j, fs j x = y j := fun y hy => by
    obtain ⟨x, hx⟩ := hts hy
    exact ⟨x, fun j => congrFun hx j⟩
  choose! g hg using hex
  refine ⟨g '' t, htf.image g, fun x => ?_⟩
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.1 (hcov ⟨x, rfl⟩)
  refine ⟨g y, mem_image_of_mem g hy, ?_⟩
  show (x, g y) ∈ _
  apply hsub
  show (⨆ j : Fin k, |fs j x - fs j (g y)|) < 1 / (2 : ℝ) ^ i
  have hdist : dist (fun j => fs j x) y < (1 / (2 : ℝ) ^ i) / 2 := Metric.mem_ball.1 hxy
  have hle : (⨆ j : Fin k, |fs j x - fs j (g y)|) ≤ (1 / (2 : ℝ) ^ i) / 2 := by
    refine Real.iSup_le (fun j => ?_) hδ.le
    have h2 := dist_le_pi_dist (fun j => fs j x) y j
    simp only [Real.dist_eq] at h2
    rw [hg y hy j]
    linarith
  have hpos : (0 : ℝ) < 1 / (2 : ℝ) ^ i := by positivity
  linarith

private theorem fnPseudometric_id_fin_one (x y : ℝ) :
    fnPseudometric (fun _ : Fin 1 => (id : ℝ → ℝ)) x y = |x - y| := by
  simp [fnPseudometric]

/-- Engelking 8.3.4 (remark). The real line with the uniformity `𝒞` of Example 8.1.19 is not totally
bounded. -/
theorem not_isTotallyBoundedUniform_uniformityC_real :
    ¬ IsTotallyBoundedUniform (uniformityC ℝ) := by
  intro h
  have hmem : {p : ℝ × ℝ | |p.1 - p.2| < 1} ∈ uniformityC ℝ := by
    refine ⟨?_, fnPseudometric (fun _ : Fin 1 => (id : ℝ → ℝ)), ⟨1, fun _ => id, fun _ => continuous_id, rfl⟩,
      1, le_rfl, ?_, ?_⟩
    · refine ⟨?_, ?_⟩
      · rintro ⟨x, y⟩ hp
        simp [SetRel.id] at hp
        subst hp
        simp
      · ext ⟨x, y⟩
        simp [SetRel.inv, abs_sub_comm]
    · refine ⟨?_, ?_⟩
      · rintro ⟨x, y⟩ hp
        simp [SetRel.id] at hp
        subst hp
        simp [pseudoEntourage, fnPseudometric_id_fin_one]
      · ext ⟨x, y⟩
        simp [SetRel.inv, pseudoEntourage, fnPseudometric_id_fin_one, abs_sub_comm]
    · rintro ⟨x, y⟩ hp
      have hp' : |x - y| < 1 := by
        have h := hp
        simp only [pseudoEntourage, Set.mem_ofPred_eq, fnPseudometric_id_fin_one] at h
        linarith
      exact hp'
  obtain ⟨A, hAf, hA⟩ := h _ hmem
  obtain ⟨M, hM⟩ := (hAf.image abs).bddAbove
  obtain ⟨a, ha, hxa⟩ := hA (M + 1)
  have hxa' : |M + 1 - a| < 1 := hxa
  have haM : |a| ≤ M := hM ⟨a, ha, rfl⟩
  have h1 : 1 ≤ (M + 1) - a := by linarith [le_abs_self a]
  have h2 : 1 ≤ |(M + 1) - a| := le_trans h1 (le_abs_self _)
  linarith

end Engelking

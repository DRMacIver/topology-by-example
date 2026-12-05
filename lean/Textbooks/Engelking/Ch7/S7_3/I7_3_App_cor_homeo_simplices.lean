import Engelking.Glossary.Ch7
import Engelking.Ch7.S7_3.I7_3_App_thm1
open Set Topology
namespace Engelking

/-- The standard simplex of coefficient vectors `t ∈ ℝ^(m+1)`: nonnegative coordinates summing to `1`. -/
private abbrev coeffSimplex (m : ℕ) : Set (Fin (m + 1) → ℝ) :=
  {t | (∀ j, 0 ≤ t j) ∧ ∑ j, t j = 1}

/-- The coefficient simplex is compact: it is closed and lies in the cube `[0,1]^(m+1)`. -/
private theorem isCompact_coeffSimplex' (m : ℕ) : IsCompact (coeffSimplex m) := by
  have hclosed : IsClosed (coeffSimplex m) := by
    show IsClosed ({t : Fin (m + 1) → ℝ | ∀ j, 0 ≤ t j} ∩ {t | ∑ j, t j = 1})
    refine IsClosed.inter ?_ ?_
    · simp only [Set.ofPred_forall]
      exact isClosed_iInter fun j => isClosed_le continuous_const (continuous_apply j)
    · exact isClosed_eq (by fun_prop) continuous_const
  have hsub : coeffSimplex m ⊆ Icc 0 1 := fun t ht => by
    refine ⟨fun j => ht.1 j, fun j => ?_⟩
    show t j ≤ 1
    rw [← ht.2]
    exact Finset.single_le_sum (fun i _ => ht.1 i) (Finset.mem_univ j)
  exact IsCompact.of_isClosed_subset isCompact_Icc hclosed hsub

/-- The map `t ↦ ∑ tⱼ aⱼ` from the coefficient simplex to the simplex spanned by `a`, is a homeomorphism
when the vertices `a` are linearly independent: it is a continuous bijection from a compact space onto a
Hausdorff space. -/
private noncomputable def coeffHomeo {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) (ha : IsLinIndepPoints a) :
    ↥(coeffSimplex m) ≃ₜ ↥(simplexSpan a) := by
  classical
  haveI : CompactSpace ↥(coeffSimplex m) := isCompact_iff_compactSpace.mp (isCompact_coeffSimplex' m)
  have hcont : Continuous (fun t : Fin (m + 1) → ℝ => ∑ j, t j • a j) := by fun_prop
  have hmem : ∀ t : ↥(coeffSimplex m), ∑ i, t.1 i • a i ∈ simplexSpan a := fun t =>
    ⟨t.1, t.2.2, t.2.1, rfl⟩
  let G : ↥(coeffSimplex m) → ↥(simplexSpan a) := fun t => ⟨∑ i, t.1 i • a i, hmem t⟩
  have hGcont : Continuous G :=
    Continuous.subtype_mk (hcont.comp continuous_subtype_val) hmem
  have hinj : Function.Injective G := by
    intro s t hst
    have h := congrArg Subtype.val hst
    have h0 : ∑ i, (s.1 i - t.1 i) • a i = 0 := by
      simp only [sub_smul, Finset.sum_sub_distrib]
      rw [sub_eq_zero]
      exact h
    have hsum : ∑ i, (s.1 i - t.1 i) = 0 := by
      rw [Finset.sum_sub_distrib, s.2.2, t.2.2, sub_self]
    apply Subtype.ext
    funext j
    have : s.1 j - t.1 j = 0 := ha (fun i => s.1 i - t.1 i) h0 hsum j
    linarith
  have hsurj : Function.Surjective G := by
    rintro ⟨x, t, h1, h2, rfl⟩
    exact ⟨⟨t, h2, h1⟩, rfl⟩
  exact Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective G ⟨hinj, hsurj⟩) hGcont

/-- Engelking 7.3.App.cor-homeo-simplices. Any two `m`-dimensional simplexes are homeomorphic. The two simplexes
are spanned by linearly independent families `a` and `b` of `m + 1` points, and they may lie in ℝⁿ and ℝᵏ for
different `n` and `k`, since the book does not tie them to one ambient space. -/
theorem homeomorphic_simplexSpan_of_isLinIndepPoints {n k m : ℕ}
    (a : Fin (m + 1) → (Fin n → ℝ)) (b : Fin (m + 1) → (Fin k → ℝ))
    (ha : IsLinIndepPoints a) (hb : IsLinIndepPoints b) :
    Homeomorphic ↥(simplexSpan a) ↥(simplexSpan b) :=
  homeomorphic_iff_nonempty.mpr ⟨(coeffHomeo a ha).symm.trans (coeffHomeo b hb)⟩

end Engelking

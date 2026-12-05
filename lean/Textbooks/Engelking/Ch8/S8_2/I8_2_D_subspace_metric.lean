import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.2.D.subspace-metric (auxiliary): for a pseudometric `ρ`, the entourage
`{(x,y) : ρ(x,y) < 1/2^i}` is an entourage of the diagonal. -/
private theorem isDiag_pseudoEntourage_of {X : Type u} {ρ : X → X → ℝ} (hρ : IsPseudometric ρ) (i : ℕ) :
    IsDiagEntourage (pseudoEntourage ρ i) := by
  constructor
  · intro p hp
    have h : p.1 = p.2 := hp
    show ρ p.1 p.2 < 1 / (2 : ℝ) ^ i
    rw [h, hρ.1 p.2]
    positivity
  · ext p
    show ρ p.2 p.1 < _ ↔ ρ p.1 p.2 < _
    rw [hρ.2.2.1 p.2 p.1]

/-- Engelking 8.2.D.subspace-metric. The restriction `ρ_M` of a metric `ρ` on `X` to a subset `M ⊆ X` is a metric
on `M`. -/
theorem isMetric_restrict_subspace {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ) (M : Set X) :
    IsMetric (fun a b : M => ρ (a : X) (b : X)) := by
  refine ⟨⟨fun a => hρ.1.1 _, fun a b => hρ.1.2.1 _ _, fun a b => hρ.1.2.2.1 _ _,
    fun a b c => hρ.1.2.2.2 _ _ _⟩, fun a b h => Subtype.ext (hρ.2 _ _ h)⟩

/-- Engelking 8.2.D.subspace-metric. If the uniformity `𝒰` on `X` is induced by a metric `ρ`, then the subspace
uniformity `𝒰_M` on `M ⊆ X` coincides with the uniformity induced by the restricted metric `ρ_M` on `M`. -/
theorem subspaceUniformity_eq_metricUniformity_restrict {X : Type u} {ρ : X → X → ℝ} {U : Set (Set (X × X))}
    (hρ : IsMetric ρ) (hU : metricUniformity ρ = U) (M : Set X) :
    subspaceUniformity U M = metricUniformity (fun a b : M => ρ (a : X) (b : X)) := by
  have hρM := isMetric_restrict_subspace hρ M
  subst hU
  ext W
  rw [mem_subspaceUniformity]
  constructor
  · rintro ⟨V, hV, rfl⟩
    simp only [metricUniformity, uniformityOfPseudometrics, Set.mem_ofPred_eq, Set.mem_singleton_iff,
      exists_eq_left] at hV ⊢
    obtain ⟨hVdiag, i, hi, _, hEsub⟩ := hV
    exact ⟨isDiagEntourage_subspacePre hVdiag, i, hi, isDiag_pseudoEntourage_of hρM.1 i,
      fun p hp => hEsub hp⟩
  · intro hW
    simp only [metricUniformity, uniformityOfPseudometrics, Set.mem_ofPred_eq, Set.mem_singleton_iff,
      exists_eq_left] at hW
    obtain ⟨hWdiag, i, hi, _, hEsubW⟩ := hW
    -- the witness is `𝑬_i ∪ (M × M ∩ ...)`: the entourage of `X` that agrees with `W` on `M × M`
    have hsymm : ∀ a b : X,
        (b, a) ∈ pseudoEntourage ρ i ∪ Prod.map (Subtype.val : M → X) (Subtype.val : M → X) '' W ↔
          (a, b) ∈ pseudoEntourage ρ i ∪ Prod.map (Subtype.val : M → X) (Subtype.val : M → X) '' W := by
      intro a b
      have key : ∀ a b : X, (b, a) ∈ Prod.map (Subtype.val : M → X) (Subtype.val : M → X) '' W →
          (a, b) ∈ Prod.map (Subtype.val : M → X) (Subtype.val : M → X) '' W := by
        rintro a b ⟨r, hr, hfr⟩
        refine ⟨r.swap, (isDiag_mem_swap_iff hWdiag r.1 r.2).2 hr, ?_⟩
        calc Prod.map (Subtype.val : M → X) (Subtype.val : M → X) r.swap
            = (Prod.map (Subtype.val : M → X) (Subtype.val : M → X) r).swap := rfl
          _ = (b, a).swap := by rw [hfr]
          _ = (a, b) := rfl
      have hE : (b, a) ∈ pseudoEntourage ρ i ↔ (a, b) ∈ pseudoEntourage ρ i := by
        show ρ b a < _ ↔ ρ a b < _
        rw [hρ.1.2.2.1 b a]
      exact or_congr hE ⟨key a b, key b a⟩
    refine ⟨pseudoEntourage ρ i ∪ Prod.map (Subtype.val : M → X) (Subtype.val : M → X) '' W, ?_, ?_⟩
    · simp only [metricUniformity, uniformityOfPseudometrics, Set.mem_ofPred_eq, Set.mem_singleton_iff,
        exists_eq_left]
      refine ⟨?_, i, hi, isDiag_pseudoEntourage_of hρ.1 i, subset_union_left⟩
      constructor
      · intro p hp
        exact Or.inl ((isDiag_pseudoEntourage_of hρ.1 i).1 hp)
      · exact Set.ext fun p => hsymm p.1 p.2
    · ext p
      show ((p.1 : X), (p.2 : X)) ∈ pseudoEntourage ρ i ∪ Prod.map (Subtype.val : M → X) (Subtype.val : M → X) '' W
        ↔ p ∈ W
      constructor
      · rintro (hp | ⟨r, hr, hfr⟩)
        · exact hEsubW hp
        · have hrp : r = p := Prod.ext (Subtype.ext (congrArg Prod.fst hfr))
            (Subtype.ext (congrArg Prod.snd hfr))
          rw [← hrp]
          exact hr
      · intro hp
        exact Or.inr ⟨p, hp, rfl⟩

end Engelking

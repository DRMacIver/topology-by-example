import Engelking.Glossary.Ch4
import Engelking.Ch4.S4_1.I4_1_10
open Set Topology
namespace Engelking

universe u

/-- Engelking 4.1.12. In a metrizable space, every closed set is functionally closed. -/
theorem isFunctionallyClosed_of_isClosed_of_isMetrizable {X : Type u} [TopologicalSpace X]
    (hX : IsMetrizable X) {A : Set X} (hA : IsClosed A) :
    IsFunctionallyClosed A := by
  obtain ⟨ρ, hρ, hτ⟩ := hX
  have hnn : ∀ a b : X, 0 ≤ ρ a b := hρ.1.2.1
  have hself : ∀ a : X, ρ a a = 0 := hρ.1.1
  -- `f(x) = ρ(x, A)` is continuous and `A = f⁻¹(0)` since `A` is closed.
  have hcont : Continuous (fun x => distPtSet ρ x A) := by
    rw [← hτ]
    exact continuous_distPtSet_of_isMetric ρ hρ A
  have hopen : @IsOpen X (metricTopology ρ) Aᶜ := by
    rw [hτ]
    exact hA.isOpen_compl
  refine isFunctionallyClosed_iff_exists_real.2 ⟨fun x => distPtSet ρ x A, hcont, ?_⟩
  ext x
  simp only [mem_preimage, mem_singleton_iff]
  rcases A.eq_empty_or_nonempty with rfl | hne
  · simp [distPtSet]
  · have hd : ∀ y : X, distPtSet ρ y A = sInf (ρ y '' A) := fun y => by
      simp only [distPtSet, hne, ↓reduceIte]
    rw [hd x]
    constructor
    · intro hxA
      have hbdd : BddBelow (ρ x '' A) := ⟨0, by rintro _ ⟨a, _, rfl⟩; exact hnn x a⟩
      apply le_antisymm
      · exact csInf_le hbdd (show (0 : ℝ) ∈ ρ x '' A from ⟨x, hxA, hself x⟩)
      · exact le_csInf (hne.image _) (by rintro _ ⟨a, _, rfl⟩; exact hnn x a)
    · intro h0
      by_contra hxA
      obtain ⟨r, hr, hball⟩ := isOpen_metricTopology_iff.1 hopen x hxA
      have hle : r ≤ sInf (ρ x '' A) := le_csInf (hne.image _) (by
        rintro _ ⟨a, ha, rfl⟩
        by_contra hlt
        exact hball a (not_le.1 hlt) ha)
      linarith

/-- Engelking 4.1.12. The corollary's second claim: in a metrizable space, every closed set is
a `G_δ`-set. -/
theorem isGδ_of_isClosed_of_isMetrizable {X : Type u} [TopologicalSpace X]
    (hX : IsMetrizable X) {A : Set X} (hA : IsClosed A) :
    IsGδ A := by
  obtain ⟨g, hg, hAg⟩ := isFunctionallyClosed_iff_exists_real.1
    (isFunctionallyClosed_of_isClosed_of_isMetrizable hX hA)
  refine isGδ_iff_exists_seq.2 ⟨fun n => {x | |g x| < 1 / ((n : ℝ) + 1)}, fun n => ?_, ?_⟩
  · exact isOpen_lt hg.abs continuous_const
  · ext x
    simp only [mem_iInter, mem_ofPred_eq]
    rw [hAg]
    simp only [mem_preimage, mem_singleton_iff]
    constructor
    · intro h n
      rw [h, abs_zero]
      positivity
    · intro h
      by_contra hne0
      have hpos : 0 < |g x| := abs_pos.2 hne0
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hpos
      exact absurd (h n) (not_lt.2 hn.le)

end Engelking

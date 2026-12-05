import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_5.I1_5_12
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.13. In a normal space, a subset is an open `F_σ`-set if and only if it is the
preimage of `(0, 1]` under some continuous function to the unit interval. -/
theorem isOpen_and_isFsigma_iff_exists_continuous_preimage_Ioc
    {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X) (A : Set X) :
    (IsOpen A ∧ IsFsigma A) ↔
      ∃ f : X → unitInterval, Continuous f ∧ A = f ⁻¹' Set.Ioc (0 : unitInterval) 1 := by
  constructor
  · rintro ⟨hAo, hAF⟩
    -- The complement of `A` is a closed `G_δ`-set, so by 1.5.12 it is the zero set of some `g`.
    have hcl : IsClosed Aᶜ := hAo.isClosed_compl
    have hGδ : IsGδ Aᶜ := isFsigma_iff_isGδ_compl.1 hAF
    obtain ⟨g, hg, hgA⟩ := (isClosed_and_isGδ_iff_exists_continuous_preimage_zero hX Aᶜ).1 ⟨hcl, hGδ⟩
    refine ⟨g, hg, ?_⟩
    -- Hence `A` is the set where `g` is not zero, i.e. where `g` lies in `(0, 1]`.
    ext x
    have hx : x ∈ Aᶜ ↔ g x = 0 := by
      rw [hgA]
      simp
    have hpos : x ∈ A ↔ g x ≠ 0 := by
      simpa using not_congr hx
    rw [hpos, mem_preimage, mem_Ioc]
    constructor
    · intro h
      exact ⟨lt_of_le_of_ne unitInterval.nonneg' (Ne.symm h), unitInterval.le_one'⟩
    · intro h
      exact h.1.ne'
  · rintro ⟨f, hf, rfl⟩
    -- `A = {x | 0 < f x}` is open, and it is the union of the closed sets `{x | 1/(n+1) ≤ f x}`.
    have hset : f ⁻¹' Set.Ioc (0 : unitInterval) 1 = {x | (0 : unitInterval) < f x} := by
      ext x
      simp only [mem_preimage, mem_Ioc, mem_ofPred_eq]
      exact ⟨fun h => h.1, fun h => ⟨h, unitInterval.le_one'⟩⟩
    refine ⟨?_, ?_⟩
    · rw [hset]
      exact isOpen_lt continuous_const hf
    · refine ⟨fun n => f ⁻¹' {x : unitInterval | 1 / ((n : ℝ) + 1) ≤ (x : ℝ)}, fun n => ?_, ?_⟩
      · exact (isClosed_le continuous_const continuous_subtype_val).preimage hf
      · ext x
        simp only [mem_preimage, mem_iUnion, mem_ofPred_eq, mem_Ioc]
        constructor
        · rintro ⟨h0, -⟩
          have hpos : (0 : ℝ) < (f x : ℝ) := by exact_mod_cast h0
          obtain ⟨n, hn⟩ := exists_nat_one_div_lt hpos
          exact ⟨n, hn.le⟩
        · rintro ⟨n, hn⟩
          have hpos : (0 : ℝ) < (f x : ℝ) := lt_of_lt_of_le (by positivity) hn
          exact ⟨by exact_mod_cast hpos, unitInterval.le_one'⟩

end Engelking

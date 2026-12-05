import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

/-- Engelking 1.3.D.rationals-F-sigma. The set of rational numbers, viewed as a subset of the
real line, is a countable union of closed sets, i.e. an `F_σ`-set. -/
theorem isFsigma_range_rat : IsFsigma (Set.range ((↑) : ℚ → ℝ)) := by
  -- The rationals are countable, so they can be listed as `f 0, f 1, ...`; the set is then the
  -- union of the singletons `{f n}`, and each singleton is closed in `ℝ`.
  obtain ⟨f, hf⟩ := exists_surjective_nat ℚ
  refine ⟨fun n => {((f n : ℚ) : ℝ)}, fun n => isClosed_singleton, ?_⟩
  ext x
  constructor
  · rintro ⟨q, rfl⟩
    obtain ⟨n, hn⟩ := hf q
    exact mem_iUnion.2 ⟨n, by simp [hn]⟩
  · intro hx
    obtain ⟨n, hn⟩ := mem_iUnion.1 hx
    exact ⟨f n, Eq.symm hn⟩

/-- Engelking 1.3.D.rationals-F-sigma (cited from Exercise 3.9.B(a), not proved here). The set of
rational numbers is not a `G_δ`-set in the real line. -/
def Cited.rationals_not_isGδ : Prop := ¬ IsGδ (Set.range ((↑) : ℚ → ℝ))

end Engelking

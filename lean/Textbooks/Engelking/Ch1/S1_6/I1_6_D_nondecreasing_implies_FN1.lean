import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u v w

/-- Engelking 1.6.D.nondecreasing-implies-FN1. If `φ` is a monotone map between the index sets
of two nets with cofinal image, then condition (FN1) from the definition of a finer net holds
for `φ`. -/
theorem fn1_of_monotone_of_cofinal {X : Type u} (S' : Net.{u, v} X) (S : Net.{u, w} X)
    (φ : S'.Idx → S.Idx) (hmono : Monotone φ)
    (hcof : ∀ σ : S.Idx, ∃ σ' : S'.Idx, σ ≤ φ σ') :
    ∀ σ₀ : S.Idx, ∃ σ₀' : S'.Idx, ∀ σ' : S'.Idx, σ₀' ≤ σ' → σ₀ ≤ φ σ' := by
  -- Cofinality gives a point `σ₀'` whose image lies above `σ₀`; monotonicity
  -- carries that bound to every later index.
  intro σ₀
  obtain ⟨σ₀', h⟩ := hcof σ₀
  exact ⟨σ₀', fun σ' hle => h.trans (hmono hle)⟩

end Engelking

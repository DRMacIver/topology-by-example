import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.4.D.SI4prime. For a proximity `δ` on `X`, the strong-inclusion property (SI4) is
equivalent to its intersection form: given (SI1) and De Morgan's laws, the statement "strong
containment is preserved by finite unions" holds exactly when "strong containment is preserved by
finite intersections" holds. -/
theorem stronglyContained_union_iff_inter {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ) :
    (∀ A₁ A₂ B₁ B₂ : Set X, StronglyContained δ A₁ B₁ → StronglyContained δ A₂ B₂ →
      StronglyContained δ (A₁ ∪ A₂) (B₁ ∪ B₂)) ↔
    (∀ A₁ A₂ B₁ B₂ : Set X, StronglyContained δ A₁ B₁ → StronglyContained δ A₂ B₂ →
      StronglyContained δ (A₁ ∩ A₂) (B₁ ∩ B₂)) := by
  -- Complementing both hypotheses (SI1) and both conclusions turns one form into the other,
  -- via De Morgan's laws.
  constructor
  · intro H A₁ A₂ B₁ B₂ h₁ h₂
    have h := H _ _ _ _ (h₁.compl hδ) (h₂.compl hδ)
    have h' := h.compl hδ
    simpa only [Set.compl_union, compl_compl] using h'
  · intro H A₁ A₂ B₁ B₂ h₁ h₂
    have h := H _ _ _ _ (h₁.compl hδ) (h₂.compl hδ)
    have h' := h.compl hδ
    simpa only [Set.compl_inter, compl_compl] using h'

end Engelking

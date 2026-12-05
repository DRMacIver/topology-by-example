import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.3.D.complement-F-G. The complement of an F_σ-set is a G_δ-set. -/
theorem isGδ_compl_of_isFsigma {X : Type u} [TopologicalSpace X] {A : Set X}
    (hA : IsFsigma A) : IsGδ Aᶜ :=
  -- A = ⋃ Fₙ with Fₙ closed gives Aᶜ = ⋂ Fₙᶜ with each Fₙᶜ open.
  isFsigma_iff_isGδ_compl.1 hA

/-- Engelking 1.3.D.complement-F-G. The complement of a G_δ-set is an F_σ-set. -/
theorem isFsigma_compl_of_isGδ {X : Type u} [TopologicalSpace X] {A : Set X}
    (hA : IsGδ A) : IsFsigma Aᶜ :=
  -- A = ⋂ Uₙ with Uₙ open gives Aᶜ = ⋃ Uₙᶜ with each Uₙᶜ closed.
  isGδ_iff_isFsigma_compl.1 hA

end Engelking

import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.5.D.equiv-relation. Equivalence of compactifications of a space `X` is reflexive:
every compactification is equivalent to itself. -/
theorem compactificationEquiv_refl {X : Type u} [TopologicalSpace X] (K : Compactification X) :
    CompactificationEquiv K K :=
  CompactificationEquiv.refl K

/-- Engelking 3.5.D.equiv-relation. Equivalence of compactifications of a space `X` is symmetric. -/
theorem compactificationEquiv_symm {X : Type u} [TopologicalSpace X] {K₁ K₂ : Compactification X}
    (h : CompactificationEquiv K₁ K₂) : CompactificationEquiv K₂ K₁ :=
  CompactificationEquiv.symm h

/-- Engelking 3.5.D.equiv-relation. Equivalence of compactifications of a space `X` is transitive. -/
theorem compactificationEquiv_trans {X : Type u} [TopologicalSpace X] {K₁ K₂ K₃ : Compactification X}
    (h₁ : CompactificationEquiv K₁ K₂) (h₂ : CompactificationEquiv K₂ K₃) :
    CompactificationEquiv K₁ K₃ :=
  CompactificationEquiv.trans h₁ h₂

/-- Engelking 3.5.D.equiv-relation. The relation of equivalence of compactifications of a space `X`
is an equivalence relation: it is reflexive, symmetric and transitive. -/
theorem compactificationEquiv_isEquivalence {X : Type u} [TopologicalSpace X] :
    Equivalence (fun K₁ K₂ : Compactification X => CompactificationEquiv K₁ K₂) :=
  ⟨CompactificationEquiv.refl, fun h => CompactificationEquiv.symm h,
    fun h₁ h₂ => CompactificationEquiv.trans h₁ h₂⟩

end Engelking

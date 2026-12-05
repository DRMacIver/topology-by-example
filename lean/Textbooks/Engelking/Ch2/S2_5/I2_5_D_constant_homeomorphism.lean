import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u v

/-- Engelking 2.5.D.constant-homeomorphism. The map sending a point `z` to the constant thread with every
coordinate `z` is `constHomeomorph`; each of its coordinates is `z`. -/
theorem constHomeomorph_apply_coord {Z : Type u} [TopologicalSpace Z] {Idx : Type v} [Preorder Idx]
    [Nonempty Idx] (hdir : ∀ σ ρ : Idx, ∃ τ, σ ≤ τ ∧ ρ ≤ τ) (z : Z) (σ : Idx) :
    (InverseSystem.constHomeomorph Z Idx hdir z).1 σ = z := by
  rfl

/-- Engelking 2.5.D.constant-homeomorphism. The map from `Z` to the limit of the constant system is
continuous. -/
theorem continuous_constHomeomorph {Z : Type u} [TopologicalSpace Z] {Idx : Type v} [Preorder Idx]
    [Nonempty Idx] (hdir : ∀ σ ρ : Idx, ∃ τ, σ ≤ τ ∧ ρ ≤ τ) :
    Continuous (InverseSystem.constHomeomorph Z Idx hdir) :=
  (InverseSystem.constHomeomorph Z Idx hdir).continuous

/-- Engelking 2.5.D.constant-homeomorphism. The inverse of the map from `Z` to the limit of the constant
system is continuous. -/
theorem continuous_constHomeomorph_symm {Z : Type u} [TopologicalSpace Z] {Idx : Type v} [Preorder Idx]
    [Nonempty Idx] (hdir : ∀ σ ρ : Idx, ∃ τ, σ ≤ τ ∧ ρ ≤ τ) :
    Continuous (InverseSystem.constHomeomorph Z Idx hdir).symm :=
  (InverseSystem.constHomeomorph Z Idx hdir).symm.continuous

/-- Engelking 2.5.D.constant-homeomorphism. The map from `Z` to the limit of the constant system is a
bijection, so it is a homeomorphism onto the limit. -/
theorem constHomeomorph_bijective {Z : Type u} [TopologicalSpace Z] {Idx : Type v} [Preorder Idx]
    [Nonempty Idx] (hdir : ∀ σ ρ : Idx, ∃ τ, σ ≤ τ ∧ ρ ≤ τ) :
    Function.Bijective (InverseSystem.constHomeomorph Z Idx hdir) :=
  (InverseSystem.constHomeomorph Z Idx hdir).bijective

/-- Engelking 2.5.D.constant-homeomorphism. Viewed inside the product `∏ X_σ` with `X_σ = Z`, the limit of
the constant system is exactly the diagonal: the set of constant functions `Idx → Z`. -/
theorem range_limit_val_eq_diagonal {Z : Type u} [TopologicalSpace Z] {Idx : Type v} [Preorder Idx]
    [Nonempty Idx] (hdir : ∀ σ ρ : Idx, ∃ τ, σ ≤ τ ∧ ρ ≤ τ) :
    Set.range (Subtype.val : (InverseSystem.constSystem Z Idx hdir).Limit → ∀ _ : Idx, Z) =
      {x | ∃ z : Z, ∀ σ : Idx, x σ = z} := by
  ext x
  constructor
  · rintro ⟨y, rfl⟩
    exact ⟨y.1 (Classical.arbitrary Idx), fun σ => InverseSystem.const_thread_eq hdir y σ _⟩
  · rintro ⟨z, hz⟩
    refine ⟨⟨x, fun σ ρ _ => ?_⟩, rfl⟩
    show x σ = x ρ
    rw [hz σ, hz ρ]

/-- Engelking 2.5.D.constant-homeomorphism. The diagonal statement for a finite index set: if `Σ` has
`m` elements, enumerated by `e : Σ ≃ Fin m`, then the limit of the constant system, read as a point of
`Z^m = ∏ X_σ`, is exactly the diagonal of `Z^m`. -/
theorem range_limit_val_eq_diagonal_fin {Z : Type u} [TopologicalSpace Z] {Idx : Type v} [Preorder Idx]
    [Nonempty Idx] (hdir : ∀ σ ρ : Idx, ∃ τ, σ ≤ τ ∧ ρ ≤ τ) (m : ℕ) (e : Idx ≃ Fin m) :
    Set.range (fun y : (InverseSystem.constSystem Z Idx hdir).Limit => fun i : Fin m => y.1 (e.symm i)) =
      {p : Fin m → Z | ∃ z : Z, ∀ i : Fin m, p i = z} := by
  ext p
  constructor
  · rintro ⟨y, rfl⟩
    refine ⟨y.1 (Classical.arbitrary Idx), fun i => InverseSystem.const_thread_eq hdir y _ _⟩
  · rintro ⟨z, hz⟩
    refine ⟨InverseSystem.constHomeomorph Z Idx hdir z, ?_⟩
    funext i
    exact (hz i).symm

end Engelking

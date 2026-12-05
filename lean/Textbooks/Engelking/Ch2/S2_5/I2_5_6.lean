import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_1.I2_1_2
import Engelking.Ch2.S2_3.I2_3_2
import Engelking.Ch2.S2_5.I2_5_5
open Set Topology
namespace Engelking

universe u v

/-- Engelking 2.5.6. For a limit `S.Limit` of an inverse system and a subset `A` of it, the closures
`closure (π_σ(A))` in the spaces `X σ` are closed under the bonding maps: for `ρ ≤ σ`, the bonding map
`π^σ_ρ` sends a point of `closure (π_σ(A))` into `closure (π_ρ(A))`. This is what makes the family of closures
an inverse system. -/
theorem subspace_limit_closure_bond_mem {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (A : Set S.Limit) (σ ρ : Idx) (h : ρ ≤ σ) :
    ∀ x : X σ, x ∈ closure (S.limProj σ '' A) → S.bond σ ρ x ∈ closure (S.limProj ρ '' A) := by
  intro x hx
  -- The bonding map is continuous, so it carries the closure into the closure of the image.
  have hc := image_closure_subset_closure_image (S.continuous_bond σ ρ h) ⟨x, hx, rfl⟩
  have hfun : (fun y : S.Limit => S.bond σ ρ (S.limProj σ y)) = S.limProj ρ :=
    funext fun y => congrFun (S.bond_comp_limProj h) y
  have himg : S.bond σ ρ '' (S.limProj σ '' A) = S.limProj ρ '' A := by
    rw [Set.image_image, hfun]
  rw [himg] at hc
  exact hc

/-- Engelking 2.5.6. The bonding maps of the closures `closure (π_σ(A))`, for `ρ ≤ σ`, are continuous (as maps
on those closures, with the restricted bonding maps of `S`). -/
theorem subspace_limit_closure_bond_continuousOn {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (A : Set S.Limit) (σ ρ : Idx) (h : ρ ≤ σ) :
    ContinuousOn (S.bond σ ρ) (closure (S.limProj σ '' A)) :=
  (S.continuous_bond σ ρ h).continuousOn

/-- Engelking 2.5.6. Composition law for the restricted bonding maps of the closures `closure (π_σ(A))`:
for `τ ≤ ρ ≤ σ`, going from `σ` to `ρ` and then from `ρ` to `τ` agrees with going from `σ` to `τ`. -/
theorem subspace_limit_closure_bond_comp {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (A : Set S.Limit) (σ ρ τ : Idx)
    (hτρ : τ ≤ ρ) (hρσ : ρ ≤ σ) :
    ∀ x : X σ, x ∈ closure (S.limProj σ '' A) → S.bond ρ τ (S.bond σ ρ x) = S.bond σ τ x := by
  intro x _
  exact congrFun (S.bond_comp σ ρ τ hτρ hρσ) x

/-- Engelking 2.5.6. Identity law for the restricted bonding maps of the closures `closure (π_σ(A))`:
the bonding map from `σ` to itself is the identity on `closure (π_σ(A))`. -/
theorem subspace_limit_closure_bond_self {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (A : Set S.Limit) (σ : Idx) :
    ∀ x : X σ, x ∈ closure (S.limProj σ '' A) → S.bond σ σ x = x := by
  intro x _
  exact congrFun (S.bond_self σ) x

/-- Engelking 2.5.6. The limit of the system of closures, viewed inside the limit `S.Limit`, is exactly the
closure of `A`: a point of `S.Limit` all of whose coordinates lie in the closures `closure (π_σ(A))` is
a point of `closure A`, and conversely. The index set is assumed non-empty: for an empty index set the
limit is a single point and the claim fails for `A = ∅`. -/
theorem subspace_limit_closure_threads_eq_closure {Idx : Type v} [Preorder Idx] [Nonempty Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (A : Set S.Limit) :
    {x : S.Limit | ∀ σ : Idx, x.1 σ ∈ closure (S.limProj σ '' A)} = closure A := by
  apply Set.Subset.antisymm
  · intro x hx
    have hx' : ∀ σ : Idx, x.1 σ ∈ closure (S.limProj σ '' A) := hx
    rw [mem_closure_iff]
    intro V hV hxV
    -- Basic neighbourhoods of the limit from Proposition 2.5.5, with the cofinal set being everything.
    have hcof : ∀ σ : Idx, ∃ τ ∈ (Set.univ : Set Idx), σ ≤ τ := fun σ => ⟨σ, mem_univ _, le_rfl⟩
    obtain ⟨W, ⟨σ, -, U, hU, rfl⟩, hxW, hWV⟩ :=
      (isBase_iff_forall_isNbhd.1 (isBase_limit_preimage_projections_of_cofinal S Set.univ hcof)).2
        x V ⟨hV, hxV⟩
    have hxU : x.1 σ ∈ U := hxW
    obtain ⟨y, hyU, a, haA, hay⟩ := mem_closure_iff.1 (hx' σ) U hU hxU
    have haV : a ∈ V := hWV (show S.limProj σ a ∈ U from hay ▸ hyU)
    exact ⟨a, haV, haA⟩
  · intro x hx
    show ∀ σ : Idx, x.1 σ ∈ closure (S.limProj σ '' A)
    intro σ
    exact image_closure_subset_closure_image (S.continuous_limProj σ) ⟨x, hx, rfl⟩

/-- Engelking 2.5.6. The limit of the system of closures, viewed as a subset of the limit `S.Limit`, is a
closed subspace of `S.Limit`. -/
theorem subspace_limit_closure_threads_isClosed {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (A : Set S.Limit) :
    IsClosed {x : S.Limit | ∀ σ : Idx, x.1 σ ∈ closure (S.limProj σ '' A)} := by
  have hEq : {x : S.Limit | ∀ σ : Idx, x.1 σ ∈ closure (S.limProj σ '' A)} =
      ⋂ σ : Idx, S.limProj σ ⁻¹' closure (S.limProj σ '' A) := by
    ext x
    exact ⟨fun h => Set.mem_iInter.2 fun σ => h σ, fun h σ => Set.mem_iInter.1 h σ⟩
  rw [hEq]
  exact isClosed_iInter fun σ => isClosed_closure.preimage (S.continuous_limProj σ)

end Engelking

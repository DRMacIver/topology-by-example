import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_5.I2_5_6

open Set Topology

namespace Engelking

universe u v

-- LOCAL DEF
/-- Engelking 2.5.7. For a subset `A` of the limit of an inverse system `S`, the set `Ā_σ`: the closure in `X_σ`
of the projection `π_σ(A)`. -/
def projClosure {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    (S : InverseSystem Idx X) (A : Set S.Limit) (σ : Idx) : Set (X σ) :=
  closure (S.limProj σ '' A)

/-- Engelking 2.5.7. Helper for the local construction: a bonding map of `S` carries `π_σ(A)` onto `π_ρ(A)`
when `ρ ≤ σ`. -/
theorem image_bond_limProj_eq {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (A : Set S.Limit) {σ ρ : Idx} (h : ρ ≤ σ) :
    S.bond σ ρ '' (S.limProj σ '' A) = S.limProj ρ '' A := by
  rw [← Set.image_comp, S.bond_comp_limProj h]

/-- Engelking 2.5.7. Helper for the local construction: the bonding map `π^σ_ρ` (for `ρ ≤ σ`) sends the closure
`Ā_σ` into `Ā_ρ`, by continuity. -/
theorem bond_mem_projClosure {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (A : Set S.Limit) {σ ρ : Idx} (h : ρ ≤ σ)
    {x : X σ} (hx : x ∈ projClosure S A σ) : S.bond σ ρ x ∈ projClosure S A ρ := by
  unfold projClosure at hx ⊢
  rw [← image_bond_limProj_eq S A h]
  exact image_closure_subset_closure_image (S.continuous_bond σ ρ h) (mem_image_of_mem _ hx)

-- LOCAL DEF
/-- Engelking 2.5.7. Helper for the local construction: the restriction `π^σ_ρ | Ā_σ : Ā_σ → Ā_ρ` for `ρ ≤ σ`. -/
def restrictBond {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    (S : InverseSystem Idx X) (A : Set S.Limit) {σ ρ : Idx} (h : ρ ≤ σ) :
    projClosure S A σ → projClosure S A ρ :=
  fun x => ⟨S.bond σ ρ x.1, bond_mem_projClosure S A h x.2⟩

open Classical in
-- LOCAL DEF
/-- Engelking 2.5.7. Bonding maps of the local system `S_A`. For `ρ ≤ σ` this is the restriction of `π^σ_ρ`.
For other pairs the book assigns no values; here we take an arbitrary point, which exists because a
nonempty point of `Ā_σ` forces `A` to be nonempty. -/
noncomputable def bondProj {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    (S : InverseSystem Idx X) (A : Set S.Limit) (σ ρ : Idx) :
    projClosure S A σ → projClosure S A ρ :=
  if h : ρ ≤ σ then restrictBond S A h
  else if hA : A.Nonempty then
    fun _ => ⟨S.limProj ρ hA.some, subset_closure (mem_image_of_mem _ hA.some_mem)⟩
  else fun x => absurd x.2 (by simp [projClosure, Set.not_nonempty_iff_eq_empty.mp hA])

-- LOCAL DEF
/-- Engelking 2.5.7. The inverse system `S_A = {Ā_σ, π̄^σ_ρ, Idx}` of closed subspaces `Ā_σ` of the spaces `X_σ`,
with bonding maps `bondProj`. -/
noncomputable def subspaceSystem {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    (S : InverseSystem Idx X) (A : Set S.Limit) :
    InverseSystem Idx (fun σ => ↥(projClosure S A σ)) where
  bond := bondProj S A
  continuous_bond := fun σ ρ h => by
    have e : bondProj S A σ ρ = restrictBond S A h := by simp only [bondProj, h, dite_true]
    rw [e]
    exact Continuous.subtype_mk ((S.continuous_bond σ ρ h).comp continuous_subtype_val) _
  bond_comp := fun σ ρ τ hτ hρ => by
    funext x
    apply Subtype.ext
    have h1 : τ ≤ σ := hτ.trans hρ
    simp only [Function.comp_apply, bondProj, hτ, hρ, h1, dite_true, restrictBond]
    exact congrFun (S.bond_comp σ ρ τ hτ hρ) x.1
  bond_self := fun σ => by
    funext x
    apply Subtype.ext
    simp only [bondProj, le_refl, dite_true, restrictBond, id_eq]
    exact congrFun (S.bond_self σ) x.1
  directed := S.directed

/-- Engelking 2.5.7. The sets `Ā_σ` are closed subspaces of the spaces `X_σ`. -/
theorem isClosed_projClosure {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (A : Set S.Limit) (σ : Idx) :
    IsClosed (projClosure S A σ) := by
  unfold projClosure
  exact isClosed_closure

/-- Engelking 2.5.7 (helper). The coordinates of a thread of `S_A` form a thread of `S`. -/
private theorem isThread_coords {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (A : Set S.Limit)
    (y : (subspaceSystem S A).Limit) : S.IsThread (fun σ => (y.1 σ).1) := by
  intro σ ρ h
  have e : ∀ z : projClosure S A σ, ((subspaceSystem S A).bond σ ρ z).1 = S.bond σ ρ z.1 := by
    intro z
    simp only [subspaceSystem, bondProj, h, dite_true, restrictBond]
  have h2 := congrArg Subtype.val (y.2 σ ρ h)
  rw [e] at h2
  exact h2

/-- Engelking 2.5.7 (helper). The point of `S.Limit` determined by a point of `S_A.Limit`. -/
private def toSubLimit {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (A : Set S.Limit)
    (y : (subspaceSystem S A).Limit) : S.Limit :=
  ⟨fun σ => (y.1 σ).1, isThread_coords S A y⟩

/-- Engelking 2.5.7 (helper). The point `toSubLimit y` lies in `A`: all its coordinates lie in the closures,
so by 2.5.6 it lies in the closure of `A`, which is `A` since `A` is closed. -/
private theorem toSubLimit_mem {Idx : Type v} [Preorder Idx] [Nonempty Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (A : Set S.Limit) (hA : IsClosed A)
    (y : (subspaceSystem S A).Limit) : toSubLimit S A y ∈ A := by
  have h : toSubLimit S A y ∈ {x : S.Limit | ∀ σ : Idx, x.1 σ ∈ closure (S.limProj σ '' A)} :=
    fun σ => (y.1 σ).2
  rw [subspace_limit_closure_threads_eq_closure S A, hA.closure_eq] at h
  exact h

/-- Engelking 2.5.7 (helper). Membership of a point of `S.Limit` in `A` gives a coordinate in each closure. -/
private theorem limProj_mem_projClosure {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (A : Set S.Limit) (x : S.Limit) (hx : x ∈ A)
    (σ : Idx) : S.limProj σ x ∈ projClosure S A σ :=
  subset_closure (mem_image_of_mem _ hx)

/-- Engelking 2.5.7 (helper). The thread of `S_A` built from a point of `A`. -/
private theorem ofSubLimit_thread {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (A : Set S.Limit) (x : A) :
    (subspaceSystem S A).IsThread
      (fun σ => (⟨S.limProj σ x.1, limProj_mem_projClosure S A x.1 x.2 σ⟩ : projClosure S A σ)) := by
  intro σ ρ h
  apply Subtype.ext
  simp only [subspaceSystem, bondProj, h, dite_true, restrictBond]
  exact congrFun (S.bond_comp_limProj h) x.1

/-- Engelking 2.5.7 (helper). The point of `S_A.Limit` determined by a point of `A`. -/
private def ofSubLimit {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (A : Set S.Limit) (x : A) :
    (subspaceSystem S A).Limit :=
  ⟨fun σ => ⟨S.limProj σ x.1, limProj_mem_projClosure S A x.1 x.2 σ⟩, ofSubLimit_thread S A x⟩

private theorem continuous_toSubLimit {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (A : Set S.Limit) :
    Continuous (toSubLimit S A) := by
  refine Continuous.subtype_mk (continuous_pi fun σ => ?_) (isThread_coords S A)
  exact continuous_subtype_val.comp ((continuous_apply σ).comp continuous_subtype_val)

private theorem continuous_ofSubLimit {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (A : Set S.Limit) :
    Continuous (ofSubLimit S A) := by
  refine Continuous.subtype_mk (continuous_pi fun σ => ?_) (ofSubLimit_thread S A)
  exact Continuous.subtype_mk ((S.continuous_limProj σ).comp continuous_subtype_val)
    (fun x => limProj_mem_projClosure S A x.1 x.2 σ)

/-- Engelking 2.5.7. Closed subspaces are limits: if `A` is a closed subspace of the limit of an inverse system `S`,
then `A` is homeomorphic to the limit of the system `S_A` of the closures `Ā_σ`, and the homeomorphism is
compatible with the coordinates of threads. -/
theorem closed_subspace_homeomorph_limit_subspaceSystem {Idx : Type v} [Preorder Idx] [Nonempty Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (A : Set S.Limit) (hA : IsClosed A) :
    ∃ e : (subspaceSystem S A).Limit ≃ₜ A, ∀ (y : (subspaceSystem S A).Limit) (σ : Idx),
      (e y).1.1 σ = (y.1 σ).1 := by
  refine ⟨{ toFun := fun y => ⟨toSubLimit S A y, toSubLimit_mem S A hA y⟩
            invFun := ofSubLimit S A
            left_inv := fun y => Subtype.ext (funext fun σ => Subtype.ext rfl)
            right_inv := fun x => Subtype.ext (Subtype.ext (funext fun σ => rfl))
            continuous_toFun := Continuous.subtype_mk (continuous_toSubLimit S A) (toSubLimit_mem S A hA)
            continuous_invFun := continuous_ofSubLimit S A }, fun _ _ => rfl⟩

end Engelking

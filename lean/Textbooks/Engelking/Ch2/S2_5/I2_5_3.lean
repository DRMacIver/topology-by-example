import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u v

-- LOCAL DEF: the restriction map `π^σ_ρ` of Engelking 2.5.3, for `ρ ≤ σ` in the directed set of finite subsets.
/-- Engelking 2.5.3 (auxiliary, LOCAL DEF). For finite sets `ρ ≤ σ` of indices, restriction of a point of
`∏_{s∈σ} X_s` to the coordinates indexed by `ρ`. -/
def finRestrict {S : Type v} {X : S → Type u} {σ ρ : Finset S} (h : ρ ≤ σ) :
    (∀ s : σ, X s.1) → (∀ s : ρ, X s.1) :=
  fun x s => x ⟨s.1, h s.2⟩

/-- Engelking 2.5.3. The finite subsets of an index set `S` are directed by inclusion: any two of them
have a common finite superset. -/
theorem exists_finset_upper_bound {S : Type v} (hS : Cardinal.aleph0 ≤ Cardinal.mk S)
    (σ ρ : Finset S) : ∃ τ : Finset S, σ ≤ τ ∧ ρ ≤ τ := by
  have _ := hS
  classical
  exact ⟨σ ∪ ρ, Finset.subset_union_left, Finset.subset_union_right⟩

/-- Engelking 2.5.3. For finite `ρ ≤ σ`, the restriction map `π^σ_ρ : X_σ → X_ρ` is continuous. -/
theorem continuous_finRestrict {S : Type v} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (hS : Cardinal.aleph0 ≤ Cardinal.mk S) {σ ρ : Finset S} (h : ρ ≤ σ) :
    Continuous (finRestrict (X := X) h) := by
  have _ := hS
  exact continuous_pi fun _ => continuous_apply _

/-- Engelking 2.5.3. Restrictions compose: for `τ ≤ ρ ≤ σ`, restricting from `σ` to `ρ` and then from
`ρ` to `τ` is the restriction from `σ` to `τ`. -/
theorem finRestrict_comp_finRestrict {S : Type v} {X : S → Type u}
    (hS : Cardinal.aleph0 ≤ Cardinal.mk S) {σ ρ τ : Finset S} (hρσ : ρ ≤ σ) (hτρ : τ ≤ ρ) :
    finRestrict (X := X) hτρ ∘ finRestrict (X := X) hρσ = finRestrict (X := X) (le_trans hτρ hρσ) := by
  have _ := hS
  rfl

/-- Engelking 2.5.3. The restriction from `σ` to itself is the identity map. -/
theorem finRestrict_self {S : Type v} {X : S → Type u}
    (hS : Cardinal.aleph0 ≤ Cardinal.mk S) (σ : Finset S) :
    finRestrict (X := X) (le_refl σ) = id := by
  have _ := hS
  rfl

-- LOCAL DEF: the limit of the system `{X_σ, π^σ_ρ, Σ}` of Engelking 2.5.3, as the set of its threads.
/-- Engelking 2.5.3 (auxiliary, LOCAL DEF). The threads of the restriction system on the finite subsets of
`S`: points `x` of `∏_σ X_σ` with `π^σ_ρ(x_σ) = x_ρ` whenever `ρ ≤ σ`. Its topology, as a subtype,
is the subspace topology of the product. -/
def restrictionLimit {S : Type v} (X : S → Type u) :
    Set (∀ σ : Finset S, ∀ s : σ, X s.1) :=
  {x | ∀ σ ρ : Finset S, ∀ h : ρ ≤ σ, finRestrict (X := X) h (x σ) = x ρ}

-- The thread determined by a point `y` of the product: its `σ`-coordinate is the restriction of `y`.
private def threadOf {S : Type v} {X : S → Type u} (y : ∀ s : S, X s) :
    ∀ σ : Finset S, ∀ s : σ, X s.1 :=
  fun _ t => y t.1

private theorem threadOf_mem {S : Type v} {X : S → Type u} (y : ∀ s : S, X s) :
    threadOf y ∈ restrictionLimit X :=
  fun _ _ _ => rfl

private theorem continuous_threadOf {S : Type v} {X : S → Type u} [∀ s, TopologicalSpace (X s)] :
    Continuous (threadOf (X := X)) :=
  continuous_pi fun _ => continuous_pi fun t => continuous_apply t.1

/-- The homeomorphism between the limit and the product, given by evaluating a thread at the singletons. -/
private def limitHomeo {S : Type v} {X : S → Type u} [∀ s, TopologicalSpace (X s)] :
    ↥(restrictionLimit X) ≃ₜ (∀ s : S, X s) where
  toFun x := fun s => x.1 ({s} : Finset S) ⟨s, Finset.mem_singleton_self s⟩
  invFun y := ⟨threadOf y, threadOf_mem y⟩
  left_inv x := by
    apply Subtype.ext
    funext σ t
    exact (congrFun (x.2 σ {t.1} (Finset.singleton_subset_iff.mpr t.2)) ⟨t.1, Finset.mem_singleton_self _⟩).symm
  right_inv _ := rfl
  continuous_toFun :=
    continuous_pi fun s => (continuous_apply _).comp ((continuous_apply _).comp continuous_subtype_val)
  continuous_invFun := Continuous.subtype_mk continuous_threadOf _

/-- Engelking 2.5.3. The limit of the restriction system on the finite subsets of `S` is homeomorphic to the
Cartesian product `∏_{s∈S} X_s`, via the map that sends a thread to its coordinates at the singletons `{s}`. -/
theorem isHomeomorph_restrictionLimit_pi {S : Type v} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (hS : Cardinal.aleph0 ≤ Cardinal.mk S) :
    IsHomeomorph
      (fun x : ↥(restrictionLimit X) => fun s : S =>
        x.1 ({s} : Finset S) ⟨s, Finset.mem_singleton_self s⟩) := by
  have _ := hS
  exact limitHomeo.isHomeomorph

end Engelking

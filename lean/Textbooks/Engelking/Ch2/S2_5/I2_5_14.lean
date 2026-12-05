import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u v

/-- Auxiliary: the constant system indexed by the indices `σ ≥ σ₀`, with every space `X σ₀` and all bonding
maps the identity. -/
private def tailSys {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    (S : InverseSystem Idx X) (σ₀ : Idx) : InverseSystem {σ : Idx // σ₀ ≤ σ} (fun _ => X σ₀) where
  bond _ _ := id
  continuous_bond _ _ _ := continuous_id
  bond_comp _ _ _ _ _ := rfl
  bond_self _ := rfl
  directed := by
    rintro ⟨σ, hσ⟩ ⟨ρ, _⟩
    obtain ⟨τ, h1, h2⟩ := S.directed σ ρ
    exact ⟨⟨τ, hσ.trans h1⟩, h1, h2⟩

/-- Auxiliary: a thread of the tail system is constant, so it is determined by its value at `σ₀`. -/
private noncomputable def tailHomeo {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (σ₀ : Idx) :
    (tailSys S σ₀).Limit ≃ₜ X σ₀ where
  toFun y := y.1 ⟨σ₀, le_rfl⟩
  invFun z := ⟨fun _ => z, fun _ _ _ => rfl⟩
  left_inv y := by
    apply Subtype.ext
    funext σ
    exact (y.2 σ ⟨σ₀, le_rfl⟩ σ.2).symm
  right_inv _ := rfl
  continuous_toFun := (continuous_apply _).comp continuous_subtype_val
  continuous_invFun :=
    Continuous.subtype_mk (continuous_pi fun _ => continuous_id) fun _ _ _ _ => rfl

/-- Auxiliary: the mapping from `S` to the tail system, with `φ` the inclusion of the indices above `σ₀`
and `f σ' = π^{σ'}_{σ₀}`. -/
private noncomputable def tailMapping {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (σ₀ : Idx) :
    InverseSystem.Mapping S (tailSys S σ₀) where
  phi := Subtype.val
  phi_mono := fun _ _ h => h
  phi_cofinal σ := by
    obtain ⟨τ, h1, h2⟩ := S.directed σ σ₀
    exact ⟨⟨τ, h2⟩, h1⟩
  f σ' := S.bond σ'.1 σ₀
  f_cont σ' := S.continuous_bond σ'.1 σ₀ σ'.2
  comm σ' ρ' h := (S.bond_comp σ'.1 ρ'.1 σ₀ ρ'.2 h).symm

/-- Engelking 2.5.14. Projection as a limit mapping: for every inverse system `S` and every index `σ₀`,
there is an inverse system `T` whose spaces are all equal to `X σ₀`, a homeomorphism `h` of the limit of `T`
onto `X σ₀`, and a mapping `F` of `S` to `T` whose component maps are the bonding maps `S.bond σ' σ₀` of `S`
(for indices `σ'` above `σ₀`), such that the projection of `lim S` to `X σ₀` equals `h` composed with the
limit mapping induced by `F`. -/
theorem exists_mapping_limitMap_comp_eq_limProj {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (σ₀ : Idx) :
    ∃ (Idx' : Type v) (_ : Preorder Idx') (T : InverseSystem Idx' (fun _ : Idx' => X σ₀))
      (h : T.Limit ≃ₜ X σ₀) (F : InverseSystem.Mapping S T),
      (∀ σ' : Idx', σ₀ ≤ F.phi σ') ∧
      (∀ σ' : Idx', F.f σ' = S.bond (F.phi σ') σ₀) ∧
      ∀ x : S.Limit, h (F.limitMap x) = S.limProj σ₀ x := by
  refine ⟨{σ : Idx // σ₀ ≤ σ}, inferInstance, tailSys S σ₀, tailHomeo S σ₀, tailMapping S σ₀,
    ?_, ?_, ?_⟩
  · intro σ'
    exact σ'.2
  · intro σ'
    rfl
  · intro x
    exact congrFun (S.bond_self σ₀) (x.1 σ₀)

end Engelking

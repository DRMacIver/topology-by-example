import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u v

/-- Engelking 2.5.11 (local construction): the restriction `S'` of an inverse system `S` to a cofinal
subset `T` of its index set. Its spaces are the `X σ` for `σ ∈ T`, and its bonding mappings are those of `S`.
Directedness of `T` follows from the directedness of `S` and the cofinality of `T`. -/
-- LOCAL DEF
noncomputable def restrictSystem {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (T : Set Idx)
    (hcof : ∀ σ : Idx, ∃ ρ ∈ T, σ ≤ ρ) : InverseSystem T (fun σ : T => X σ.1) where
  bond σ ρ := S.bond σ.1 ρ.1
  continuous_bond σ ρ h := S.continuous_bond σ.1 ρ.1 h
  bond_comp σ ρ τ hτ hρ := S.bond_comp σ.1 ρ.1 τ.1 hτ hρ
  bond_self σ := S.bond_self σ.1
  directed a b := by
    obtain ⟨c, hac, hbc⟩ := S.directed a.1 b.1
    obtain ⟨d, hd, hcd⟩ := hcof c
    exact ⟨⟨d, hd⟩, hac.trans hcd, hbc.trans hcd⟩

/-- Engelking 2.5.11 (local construction): the map restricting every thread `x` of `S` to the index set `T`,
giving a thread of the restricted system. -/
-- LOCAL DEF
def restrictLimit {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    (S : InverseSystem Idx X) (T : Set Idx) (hcof : ∀ σ : Idx, ∃ ρ ∈ T, σ ≤ ρ) :
    S.Limit → (restrictSystem S T hcof).Limit :=
  fun x => ⟨fun σ => x.1 σ.1, fun σ ρ h => x.2 σ.1 ρ.1 h⟩

/-- Engelking 2.5.11: if `Σ'` is a subset of the index set `Σ` of an inverse system `S` that is cofinal in `Σ`,
then restricting all threads of `lim S` to `Σ'` is a homeomorphism of `lim S` onto `lim S'`, where
`S'` is the restricted system `{X_σ', π_σ'^ρ', Σ'}`. -/
theorem restrictLimit_isHomeomorph {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (T : Set Idx)
    (hcof : ∀ σ : Idx, ∃ ρ ∈ T, σ ≤ ρ) :
    ∃ e : S.Limit ≃ₜ (restrictSystem S T hcof).Limit, ⇑e = restrictLimit S T hcof := by
  have hc := hcof
  -- `c σ` is a point of `T` above `σ`
  choose c hcT hcle using hc
  -- the key fact: a thread `y` of the restricted system determines its values below `T`
  -- independently of which point of `T` is used
  have key : ∀ (y : (restrictSystem S T hcof).Limit) (σ τ : Idx) (hτ : τ ∈ T), σ ≤ τ →
      S.bond τ σ (y.1 ⟨τ, hτ⟩) = S.bond (c σ) σ (y.1 ⟨c σ, hcT σ⟩) := by
    intro y σ τ hτ hστ
    obtain ⟨d, hτd, hcd⟩ := (restrictSystem S T hcof).directed ⟨τ, hτ⟩ ⟨c σ, hcT σ⟩
    have h1 : S.bond d.1 τ (y.1 d) = y.1 ⟨τ, hτ⟩ := y.2 d ⟨τ, hτ⟩ hτd
    have h2 : S.bond d.1 (c σ) (y.1 d) = y.1 ⟨c σ, hcT σ⟩ := y.2 d ⟨c σ, hcT σ⟩ hcd
    calc S.bond τ σ (y.1 ⟨τ, hτ⟩) = S.bond τ σ (S.bond d.1 τ (y.1 d)) := by rw [h1]
      _ = S.bond d.1 σ (y.1 d) := congrFun (S.bond_comp d.1 τ σ hστ hτd) _
      _ = S.bond (c σ) σ (S.bond d.1 (c σ) (y.1 d)) :=
          (congrFun (S.bond_comp d.1 (c σ) σ (hcle σ) hcd) _).symm
      _ = S.bond (c σ) σ (y.1 ⟨c σ, hcT σ⟩) := by rw [h2]
  -- the candidate inverse map gives a thread of `S`
  have hthr : ∀ y : (restrictSystem S T hcof).Limit,
      S.IsThread (fun σ => S.bond (c σ) σ (y.1 ⟨c σ, hcT σ⟩)) := by
    intro y σ ρ h
    show S.bond σ ρ (S.bond (c σ) σ (y.1 ⟨c σ, hcT σ⟩)) = S.bond (c ρ) ρ (y.1 ⟨c ρ, hcT ρ⟩)
    calc S.bond σ ρ (S.bond (c σ) σ (y.1 ⟨c σ, hcT σ⟩))
        = S.bond (c σ) ρ (y.1 ⟨c σ, hcT σ⟩) := congrFun (S.bond_comp (c σ) σ ρ h (hcle σ)) _
      _ = S.bond (c ρ) ρ (y.1 ⟨c ρ, hcT ρ⟩) := key y ρ (c σ) (hcT σ) (h.trans (hcle σ))
  let inv : (restrictSystem S T hcof).Limit → S.Limit := fun y =>
    ⟨fun σ => S.bond (c σ) σ (y.1 ⟨c σ, hcT σ⟩), hthr y⟩
  refine ⟨{ toFun := restrictLimit S T hcof
            invFun := inv
            left_inv := ?_
            right_inv := ?_
            continuous_toFun := ?_
            continuous_invFun := ?_ }, rfl⟩
  · intro x
    apply Subtype.ext
    funext σ
    show S.bond (c σ) σ (x.1 (c σ)) = x.1 σ
    exact x.2 (c σ) σ (hcle σ)
  · intro y
    apply Subtype.ext
    funext σ
    obtain ⟨τ, hτ⟩ := σ
    show S.bond (c τ) τ (y.1 ⟨c τ, hcT τ⟩) = y.1 ⟨τ, hτ⟩
    have h := key y τ τ hτ le_rfl
    rw [S.bond_self] at h
    exact h.symm
  · unfold restrictLimit
    exact Continuous.subtype_mk
      (continuous_pi fun σ => (continuous_apply σ.1).comp continuous_subtype_val) _
  · exact Continuous.subtype_mk
      (continuous_pi fun σ => (S.continuous_bond (c σ) σ (hcle σ)).comp
        ((continuous_apply (⟨c σ, hcT σ⟩ : T)).comp continuous_subtype_val)) (fun y => hthr y)

end Engelking

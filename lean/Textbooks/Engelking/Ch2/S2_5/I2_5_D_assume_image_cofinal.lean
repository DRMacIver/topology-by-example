import Engelking.Glossary.Ch2
open Set Topology

namespace Engelking

universe u v w t

namespace InverseSystem

variable {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    {Idx' : Type t} [Preorder Idx'] {Y : Idx' → Type w} [∀ σ', TopologicalSpace (Y σ')]

-- LOCAL DEF
/-- Engelking 2.5.D.assume-image-cofinal (auxiliary): the restriction of an inverse system `S` to the image
`φ(Σ')` of a mapping `F`. Its index set is the image of `φ` (a directed subset, cofinal in `Σ`), and its spaces
and bonding mappings are those of `S`. -/
def imageSystem {S : InverseSystem Idx X} {T : InverseSystem Idx' Y} (F : Mapping S T) :
    InverseSystem (Set.range F.phi) (fun a : Set.range F.phi => X a.1) where
  bond a b := S.bond a.1 b.1
  continuous_bond a b h := S.continuous_bond a.1 b.1 h
  bond_comp a b c hc hb := S.bond_comp a.1 b.1 c.1 hc hb
  bond_self a := S.bond_self a.1
  directed := by
    rintro ⟨_, x, rfl⟩ ⟨_, y, rfl⟩
    obtain ⟨z, hxz, hyz⟩ := T.directed x y
    exact ⟨⟨F.phi z, z, rfl⟩, F.phi_mono hxz, F.phi_mono hyz⟩

-- LOCAL DEF
/-- Engelking 2.5.D.assume-image-cofinal (auxiliary): the mapping `{φ', f_σ'}` of the restricted system
`imageSystem F` to `T`, with the same `f_σ'` as `F` and with index function `σ' ↦ φ(σ')` viewed as an element
of the image of `φ`. -/
def reducedMapping {S : InverseSystem Idx X} {T : InverseSystem Idx' Y} (F : Mapping S T) :
    Mapping (imageSystem F) T where
  phi σ' := ⟨F.phi σ', σ', rfl⟩
  phi_mono := by
    intro a b h
    exact F.phi_mono h
  phi_cofinal := by
    rintro ⟨_, x, rfl⟩
    exact ⟨x, le_rfl⟩
  f σ' := F.f σ'
  f_cont σ' := F.f_cont σ'
  comm σ' ρ' h := F.comm σ' ρ' h

/-- Engelking 2.5.D.assume-image-cofinal: given a mapping `F` of `S` to `T`, the reduced mapping onto the
restricted system has index function `φ'` that is surjective, i.e. `φ'(Σ') = Σ''`. So one may assume
`φ(Σ') = Σ`. -/
theorem reducedMapping_phi_surjective {S : InverseSystem Idx X} {T : InverseSystem Idx' Y}
    (F : Mapping S T) :
    Function.Surjective (reducedMapping F).phi := by
  rintro ⟨_, x, rfl⟩
  exact ⟨x, rfl⟩

/-- Engelking 2.5.D.assume-image-cofinal: the limit of `S` is homeomorphic to the limit of the restricted system
`S''` by restricting threads to the image of `φ` (the content of Corollary 2.5.11). Under this identification,
the limit mapping of the reduced mapping agrees with the limit mapping of the original mapping, so the limit
mappings of `lim S → lim T` and `lim S'' → lim T` coincide. -/
theorem exists_homeomorph_limitMap_reducedMapping {S : InverseSystem Idx X} {T : InverseSystem Idx' Y}
    (F : Mapping S T) :
    ∃ h : S.Limit ≃ₜ (imageSystem F).Limit,
      (∀ (x : S.Limit) (a : Set.range F.phi), (h x).1 a = x.1 a.1) ∧
      ∀ x : S.Limit, (reducedMapping F).limitMap (h x) = F.limitMap x := by
  -- Restriction of a thread of `S` to the image of `φ`.
  let fwd : S.Limit → (imageSystem F).Limit := fun x =>
    ⟨fun a => x.1 a.1, fun a b hb => x.2 a.1 b.1 hb⟩
  -- For each `σ`, a chosen point of the image lying above `σ` (cofinality of the image).
  let pick : Idx → Set.range F.phi := fun σ =>
    ⟨F.phi (Classical.choose (F.phi_cofinal σ)), Classical.choose (F.phi_cofinal σ), rfl⟩
  have pick_ge : ∀ σ, σ ≤ (pick σ).1 := fun σ => Classical.choose_spec (F.phi_cofinal σ)
  -- Coordinates of a thread of the restricted system agree once they lie above a common index.
  have key : ∀ (y : (imageSystem F).Limit) (σ : Idx) (a b : Set.range F.phi),
      σ ≤ a.1 → σ ≤ b.1 → S.bond a.1 σ (y.1 a) = S.bond b.1 σ (y.1 b) := by
    intro y σ a b ha hb
    obtain ⟨c, hac, hbc⟩ := (imageSystem F).directed a b
    have h1 : S.bond c.1 a.1 (y.1 c) = y.1 a := y.2 c a hac
    have h2 : S.bond c.1 b.1 (y.1 c) = y.1 b := y.2 c b hbc
    have e1 : S.bond a.1 σ (S.bond c.1 a.1 (y.1 c)) = S.bond c.1 σ (y.1 c) :=
      congrFun (S.bond_comp c.1 a.1 σ ha hac) (y.1 c)
    have e2 : S.bond b.1 σ (S.bond c.1 b.1 (y.1 c)) = S.bond c.1 σ (y.1 c) :=
      congrFun (S.bond_comp c.1 b.1 σ hb hbc) (y.1 c)
    rw [← h1, ← h2, e1, e2]
  -- The inverse map: extend a thread of the restricted system to all of `Idx`.
  have hthread : ∀ (y : (imageSystem F).Limit) (σ ρ : Idx), ρ ≤ σ →
      S.bond σ ρ (S.bond (pick σ).1 σ (y.1 (pick σ))) = S.bond (pick ρ).1 ρ (y.1 (pick ρ)) := by
    intro y σ ρ hρσ
    have e : S.bond σ ρ (S.bond (pick σ).1 σ (y.1 (pick σ))) = S.bond (pick σ).1 ρ (y.1 (pick σ)) :=
      congrFun (S.bond_comp (pick σ).1 σ ρ hρσ (pick_ge σ)) (y.1 (pick σ))
    rw [e]
    exact key y ρ (pick σ) (pick ρ) (le_trans hρσ (pick_ge σ)) (pick_ge ρ)
  let bwd : (imageSystem F).Limit → S.Limit := fun y =>
    ⟨fun σ => S.bond (pick σ).1 σ (y.1 (pick σ)), fun σ ρ hρσ => hthread y σ ρ hρσ⟩
  have fwd_cont : Continuous fwd :=
    Continuous.subtype_mk (continuous_pi fun a => (continuous_apply a.1).comp continuous_subtype_val)
      (fun x => by
        intro a b hb
        exact x.2 a.1 b.1 hb)
  have bwd_cont : Continuous bwd :=
    Continuous.subtype_mk
      (continuous_pi fun σ =>
        (S.continuous_bond (pick σ).1 σ (pick_ge σ)).comp
          ((continuous_apply (pick σ)).comp continuous_subtype_val))
      (fun y σ ρ hρσ => hthread y σ ρ hρσ)
  have left_inv : ∀ x : S.Limit, bwd (fwd x) = x := by
    intro x
    apply Subtype.ext
    funext σ
    exact x.2 (pick σ).1 σ (pick_ge σ)
  have right_inv : ∀ y : (imageSystem F).Limit, fwd (bwd y) = y := by
    intro y
    apply Subtype.ext
    funext a
    exact y.2 (pick a.1) a (pick_ge a.1)
  refine ⟨{ toFun := fwd, invFun := bwd, left_inv := left_inv, right_inv := right_inv,
            continuous_toFun := fwd_cont, continuous_invFun := bwd_cont }, ?_, ?_⟩
  · intro x a
    rfl
  · intro x
    rfl

end InverseSystem

end Engelking

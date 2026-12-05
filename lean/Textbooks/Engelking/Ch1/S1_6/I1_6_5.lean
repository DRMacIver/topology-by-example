import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u v

/-- Index set for the net in 1.6.5: a neighbourhood `U` of `x` together with a point `y ∈ U ∩ A`
with `y ≠ x`. -/
structure DerIdx {X : Type u} [TopologicalSpace X] (A : Set X) (x : X) : Type u where
  U : Set X
  hU : IsNbhd x U
  y : X
  hyU : y ∈ U
  hyA : y ∈ A
  hyx : y ≠ x

/-- Index `σ ≤ τ` when the neighbourhood of `τ` is contained in that of `σ`. -/
instance derIdxPreorder {X : Type u} [TopologicalSpace X] (A : Set X) (x : X) :
    Preorder (DerIdx A x) where
  le σ τ := τ.U ⊆ σ.U
  le_refl σ := Subset.refl _
  le_trans _ _ _ h1 h2 := Subset.trans h2 h1

/-- The net of 1.6.5 built from a witness of `x ∈ A^d`. -/
def derNet {X : Type u} [TopologicalSpace X] {A : Set X} {x : X}
    (hx : ∀ U, IsNbhd x U → ∃ y ∈ U ∩ A, y ≠ x) : Net.{u, max u v} X :=
  @Net.mk.{u, max u v} X (ULift.{v} (DerIdx A x)) (Preorder.lift ULift.down)
    (by
      refine ⟨fun a b => ?_⟩
      obtain ⟨y, ⟨hyU, hyA⟩, hyx⟩ := hx (a.down.U ∩ b.down.U)
        ⟨a.down.hU.1.inter b.down.hU.1, a.down.hU.2, b.down.hU.2⟩
      exact ⟨ULift.up ⟨a.down.U ∩ b.down.U,
        ⟨a.down.hU.1.inter b.down.hU.1, a.down.hU.2, b.down.hU.2⟩, y, hyU, hyA, hyx⟩,
        inter_subset_left, inter_subset_right⟩)
    (by
      obtain ⟨y, ⟨hyU, hyA⟩, hyx⟩ := hx Set.univ ⟨isOpen_univ, mem_univ x⟩
      exact ⟨ULift.up ⟨Set.univ, ⟨isOpen_univ, mem_univ x⟩, y, hyU, hyA, hyx⟩⟩)
    (fun σ => σ.down.y)

/-- Engelking 1.6.5. A point belongs to the derived set `A^d` exactly when some net with values
in `A`, none of which equals the point, converges to that point. -/
theorem mem_derived_iff_exists_net_ne_limit {X : Type u} [TopologicalSpace X] {A : Set X}
    {x : X} :
    x ∈ derived A ↔
      ∃ S : Net.{u, max u v} X, (∀ σ : S.Idx, S.pt σ ∈ A) ∧ (∀ σ : S.Idx, S.pt σ ≠ x) ∧
        S.IsLimit x := by
  constructor
  · intro hx
    rw [mem_derived_iff_forall_isNbhd] at hx
    refine ⟨derNet hx, fun σ => σ.down.hyA, fun σ => σ.down.hyx, ?_⟩
    intro U hU
    obtain ⟨y, ⟨hyU, hyA⟩, hyx⟩ := hx U hU
    refine ⟨ULift.up ⟨U, hU, y, hyU, hyA, hyx⟩, ?_⟩
    intro σ hσ
    exact (show σ.down.U ⊆ U from hσ) σ.down.hyU
  · rintro ⟨S, hA, hne, hlim⟩
    rw [mem_derived_iff_forall_isNbhd]
    intro U hU
    obtain ⟨σ₀, h⟩ := hlim U hU
    exact ⟨S.pt σ₀, ⟨h σ₀ le_rfl, hA σ₀⟩, hne σ₀⟩

end Engelking

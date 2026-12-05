import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u v

variable {X : Type u} [TopologicalSpace X]

/-- Index for the converse direction: a pair of open sets, one containing `x₁` and one
containing `x₂`, ordered by reverse inclusion componentwise. -/
structure ConvIdx (x₁ x₂ : X) where
  U : Set X
  V : Set X
  hU : IsOpen U
  hx₁ : x₁ ∈ U
  hV : IsOpen V
  hx₂ : x₂ ∈ V

instance (x₁ x₂ : X) : Preorder (ConvIdx x₁ x₂) where
  le a b := b.U ⊆ a.U ∧ b.V ⊆ a.V
  le_refl _ := ⟨subset_rfl, subset_rfl⟩
  le_trans _ _ _ h₁ h₂ := ⟨h₂.1.trans h₁.1, h₂.2.trans h₁.2⟩

/-- Engelking 1.6.7. A topological space is Hausdorff if and only if every net in it has at
most one limit. The nets considered have index types in the universe `v`. -/
theorem t2Space_iff_forall_net_lim_subsingleton :
    T2Space X ↔ ∀ S : Net.{u, max u v} X, S.lim.Subsingleton := by
  constructor
  · -- Hausdorff: two limits of a net are separated by disjoint neighbourhoods, which the
    -- common upper bound of the two tails of the net would have to lie in.
    intro hT2 S x₁ hx₁ x₂ hx₂
    have hx₁' : S.IsLimit x₁ := hx₁
    have hx₂' : S.IsLimit x₂ := hx₂
    by_contra hne
    obtain ⟨U₁, U₂, hU₁, hU₂, h₁, h₂, hd⟩ :=
      t2Space_iff_exists_disjoint_open.1 hT2 x₁ x₂ hne
    obtain ⟨σ₁, hσ₁⟩ := hx₁' U₁ ⟨hU₁, h₁⟩
    obtain ⟨σ₂, hσ₂⟩ := hx₂' U₂ ⟨hU₂, h₂⟩
    obtain ⟨σ, h₁σ, h₂σ⟩ := @IsDirected.directed _ (· ≤ ·) S.directed σ₁ σ₂
    have hmem : S.pt σ ∈ U₁ ∩ U₂ := ⟨hσ₁ σ h₁σ, hσ₂ σ h₂σ⟩
    rw [hd] at hmem
    simp at hmem
  · -- Converse: if the space is not Hausdorff, index a net by pairs of open neighbourhoods
    -- of the two points, ordered by reverse inclusion; a point of each intersection gives a
    -- net converging to both points.
    intro h
    refine t2Space_iff_exists_disjoint_open.2 fun x₁ x₂ hne => ?_
    by_contra hnd
    -- every pair of open neighbourhoods meets, otherwise they would be disjoint
    have hmeet : ∀ p : ConvIdx x₁ x₂, (p.U ∩ p.V).Nonempty := by
      intro p
      by_contra hem
      apply hnd
      exact ⟨p.U, p.V, p.hU, p.hV, p.hx₁, p.hx₂, Set.not_nonempty_iff_eq_empty.1 hem⟩
    let S : Net.{u, max u v} X :=
      { Idx := ULift.{v} (ConvIdx x₁ x₂)
        directed := ⟨fun a b => ⟨ULift.up ⟨a.down.U ∩ b.down.U, a.down.V ∩ b.down.V,
          a.down.hU.inter b.down.hU, ⟨a.down.hx₁, b.down.hx₁⟩,
          a.down.hV.inter b.down.hV, ⟨a.down.hx₂, b.down.hx₂⟩⟩,
          (show _ ∧ _ from ⟨inter_subset_left, inter_subset_left⟩),
          (show _ ∧ _ from ⟨inter_subset_right, inter_subset_right⟩)⟩⟩
        nonempty := ⟨ULift.up ⟨univ, univ, isOpen_univ, mem_univ _, isOpen_univ, mem_univ _⟩⟩
        pt := fun σ => (hmeet σ.down).some }
    have key : ∀ σ : S.Idx, S.pt σ ∈ σ.down.U ∩ σ.down.V :=
      fun σ => (hmeet σ.down).some_mem
    have hL₁ : S.IsLimit x₁ := by
      intro U hU
      refine ⟨ULift.up ⟨U, univ, hU.1, hU.2, isOpen_univ, mem_univ _⟩, fun σ hσ => ?_⟩
      exact hσ.1 (key σ).1
    have hL₂ : S.IsLimit x₂ := by
      intro V hV
      refine ⟨ULift.up ⟨univ, V, isOpen_univ, mem_univ _, hV.1, hV.2⟩, fun σ hσ => ?_⟩
      exact hσ.2 (key σ).2
    have hm₁ : x₁ ∈ S.lim := hL₁
    have hm₂ : x₂ ∈ S.lim := hL₂
    exact hne (h S hm₁ hm₂)

end Engelking

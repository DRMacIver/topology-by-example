import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u v

/-- Index type for the forward direction: a neighbourhood of `x`, wrapped in a dedicated
structure (rather than `ULift`, which brings its own competing `≤`) and lifted to `max u v`. -/
structure NbhdIdx (X : Type u) [TopologicalSpace X] (x : X) : Type (max u v) where
  up ::
  nb : {U : Set X // IsNbhd x U}

/-- Neighbourhoods of `x` ordered by reverse inclusion: `U₁ ≤ U₂` iff `U₁ ⊇ U₂`. -/
instance nbhdPreorder {X : Type u} [TopologicalSpace X] (x : X) :
    Preorder (NbhdIdx.{u, v} X x) where
  le a b := b.nb.1 ⊆ a.nb.1
  le_refl _ := subset_rfl
  le_trans _ _ _ h₁ h₂ := h₂.trans h₁
  lt a b := b.nb.1 ⊆ a.nb.1 ∧ ¬ a.nb.1 ⊆ b.nb.1
  lt_iff_le_not_ge _ _ := Iff.rfl

theorem nbhd_le_iff {X : Type u} [TopologicalSpace X] {x : X} {a b : NbhdIdx.{u, v} X x} :
    a ≤ b ↔ b.nb.1 ⊆ a.nb.1 := Iff.rfl

instance nbhdNonempty {X : Type u} [TopologicalSpace X] (x : X) :
    Nonempty (NbhdIdx.{u, v} X x) :=
  ⟨NbhdIdx.up ⟨univ, isOpen_univ, mem_univ x⟩⟩

/-- Two neighbourhoods have their intersection as a common lower bound in the reverse order. -/
instance nbhdDirected {X : Type u} [TopologicalSpace X] (x : X) :
    IsDirected (NbhdIdx.{u, v} X x) (· ≤ ·) := by
  refine ⟨fun a b => ?_⟩
  have ha : IsOpen a.nb.1 ∧ x ∈ a.nb.1 := a.nb.2
  have hb : IsOpen b.nb.1 ∧ x ∈ b.nb.1 := b.nb.2
  refine ⟨NbhdIdx.up ⟨a.nb.1 ∩ b.nb.1, ha.1.inter hb.1, ha.2, hb.2⟩, ?_, ?_⟩
  · exact nbhd_le_iff.2 inter_subset_left
  · exact nbhd_le_iff.2 inter_subset_right

/-- Engelking 1.6.3. A point lies in the closure of a set `A` exactly when some net with all
its values in `A` converges to that point. -/
theorem mem_closure_iff_exists_net_in {X : Type u} [TopologicalSpace X] {A : Set X} {x : X} :
    x ∈ closure A ↔ ∃ S : Net.{u, max u v} X, (∀ σ : S.Idx, S.pt σ ∈ A) ∧ S.IsLimit x := by
  constructor
  · intro hx
    -- Every neighbourhood of `x` meets `A`, so we may pick a point of `A ∩ U` for each
    -- neighbourhood `U`. The neighbourhoods form the index set, which is directed by reverse
    -- inclusion, and the picked points form the net.
    have key : ∀ σ : NbhdIdx.{u, v} X x, (σ.nb.1 ∩ A).Nonempty :=
      fun σ => mem_closure_iff.1 hx σ.nb.1 σ.nb.2.1 σ.nb.2.2
    refine ⟨⟨NbhdIdx.{u, v} X x, fun σ => (key σ).choose⟩, ?_, ?_⟩
    · intro σ
      exact (key σ).choose_spec.2
    · intro U hU
      refine ⟨NbhdIdx.up ⟨U, hU⟩, fun σ hσ => ?_⟩
      exact nbhd_le_iff.1 hσ (key σ).choose_spec.1
  · rintro ⟨S, hA, hl⟩
    rw [mem_closure_iff]
    intro o ho hxo
    obtain ⟨σ₀, h⟩ := hl o ⟨ho, hxo⟩
    exact ⟨S.pt σ₀, h σ₀ le_rfl, hA σ₀⟩

end Engelking

import Engelking.Glossary.Ch6
import Engelking.Ch2.S2_2.I2_2_4
open Set Topology
namespace Engelking

universe u

/-- A cover of `X` by two separated sets `X₁`, `X₂` makes `X₁` clopen. -/
private lemma isClopen_of_cover_areSeparated {X : Type u} [TopologicalSpace X] {X₁ X₂ : Set X}
    (hcov : X₁ ∪ X₂ = univ) (hsep : AreSeparated X₁ X₂) : IsClopen X₁ := by
  rw [areSeparated_iff_disjoint] at hsep
  obtain ⟨h1, h2⟩ := hsep
  -- The closure of `X₁` misses `X₂`, so it lies in `X₁`; symmetrically for `X₂`.
  have hX1 : closure X₁ ⊆ X₁ := by
    intro x hx
    have hx' : x ∈ X₁ ∪ X₂ := by rw [hcov]; exact mem_univ x
    rcases hx' with hx' | hx'
    · exact hx'
    · exact absurd hx' (Set.disjoint_left.mp h2 hx)
  have hX2 : closure X₂ ⊆ X₂ := by
    intro x hx
    have hx' : x ∈ X₁ ∪ X₂ := by rw [hcov]; exact mem_univ x
    rcases hx' with hx' | hx'
    · exact absurd hx' (Set.disjoint_left.mp h1 · hx)
    · exact hx'
  have hc1 : IsClosed X₁ := closure_subset_iff_isClosed.mp hX1
  have hc2 : IsClosed X₂ := closure_subset_iff_isClosed.mp hX2
  -- The two sets are complementary.
  have hcompl : X₁ = X₂ᶜ := by
    ext x
    constructor
    · intro hx hx2
      exact Set.disjoint_left.mp h1 hx (subset_closure hx2)
    · intro hx
      have hx' : x ∈ X₁ ∪ X₂ := by rw [hcov]; exact mem_univ x
      rcases hx' with hx' | hx'
      · exact hx'
      · exact absurd hx' hx
  exact ⟨hc1, by rw [hcompl]; exact hc2.isOpen_compl⟩

/-- Engelking 6.1.1. For a topological space `X`, the following are equivalent: `X` is connected;
the only clopen subsets of `X` are `∅` and `X`; whenever `X` is the union of two separated sets,
one of them is empty; every continuous map from `X` to the two-point discrete space `D` is constant. -/
theorem preconnectedSpace_tfae {X : Type u} [TopologicalSpace X] :
    List.TFAE
      [ PreconnectedSpace X,
        ∀ U : Set X, IsClopen U → U = ∅ ∨ U = univ,
        ∀ X₁ X₂ : Set X, X₁ ∪ X₂ = univ → AreSeparated X₁ X₂ → X₁ = ∅ ∨ X₂ = ∅,
        ∀ f : X → TwoPoint, Continuous f →
          Set.range f ⊆ {false} ∨ Set.range f ⊆ {true} ] := by
  tfae_have 1 → 2 := by
    intro h U hU
    exact preconnectedSpace_iff_clopen.mp h U hU
  tfae_have 2 → 3 := by
    intro h X₁ X₂ hcov hsep
    rcases h X₁ (isClopen_of_cover_areSeparated hcov hsep) with h1 | h1
    · exact Or.inl h1
    · right
      rw [areSeparated_iff_disjoint] at hsep
      have h2 : Disjoint univ (closure X₂) := h1 ▸ hsep.1
      have h3 : closure X₂ = ∅ := Set.disjoint_univ.mp h2.symm
      exact Set.eq_empty_of_subset_empty fun x hx => by
        have := subset_closure hx
        rw [h3] at this
        exact this
  tfae_have 3 → 4 := by
    intro h f hf
    have hcov : f ⁻¹' {false} ∪ f ⁻¹' {true} = univ := by
      ext x
      simp only [mem_union, mem_preimage, mem_univ, iff_true]
      exact Or.comm.mp (Bool.eq_false_or_eq_true (f x))
    have hd0 : IsClosed (f ⁻¹' {false}) := (isClosed_discrete _).preimage hf
    have hd1 : IsClosed (f ⁻¹' {true}) := (isClosed_discrete _).preimage hf
    have hdisj : Disjoint (f ⁻¹' {false}) (f ⁻¹' {true}) := by
      refine Set.disjoint_left.mpr fun x h0 h1 => ?_
      have a : f x = false := h0
      have b : f x = true := h1
      exact Bool.false_ne_true (a.symm.trans b)
    have hsep : AreSeparated (f ⁻¹' {false}) (f ⁻¹' {true}) := by
      rw [areSeparated_iff_disjoint, hd0.closure_eq, hd1.closure_eq]
      exact ⟨hdisj, hdisj⟩
    rcases h _ _ hcov hsep with h1 | h1
    · right
      rintro _ ⟨x, rfl⟩
      have hx : x ∉ f ⁻¹' {false} := by rw [h1]; exact notMem_empty x
      have hfx : f x ≠ false := hx
      exact (Bool.eq_false_or_eq_true (f x)).resolve_right hfx
    · left
      rintro _ ⟨x, rfl⟩
      have hx : x ∉ f ⁻¹' {true} := by rw [h1]; exact notMem_empty x
      have hfx : f x ≠ true := hx
      exact (Bool.eq_false_or_eq_true (f x)).resolve_left hfx
  tfae_have 4 → 1 := by
    intro h
    rw [preconnectedSpace_iff_clopen]
    intro U hU
    classical
    obtain ⟨f, hfU⟩ : ∃ f : X → TwoPoint, ∀ x, f x = true ↔ x ∈ U :=
      ⟨fun x => decide (x ∈ U), fun x => decide_eq_true_iff⟩
    have hfU' : ∀ x, f x = false ↔ x ∉ U := by
      intro x
      constructor
      · intro hf0 hx
        have ht := (hfU x).mpr hx
        rw [hf0] at ht
        exact Bool.false_ne_true ht
      · intro hx
        exact (Bool.eq_false_or_eq_true (f x)).resolve_left fun ht => hx ((hfU x).mp ht)
    have e1 : f ⁻¹' {true} = U := by
      ext x
      exact hfU x
    have e0 : f ⁻¹' {false} = Uᶜ := by
      ext x
      exact hfU' x
    have hT0 : IsOpen (f ⁻¹' {false}) := by
      rw [e0]; exact hU.isClosed.isOpen_compl
    have hT1 : IsOpen (f ⁻¹' {true}) := by
      rw [e1]; exact hU.isOpen
    have hf : Continuous f := by
      rw [continuous_discrete_rng]
      intro b
      cases b
      · exact hT0
      · exact hT1
    rcases h f hf with h1 | h1
    · left
      refine Set.eq_empty_of_subset_empty fun x hx => ?_
      exact absurd hx ((hfU' x).mp (h1 (mem_range_self x)))
    · right
      exact eq_univ_of_forall fun x => (hfU x).mp (h1 (mem_range_self x))
  tfae_finish

end Engelking

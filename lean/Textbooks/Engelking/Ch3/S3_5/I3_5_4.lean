import Engelking.Glossary.Ch3
import Engelking.Ch1.S1_5.I1_5_4
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.5.4. Two compactifications `K₁`, `K₂` of a space `X` are equivalent if and only if each
of them is `≤` the other, in the order on compactifications (3.5.D.order). -/
theorem compactificationEquiv_iff_le_and_ge {X : Type u} [TopologicalSpace X]
    (K₁ K₂ : Compactification X) :
    CompactificationEquiv K₁ K₂ ↔ CompactificationLE K₁ K₂ ∧ CompactificationLE K₂ K₁ := by
  unfold CompactificationEquiv CompactificationLE
  constructor
  · -- An equivalence `f` gives the two maps `f⁻¹` and `f` witnessing the two inequalities.
    rintro ⟨f, hf⟩
    refine ⟨⟨f.symm, f.symm.continuous, fun x => ?_⟩, ⟨f, f.continuous, fun x => hf x⟩⟩
    rw [← hf x, Homeomorph.symm_apply_apply]
  · rintro ⟨⟨g, hg, hgc⟩, ⟨h, hh, hhc⟩⟩
    -- `h ∘ g` is a continuous self-map of `K₂.Y` fixing the dense set `c₂(X)`, hence the identity.
    have hL : ∀ y : K₂.Y, h (g y) = y := by
      have hcl := isClosed_eq_set_of_continuous_of_t2Space (f := fun y : K₂.Y => h (g y))
        (g := id) (hh.comp hg) continuous_id
      have hsub : Set.range K₂.c ⊆ {y : K₂.Y | h (g y) = id y} := by
        rintro _ ⟨x, rfl⟩
        simp only [Set.mem_ofPred_eq, id]
        rw [hgc x, hhc x]
      have hd : closure (Set.range K₂.c) = univ := (K₂.dense : Dense (Set.range K₂.c)).closure_eq
      intro y
      have hy : y ∈ closure (Set.range K₂.c) := by rw [hd]; trivial
      exact (hcl.closure_subset_iff.2 hsub) hy
    -- Symmetrically, `g ∘ h` is the identity on `K₁.Y`.
    have hR : ∀ x : K₁.Y, g (h x) = x := by
      have hcl := isClosed_eq_set_of_continuous_of_t2Space (f := fun x : K₁.Y => g (h x))
        (g := id) (hg.comp hh) continuous_id
      have hsub : Set.range K₁.c ⊆ {x : K₁.Y | g (h x) = id x} := by
        rintro _ ⟨x, rfl⟩
        simp only [Set.mem_ofPred_eq, id]
        rw [hhc x, hgc x]
      have hd : closure (Set.range K₁.c) = univ := (K₁.dense : Dense (Set.range K₁.c)).closure_eq
      intro x
      have hx : x ∈ closure (Set.range K₁.c) := by rw [hd]; trivial
      exact (hcl.closure_subset_iff.2 hsub) hx
    let e : K₁.Y ≃ₜ K₂.Y :=
      { toFun := h
        invFun := g
        left_inv := hR
        right_inv := hL
        continuous_toFun := hh
        continuous_invFun := hg }
    exact ⟨e, fun x => hhc x⟩

end Engelking

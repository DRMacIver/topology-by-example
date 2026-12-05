import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-- A proximal isomorphism whose inverse is given by `g` is a homeomorphism between the induced topologies.
Here we only need that the inverse `g` is continuous: `g⁻¹' G` is open when `G` is open, which follows from
the proximal continuity of `f⁻¹`. -/
private theorem proxInv_continuous {X Y : Type u}
    {δ : Set X → Set X → Prop} {δ' : Set Y → Set Y → Prop}
    (hδ : IsProximity δ) (hδ' : IsProximity δ') {f : X → Y}
    (hf : IsProximalIsomorphism δ δ' f) (g : Y → X)
    (hgf : ∀ x, g (f x) = x) (hfg : ∀ y, f (g y) = y) :
    @Continuous Y X (proxTopology hδ') (proxTopology hδ) g := by
  rw [@continuous_def Y X (proxTopology hδ') (proxTopology hδ)]
  intro G hG
  have hG' : proxClosure δ Gᶜ = Gᶜ := hG
  show proxClosure δ' (g ⁻¹' G)ᶜ = (g ⁻¹' G)ᶜ
  have hS : proxClosure δ' (g ⁻¹' G)ᶜ ⊆ (g ⁻¹' G)ᶜ := by
    intro y hy
    have hy' : δ' {y} (g ⁻¹' G)ᶜ := hy
    have h1 := hf.2.2 {y} _ hy'
    have e1 : f ⁻¹' {y} = {g y} := by
      ext x
      simp only [mem_preimage, mem_singleton_iff]
      constructor
      · intro h
        rw [← h, hgf]
      · intro h
        rw [h, hfg]
    have e2 : f ⁻¹' (g ⁻¹' G)ᶜ = Gᶜ := by
      ext x
      simp only [mem_preimage, mem_compl_iff, hgf]
    rw [e1, e2] at h1
    have h2 : g y ∈ proxClosure δ Gᶜ := h1
    rw [hG'] at h2
    exact h2
  exact Set.Subset.antisymm hS (subset_proxClosure hδ' _)

/-- Engelking 8.4.D.topological-invariant-proximal. A property of topological spaces that is invariant under
homeomorphisms gives a property of proximity spaces, namely the property of the topology induced by the
proximity, and this property is invariant under proximal isomorphisms. -/
theorem proxTopology_invariant_of_proximalIsomorphism {X Y : Type u}
    (P : (Z : Type u) → TopologicalSpace Z → Prop)
    (hP : ∀ (A B : Type u) (tA : TopologicalSpace A) (tB : TopologicalSpace B),
      Nonempty (@Homeomorph A B tA tB) → (P A tA ↔ P B tB))
    {δ : Set X → Set X → Prop} {δ' : Set Y → Set Y → Prop} {f : X → Y}
    (hδ : IsProximity δ) (hδ' : IsProximity δ') (hf : IsProximalIsomorphism δ δ' f) :
    P X (proxTopology hδ) ↔ P Y (proxTopology hδ') := by
  let e : X ≃ Y := Equiv.ofBijective f hf.1
  have h : @Homeomorph X Y (proxTopology hδ) (proxTopology hδ') :=
    @Homeomorph.mk X Y (proxTopology hδ) (proxTopology hδ') e
      (IsProximallyContinuous.continuous hδ hδ' hf.2.1)
      (proxInv_continuous hδ hδ' hf e.symm
        (fun x => e.symm_apply_apply x) (fun y => e.apply_symm_apply y))
  exact hP X Y (proxTopology hδ) (proxTopology hδ') ⟨h⟩

end Engelking

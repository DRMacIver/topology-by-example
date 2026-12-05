import Engelking.Glossary.Ch6
open Set Topology
namespace Engelking

universe u

/-- Engelking 6.2.30. A topological sum (disjoint union, with the sum topology) of a family of spaces
is extremally disconnected exactly when each summand is extremally disconnected. -/
theorem isExtremallyDisconnected_sigma_iff {S : Type u} (X : S → Type u) [∀ s, TopologicalSpace (X s)] :
    IsExtremallyDisconnected (Σ s, X s) ↔ ∀ s, IsExtremallyDisconnected (X s) := by
  constructor
  · intro h s
    rw [isExtremallyDisconnected_iff] at h ⊢
    obtain ⟨ht, hcl⟩ := h
    refine ⟨Topology.IsEmbedding.sigmaMk.t2Space, ?_⟩
    intro U hU
    have hV : IsOpen (Sigma.mk s '' U) := isOpenMap_sigmaMk U hU
    have key : closure U = Sigma.mk s ⁻¹' closure (Sigma.mk s '' U) := by
      rw [isOpenMap_sigmaMk.preimage_closure_eq_closure_preimage continuous_sigmaMk,
        Set.preimage_image_eq _ sigma_mk_injective]
    rw [key]
    exact (hcl _ hV).preimage continuous_sigmaMk
  · intro h
    have hT : ∀ s, T2Space (X s) := fun s => (isExtremallyDisconnected_iff.mp (h s)).1
    have hC : ∀ s, ∀ U : Set (X s), IsOpen U → IsOpen (closure U) :=
      fun s => (isExtremallyDisconnected_iff.mp (h s)).2
    have : ∀ s, T2Space (X s) := hT
    rw [isExtremallyDisconnected_iff]
    refine ⟨inferInstance, ?_⟩
    intro U hU
    rw [isOpen_sigma_iff] at hU ⊢
    intro s
    have e : Sigma.mk s ⁻¹' closure U = closure (Sigma.mk s ⁻¹' U) :=
      isOpenMap_sigmaMk.preimage_closure_eq_closure_preimage continuous_sigmaMk U
    rw [e]
    exact hC s _ (hU s)

end Engelking
